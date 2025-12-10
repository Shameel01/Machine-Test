

class ItemModel{
   final int? id;
  final String title;
  final String? description;
  final String createdAt;

  ItemModel({this.id, required this.title, this.description, required this.createdAt});

  Map<String,dynamic> toMap (){
  return{
    'id':id,
    'title':title,
    'description':description,
    'created_at':createdAt,
  };}
factory ItemModel.fromMap(Map<String,dynamic> m)=>ItemModel(
id: m['id'] as int?,
    title: m['title'] as String,
    description: m['description'] as String?,
    createdAt: m['created_at'] as String,
);
  }
