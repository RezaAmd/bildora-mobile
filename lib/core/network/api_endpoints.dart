class ApiEndpoints {
  ApiEndpoints._();

  // Base URL - TODO: Use environment configuration
  static const String baseUrl = 'https://localhost:7121';
  static const String apiVersion = 'v1';

  // Authentication
  static const String signIn = '/$apiVersion/auth/signin';
  
  // Projects
  static const String projects = '/$apiVersion/projects';
  static String projectById(String id) => '/$apiVersion/projects/$id';
  static String projectStatus(String id) => '/$apiVersion/projects/$id/status';
  static const String projectTypes = '/$apiVersion/projects/types';
  static const String projectStatuses = '/$apiVersion/projects/statuses';
  
  // Owners
  static const String owners = '/$apiVersion/projects/owners';
  static const String ownersBulk = '/$apiVersion/projects/owners/bulk';
  
  // Contracts
  static const String contracts = '/$apiVersion/projects/contracts';
  static const String contractTypes = '/$apiVersion/projects/contracts/types';
  static const String contractPaymentPeriods = '/$apiVersion/projects/contracts/payment-periods';
}
