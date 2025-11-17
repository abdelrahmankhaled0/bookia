import 'package:bookia/features/home/data/models/response/slider_response/slider.dart';
import 'package:flutter/material.dart';
import 'package:bookia/core/utils/app_colors.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
// ignore: must_be_immutable

class DefaultCarousalSlider extends StatefulWidget {
  const DefaultCarousalSlider({super.key, this.slider});
  final List<SlidelModel>? slider;
  @override
  State<DefaultCarousalSlider> createState() => _DefaultCarousalSliderState();
}

class _DefaultCarousalSliderState extends State<DefaultCarousalSlider> {
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    if (widget.slider == null || widget.slider!.isEmpty) {
      return const Center(
        child: CircularProgressIndicator(color: AppColors.primaryColor),
      );
    }
    return Column(
      children: [
        CarouselSlider.builder(
          options: CarouselOptions(
            onPageChanged: (index, reason) {
              setState(() {
                currentIndex = index;
              });
            },
            height: 150,
            autoPlay: true,
            enableInfiniteScroll: true,
            enlargeFactor: 0.3,
            pageSnapping: false,
            viewportFraction: 1,
            enlargeCenterPage: true,
          ),

          itemCount: widget.slider!.length,
          itemBuilder: (BuildContext context, int index, int realIndex) {
            final slide = widget.slider![index];
            return ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                slide.image ?? '',
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.broken_image, size: 50),
              ),
            );
          },
        ),
        Gap(12),
        Center(
          child: AnimatedSmoothIndicator(
            activeIndex: currentIndex,
            count: widget.slider!.length,
            effect: ExpandingDotsEffect(
              activeDotColor: AppColors.primaryColor,
              dotColor: AppColors.dotColor,
              dotHeight: 7,
              dotWidth: 7,
            ),
          ),
        ),
      ],
    );
  }
}
