import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:planify/presentation/bloc/product/product_bloc.dart';
import 'package:planify/presentation/widgets/product_card.dart';

class ProductPage extends StatefulWidget {
  const ProductPage({super.key});

  static const String routeName = '/product';

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_loadMoreData);
    context.read<ProductBloc>().add(LoadProductEvent(isLoadMore: false));
  }

  void _loadMoreData() {
    final state = context.read<ProductBloc>().state;
    if (_scrollController.position.pixels == _scrollController.position.maxScrollExtent && !state.isLoadMore && !state.hasReachedMax) {
      context.read<ProductBloc>().add(LoadProductEvent(isLoadMore: true));
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductBloc, ProductState>(
      builder: (context, state) => Scaffold(
        extendBody: true,
        appBar: AppBar(title: Text('Products')),
        body: SafeArea(
          child: RefreshIndicator(
            onRefresh: () async => context.read<ProductBloc>().add(RefreshEvent()),
            child: Stack(
              children: [
                if (state.isLoading && !state.isLoadMore) ...[
                  Center(child: CircularProgressIndicator()),
                ] else ...[
                  GridView.builder(
                    padding: EdgeInsetsGeometry.all(16),
                    itemCount: state.productList.length,
                    controller: _scrollController,
                    shrinkWrap: true,
                    scrollDirection: .vertical,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 0.55,
                    ),
                    itemBuilder: (context, index) {
                      return ProductCard(productModel: state.productList[index]);
                    },
                  ),
                ],
                if (state.isLoadMore && !state.hasReachedMax) ...[
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      height: 50,
                      width: MediaQuery.of(context).size.width,
                      decoration: const BoxDecoration(color: Colors.white),
                      child: const Padding(
                        padding: EdgeInsets.all(8),
                        child: Center(child: SizedBox.square(dimension: 30, child: CircularProgressIndicator())),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
