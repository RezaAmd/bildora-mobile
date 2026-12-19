class RouteNames {
  RouteNames._();

  // Authentication
  static const String signIn = '/signin';

  // Projects
  static const String projects = '/projects';
  static const String projectDetails = '/projects/:id';
  static const String createProject = '/projects/create';
  static const String editProject = '/projects/:id/edit';

  // Owners
  static const String owners = '/projects/:id/owners';
  static const String addOwner = '/projects/:id/owners/add';

  // Contracts
  static const String contracts = '/projects/:id/contracts';
  static const String addContract = '/projects/:id/contracts/add';

  // Future features (placeholders)
  static const String tasks = '/projects/:id/tasks';
  static const String expenses = '/projects/:id/expenses';
  static const String documents = '/projects/:id/documents';
}
