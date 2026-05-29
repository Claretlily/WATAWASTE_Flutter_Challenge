import 'package:flutter_challenge/model/offer_model.dart';
import 'package:flutter_challenge/repository/offer_repo.dart';
import 'package:flutter_challenge/service/cart_service.dart';
import 'package:flutter_challenge/service/the_exceptions.dart';
import 'package:get/get.dart';

class OfferDetailsScreenController extends GetxController {
  final OfferRepo _offerRepo = Get.find<OfferRepo>();
  final CartService _cartService = Get.find<CartService>();

  final RxBool _isLoading = true.obs;
  final RxBool _hasError = false.obs;
  final Rxn<OfferModel> _offer = Rxn<OfferModel>();
  final RxInt _quantity = 1.obs;

  bool get isLoading => _isLoading.value;
  bool get hasError => _hasError.value;
  OfferModel? get offer => _offer.value;
  int get quantity => _quantity.value;
  int get cartItemCount => _cartService.itemCount;

  int get lineTotal => (offer?.discountedPrice ?? 0) * quantity;

  @override
  void onInit() {
    super.onInit();
    fetchOffer();
  }

  Future<void> fetchOffer() async {
    final offerId = Get.parameters['id'] ?? '';
    _isLoading.value = true;
    _hasError.value = false;
    try {
      final data = await _offerRepo.fetchOfferById(offerId);
      if (data == null) {
        _hasError.value = true;
        return;
      }
      _offer.value = data;
      _quantity.value = data.quantityLeft > 0 ? 1 : 0;
    } on TheException catch (e) {
      _hasError.value = true;
      Get.snackbar('error_generic'.tr, e.displayError());
    } finally {
      _isLoading.value = false;
    }
  }

  void incrementQuantity() {
    final maxQuantity = offer?.quantityLeft ?? 0;
    if (_quantity.value < maxQuantity) {
      _quantity.value++;
    }
  }

  void decrementQuantity() {
    if (_quantity.value > 1) {
      _quantity.value--;
    }
  }

  Future<void> addToBag() async {
    final selectedOffer = offer;
    if (selectedOffer == null || quantity <= 0) {
      return;
    }

    await _cartService.addOffer(selectedOffer, quantity: quantity);
    Get.snackbar('add_to_bag_success'.tr, selectedOffer.title);
  }
}
