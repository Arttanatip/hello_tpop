class PackageEndpoint {
  const PackageEndpoint();

  static const String _base = '/packages';

  // GET /packages/{id}
  String getProductById(int id) => '$_base/$id';

  // GET /packages
  String getPackages({required int id}) => '$_base?id=$id';
}
