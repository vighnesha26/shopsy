
class MenuBarModel{
  String leading;
  String title;
  List subItem;
MenuBarModel({required this.leading, required this.title,required this.subItem});

}
class SubItem {
  String leading;
  String title;

  SubItem({required this.title, required this.leading});
}



// class MenuBarModel {
//   String leading;
//   String title;
//   List<SubItems> SubItem;
//   MenuBarModel({required this.title, required this.leading, required this.SubItem});
// }
//
// class SubItems {
//   String leading;
//   String title;
//   SubItems({required this.title, required this.leading});
// }