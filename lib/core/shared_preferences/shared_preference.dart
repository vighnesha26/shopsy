import 'package:shared_preferences/shared_preferences.dart';

class UserPreferences {
  static SharedPreferences? _pref;

  static Future<void> _init() async {
    _pref ??= await SharedPreferences.getInstance();
  }

  static Future<void> setAddToCart(List<String> setAddToCart)async{
    await _init();
    await _pref!.setStringList(_isCartAdded, setAddToCart);

  }
  static Future<List<String>> getAddToCart() async {
    await _init();
    return _pref!.getStringList(_isCartAdded)??[];
  }

  static Future<void> setAddToWishList(List<String> setAddToWishList)async{
    await _init();
    await _pref!.setStringList(_isWishListAdded, setAddToWishList);

  }
  static Future<List<String>> getAddToWishList() async {
    await _init();
    return _pref!.getStringList(_isWishListAdded)??[] ;
  }



  static Future<void> clearStorage() async {
    await _init();
    await _pref?.clear();
  }

  static const String _isCartAdded = 'isCartAdded';
  static const String _isWishListAdded = 'isWishListAdded';

}