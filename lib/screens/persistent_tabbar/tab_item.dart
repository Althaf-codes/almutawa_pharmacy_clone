// enum TabItem {

//   red(Colors.red),
//   green(Colors.green),
//   blue(Colors.blue),

//   orange(Colors.orange),
//   purple(Colors.purple);

//   const TabItem(this.color);
//   final MaterialColor color;
// }

enum TabItem {
  home("home"),
  allCategory("allCategory"),
  search("search"),
  cart("cart"),
  account("account");

  const TabItem(this.routeName);

  final String routeName;
}
