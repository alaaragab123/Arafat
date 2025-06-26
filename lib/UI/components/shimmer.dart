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
      padding: EdgeInsets.only(top: 20,right: 0,left: 0,bottom: 20),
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
                "assets/image/er.jpg",
                width: widthImage,
                height: heightImage,
                fit: BoxFit.fill,
              ),
              SizedBox(height: 10,),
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
