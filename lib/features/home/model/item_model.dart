class ItemModel {
  final String id;
  final String title;
  final String subtitle;
  final String description;
  final String image;
  final List<String> size;
  final double price;


  ItemModel({required this.title, required this.subtitle, required this.description, required this.image, required this.size, required this.price, required this.id});
    static List<ItemModel> items = [
      ItemModel(title: "Caffe Mocha", subtitle: "Deep Foam", description: "A cappuccino is an approximately 150 ml (5 oz) beverage, with 25 ml of espresso coffee and 85ml of fresh milk ...", image:"assets/Image.png", size: ["S","M","L"], price: 4.53, id: '1'),
      ItemModel(title: "Flat White", subtitle: "Espresso", description: "A cappuccino is an approximately 150 ml (5 oz) beverage, with 25 ml of espresso coffee and 85ml of fresh milk... ", image:"assets/Image_1.png", size: ["S","M","L"], price: 3.53, id: '2'),
      ItemModel(title: "Caffe Mocha", subtitle: "Deep Foam", description: "A cappuccino is an approximately 150 ml (5 oz) beverage, with 25 ml of espresso coffee and 85ml of fresh milk ....", image:"assets/Image_1.png", size: ["S","M","L"], price: 2.53, id: '3'),
      ItemModel(title: "Flat White", subtitle: "Espresso", description: "A cappuccino is an approximately 150 ml (5 oz) beverage, with 25 ml of espresso coffee and 85ml of fresh milk ....", image:"assets/Image.png", size: ["S","M","L"], price: 4.53, id: '4'),
    ];
}