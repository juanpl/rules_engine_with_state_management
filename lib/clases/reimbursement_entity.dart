import 'package:motor_de_reglas/clases/patient_data_entity.dart';
import 'package:motor_de_reglas/clases/provider_data_entity.dart';
import 'package:motor_de_reglas/consts/reimbursement_type_enum.dart';

class ReimbursementEntity {
  final String id;
  final ReimbursementTypeEnum reimbursementType;
  final double requestValue;
  final DateTime eventDate;
  final List<String> attachedDocuments;
  final PatientDataEntity patientDataEntity;
  final ProviderDataEntity providerDataEntity; 

  ReimbursementEntity({
    required this.id,
    required this.reimbursementType,
    required this.requestValue,
    required this.eventDate,
    required this.attachedDocuments,
    required this.patientDataEntity,
    required this.providerDataEntity
  });
  
}