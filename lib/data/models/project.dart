class Project {
  final int id;
  final String name;
  final String icon;
  final int colorId;
  final int sortOrder;
  final bool isFavourite;
  final int createAt;
  final int updatedAt;
  final int? deletedAt;

  const Project({
    required this.id,
    required this.name,
    required this.icon,
    required this.colorId,
    required this.sortOrder,
    required this.isFavourite,
    required this.createAt,
    required this.updatedAt,
    this.deletedAt,
  });

  static final List<Project> initialProjects = [
    Project(
      id: 1,
      name: "Inbox",
      icon: "📥",
      colorId: 0,
      sortOrder: 1,
      isFavourite: false,
      createAt: DateTime.now().millisecondsSinceEpoch,
      updatedAt: DateTime.now().millisecondsSinceEpoch,
    ),
  ];

  factory Project.fromMap(Map<String, Object?> map) {
    return Project(
      id: map['id'] as int,
      name: map['name'] as String,
      icon: map['icon'] as String,
      colorId: map['color_id'] as int,
      sortOrder: map['sort_order'] as int,
      isFavourite: (map['is_fav'] as int) == 1,
      createAt: map['created_at'] as int,
      updatedAt: map['updated_at'] as int,
      deletedAt: map['deleted_at'] as int?,
    );
  }

  Map<String, Object?> toMap() {
    return {
      'id': id,
      'name': name,
      'icon': icon,
      'color_id': colorId,
      'sort_order': sortOrder,
      'is_fav': isFavourite ? 1 : 0,
      'created_at': createAt,
      'updated_at': updatedAt,
      'deleted_at': deletedAt,
    };
  }

  Map<String, Object?> toMapInsert() {
    return {
      'name': name,
      'icon': icon,
      'color_id': colorId,
      'sort_order': sortOrder,
      'is_fav': isFavourite ? 1 : 0,
      'created_at': createAt,
      'updated_at': updatedAt,
      'deleted_at': deletedAt,
    };
  }

  Project copyWith({
    int? id,
    String? name,
    String? icon,
    int? colorId,
    int? sortOrder,
    bool? isFavourite,
    int? createAt,
    int? updatedAt,
    int? deletedAt,
  }) {
    return Project(
      id: id ?? this.id,
      name: name ?? this.name,
      icon: icon ?? this.icon,
      colorId: colorId ?? this.colorId,
      sortOrder: sortOrder ?? this.sortOrder,
      isFavourite: isFavourite ?? this.isFavourite,
      createAt: createAt ?? this.createAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
    );
  }
}
