import 'package:flutter/material.dart';
import 'package:grocearia_app/providers/filter_provider.dart';
import 'package:grocearia_app/resources/app_colors.dart';
import 'package:grocearia_app/widgets/custom_btn_widget.dart';
import 'package:provider/provider.dart';

class FilterProducts {
  static void filteringProducts(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return Consumer<FilterProvider>(
          builder: (context, provider, child) {
            return SafeArea(
              child: Container(
                height: MediaQuery.of(context).size.height * 0.70,
                decoration: BoxDecoration(color: AppColors.whiteColor),
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Filters'),
                        InkWell(
                          onTap: () => Navigator.pop(context),
                          child: Icon(Icons.close),
                        ),
                      ],
                    ),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 16),
                            Text('Sort by'),
                            SizedBox(height: 8),
                            sortItem(
                              title: 'Price: Low to High',
                              value: 'low',
                              provider: provider,
                            ),

                            SizedBox(height: 8),

                            sortItem(
                              title: 'Price: High to Low',
                              value: 'high',
                              provider: provider,
                            ),

                            SizedBox(height: 16),

                            Text('Lifestyle'),
                            SizedBox(height: 8),

                            lifestyleItem('Vegan Friendly', provider),

                            SizedBox(height: 8),

                            lifestyleItem('Organic', provider),

                            SizedBox(height: 8),

                            lifestyleItem('Gluten Free', provider),
                          ],
                        ),
                      ),
                    ),

                    /// 🔹 Bottom Buttons
                    Row(
                      children: [
                        Expanded(
                          child: CustomBtnWidget(
                            btnText: 'Cancel',
                            onTap: () {
                              Navigator.pop(context);
                            },
                            btnBackgroundColor: AppColors.textLightColor,
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: CustomBtnWidget(
                            btnText: 'Apply',
                            onTap: () {
                              print(provider.selectedSort);
                              print(provider.selectedLifestyle);
                              Navigator.pop(context);
                            },
                            btnBackgroundColor: AppColors.primaryColor,
                          ),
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
    );
  }

  static Widget sortItem({
    required String title,
    required String value,
    required FilterProvider provider,
  }) {
    bool isSelected = provider.selectedSort == value;

    return GestureDetector(
      onTap: () => provider.changeSort(value),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.blueLightColor : Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.borderColor),
        ),
        child: Text(title),
      ),
    );
  }

  static Widget lifestyleItem(String title, FilterProvider provider) {
    bool isSelected = provider.selectedLifestyle.contains(title);

    return GestureDetector(
      onTap: () => provider.toggleLifestyle(title),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.grey),
        ),
        child: Row(
          children: [
            Container(
              height: 22,
              width: 22,
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.primaryColor
                    : AppColors.whiteColor,
                borderRadius: BorderRadius.circular(6),
              ),
              child: isSelected
                  ? Icon(Icons.check, color: Colors.white, size: 16)
                  : Icon(
                      Icons.check_box_outline_blank,
                      color: Colors.black,
                      size: 16,
                    ),
            ),
            SizedBox(width: 10),
            Text(title),
          ],
        ),
      ),
    );
  }
}
