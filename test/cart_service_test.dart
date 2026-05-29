import 'dart:convert';

import 'package:flutter_challenge/model/cart_item_model.dart';
import 'package:flutter_challenge/model/offer_model.dart';
import 'package:flutter_challenge/repository/cart_repo.dart';
import 'package:flutter_challenge/service/cart_service.dart';
import 'package:flutter_challenge/util/constants/app_constants.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  tearDown(Get.reset);

  test('cart item line total uses discounted rescue price', () {
    const offer = OfferModel(
      id: 't1',
      title: 'Test',
      storeName: 'Store',
      category: 'bakery',
      originalPrice: 200,
      discountedPrice: 50,
      quantityLeft: 5,
      imageUrl: 'https://example.com/x.jpg',
      pickupWindow: '18:00',
      co2Kg: 1,
      isFavorite: false,
    );
    const item = CartItemModel(offer: offer, quantity: 2);

    expect(item.lineTotal, 100);
  });

  test('cart service total uses discounted rescue prices', () async {
    const offer = OfferModel(
      id: 't1',
      title: 'Test',
      storeName: 'Store',
      category: 'bakery',
      originalPrice: 200,
      discountedPrice: 50,
      quantityLeft: 5,
      imageUrl: 'https://example.com/x.jpg',
      pickupWindow: '18:00',
      co2Kg: 1,
      isFavorite: false,
    );
    const item = CartItemModel(offer: offer, quantity: 2);
    final encodedCart = jsonEncode([item.toJson()]);

    SharedPreferences.setMockInitialValues({
      AppConstants.CART_PREF_KEY: encodedCart,
    });
    Get.put<SharedPreferences>(await SharedPreferences.getInstance());
    Get.put<CartRepo>(CartRepo());

    final service = Get.put<CartService>(CartService());
    await service.refreshCart();

    expect(service.cartTotal, 100);
  });
}
