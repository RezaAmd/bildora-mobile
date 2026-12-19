enum ProjectType {
  construction(5, 'Construction', 'ساخت و ساز'),
  renovation(10, 'Renovation', 'بازسازی');

  final int id;
  final String value;
  final String title;

  const ProjectType(this.id, this.value, this.title);

  static ProjectType? fromId(int id) {
    return ProjectType.values.firstWhere(
      (type) => type.id == id,
      orElse: () => ProjectType.construction,
    );
  }

  static ProjectType? fromValue(String value) {
    try {
      return ProjectType.values.firstWhere(
        (type) => type.value == value,
      );
    } catch (_) {
      return null;
    }
  }
}
