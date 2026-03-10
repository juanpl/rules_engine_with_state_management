import 'package:rules_engine_with_state_management/classes/entities/reimbursement_entity.dart';
import 'package:rules_engine_with_state_management/classes/interfaces/transition_interface.dart';
import 'package:rules_engine_with_state_management/consts/status_reimbursement_enum.dart';

class StartReviewTransition extends TransitionInterface {
  @override
  bool canExecute(ReimbursementEntity reimbursement) {
    return reimbursement.state == StatusReimbursementEnum.submitted;
  }

  @override
  ReimbursementEntity execute(ReimbursementEntity reimbursement) {
    return reimbursement.copyWith(
      state: StatusReimbursementEnum.underReview,
    );
  }
}