
import 'package:masr_news/utils/assets_manger.dart';

class CategoryModel{
  String id;
  String imagePath;
  String title;
  CategoryModel({required this.id,required this.title,required this.imagePath});
  /*business entertainment general health science sports technology*/
  static List<CategoryModel>getCategoriesList( ){
    return [
      CategoryModel(id: 'sports', title: 'Sports', imagePath: AssetsManger.sportsWhite),
      CategoryModel(id: 'business', title: 'Business', imagePath: AssetsManger.businessWhite),

      CategoryModel(id: 'entertainment', title: 'Entertainment', imagePath: AssetsManger.entertainmentWhite),
      CategoryModel(id: 'health', title: 'Health', imagePath: AssetsManger.healthWhite),
      CategoryModel(id: 'general', title: 'General', imagePath: AssetsManger.generalWhite),

      CategoryModel(id: 'technology', title: 'Technology', imagePath: AssetsManger.technologyWhite),
      CategoryModel(id: 'science', title: 'Science', imagePath: AssetsManger.scienceWhite),
    ];
  }
}