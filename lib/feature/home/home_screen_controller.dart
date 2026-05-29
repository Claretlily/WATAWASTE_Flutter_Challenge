import 'package:flutter_challenge/model/offer_model.dart';
import 'package:flutter_challenge/repository/offer_repo.dart';
import 'package:flutter_challenge/service/the_exceptions.dart';
import 'package:get/get.dart';

enum OfferFilter { all, bakery, cafe, market }

class HomeScreenController extends GetxController {
  final OfferRepo _offerRepo = Get.find<OfferRepo>();

  final RxBool _isLoading = true.obs;
  final RxBool _hasError = false.obs;
  final RxList<OfferModel> _offers = <OfferModel>[].obs;
  final Rx<OfferFilter> _activeFilter = OfferFilter.all.obs;
  final RxString _searchQuery = ''.obs;

  bool get isLoading => _isLoading.value;
  bool get hasError => _hasError.value;
  List<OfferModel> get offers => _offers;
  OfferFilter get activeFilter => _activeFilter.value;
  String get searchQuery => _searchQuery.value;

  List<OfferModel> get visibleOffers {
    final filter = _activeFilter.value;
    final query = _searchQuery.value.trim().toLowerCase();

    return _offers.where((offer) {
      final matchesFilter =
          filter == OfferFilter.all || offer.category == filter.name;
      final matchesSearch = query.isEmpty ||
          offer.title.toLowerCase().contains(query) ||
          offer.storeName.toLowerCase().contains(query);
      return matchesFilter && matchesSearch;
    }).toList();
  }

  @override
  void onInit() {
    super.onInit();
    fetchOffers();
  }

  Future<void> fetchOffers() async {
    _isLoading.value = true;
    _hasError.value = false;
    try {
      final data = await _offerRepo.fetchOffers();
      _offers.assignAll(data);
    } on TheException catch (e) {
      _hasError.value = true;
      Get.snackbar('error_generic'.tr, e.displayError());
    } finally {
      _isLoading.value = false;
    }
  }

  void setFilter(OfferFilter filter) {
    _activeFilter.value = filter;
  }

  void setSearchQuery(String value) {
    _searchQuery.value = value;
  }

  Future<void> toggleFavorite(String offerId) async {
    await _offerRepo.toggleFavorite(offerId);
    final index = _offers.indexWhere((offer) => offer.id == offerId);
    if (index < 0) {
      return;
    }

    final updated = _offers[index].copyWith(
      isFavorite: !_offers[index].isFavorite,
    );
    _offers[index] = updated;
    Get.snackbar(
      updated.isFavorite ? 'favorite_saved'.tr : 'favorite_removed'.tr,
      updated.title,
    );
  }

  Future<void> onRefresh() => fetchOffers();
}
