abstract class InsightsRepository {
  Future<Map<String, dynamic>?> fetchProfile(String uid);
  Future<bool>         hasRecordOfCategory(String uid, String category);
  Future<DateTime?>    fetchLastVisitDate(String uid);
  Future<List<String>> fetchActivePrescriptions(String uid);
  Future<int>          fetchDependentsCount(String uid);
  Future<List<String>> fetchDependentsWithNoRecords(String uid);
  Future<int>          fetchOverdueRemindersCount(String uid);
  Future<int>          fetchTotalRecords(String uid);
}
