import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:arafat/UI/components/progress.dart';
import 'package:arafat/core/theme/app_colors.dart';

class Skeleton extends StatelessWidget {
  const Skeleton({Key? key, this.height, this.width}) : super(key: key);

  final double? height, width;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      padding: const EdgeInsets.all(defaultPadding / 2),
      decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.04),
          borderRadius:
              const BorderRadius.all(Radius.circular(defaultPadding))),
    );
  }
}

class Skeleton2 extends StatelessWidget {
  const Skeleton2(
      {Key? key, this.height, this.width, this.heightImage, this.widthImage})
      : super(key: key);

  final double? height, width;
  final double? widthImage, heightImage;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(20),
      child: Container(
        height: height,
        width: width,
        padding: const EdgeInsets.all(defaultPadding / 2),
        decoration: BoxDecoration(
            //    color: Colors.black.withOpacity(0.04),
            borderRadius:
                const BorderRadius.all(Radius.circular(defaultPadding))),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Image.asset(
                "assets/image/—Pngtree—daily shopping cart_5398373.png",
                width: widthImage,
                height: heightImage,
              ),
              Progress(),
            ],
          ),
        ),
      ),
    );
  }
}

class CircleSkeleton extends StatelessWidget {
  const CircleSkeleton({Key? key, this.size = 24}) : super(key: key);

  final double? size;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: size,
      width: size,
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor.withOpacity(0.04),
        shape: BoxShape.circle,
      ),
    );
  }
}

class NewsCardSkelton extends StatelessWidget {
  const NewsCardSkelton({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Skeleton(height: 120, width: 120),
      ],
    );
  }
}
