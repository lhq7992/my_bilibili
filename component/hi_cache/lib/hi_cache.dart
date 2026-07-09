import 'package:shared_preferences/shared_preferences.dart';

class HiCache {
  SharedPreferences? prefs;

  HiCache._() {
    init();
  }
  //增加构造函数单例模式
  static HiCache? _instance;

  static HiCache getInstance() {
    _instance ??= HiCache._();
    return _instance!;
  }

  void init() async {
    prefs ??= await SharedPreferences.getInstance();
  }

  HiCache._pre(SharedPreferences prefs) {
    this.prefs = prefs;
  }

  ///预初始化，防止在使用get时，prefs还未完成初始化
  static Future<HiCache> preInit() async {
    if (_instance == null) {
      var prefs = await SharedPreferences.getInstance();
      _instance = HiCache._pre(prefs);
    }
    return _instance!;
  }

  void setString(String key, String value) {
    prefs?.setString(key, value);
  }

  void setDouble(String key, double value) {
    prefs?.setDouble(key, value);
  }

  void setInt(String key, int value) {
    prefs?.setInt(key, value);
  }

  void setBool(String key, bool value) {
    prefs?.setBool(key, value);
  }

  void setStringList(String key, List<String> value) {
    prefs?.setStringList(key, value);
  }

  void remove(String key) {
    prefs?.remove(key);
  }

  T? get<T>(String key) {
    var result = prefs?.get(key);
    if (result != null) {
      return result as T;
    }
    return null;
  }
}
