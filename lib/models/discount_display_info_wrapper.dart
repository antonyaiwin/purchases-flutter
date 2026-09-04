import 'package:equatable/equatable.dart';

import 'price_wrapper.dart';

/// Discount display information for a one-time purchase offer. Google Play only.
class DiscountDisplayInfo extends Equatable {
  /// Percentage discount offered by this one-time purchase offer, or null if unavailable.
  final int? percentageDiscount;

  /// Discount amount details for this one-time purchase offer, or null if unavailable.
  final Price? discountAmount;

  const DiscountDisplayInfo(
    this.percentageDiscount,
    this.discountAmount,
  );

  factory DiscountDisplayInfo.fromJson(Map<String, dynamic> json) {
    final discountAmountMap = json['discountAmount'] != null
        ? Map<String, dynamic>.from(json['discountAmount'])
        : null;
    return DiscountDisplayInfo(
      json['percentageDiscount'] as int?,
      discountAmountMap != null ? Price.fromJson(discountAmountMap) : null,
    );
  }

  Map<String, dynamic> toJson() => {
        'percentageDiscount': percentageDiscount,
        'discountAmount': discountAmount != null
            ? {
                'formatted': discountAmount!.formatted,
                'amountMicros': discountAmount!.amountMicros,
                'currencyCode': discountAmount!.currencyCode,
              }
            : null,
      };

  @override
  List<Object?> get props => [
        percentageDiscount,
        discountAmount,
      ];
}
