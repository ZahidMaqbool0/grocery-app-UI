import 'package:flutter/material.dart';
import 'package:grocearia_app/products/filter_products.dart';
import 'package:grocearia_app/products/product_detail_screen.dart';
import 'package:grocearia_app/providers/cart_provider.dart';
import 'package:grocearia_app/providers/home_provider.dart';
import 'package:grocearia_app/providers/navigation_provider.dart';
import 'package:grocearia_app/resources/app_colors.dart';
import 'package:grocearia_app/widgets/custom_search_field.dart';
import 'package:provider/provider.dart';

class ProductsByCategoryScreen extends StatefulWidget {
  final int categoryIndex;
  final String categoryName;

  const ProductsByCategoryScreen({
    super.key,
    required this.categoryIndex,
    required this.categoryName,
  });

  @override
  State<ProductsByCategoryScreen> createState() =>
      _ProductsByCategoryScreenState();
}

class _ProductsByCategoryScreenState extends State<ProductsByCategoryScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    final provider = Provider.of<HomeProvider>(context, listen: false);
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      provider.filterProducts(widget.categoryIndex);
    });
  }

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
        title: Text(widget.categoryName),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        actions: <Widget>[
          Row(
            children: [
              InkWell(
                onTap: () {
                  context.read<NavigationProvider>().changeIndex(2);
                },
                child: Stack(
                  children: [
                    Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.blueLightColor,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(Icons.add_shopping_cart_outlined),
                    ),

                    Positioned(
                      top: 3,
                      right: 5,
                      child: Consumer<CartProvider>(
                        builder: (context, cartProvider, child) {
                          int count = cartProvider.getCart.length;

                          if (count == 0) return SizedBox();

                          return Container(
                            padding: EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                            child: Text(
                              count.toString(),
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 10),
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: InkWell(
                  onTap: () {
                    FilterProducts.filteringProducts(context);
                  },
                  child: Icon(Icons.filter_list_outlined),
                ),
              ),
            ],
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(0),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: CustomSearchField(
                hintText: 'Search ${widget.categoryName}',
              ),
            ),
            Expanded(
              child: Consumer<HomeProvider>(
                builder: (context, homeProvider, child) {
                  final item = homeProvider.getFilterProducts;
                  return item.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [Text('Data Not Found!')],
                          ),
                        )
                      : GridView.builder(
                          padding: EdgeInsets.all(16),
                          itemCount: item.length,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 20,
                                mainAxisSpacing: 20,
                                childAspectRatio: 0.65,
                              ),
                          itemBuilder: (context, index) {
                            final data = item[index];
                            return Container(
                              padding: EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: AppColors.whiteColor,
                                borderRadius: BorderRadius.circular(12),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withValues(alpha: .1),
                                    blurRadius: 2,
                                    spreadRadius: 3,
                                  ),
                                ],
                              ),

                              child: InkWell(
                                onTap: () {
                                  Navigator.push(
                                    (context),
                                    MaterialPageRoute(
                                      builder: (context) => ProductDetailScreen(
                                        productDetail: data,
                                      ),
                                    ),
                                  );
                                },
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Stack(
                                        alignment: Alignment.topCenter,
                                        children: [
                                          Container(
                                            padding: EdgeInsets.all(4),
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              color: AppColors.bgColor,
                                            ),
                                          ),
                                          Center(
                                            child: Image.asset(
                                              data.imagePath,
                                              height: 80,
                                              width: 80,
                                            ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.all(6),
                                            child: Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Container(
                                                  padding: EdgeInsets.symmetric(
                                                    horizontal: 8,
                                                    vertical: 2,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          10,
                                                        ),
                                                    color: AppColors
                                                        .discountBackgroundColor,
                                                  ),
                                                  child: Text(
                                                    data.discountPrice
                                                        .toString(),
                                                    style: TextStyle(
                                                      fontSize: 12,
                                                    ),
                                                  ),
                                                ),
                                                Container(
                                                  padding: EdgeInsets.all(3),
                                                  decoration: BoxDecoration(
                                                    color: AppColors.whiteColor,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          5,
                                                        ),
                                                  ),
                                                  child: Consumer<HomeProvider>(
                                                    builder:
                                                        (
                                                          context,
                                                          provider,
                                                          child,
                                                        ) {
                                                          bool isFav = provider
                                                              .isFavorite(data);

                                                          return InkWell(
                                                            onTap: () {
                                                              context
                                                                  .read<
                                                                    HomeProvider
                                                                  >()
                                                                  .toggleFavorite(
                                                                    data,
                                                                  );
                                                            },
                                                            child: Icon(
                                                              isFav
                                                                  ? Icons
                                                                        .favorite
                                                                  : Icons
                                                                        .favorite_border,
                                                              color: Colors.red,
                                                            ),
                                                          );
                                                        },
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(height: 8),
                                    Text(
                                      data.name,
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.textColor.withAlpha(
                                          128,
                                        ),
                                      ),
                                    ),
                                    Text(
                                      data.description,
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.textColor,
                                      ),
                                    ),
                                    SizedBox(height: 8),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          '\$${data.price.toString()}/${data.unit}',
                                        ),
                                        Consumer<CartProvider>(
                                          builder:
                                              (context, cartProvider, child) {
                                                bool isAdded = cartProvider
                                                    .isInCart(data);

                                                return Container(
                                                  padding: EdgeInsets.all(2),
                                                  decoration: BoxDecoration(
                                                    color:
                                                        AppColors.primaryColor,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          8,
                                                        ),
                                                  ),
                                                  child: InkWell(
                                                    onTap: () {
                                                      context
                                                          .read<CartProvider>()
                                                          .toggleCart(data);
                                                    },
                                                    child: Icon(
                                                      isAdded
                                                          ? Icons.check
                                                          : Icons.add,
                                                      color:
                                                          AppColors.whiteColor,
                                                    ),
                                                  ),
                                                );
                                              },
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
