class ApiConstants {
  const ApiConstants._();

  static const String login = '/api/Auth/Login';
  static const String tenantVerify = '/api/tenant/verify';
  static const String trialSignup = '/api/v2/public/trial-signups';
  static const String accountRequest = '/api/AccountRequest';
  static const String employees = '/api/Employee';
  static const String deleteEmployee = '/api/Auth/DeleteUser';
  static const String deleteMyAccount = '/api/v2/auth/me';
  static const String departments = '/api/Department';
  static const String branches = '/api/Branch';
  static const String customers = '/api/Customer';
  static const String shifts = '/api/Shift';
  static const String policies = '/api/Policy';
  static const String leaveRequests = '/api/LeaveRequest';
  static const String leaveTypes = '/api/LeaveType';
  static const String attendance = '/api/Attendance';
  static const String tasks = '/api/Task';
  static const String plans = '/api/Plan';
  static const String notifications = '/api/Notification';
  static const String accountRequests = '/api/AccountRequest';
  static const String accountRequestsV2 = '/api/v2/account-requests';
  static const String employeeRecord = '/api/v2/employees/{id}/record';
  static const String myLeaveBalance = '/api/v2/leave-balance';
  static const String employeeCheckIn = '/api/Attendance/in';
  static const String employeeCheckInWithoutPlan =
      '/api/Attendance/inWithoutPlan';
  static const String employeeCheckOut = '/api/Attendance/out';
  static const String employeeCheckOutWithoutPlan =
      '/api/Attendance/outWithoutPlan';
  static const String getEmployeeAttendanceHistory =
      '/api/Attendance/getEmployeeAttendanceHistory';
  static const String employeeChangePassword =
      '/api/Auth/employeeChangePassword';
  static const String trackEmployeeLocation =
      '/api/Attendance/trackEmployeeLocation';
  static const String removeTaskFromEmployee =
      '/api/Task/removeTaskFromEmployee';
  static const String removeAssignCustomerPlan =
      '/api/Plan/removeAssignCustomerPlan';
  static const String planFeedback = '/api/Plan/planFeedback';
  static const String feedBackStatus = '/api/Plan/feedBackStatus';
  static const String customerPlans = '/api/CustomerPlan';
  static const String customerPlansV2 = '/api/v2/customer-plans';

  static const String pointsSummary = '/api/points/summary';
  static const String pointsHistory = '/api/points/history';
  static const String pointsExchange = '/api/points/exchange';
  static const String pointsBadges = '/api/points/badges';
  static const String pointsLeaderboard = '/api/points/leaderboard';
  static const String pointsPreview = '/api/points/preview';
  static const String adminPointsEmployees = '/api/admin/points/employees';
  static const String adminPointsSettings = '/api/v2/admin/points/settings';
  static const String adminPointsRecalculateRange =
      '/api/v2/admin/points/recalculate-range';
  static const String manualPermit = '/api/v2/permits/manual';

  static const String offlineAttendanceSync = '/api/v2/attendance/offline-sync';
  static const String pendingAttendanceVerification =
      '/api/v2/attendance/pending-verification';
  static String verifyAttendance(String id) =>
      '/api/v2/attendance/$id/verification';

  static const String aiChat = '/api/v2/ai/chat';
  static const String aiActionConfirm = '/api/v2/ai/action/confirm';
  static const String aiHistory = '/api/v2/ai/history';
  static const String aiSettings = '/api/v2/company/ai-settings';

  static const String supportTickets = '/api/v2/support-tickets';
}
