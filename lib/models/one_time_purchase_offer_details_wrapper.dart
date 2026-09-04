import 'package:equatable/equatable.dart';

import 'discount_display_info_wrapper.dart';
import 'presented_offering_context_wrapper.dart';
import 'price_wrapper.dart';

/// Details for an offer on a one-time (non-subscription) product. Google Play only.
class OneTimePurchaseOfferDetails extends Equatable {
  /// Offer ID set in Play Console if present, null otherwise.
  final String? offerId;

  /// Product ID of the one-time product.
  final String productId;

  /// Price details of the offer.
  final Price price;

  /// List of tags associated with this offer.
  final List<String> offerTags;

  /// Offering context this offer details belongs to.
  final PresentedOfferingContext? presentedOfferingContext;

  /// Discount display info for the one-time purchase offer, null if base plan/no discount.
  final DiscountDisplayInfo? discountDisplayInfo;

  const OneTimePurchaseOfferDetails(
    this.offerId,
    this.productId,
    this.price,
    this.offerTags,
    this.presentedOfferingContext,
    this.discountDisplayInfo,
  );

  factory OneTimePurchaseOfferDetails.fromJson(Map<String, dynamic> json) {
    final offerIdStr = json['offerId'] as String?;
    final priceMap =
        json['price'] != null ? Map<String, dynamic>.from(json['price']) : <String, dynamic>{};
    final discountDisplayInfoMap = json['discountDisplayInfo'] != null
        ? Map<String, dynamic>.from(json['discountDisplayInfo'])
        : null;
    return OneTimePurchaseOfferDetails(
      offerIdStr,
      json['productId'] as String? ?? '',
      Price.fromJson(priceMap),
      json['offerTags'] != null
          ? (json['offerTags'] as List).map((e) => e as String).toList()
          : const [],
      json['presentedOfferingContext'] != null
          ? PresentedOfferingContext.fromJson(
              Map<String, dynamic>.from(json['presentedOfferingContext']))
          : null,
      discountDisplayInfoMap != null ? DiscountDisplayInfo.fromJson(discountDisplayInfoMap) : null,
    );
  }

  Map<String, dynamic> toJson() => {
        'offerId': offerId,
        'productId': productId,
        'price': {
          'formatted': price.formatted,
          'amountMicros': price.amountMicros,
          'currencyCode': price.currencyCode,
        },
        'offerTags': offerTags,
        'presentedOfferingContext': presentedOfferingContext?.toJson(),
        'discountDisplayInfo': discountDisplayInfo?.toJson(),
      };

  @override
  List<Object?> get props => [
        offerId,
        productId,
        price,
        offerTags,
        presentedOfferingContext,
        discountDisplayInfo,
      ];
}
