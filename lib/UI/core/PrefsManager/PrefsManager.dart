import 'package:islamiiapp/Models/suraModel.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../resources/routesManger/Constant_Manager.dart';
class   prefsManager{
  static void saveSuraindex(int suraindex)async{
   SharedPreferences prefs=await SharedPreferences.getInstance();
   List<String>recentList=prefs.getStringList(CacheConstant.mostRecentSurasKey) ?? [];
   recentList.add("$suraindex");
  }
}