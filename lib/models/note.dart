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
      'createdAt': createdAt.toIso8601String()
    };
  }


  factory Note.fromJson(Map<String  , dynamic> json){
    return Note(
      id: json['id'] as String

    , title:  json['title'] as String
    , content:  json['content'] as String
    , createdAt:   DateTime.parse(json['createdAt'])
    );

  }




}
