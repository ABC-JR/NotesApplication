class Note {
  String id;
  String title;
  String content;
  DateTime createdAt;

  Note({required this.id, required this.title, required this.content, required this.createdAt});


  Map<String , dynamic> toJson(){
    return {
      'id':id , 
      'title':title , 
      'content': content , 
      'createdAt': createdAt
    };
  }
}
