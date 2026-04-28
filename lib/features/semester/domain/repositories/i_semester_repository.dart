import '../entities/semester_information.dart';
import '../entities/subject_item_details.dart';

abstract class ISemesterRepository {
  Future<SemesterInformation> getSemesterInfo();

  Future<List<SubjectItemDetails>> getSubjectDetails();
}