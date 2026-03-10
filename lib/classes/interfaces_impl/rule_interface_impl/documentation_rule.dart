
import 'package:rules_engine_with_state_management/classes/entities/reimbursement_entity.dart';
import 'package:rules_engine_with_state_management/classes/interfaces/rule_interface.dart';
import 'package:rules_engine_with_state_management/consts/reimbursement_type_enum.dart';

class DocumentationRule extends RuleInterface {
  @override
  String get ruleName => 'R1';

  @override
  String get rejectionReason => 'R1: faltan documentos obligatorios';

  @override
  bool check(ReimbursementEntity reimbursement) {
    final docs = reimbursement.attachedDocuments;
    return switch (reimbursement.reimbursementType) {
      ReimbursementTypeEnum.medicationReimbursement =>
          docs.contains('formula') && docs.contains('factura'),
      ReimbursementTypeEnum.outpatientProcedureReimbursement =>
          docs.contains('orden_medica') && docs.contains('factura'),
      ReimbursementTypeEnum.emergencyCareReimbursement =>
          docs.contains('historia_clinica') && docs.contains('factura'),
      ReimbursementTypeEnum.exams =>
          docs.contains('orden_medica') &&
          docs.contains('resultado') &&
          docs.contains('factura'),
    };
  }
}