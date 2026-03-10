import 'package:rules_engine_with_state_management/classes/entities/reimbursement_entity.dart';
import 'package:rules_engine_with_state_management/classes/interfaces/rule_interface.dart';

class TimeWindowRule extends RuleInterface {
  @override
  String get ruleName => 'R2';

  @override
  String get rejectionReason => 'R2: la fecha del evento supera los 60 días permitidos';

  @override
  bool check(ReimbursementEntity reimbursement) {
    return DateTime.now()
        .difference(reimbursement.eventDate)
        .inDays <= 60;
  }
}