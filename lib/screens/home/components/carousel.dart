import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:pharmacy_app/utils/constants.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class CustomCarousel extends StatefulWidget {
  final List<String> urls;
  const CustomCarousel({
    super.key,
    required this.urls,
  });

  @override
  State<CustomCarousel> createState() => _CustomCarouselState();
}

class _CustomCarouselState extends State<CustomCarousel> {
  late CarouselSliderController _carouselController;
  int _currentIndex = 0;

  @override
  void initState() {
    _carouselController = CarouselSliderController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 8.0,
      ),
      child: Column(
        children: [
          SizedBox(
            height: 240,
            child: CarouselSlider(
              carouselController: _carouselController,
              items: List.generate(widget.urls.length, (int index) {
                return Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Container(
                    height: 240,
                    decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(12),
                        image: DecorationImage(
                            image: NetworkImage(widget.urls[index]),
                            fit: BoxFit.cover)),
                  ),
                );
              }),
              options: CarouselOptions(
                  height: 240,
                  viewportFraction: 1,
                  autoPlay: true,
                  autoPlayAnimationDuration: const Duration(seconds: 1),
                  onPageChanged: (int index, CarouselPageChangedReason reason) {
                    setState(() {
                      _currentIndex = index;
                    });
                  }),
            ),
          ),
          const SizedBox(
            height: 4,
          ),
          Center(
              child: AnimatedSmoothIndicator(
            activeIndex: _currentIndex,
            axisDirection: Axis.horizontal, // PageController
            count: widget.urls.length,
            effect: SlideEffect(
                activeDotColor: AppConstants.greenColor,
                dotColor: Colors.grey[400]!,
                spacing: 6,
                dotHeight: 8,
                dotWidth: 8), // your preferred effect
            onDotClicked: (index) {
              setState(() {
                _carouselController.jumpToPage(index);
              });
            },
          ))
        ],
      ),
    );
  }
}

/*
CarouselSlider(
          
          itemSnapping: true,
          itemExtent: MediaQuery.of(context).size.width,
          elevation: 4,
          children: List.generate(urls.length, (int index) {
            return Container(
              color: Colors.grey,
              child: Image.network(
                urls[index],
                fit: BoxFit.cover,
              ),
            );
          }),
        ),

*/
