import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:garbage_out/src/constant/color_constant.dart';
import 'package:garbage_out/src/features/bins/domain/slide_image_quote.dart';

class ImageSlide extends StatelessWidget {
  const ImageSlide({
    super.key,
    required this.slideProvider,
    this.carouselController,
  });

  final List<SlideImageQuote> slideProvider;
  final CarouselSliderController? carouselController;

  @override
  Widget build(BuildContext context) {
    return CarouselSlider(
      carouselController: carouselController,
      options: CarouselOptions(
        height: 300,
        enlargeCenterPage: true,
        enableInfiniteScroll: false,
        autoPlay: true,
      ),
      items: slideProvider.map((imagePath) {
        return Container(
          padding: EdgeInsets.all(20),
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(10),
            image: DecorationImage(
              image: AssetImage(imagePath.backgroundImage),
              fit: BoxFit.cover,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                imagePath.quote,
                softWrap: true,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: lightGrey,
                  fontStyle: FontStyle.italic
                ),
              ),
              Text(
                'by ${imagePath.author}',
                softWrap: true,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
