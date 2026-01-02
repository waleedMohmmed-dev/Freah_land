import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class CardProductWidget extends StatelessWidget {
  const CardProductWidget({
    super.key,
    required this.name,
    required this.image,
    required this.price,
    required this.rate,
    required this.rateCount,
    required this.onTap,
    required this.icon,
  });
  final String name, image, price, rate, rateCount;
  final void Function()? onTap;
  final Widget icon;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                padding: EdgeInsets.all(10),
                child: Image.asset(image, width: 110.w),
              ),

              Positioned(
                right: 3,
                bottom: 6,
                child: GestureDetector(
                  onTap: onTap,
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    child: icon,
                  ),
                ),
              ),
            ],
          ),

          Padding(
            padding: const EdgeInsets.only(left: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [Text('⭐$rate  ($rateCount)'), Gap(5)],
                ),
                Gap(2),

                Text(
                  '\$ $price',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
