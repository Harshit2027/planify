import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:planify/data/models/product_model.dart';

class ProductCard extends StatelessWidget {
  final ProductModel? productModel;

  const ProductCard({super.key, required this.productModel});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.all(16),
      decoration: BoxDecoration(border: Border.all(color: Colors.black,width: 0.5),borderRadius: BorderRadius.circular(12)),
      child: Column(
        mainAxisAlignment: .center,
        crossAxisAlignment: .start,
        mainAxisSize: .min,
        children: [
          Expanded(
            child: CachedNetworkImage(
              imageUrl: (productModel?.thumbnail ?? ''),
              fit: BoxFit.cover,
              placeholder: (context, url) => Center(child: SizedBox.square(dimension:30,child: CircularProgressIndicator())),
            ),
          ),
          Align(alignment: .center,child: Text(productModel?.title ?? '',textAlign: .center,)),
          SizedBox(height: 8),
          Text(productModel?.description ?? '', maxLines: 2, overflow: .ellipsis),
          SizedBox(height: 8),
          Text('Rating : ${(productModel?.rating ?? 0).toString()}'),
          SizedBox(height: 8),
        ],
      ),
    );
  }
}
