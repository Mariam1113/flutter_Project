class Item {
  String name;
  String imgpath;
  double price;
  String description;

  Item({
    required this.name,
    required this.imgpath,
    required this.price,
    required this.description,
  });
}

List<Item> items = [
  Item(
    name: "Alocasia Wentii",
    imgpath: "assets/img/1.webp",
    price: 12.99,
    description: "Medium pot, green leaves with small touches of yellow.",
  ),
  Item(
    name: "Azalea Bonsai",
    imgpath: "assets/img/2.webp",
    price: 19.99,
    description: "A small bonsai tree with multiple branches, covered in numerous delicate pink flowers. Its compact and elegant design makes it perfect for decorating offices or living spaces. Brings a touch of natural beauty and a calming atmosphere to any indoor area. Low maintenance and easy to care for, ideal for both beginners and bonsai enthusiasts.",
  ),
  Item(
    name: "Crassula Ovate",
    imgpath: "assets/img/3.webp",
    price: 12.00,
    description: "Small tree with shiny, small leaves.",
  ),
  Item(
    name: "Peace Lily",
    imgpath: "assets/img/4.webp",
    price: 15.99,
    description: "Green leaves slightly tilted, white oval flowers.",
  ),
  Item(
    name: "Satsuki Azalea",
    imgpath: "assets/img/5.webp",
    price: 30.00,
    description: "Dense pink and white flowers, compact shape.",
  ),
  Item(
    name: "Cherry Blossom",
    imgpath: "assets/img/6.webp",
    price: 12.50,
    description: "Artificial cherry blossom branches, medium tree with delicate light pink petals, realistic branch texture, perfect for home decoration, adding a touch of elegance and spring vibes to any room. Easy to maintain, no watering needed, stays fresh and vibrant all year round.",
  ),
  Item(
    name: "Gardenia Jasminoides",
    imgpath: "assets/img/7.webp",
    price: 14.99,
    description: "White flowers, dark shiny green leaves, elegant shape.",
  ),
  Item(
    name: "Ficus Lyrate",
    imgpath: "assets/img/8.webp",
    price: 12.99,
    description: "Medium tree, large shiny green leaves shaped like a violin.",
  ),
  Item(
    name: "Heliconia",
    imgpath: "assets/img/9.webp",
    price: 20.00,
    description: "Realistic appearance, dark green leaves, bright orange flowers.",
  ),
  Item(
    name: "Phalaenopsis",
    imgpath: "assets/img/10.webp",
    price: 12.99,
    description: "Small tree, beautiful leaves resembling butterfly wings.",
  ),
  Item(
    name: "Zamioculcas Zamiifolia",
    imgpath: "assets/img/11.webp",
    price: 17.99,
    description: "Short, angled dark shiny green leaves, very distinctive.",
  ),
  Item(
    name: "Ficus Elastic Ruby",
    imgpath: "assets/img/12.webp",
    price: 12.99,
    description: "Thick, large leaves, shiny, colorful mix, very attractive shape.",
  ),
];
