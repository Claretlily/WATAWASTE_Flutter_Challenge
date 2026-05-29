import 'package:flutter/material.dart';
import 'package:flutter_challenge/feature/offer_details/offer_details_screen_controller.dart';
import 'package:flutter_challenge/feature/shared_widget/the_button.dart';
import 'package:flutter_challenge/feature/shared_widget/the_network_image.dart';
import 'package:flutter_challenge/model/offer_model.dart';
import 'package:flutter_challenge/routes/routes.dart';
import 'package:flutter_challenge/util/constants/app_colors.dart';
import 'package:flutter_challenge/util/styles.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class OfferDetailsScreen extends GetView<OfferDetailsScreenController> {
  const OfferDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('offer_details'.tr),
        actions: [
          Obx(() {
            final badge = controller.cartItemCount;
            return IconButton(
              onPressed: Routes.navigateToCart,
              icon: Badge(
                isLabelVisible: badge > 0,
                label: Text('$badge'),
                child: const Icon(Icons.shopping_bag_outlined),
              ),
            );
          }),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.hasError || controller.offer == null) {
          return Center(
            child: Text('error_generic'.tr, style: Styles.regularText14()),
          );
        }

        final offer = controller.offer!;
        return Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 24.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TheNetworkImage(imageUrl: offer.imageUrl, height: 220.h),
                    SizedBox(height: 16.h),
                    _buildHeader(offer),
                    SizedBox(height: 16.h),
                    _buildInfoGrid(offer),
                    SizedBox(height: 20.h),
                    Text('quantity'.tr, style: Styles.boldText18()),
                    SizedBox(height: 8.h),
                    _buildQuantityStepper(offer),
                  ],
                ),
              ),
            ),
            _buildFooter(),
          ],
        );
      }),
    );
  }

  Widget _buildHeader(OfferModel offer) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: Text(offer.title, style: Styles.boldText18())),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
              decoration: BoxDecoration(
                color: AppColors.badgeDiscount,
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Text(
                '-${offer.discountPercent}%',
                style: Styles.sBoldText12(color: Colors.white),
              ),
            ),
          ],
        ),
        SizedBox(height: 6.h),
        Text(offer.storeName, style: Styles.regularText14()),
        SizedBox(height: 12.h),
        Row(
          children: [
            Text(
              '฿${offer.discountedPrice}',
              style: Styles.boldText18(color: AppColors.primary),
            ),
            SizedBox(width: 8.w),
            Text(
              '฿${offer.originalPrice}',
              style: Styles.regularText14().copyWith(
                decoration: TextDecoration.lineThrough,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildInfoGrid(OfferModel offer) {
    return Wrap(
      spacing: 8.w,
      runSpacing: 8.h,
      children: [
        _infoBadge(Icons.schedule, 'pickup_window'.tr, offer.pickupWindow),
        _infoBadge(
          Icons.shopping_bag_outlined,
          'quantity_left'.tr,
          '${offer.quantityLeft}',
        ),
        _infoBadge(
          Icons.eco_outlined,
          'co2_saved'.tr,
          '${offer.co2Kg.toStringAsFixed(1)} kg',
        ),
      ],
    );
  }

  Widget _infoBadge(IconData icon, String label, String value) {
    return Container(
      width: 165.w,
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.divider),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primary, size: 20.r),
          SizedBox(width: 8.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: Styles.sBoldText12()),
                SizedBox(height: 2.h),
                Text(value, style: Styles.regularText14()),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuantityStepper(OfferModel offer) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.divider),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: const Icon(Icons.remove_circle_outline),
            onPressed:
                controller.quantity > 1 ? controller.decrementQuantity : null,
          ),
          SizedBox(
            width: 48.w,
            child: Text(
              '${controller.quantity}',
              style: Styles.mediumText16(),
              textAlign: TextAlign.center,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.add_circle_outline),
            onPressed: controller.quantity < offer.quantityLeft
                ? controller.incrementQuantity
                : null,
          ),
        ],
      ),
    );
  }

  Widget _buildFooter() {
    final canAdd = controller.offer != null && controller.quantity > 0;
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: AppColors.divider)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('total'.tr, style: Styles.boldText18()),
                Text(
                  '฿${controller.lineTotal}',
                  style: Styles.boldText18(color: AppColors.primary),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            TheButton(
              label: 'add_to_bag'.tr,
              onPressed: canAdd ? controller.addToBag : null,
            ),
          ],
        ),
      ),
    );
  }
}
