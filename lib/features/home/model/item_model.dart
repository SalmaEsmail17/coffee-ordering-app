class ItemModel {
  final String title;
  final String subtitle;
  final String description;
  final String image;
  final List<String> size;
  final double price;

  ItemModel({required this.title, required this.subtitle, required this.description, required this.image, required this.size, required this.price});
    static List<ItemModel> items = [
      ItemModel(title: "Caffe Mocha", subtitle: "Deep Foam", description: "A cappuccino is an approximately 150 ml (5 oz) beverage, with 25 ml of espresso coffee and 85ml of fresh milk ...", image:"assets/Image.png", size: ["S","M","L"], price: 4.53),
      ItemModel(title: "Flat White", subtitle: "Espresso", description: "A cappuccino is an approximately 150 ml (5 oz) beverage, with 25 ml of espresso coffee and 85ml of fresh milk... ", image:"assets/Image (1).png", size: ["S","M","L"], price: 3.53),
      ItemModel(title: "Caffe Mocha", subtitle: "Deep Foam", description: "A cappuccino is an approximately 150 ml (5 oz) beverage, with 25 ml of espresso coffee and 85ml of fresh milk ....", image:"assets/Image (1).png", size: ["S","M","L"], price: 2.53),
      ItemModel(title: "Flat White", subtitle: "Espresso", description: "A cappuccino is an approximately 150 ml (5 oz) beverage, with 25 ml of espresso coffee and 85ml of fresh milk ....", image:"assets/Image.png", size: ["s","M","L"], price: 4.53),
    ];
}