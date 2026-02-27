import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/internship_model.dart';
import '../../data/repositories/internship_repository.dart';
import '../../core/network/dio_client.dart';

// Provides the global Dio client
final dioClientProvider = Provider<DioClient>((ref) {
  return DioClient();
});

// Provides the repository instance
final internshipRepositoryProvider = Provider<InternshipRepository>((ref) {
  final dioClient = ref.watch(dioClientProvider);
  return InternshipRepository(dioClient);
});

// AsyncNotifier for fetching and holding the list of all active internships
class InternshipsNotifier extends AsyncNotifier<List<Internship>> {
  @override
  Future<List<Internship>> build() async {
    return _fetchInternships();
  }

  Future<List<Internship>> _fetchInternships() async {
    final repository = ref.read(internshipRepositoryProvider);
    return await repository.getInternships();
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _fetchInternships());
  }
}

final internshipsProvider = AsyncNotifierProvider<InternshipsNotifier, List<Internship>>(() {
  return InternshipsNotifier();
});

// Provides specifically the Featured internships automatically
final featuredInternshipsProvider = FutureProvider<List<Internship>>((ref) async {
  final repository = ref.read(internshipRepositoryProvider);
  return await repository.getFeaturedInternships();
});
