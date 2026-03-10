import 'package:rules_engine_with_state_management/classes/entities/reimbursement_entity.dart';
import 'package:rules_engine_with_state_management/classes/interfaces/rule_interface.dart';

class DataConsistencyRule extends RuleInterface {
  @override
  String get ruleName => 'R5';

  @override
  String get rejectionReason => 'R5: datos inconsistentes o incompletos';

  @override
  bool check(ReimbursementEntity reimbursement) {
    return reimbursement.requestValue > 0;
  }
}
