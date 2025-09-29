class TaskModel {
  String id;
  String title;
  String subTitle;
  bool isDone;
  int date;

  TaskModel(
      {this.id = "",
      required this.title,
      required this.subTitle,
      this.isDone = false,
      required this.date});
  TaskModel.fromJson(Map<String, dynamic> json)
      : this(
            title: json['title'],
            subTitle: json['subTitle'],
            isDone: json['isDone'],
            date: json['date'],
            id: json['id']);

  Map<String, dynamic> toJson() {
    return {
      "title": title,
      "subTitle": subTitle,
      "isDone": isDone,
      "date": date,
      "id": id,
    };
  }
}
