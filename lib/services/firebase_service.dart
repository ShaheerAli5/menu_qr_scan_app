import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/restaurant_model.dart';
import '../models/food_model.dart';

class FirebaseService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Stream<List<Restaurant>> getRestaurants({String? category, String? search}) {
    Query query = _db.collection('restaurants');
    
    if (category != null && category != 'All') {
      query = query.where('category', isEqualTo: category);
    }

    return query.snapshots().map((snapshot) {
      var list = snapshot.docs
          .map((doc) => Restaurant.fromFirestore(doc.data() as Map<String, dynamic>, doc.id))
          .toList();
      
      if (search != null && search.isNotEmpty) {
        list = list.where((r) => r.name.toLowerCase().contains(search.toLowerCase())).toList();
      }
      
      return list;
    });
  }

  Stream<List<FoodItem>> getMenuItems(String restaurantId) {
    return _db.collection('menu_items')
        .where('restaurant_id', isEqualTo: restaurantId)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => FoodItem.fromFirestore(doc.data() as Map<String, dynamic>, doc.id)).toList());
  }

  Future<FoodItem?> getFoodItem(String itemId) async {
    var doc = await _db.collection('menu_items').doc(itemId).get();
    if (doc.exists) {
      return FoodItem.fromFirestore(doc.data()!, doc.id);
    }
    return null;
  }
}
