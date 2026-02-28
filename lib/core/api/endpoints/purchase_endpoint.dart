class PurchaseEndpoint {
  const PurchaseEndpoint();

  static const String _base = '/purchase';
  static const String history = '/history';

  // POST /purchases
  String createPurchase() => _base;

  // GET /purchase/history
  String getPurchaseHistory() => '$_base/$history';

  // GET /purchases
  String getPurchaseById() => _base;

}

