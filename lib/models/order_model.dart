class Order {
  final String id;
  final List<dynamic> items;
  final double total;
  final bool isTableOrder;
  final int? tableNumber;
  final String? address;
  final String status;
  final DateTime? completedAt;

  Order({
    required this.id,
    required this.items,
    required this.total,
    required this.isTableOrder,
    this.tableNumber,
    this.address,
    this.status = 'pending',
    this.completedAt,
  });
}