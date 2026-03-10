import 'package:rules_engine_with_state_management/classes/entities/evaluation_result_entity.dart';
import 'package:rules_engine_with_state_management/classes/entities/reimbursement_entity.dart';
import 'package:rules_engine_with_state_management/classes/interfaces/rule_interface.dart';
import 'package:rules_engine_with_state_management/classes/interfaces/transition_interface.dart';

class RulesEngine {
  final List<RuleInterface> rules;
  final TransitionInterface submitTransition;
  final TransitionInterface startReviewTransition;
  final TransitionInterface approveTransition;
  final TransitionInterface rejectTransition;

  RulesEngine({
    required this.rules,
    required this.submitTransition,
    required this.startReviewTransition,
    required this.approveTransition,
    required this.rejectTransition,
  });

  ReimbursementEntity submit(ReimbursementEntity reimbursement) {
    return submitTransition.transition(reimbursement);
  }

  ReimbursementEntity startReview(ReimbursementEntity reimbursement) {
    return startReviewTransition.transition(reimbursement);
  }

  ReimbursementEntity evaluate(ReimbursementEntity reimbursement) {
    final reasons = <String>[];
    for (final rule in rules) {
      final result = rule.evaluate(reimbursement);
      if (!result.approved) reasons.addAll(result.reasons);
    }
    return reimbursement.copyWith(
      evaluationResult: EvaluationResultEntity(
        approved: reasons.isEmpty,
        reasons: reasons,
      ),
    );
  }

  ReimbursementEntity decide(ReimbursementEntity reimbursement) {
    if (approveTransition.canExecute(reimbursement)) {
      return approveTransition.transition(reimbursement);
    } else if (rejectTransition.canExecute(reimbursement)) {
      return rejectTransition.transition(reimbursement);
    }
    throw StateError('No se puede decidir en estado ${reimbursement.state.name}');
  }
}