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
  final TextEditingController _searchController = TextEditingController();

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
  void dispose() {
    super.dispose();
    _scrollController.dispose();
    _searchController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductBloc, ProductState>(
      builder: (context, state) {
        final isSearching = state.filteredProductList.isNotEmpty;
        return Scaffold(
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
                  Column(
                    children: [
                      Padding(
                        padding: EdgeInsetsGeometry.symmetric(horizontal: 16),
                        child: TextFormField(
                          controller: _searchController,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(4)),
                            hintText: 'Search Product',
                            labelText: 'Search Product',
                          ),
                          onChanged: (value) => context.read<ProductBloc>().add(SearchEvent(searchedProduct: value)),
                          onTapOutside: (event) => FocusScope.of(context).unfocus(),
                        ),
                      ),
                      SizedBox(height: 16),
                      Expanded(
                        child: GridView.builder(
                          padding: EdgeInsetsGeometry.all(16),
                          itemCount: isSearching ? state.filteredProductList.length : state.productList.length,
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
                            return ProductCard(
                              productModel: isSearching ? state.filteredProductList[index] : state.productList[index],
                            );
                          },
                        ),
                      ),
                    ],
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
      );
      },
    );
  }
}
