import '../entities/subject_item_details.dart';
import '../repositories/i_semester_repository.dart';

class GetSubjectDetailsUseCase {
  final ISemesterRepository repository;

  GetSubjectDetailsUseCase(this.repository);

  Future<List<SubjectItemDetails>> execute() async {
    try {
      final subjects = await repository.getSubjectDetails();
      
      if (subjects.isEmpty) {
        return [];
      }
      
      return subjects;
    } catch (e) {
      throw Exception('Fallo al recuperar el listado de materias: $e');
    }
  }
}