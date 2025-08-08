import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:pharmacy_app/common/widgets/payment_success_screen.dart';
import 'package:pharmacy_app/common/widgets/snackbar.dart';
import 'package:pharmacy_app/payment/constants.dart';

class StripeService {
  StripeService._();

  static final StripeService instance = StripeService._();

  Future<void> makePayment(BuildContext context, double amount) async {
    try {
      String? paymentIntentClientSecret =
          await _createPaymentIntent(amount, "usd");

      if (paymentIntentClientSecret == null) {
        if (context.mounted) {
          showSnackBar(
              context, "Failed to initiate payment. Please try again.");
        }
        return;
      }

      const gpay = PaymentSheetGooglePay(
        merchantCountryCode: "US",
        currencyCode: "USD",
        testEnv: true,
      );

      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
            paymentIntentClientSecret: paymentIntentClientSecret,
            merchantDisplayName: "Al-Mutawa Pharmacy",
            googlePay: gpay),
      );

      if (context.mounted) {
        await _processPayment(context);
      }
    } catch (e) {
      print("Error initializing payment: $e");
      if (context.mounted) {
        showSnackBar(context, "Error initializing payment. Please try again.");
      }
    }
  }

  Future<String?> _createPaymentIntent(double amount, String currency) async {
    try {
      Dio dio = Dio();
      Map<String, dynamic> data = {
        "amount": _calculateAmount(amount),
        "currency": currency,
      };

      var response = await dio.post(
        "https://api.stripe.com/v1/payment_intents",
        data: data,
        options: Options(
          contentType: Headers.formUrlEncodedContentType,
          headers: {
            "Authorization": "Bearer $stripeSecretKey",
            "Content-Type": "application/x-www-form-urlencoded",
          },
        ),
      );

      if (response.statusCode == 200 && response.data != null) {
        return response.data["client_secret"];
      } else {
        print("Failed to create payment intent: ${response.data}");
        return null;
      }
    } catch (e) {
      print("Error creating payment intent: $e");
      return null;
    }
  }

  Future<void> _processPayment(BuildContext context) async {
    try {
      await Stripe.instance.presentPaymentSheet();
      await Stripe.instance.confirmPaymentSheetPayment();

      // If the payment is successful, show a success message
      if (context.mounted) {
        // showSnackBar(context, "Payment successful!");
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const PaymentSuccessScreen()),
        );
      }
    } on StripeException catch (e) {
      // Handle specific Stripe exceptions and provide feedback
      if (e.error.code == 'Canceled') {
        if (context.mounted) {
          showSnackBar(context, "Payment was cancelled.");
        }
      } else {
        if (context.mounted) {
          showSnackBar(context, "Payment failed. Please try again.");
        }
      }
      print("Stripe exception: $e");
    } catch (e) {
      print("Unknown error during payment: $e");
      if (context.mounted) {
        showSnackBar(context, "An error occurred. Please try again.");
      }
    }
  }

  String _calculateAmount(double amount) {
    double dollars = _convertKWDToUSD(amount);
    final calculatedAmount = (dollars * 100).toInt();
    return calculatedAmount.toString();
  }

  double _convertKWDToUSD(double kwdAmount) {
    const double exchangeRate = 3.25;
    double usdAmount = kwdAmount * exchangeRate;
    print("USD Amount is $usdAmount ");
    return usdAmount;
  }
}
