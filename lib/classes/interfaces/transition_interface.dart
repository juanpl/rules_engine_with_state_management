import 'package:rules_engine_with_state_management/classes/entities/reimbursement_entity.dart';

abstract class TransitionInterface {
  bool canExecute(ReimbursementEntity reimbursement);
  
  ReimbursementEntity transition(ReimbursementEntity reimbursement) {
    if (!canExecute(reimbursement)) {
      throw StateError(
        'Transición no permitida en estado ${reimbursement.state.name}',
      );
    }
    return execute(reimbursement);
  }

  ReimbursementEntity execute(ReimbursementEntity reimbursement);
}


