import 'package:rules_engine_with_state_management/classes/entities/evaluation_result_entity.dart';
import 'package:rules_engine_with_state_management/classes/entities/reimbursement_entity.dart';

abstract class RuleInterface {
  String get ruleName;
  String get rejectionReason;
  bool check(ReimbursementEntity reimbursement);

  EvaluationResultEntity evaluate(ReimbursementEntity reimbursement) {
    return check(reimbursement)
        ? EvaluationResultEntity(approved: true, reasons: [])
        : EvaluationResultEntity(approved: false, reasons: [rejectionReason]);
  }
}