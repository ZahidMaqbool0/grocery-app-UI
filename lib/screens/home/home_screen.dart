import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:grocearia_app/ai/ai_screen.dart';
import 'package:grocearia_app/articles/articles.dart';
import 'package:grocearia_app/products/products_by_category_screen.dart';
import 'package:grocearia_app/providers/card_provider.dart';
import 'package:grocearia_app/providers/home_provider.dart';
import 'package:grocearia_app/providers/navigation_provider.dart';
import 'package:grocearia_app/resources/app_colors.dart';
import 'package:grocearia_app/resources/app_images.dart';
import 'package:grocearia_app/widgets/custom_btn_widget.dart';
import 'package:grocearia_app/widgets/custom_search_field.dart';
import 'package:grocearia_app/widgets/header_widget.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HeaderWidget(),
                SizedBox(height: 16),
                CustomSearchField(hintText: 'Search fresh products or brands'),
                SizedBox(height: 16),
                Consumer<CardProvider>(
                  builder: (context, provider, child) {
                    final data = provider.getCardData;
                    return Column(
                      children: [
                        CarouselSlider.builder(
                          itemCount: data.length,
                          itemBuilder: (context, index, realIndex) {
                            final item = data[index];

                            return Container(
                              margin: EdgeInsets.symmetric(horizontal: 2),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                image: DecorationImage(
                                  image: AssetImage(item.imagePath),
                                  fit: BoxFit.fill,
                                ),
                              ),
                            );
                          },
                          options: CarouselOptions(
                            height: 180,
                            autoPlay: true,
                            viewportFraction: 1,
                            onPageChanged: (index, reason) {
                              provider.updateIndex(index);
                            },
                          ),
                        ),

                        SizedBox(height: 10),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(data.length, (index) {
                            return AnimatedContainer(
                              duration: Duration(milliseconds: 300),
                              margin: EdgeInsets.symmetric(horizontal: 4),
                              width: provider.currentIndex == index ? 10 : 6,
                              height: provider.currentIndex == index ? 10 : 6,
                              decoration: BoxDecoration(
                                color: provider.currentIndex == index
                                    ? AppColors.primaryColor
                                    : Colors.grey,
                                shape: BoxShape.circle,
                              ),
                            );
                          }),
                        ),
                      ],
                    );
                  },
                ),

                SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Shop by Category',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textColor,
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        context.read<NavigationProvider>().changeIndex(1);
                      },
                      focusColor: AppColors.whiteColor,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          'See all',
                          style: TextStyle(
                            fontSize: 14,
                            decoration: TextDecoration.underline,
                            color: AppColors.primaryColor,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8),
                Consumer<HomeProvider>(
                  builder: (context, categoryProvider, child) {
                    final data = categoryProvider.getCategoryData;

                    return GridView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),

                      itemCount: data.length > 7 ? 8 : data.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 4,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                        childAspectRatio: 0.7,
                      ),
                      itemBuilder: (context, index) {
                        final data = categoryProvider.getCategoryData;

                        if (data.length > 7 && index == 7) {
                          return InkWell(
                            onTap: () {
                              Provider.of<NavigationProvider>(
                                context,
                                listen: false,
                              ).changeIndex(1);
                            },
                            child: Column(
                              children: [
                                Expanded(
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Colors.green.shade100,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Center(
                                      child: Icon(
                                        Icons.grid_view,
                                        color: Colors.green,
                                        size: 28,
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 6),
                                Text("See All", style: TextStyle(fontSize: 12)),
                              ],
                            ),
                          );
                        }

                        final item = data[index];
                        return InkWell(
                          onTap: () {
                            Navigator.push(
                              (context),
                              MaterialPageRoute(
                                builder: (context) => ProductsByCategoryScreen(
                                  categoryIndex: item.id,
                                  categoryName: item.name,
                                ),
                              ),
                            );
                          },
                          child: Column(
                            children: [
                              Expanded(
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade200,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Image.asset(
                                      item.iamgePath,
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 6),
                              Text(
                                item.name,
                                textAlign: TextAlign.center,
                                style: TextStyle(fontSize: 12),
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                ),
                SizedBox(height: 16),
                Text(
                  'All Articles',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textColor,
                  ),
                ),
                SizedBox(height: 8),
                CustomBtnWidget(
                  btnText: 'Read Articles',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Articles()),
                    );
                  },
                ),
                SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.whiteColor,
        elevation: 9,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AiScreen()),
          );
        },
        child: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: AppColors.whiteColor,
            borderRadius: BorderRadius.circular(100),
            image: DecorationImage(image: AssetImage(AppImages.aIImage)),
          ),
        ),
      ),
    );
  }
}
