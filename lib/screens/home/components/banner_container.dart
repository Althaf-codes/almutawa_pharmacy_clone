import 'package:flutter/material.dart';

Widget bannerContainer(BuildContext context, {required String url}) {
  return Padding(
    padding: const EdgeInsets.all(12.0),
    child: Container(
      height: 150,
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          image: DecorationImage(
            image: NetworkImage(url),
            fit: BoxFit.cover,
          )),
    ),
  );
}
