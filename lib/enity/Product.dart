class Product {
  final String id;
  final String? name;
  final double? price;
  final String? image;

  Product({
    required this.id,
    this.name,
    this.price,
    this.image,
  });

  Product copyWith({
    String? id,
    String? name,
    double? price,
    String? image,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      image: image ?? this.image,
    );
  }

  // Dữ liệu list (đã chuyển thành biến tĩnh để có thể thay đổi được - Mutable)
  static List<Product> products = [
    Product(
      id: '1',
      name: 'Product 1',
      price: 100,
      image: 'assets/images/product1.jpg',
    ),
    Product(
      id: '2',
      name: 'Product 2',
      price: 200,
      image: 'assets/images/product2.jpg',
    ),
    Product(
      id: '3',
      name: 'Product 3',
      price: 300,
      image: 'assets/images/product3.jpg',
    ),
  ];

  // ================= CRUD METHODS =================

  // 1. CREATE - Thêm sản phẩm mới
  // Giống hệt Java: list.add(item)
  static void addProduct(Product product) {
    products.add(product);
  }

  // 2. READ - Lấy danh sách hoặc lấy 1 sản phẩm
  static List<Product> getAllProducts() {
    return products;
  }

  static Product? getProductById(String id) {
    // Duyệt vòng lặp for giống hệt Java
    for (int i = 0; i < products.length; i++) {
      if (products[i].id == id) {
        return products[i]; // Trả về nếu tìm thấy
      }
    }
    return null; // Trả về null nếu đi hết vòng lặp mà không thấy
  }

  // 3. UPDATE - Cập nhật sản phẩm
  static void updateProduct(String id, Product updatedProduct) {
    for (int i = 0; i < products.length; i++) {
      if (products[i].id == id) {
        products[i] = updatedProduct; // Cập nhật (gán lại) phần tử tại vị trí i
        break; // Tìm thấy và sửa rồi thì dừng vòng lặp
      }
    }
  }

  // 4. DELETE - Xóa sản phẩm
  static void deleteProduct(String id) {
    for (int i = 0; i < products.length; i++) {
      if (products[i].id == id) {
        products.removeAt(i); // Xóa phần tử ở vị trí i (giống ArrayList.remove(index) trong Java)
        break; // Xóa xong thì dừng
      }
    }
  }

  @override
  String toString() {
    return 'Product{id: $id, name: $name, price: $price, image: $image}';
  }
}