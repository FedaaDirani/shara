class GetGoals {
  final int id;
  final String name;
  final int sortIndex;

  GetGoals({required this.id, required this.name, required this.sortIndex});

  factory GetGoals.fromJson(Map<String, dynamic> json) {
    return GetGoals(
      id: json['id'],
      name: json['name'],
      sortIndex: json['sortIndex'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'sortIndex': sortIndex};
  }
}
