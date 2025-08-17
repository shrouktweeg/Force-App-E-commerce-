class PlantModel{
  final String imageUrl;
  final double price;
  final String location;
  final String name;
  final int? id;
  PlantModel( { required this.id,required this.name,required this.imageUrl,required this.price, this.location='Our Shop'});
  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'price': price,
    'imageUrl':imageUrl,
    'location':location,
  };

  factory PlantModel.fromJson(Map<String, dynamic> json) => PlantModel(
    id: json['id'],
    name: json['name'],
    price: (json['price'] as num).toDouble(),
    imageUrl: json['imageUrl'],
    location: json['location'],
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is PlantModel &&
              runtimeType == other.runtimeType &&
              id == other.id &&
              name == other.name &&
              price == other.price;

  @override
  int get hashCode => id.hashCode ^ name.hashCode ^ price.hashCode;
}