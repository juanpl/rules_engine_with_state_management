import 'package:rules_engine_with_state_management/classes/entities/reimbursement_entity.dart';
import 'package:rules_engine_with_state_management/classes/interfaces/transition_interface.dart';
import 'package:rules_engine_with_state_management/consts/status_reimbursement_enum.dart';

class ApproveTransition extends TransitionInterface {
  @override
  bool canExecute(ReimbursementEntity reimbursement) {
    return reimbursement.state == StatusReimbursementEnum.underReview &&
        reimbursement.evaluationResult != null &&
        reimbursement.evaluationResult!.approved;
  }

  @override
  ReimbursementEntity execute(ReimbursementEntity reimbursement) {
    return reimbursement.copyWith(
      state: StatusReimbursementEnum.approved,
    );
  }
}
