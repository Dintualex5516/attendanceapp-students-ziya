class Student {
  final String id;           
  final String name;
  final String rollNumber;
  final String className;
  final Map<String, bool> attendance; 

  Student({
    required this.id,
    required this.name,
    required this.rollNumber,
    required this.className,
    Map<String, bool>? attendance,
  }) : attendance = attendance ?? {};

 
  Student copyWith({
    String? id,
    String? name,
    String? rollNumber,
    String? className,
    Map<String, bool>? attendance,
  }) {
    return Student(
      id: id ?? this.id,
      name: name ?? this.name,
      rollNumber: rollNumber ?? this.rollNumber,
      className: className ?? this.className,
      attendance: attendance ?? Map<String, bool>.from(this.attendance),
    );
  }

 
  factory Student.fromJson(Map<String, dynamic> json) {
    final raw = (json['attendance'] as Map?)?.map((k, v) => MapEntry(k.toString(), v as bool));
    return Student(
      id: json['id'] as String,
      name: json['name'] as String,
      rollNumber: json['rollNumber'] as String,
      className: json['className'] as String,
      attendance: raw,
    );
  }


  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'rollNumber': rollNumber,
    'className': className,
    'attendance': attendance,
  };
}
