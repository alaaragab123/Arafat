import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class ImageNet extends StatelessWidget{
  String url;
 ImageNet ({required this.url});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
   return CachedNetworkImage(
      imageUrl: url,
      imageBuilder: (context, imageProvider) => Container(
        decoration: BoxDecoration(
          image: DecorationImage(
              image: imageProvider,
              fit: BoxFit.cover,
              colorFilter:
              ColorFilter.mode(Colors.red, BlendMode.colorBurn)),
        ),
      ),
      placeholder: (context, url) => CircularProgressIndicator(),
      errorWidget: (context, url, error) => Icon(Icons.error),
    );
  }
}