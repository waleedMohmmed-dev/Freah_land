import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fresh_land/widgets/card_product_widget.dart';
import 'package:fresh_land/colors/app_colors.dart';
import 'package:fresh_land/model.dart';
import 'package:gap/gap.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<String> items = [
    'assets/logos/Slider 1.png',
    'assets/logos/Slider 2.png',
    'assets/logos/Slider 3.png',
  ];

  /// categories list
  List<CategoryModel> categories = [
    CategoryModel(name: 'Fruits', image: 'assets/categoreis/fruits.png'),
    CategoryModel(name: 'Milk & egg', image: 'assets/categoreis/milk.png'),
    CategoryModel(name: 'Beverages', image: 'assets/categoreis/items.png'),
    CategoryModel(name: 'Laundry', image: 'assets/categoreis/purex.png'),
    CategoryModel(
      name: 'Vegetables',
      image: 'assets/categoreis/vigitabels.png',
    ),
  ];

  /// products list
  List<ProductModle> products = [
    ProductModle(
      name: 'Banana',

      price: '4.99',
      rate: '4.5',
      rateCount: '200',
      image: 'assets/products/banana.png',
    ),

    ProductModle(
      name: 'Pepper',
      image: 'assets/products/p.png',
      price: '2.3',
      rate: '2.0',
      rateCount: '240',
    ),

    ProductModle(
      name: 'Orange',
      image: 'assets/products/orang.png',
      price: '3.99',
      rate: '5.5',
      rateCount: '160',
    ),
  ];
  List basketList = [];

  /// togleing

  void toggleSelection(ProductModle product) {
    setState(() {
      if (basketList.contains(product)) {
        basketList.remove(product);
      } else {
        basketList.add(product);
      }
    });
  }

  bool isSelected(ProductModle product) => basketList.contains(product);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: SizedBox.shrink(),
        title: Row(
          children: [
            Icon(Icons.motorcycle),
            Gap(15),
            Text('61 Hopper street..'),
            Gap(10),
            Icon(Icons.keyboard_arrow_down, size: 33.sp),
            Spacer(),
            Icon(Icons.notifications_none, color: Colors.black, size: 24.sp),
          ],
        ),
      ),
      backgroundColor: Colors.white,

      body: Column(
        children: [
          /// package carousel slider
          CarouselSlider.builder(
            itemCount: items.length,
            itemBuilder: (BuildContext context, int index, int pageViewIndex) =>
                Image.asset(items[index]),
            options: CarouselOptions(
              height: 230.h,
              aspectRatio: 0.9,
              // viewportFraction: ,
              autoPlay: true,
              autoPlayAnimationDuration: Duration(seconds: 2),
              enlargeCenterPage: true,

              //
            ),
          ),

          /// categories
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: List.generate(categories.length, (index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Column(
                    children: [
                      Container(
                        width: 70.w,
                        height: 70.h,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          shape: BoxShape.circle,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Image.asset(
                            categories[index].image,
                            width: 70.w,
                          ),
                        ),
                      ),
                      Gap(5),
                      Text(
                        categories[index].name,
                        style: TextStyle(
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ),
          ),
          Gap(20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Fruits',
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                Text(
                  'See all',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 15.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Gap(20),

          /// products
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: List.generate(products.length, (index) {
                  final product = products[index];

                  return CardProductWidget(
                    onTap: () => toggleSelection(product),

                    icon: isSelected(product)
                        ? Icon(Icons.clear)
                        : Icon(Icons.add),
                    name: product.name,
                    image: product.image,
                    price: product.price,
                    rate: product.rate,
                    rateCount: product.rateCount,
                  );
                }),
              ),
            ),
          ),
          Spacer(),

          /// Cart widget
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Container(
              width: double.infinity,
              height: 70.h,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Row(
                children: [
                  SizedBox(
                    width: 200.w,
                    child: ListView.builder(
                      itemCount: basketList.length,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(left: 5),
                          child: Container(
                            width: 50.w,
                            height: 50.h,
                            margin: EdgeInsets.symmetric(horizontal: 1.w),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),

                            /// image
                            child: Image.asset(
                              basketList[index].image,
                              width: 50.w,
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  VerticalDivider(
                    endIndent: 18,
                    indent: 18,
                    thickness: 2,
                    color: Colors.white,
                  ),

                  Text(
                    'View Basket',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Gap(8),

                  /// Badge widget to show number of items in basket
                  Badge(
                    backgroundColor: Colors.red.shade600,
                    label: Text(
                      basketList.length.toString(),
                      style: TextStyle(fontSize: 11.sp),
                    ),
                    largeSize: 10.sp,
                    child: Icon(
                      Icons.card_travel,
                      color: Colors.white,
                      size: 25.sp,
                    ),
                  ),

                  Gap(15),
                ],
              ),
            ),
          ),

          Gap(50),
        ],
      ),
    );
  }
}
