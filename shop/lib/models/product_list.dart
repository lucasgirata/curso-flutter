import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shop/exceptions/http_exception.dart';
import 'package:shop/models/product.dart';
import 'package:http/http.dart' as http;
import 'dart:math';

import 'package:shop/utils/constants.dart';

class ProductList with ChangeNotifier{
  final List<Product> _items = [];
  
  // bool _showFavoriteOnly = false;

  List<Product> get items => [..._items];
  List<Product> get favoriteItems =>
  _items.where((product) => product.isFavorite).toList();
  // void showFavoriteOnly() {
  //   _showFavoriteOnly = true;
  //   notifyListeners();
  // }

  // void showAll() {
  //   _showFavoriteOnly = false;
  //   notifyListeners();
  // }

  Future<void> addProduct(Product product) async {
    final response = await http.post(
      Uri.parse('${Constants.PRODUCT_BASE_URL}.json'),
      body: jsonEncode({
        'name': product.name,
        'description': product.description,
        'price': product.price,
        'imageUrl': product.imageUrl,
        'isFavorite': product.isFavorite,
      })
    );

    final responseData = jsonDecode(response.body);
    final id = responseData['name'] as String;

    _items.add(
      Product(
        id: id, 
        name: product.name, 
        description: product.description, 
        price: product.price, 
        imageUrl: product.imageUrl,
        isFavorite: product.isFavorite,
      )
    );
    notifyListeners();
  }

  Future <void> updateProduct(Product product) async {
    int index = _items.indexWhere((p) => p.id == product.id);
    if(index < 0) return;

    final response = await http.patch(
      Uri.parse('${Constants.PRODUCT_BASE_URL}/${product.id}.json'),
      body: jsonEncode({
        'name': product.name,
        'description': product.description,
        'price': product.price,
        'imageUrl': product.imageUrl,
      })
    );

    if(response.statusCode >= 400) {
      throw HttpException(
        message: 'Não foi possível atualizar o produto', 
        statusCode: response.statusCode,
      );
    }

    product.isFavorite = _items[index].isFavorite;
    _items[index] = product;
    notifyListeners();
  }

  dynamic removeProduct(Product product) async {
    int index = _items.indexWhere((p) => p.id == product.id);

    if(index >= 0) {
      final product = _items[index];
      _items.remove(product);
      notifyListeners();
      
      final response = await http.delete(
        Uri.parse('${Constants.PRODUCT_BASE_URL}/${product.id}.json'),
      );

      if(response.statusCode >= 400) {
        _items.insert(index, product);
        notifyListeners();
        throw HttpException(
          message: 'Não foi possivel excluir o produto', 
          statusCode: response.statusCode,
        );
      }
    }
  }

  Future <void> saveProduct(Map<String, Object> data) {

    bool hasId = data['id'] != null;    

    final product = Product(
    id: hasId 
      ? data['id'] as String 
      : Random().nextDouble().toString(), 
    name: data['name'] as String, 
    description: data['description'] as String, 
    price: data['price'] as double, 
    imageUrl: data['imageUrl'] as String,
  );

  if(hasId) {
    return updateProduct(product);
  } else {
    return addProduct(product);
    }
  }

  int get itemsCount {
    return _items.length;
  }

  Future<void> loadProducts() async {
    _items.clear();
    final response = await http.get(Uri.parse('${Constants.PRODUCT_BASE_URL}.json'));
    if(response.body == 'null') return;
    Map<String, dynamic> data = jsonDecode(response.body);
    data.forEach((productId, productData) {
      _items.add(
        Product(
          id: productId, 
          name: productData['name'], 
          description: productData['description'], 
          price: (productData['price'] as num).toDouble(), 
          imageUrl: productData['imageUrl'],
          isFavorite: productData['isFavorite'] ?? false,
        ),
      );
    });
    notifyListeners();
  }
}

  // bool _showFavoriteOnly = false;

  // List<Product> get items {
  //   if(_showFavoriteOnly) {
  //     return _items.where((product) => product.isFavorite).toList();
  //   }
  //   return [..._items];
  // }

  // void showFavoriteOnly() {
  //   _showFavoriteOnly = true;
  //   notifyListeners();
  // }

  // void showAll() {
  //   _showFavoriteOnly = false;
  //   notifyListeners();
  // }