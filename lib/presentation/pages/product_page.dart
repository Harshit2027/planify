import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:planify/presentation/bloc/product/product_bloc.dart';

class ProductPage extends StatefulWidget {
  const ProductPage({super.key});

  static const String routeName = '/product';

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  @override
  void initState() {
    super.initState();
    context.read<ProductBloc>().add(LoadProductEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductBloc, ProductState>(
      builder: (context, state) => Scaffold(
        body: Center(
          child: Container(
            padding: EdgeInsetsDirectional.all(16),
            child: Column(
              mainAxisAlignment: .center,
              children: [
                Text(state.productModel?.title ?? ''),
                SizedBox(height: 8),
                Text(state.productModel?.description ?? ''),
                SizedBox(height: 8),
                Text((state.productModel?.rating ?? 0).toString()),
                SizedBox(height: 8),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
