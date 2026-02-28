import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';

part 'language_entity.g.dart';

@JsonSerializable()
class LanguageEntity {
  LanguageEntity({
    this.hello = '',
    this.appBarPackageSelection = '',
    this.appBarPurchase = '',
    this.appBarPurchaseHistory = '',
    this.countdownLabel = '',
    this.summarySectionTitle = '',
    this.packagePriceRow = '',
    this.serviceFeeLabel = '',
    this.paymentFeeLabel = '',
    this.totalLabel = '',
    this.paymentMethodSectionTitle = '',
    this.paymentMethodCreditCard = '',
    this.paymentMethodPromptPay = '',
    this.paymentMethodTrueMoney = '',
    this.paymentMethodRabbitLinePay = '',
    this.bottomBarNoSelection = '',
    this.bottomBarCheckout = '',
    this.confirmPayment = '',
    this.tabActive = '',
    this.tabExpired = '',
    this.orderStatusActive = '',
    this.orderStatusExpired = '',
    this.emptyActiveOrders = '',
    this.emptyExpiredOrders = '',
    this.emptyStateDescription = '',
    this.loadingPayment = '',
    this.loadingProcess = '',
    this.bottomBarItemCount = '',
    this.orderPackageCount = '',
    this.orderExpiredAt = '',
    this.orderPurchasedAt = '',
  });

  @JsonKey(name: 'hello', defaultValue: '')
  String hello;
  @JsonKey(name: 'appBarPackageSelection', defaultValue: '')
  String appBarPackageSelection;
  @JsonKey(name: 'appBarPurchase', defaultValue: '')
  String appBarPurchase;
  @JsonKey(name: 'appBarPurchaseHistory', defaultValue: '')
  String appBarPurchaseHistory;
  @JsonKey(name: 'countdownLabel', defaultValue: '')
  String countdownLabel;
  @JsonKey(name: 'summarySectionTitle', defaultValue: '')
  String summarySectionTitle;
  @JsonKey(name: 'packagePriceRow', defaultValue: '')
  String packagePriceRow;
  @JsonKey(name: 'serviceFeeLabel', defaultValue: '')
  String serviceFeeLabel;
  @JsonKey(name: 'paymentFeeLabel', defaultValue: '')
  String paymentFeeLabel;
  @JsonKey(name: 'totalLabel', defaultValue: '')
  String totalLabel;
  @JsonKey(name: 'paymentMethodSectionTitle', defaultValue: '')
  String paymentMethodSectionTitle;
  @JsonKey(name: 'paymentMethodCreditCard', defaultValue: '')
  String paymentMethodCreditCard;
  @JsonKey(name: 'paymentMethodPromptPay', defaultValue: '')
  String paymentMethodPromptPay;
  @JsonKey(name: 'paymentMethodTrueMoney', defaultValue: '')
  String paymentMethodTrueMoney;
  @JsonKey(name: 'paymentMethodRabbitLinePay', defaultValue: '')
  String paymentMethodRabbitLinePay;
  @JsonKey(name: 'bottomBarNoSelection', defaultValue: '')
  String bottomBarNoSelection;
  @JsonKey(name: 'bottomBarCheckout', defaultValue: '')
  String bottomBarCheckout;
  @JsonKey(name: 'confirmPayment', defaultValue: '')
  String confirmPayment;
  @JsonKey(name: 'tabActive', defaultValue: '')
  String tabActive;
  @JsonKey(name: 'tabExpired', defaultValue: '')
  String tabExpired;
  @JsonKey(name: 'orderStatusActive', defaultValue: '')
  String orderStatusActive;
  @JsonKey(name: 'orderStatusExpired', defaultValue: '')
  String orderStatusExpired;
  @JsonKey(name: 'emptyActiveOrders', defaultValue: '')
  String emptyActiveOrders;
  @JsonKey(name: 'emptyExpiredOrders', defaultValue: '')
  String emptyExpiredOrders;
  @JsonKey(name: 'emptyStateDescription', defaultValue: '')
  String emptyStateDescription;
  @JsonKey(name: 'loadingPayment', defaultValue: '')
  String loadingPayment;
  @JsonKey(name: 'loadingProcess', defaultValue: '')
  String loadingProcess;
  @JsonKey(name: 'bottomBarItemCount', defaultValue: '')
  String bottomBarItemCount;
  @JsonKey(name: 'orderPackageCount', defaultValue: '')
  String orderPackageCount;
  @JsonKey(name: 'orderExpiredAt', defaultValue: '')
  String orderExpiredAt;
  @JsonKey(name: 'orderPurchasedAt', defaultValue: '')
  String orderPurchasedAt;

  factory LanguageEntity.fromJson(Map<String, dynamic> json) =>
      _$LanguageEntityFromJson(json);

  Map<String, dynamic> toJson() => _$LanguageEntityToJson(this);

  @override
  String toString() => jsonEncode(toJson());
}
