class HistoricalArtifact {
  final int? id;
  final String name;
  final String origin;
  final String period;
  final String material;
  final String description;

  HistoricalArtifact({
    this.id,
    required this.name,
    required this.origin,
    required this.period,
    required this.material,
    required this.description,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'origin': origin,
      'period': period,
      'material': material,
      'description': description,
    };
  }

  factory HistoricalArtifact.fromMap(Map<String, dynamic> map) {
    return HistoricalArtifact(
      id: map['id'],
      name: map['name'],
      origin: map['origin'],
      period: map['period'],
      material: map['material'],
      description: map['description'],
    );
  }

  HistoricalArtifact copyWith({
    int? id,
    String? name,
    String? origin,
    String? period,
    String? material,
    String? description,
  }) {
    return HistoricalArtifact(
      id: id ?? this.id,
      name: name ?? this.name,
      origin: origin ?? this.origin,
      period: period ?? this.period,
      material: material ?? this.material,
      description: description ?? this.description,
    );
  }
}
