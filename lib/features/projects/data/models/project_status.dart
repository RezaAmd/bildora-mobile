enum ProjectStatus {
  active(1, 'Active', 'فعال'),
  onHold(2, 'OnHold', 'متوقف شد'),
  completed(3, 'Completed', 'تکمیل شد'),
  cancelled(4, 'Cancelled', 'لغو شد');

  final int id;
  final String value;
  final String title;

  const ProjectStatus(this.id, this.value, this.title);

  static ProjectStatus? fromId(int id) {
    try {
      return ProjectStatus.values.firstWhere(
        (status) => status.id == id,
      );
    } catch (_) {
      return null;
    }
  }

  static ProjectStatus? fromValue(String value) {
    try {
      return ProjectStatus.values.firstWhere(
        (status) => status.value == value,
      );
    } catch (_) {
      return null;
    }
  }
}
