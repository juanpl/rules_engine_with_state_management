import 'package:rules_engine_with_state_management/classes/entities/reimbursement_entity.dart';
import 'package:rules_engine_with_state_management/classes/interfaces/rule_interface.dart';

class EnabledProviderRule extends RuleInterface {
  final List<String> enabledProviders;

  EnabledProviderRule({required this.enabledProviders});

  @override
  String get ruleName => 'R4';

  @override
  String get rejectionReason => 'R4: el prestador no está habilitado';

  @override
  bool check(ReimbursementEntity reimbursement) {
    return enabledProviders.contains(
      reimbursement.providerDataEntity.id,
    );
  }
}