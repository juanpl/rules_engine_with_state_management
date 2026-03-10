import 'package:rules_engine_with_state_management/classes/entities/evaluation_result_entity.dart';
import 'package:rules_engine_with_state_management/classes/entities/patient_data_entity.dart';
import 'package:rules_engine_with_state_management/classes/entities/provider_data_entity.dart';
import 'package:rules_engine_with_state_management/consts/reimbursement_type_enum.dart';
import 'package:rules_engine_with_state_management/consts/status_reimbursement_enum.dart';

class ReimbursementEntity {
  final String id;
  final ReimbursementTypeEnum reimbursementType;
  final double requestValue;
  final DateTime eventDate;
  final List<String> attachedDocuments;
  final PatientDataEntity patientDataEntity;
  final ProviderDataEntity providerDataEntity;
  final StatusReimbursementEnum state;
  final EvaluationResultEntity? evaluationResult;

  ReimbursementEntity({
    required this.id,
    required this.reimbursementType,
    required this.requestValue,
    required this.eventDate,
    required this.attachedDocuments,
    required this.patientDataEntity,
    required this.providerDataEntity,
    required this.state,
    this.evaluationResult,
  });

  ReimbursementEntity copyWith({
    ReimbursementTypeEnum? reimbursementType,
    double? requestValue,
    DateTime? eventDate,
    List<String>? attachedDocuments,
    PatientDataEntity? patientDataEntity,
    ProviderDataEntity? providerDataEntity,
    StatusReimbursementEnum? state,
    EvaluationResultEntity? evaluationResult
  }) {
    return ReimbursementEntity(
      id: id, // el id nunca cambia
      reimbursementType: reimbursementType ?? this.reimbursementType,
      requestValue: requestValue ?? this.requestValue,
      eventDate: eventDate ?? this.eventDate,
      attachedDocuments: attachedDocuments ?? this.attachedDocuments,
      patientDataEntity: patientDataEntity ?? this.patientDataEntity,
      providerDataEntity: providerDataEntity ?? this.providerDataEntity,
      state: state ?? this.state,
      evaluationResult: evaluationResult,
    );
  }
}
