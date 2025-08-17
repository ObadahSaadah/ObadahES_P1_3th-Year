class InKindDonationItemModel {
  final String from;
  final String to;
  final List<Item> items;
  final DateTime time;

  InKindDonationItemModel({
    required this.from,
    required this.to,
    required this.items,
    required this.time,
  });

  factory InKindDonationItemModel.fromJson(Map<String, dynamic> json) {
    return InKindDonationItemModel(
      from: json['From'],
      to: json['To'],
      items: (json['Items'] as List)
          .map((itemJson) => Item.fromJson(itemJson))
          .toList(),
      time: DateTime.parse(json['Time']),
    );
  }
}

class Item {
  final String item;
  final int quantity;
  final String status;

  Item({
    required this.item,
    required this.quantity,
    required this.status,
  });

  factory Item.fromJson(Map<String, dynamic> json) {
    return Item(
      item: json['Item'], // يجب أن تكون 'Item' من الـ response وليس 'Items'
      quantity: json['Quantity'],
      status: json['status'],
    );
  }
}
