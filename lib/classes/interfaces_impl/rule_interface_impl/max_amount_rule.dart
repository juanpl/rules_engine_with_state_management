import 'package:rules_engine_with_state_management/classes/entities/reimbursement_entity.dart';
import 'package:rules_engine_with_state_management/classes/interfaces/rule_interface.dart';
import 'package:rules_engine_with_state_management/consts/reimbursement_type_enum.dart';

class MaxAmountRule extends RuleInterface {
  @override
  String get ruleName => 'R3';

  @override
  String get rejectionReason => 'R3: el monto supera el máximo permitido para este tipo';

  @override
  bool check(ReimbursementEntity reimbursement) {
    final max = switch (reimbursement.reimbursementType) {
      ReimbursementTypeEnum.medicationReimbursement          => 800000.0,
      ReimbursementTypeEnum.outpatientProcedureReimbursement => 2500000.0,
      ReimbursementTypeEnum.emergencyCareReimbursement       => 3500000.0,
      ReimbursementTypeEnum.exams     => 1200000.0,
    };
    return reimbursement.requestValue <= max;
  }
}