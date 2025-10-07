class Field {
  final String id;
  final String name;
  final String icon;
  final String color;
  final String description;

  Field({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
    required this.description,
  });

  factory Field.fromJson(Map<String, dynamic> json) {
    return Field(
      id: json['id'],
      name: json['name'],
      icon: json['icon'],
      color: json['color'],
      description: json['description'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'icon': icon,
      'color': color,
      'description': description,
    };
  }
}

class Year {
  final String id;
  final String fieldId;
  final int number;
  final String title;
  final String description;

  Year({
    required this.id,
    required this.fieldId,
    required this.number,
    required this.title,
    required this.description,
  });

  factory Year.fromJson(Map<String, dynamic> json) {
    return Year(
      id: json['id'],
      fieldId: json['fieldId'],
      number: json['number'],
      title: json['title'],
      description: json['description'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'fieldId': fieldId,
      'number': number,
      'title': title,
      'description': description,
    };
  }
}

class Semester {
  final String id;
  final String yearId;
  final int number;
  final String title;
  final int subjectCount;

  Semester({
    required this.id,
    required this.yearId,
    required this.number,
    required this.title,
    required this.subjectCount,
  });

  factory Semester.fromJson(Map<String, dynamic> json) {
    return Semester(
      id: json['id'],
      yearId: json['yearId'],
      number: json['number'],
      title: json['title'],
      subjectCount: json['subjectCount'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'yearId': yearId,
      'number': number,
      'title': title,
      'subjectCount': subjectCount,
    };
  }
}

class Subject {
  final String id;
  final String semesterId;
  final String name;
  final String description;
  final String icon;
  final int chapterCount;

  Subject({
    required this.id,
    required this.semesterId,
    required this.name,
    required this.description,
    required this.icon,
    required this.chapterCount,
  });

  factory Subject.fromJson(Map<String, dynamic> json) {
    return Subject(
      id: json['id'],
      semesterId: json['semesterId'],
      name: json['name'],
      description: json['description'],
      icon: json['icon'],
      chapterCount: json['chapterCount'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'semesterId': semesterId,
      'name': name,
      'description': description,
      'icon': icon,
      'chapterCount': chapterCount,
    };
  }
}

class Chapter {
  final String id;
  final String subjectId;
  final String title;
  final String description;
  final String content;
  final int estimatedReadTime;
  final int order;

  Chapter({
    required this.id,
    required this.subjectId,
    required this.title,
    required this.description,
    required this.content,
    required this.estimatedReadTime,
    required this.order,
  });

  factory Chapter.fromJson(Map<String, dynamic> json) {
    return Chapter(
      id: json['id'],
      subjectId: json['subjectId'],
      title: json['title'],
      description: json['description'],
      content: json['content'],
      estimatedReadTime: json['estimatedReadTime'],
      order: json['order'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'subjectId': subjectId,
      'title': title,
      'description': description,
      'content': content,
      'estimatedReadTime': estimatedReadTime,
      'order': order,
    };
  }
}

class UserProgress {
  final String chapterId;
  final double progress; // 0-100
  final bool completed;
  final DateTime lastReadAt;
  final bool bookmarked;

  UserProgress({
    required this.chapterId,
    required this.progress,
    required this.completed,
    required this.lastReadAt,
    required this.bookmarked,
  });

  factory UserProgress.fromJson(Map<String, dynamic> json) {
    return UserProgress(
      chapterId: json['chapterId'],
      progress: json['progress'].toDouble(),
      completed: json['completed'],
      lastReadAt: DateTime.parse(json['lastReadAt']),
      bookmarked: json['bookmarked'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'chapterId': chapterId,
      'progress': progress,
      'completed': completed,
      'lastReadAt': lastReadAt.toIso8601String(),
      'bookmarked': bookmarked,
    };
  }
  
  UserProgress copyWith({
    String? chapterId,
    double? progress,
    bool? completed,
    DateTime? lastReadAt,
    bool? bookmarked,
  }) {
    return UserProgress(
      chapterId: chapterId ?? this.chapterId,
      progress: progress ?? this.progress,
      completed: completed ?? this.completed,
      lastReadAt: lastReadAt ?? this.lastReadAt,
      bookmarked: bookmarked ?? this.bookmarked,
    );
  }
}

class ReadingSession {
  final String chapterId;
  final String fieldId;
  final int yearNumber;
  final int semesterNumber;
  final String chapterTitle;
  final DateTime lastReadAt;

  ReadingSession({
    required this.chapterId,
    required this.fieldId,
    required this.yearNumber,
    required this.semesterNumber,
    required this.chapterTitle,
    required this.lastReadAt,
  });

  factory ReadingSession.fromJson(Map<String, dynamic> json) {
    return ReadingSession(
      chapterId: json['chapterId'],
      fieldId: json['fieldId'],
      yearNumber: json['yearNumber'],
      semesterNumber: json['semesterNumber'],
      chapterTitle: json['chapterTitle'],
      lastReadAt: DateTime.parse(json['lastReadAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'chapterId': chapterId,
      'fieldId': fieldId,
      'yearNumber': yearNumber,
      'semesterNumber': semesterNumber,
      'chapterTitle': chapterTitle,
      'lastReadAt': lastReadAt.toIso8601String(),
    };
  }
}