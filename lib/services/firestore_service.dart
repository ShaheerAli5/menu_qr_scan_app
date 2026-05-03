import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/food_model.dart';
import '../models/restaurant_model.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Stream<List<Restaurant>> getRestaurants() {
    return _db.collection('restaurants').snapshots().map((snapshot) =>
        snapshot.docs.map((doc) => Restaurant.fromFirestore(doc.data(), doc.id)).toList());
  }

  Stream<List<FoodItem>> getMenuItems(String restaurantId) {
    return _db.collection('menu_items')
        .where('restaurant_id', isEqualTo: restaurantId)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => FoodItem.fromFirestore(doc.data(), doc.id)).toList());
  }

  Future<FoodItem?> getFoodItem(String productId) async {
    var doc = await _db.collection('menu_items').doc(productId).get();
    if (doc.exists) {
      return FoodItem.fromFirestore(doc.data()!, doc.id);
    }
    return null;
  }
}
