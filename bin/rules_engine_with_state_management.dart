import 'package:rules_engine_with_state_management/classes/entities/patient_data_entity.dart';
import 'package:rules_engine_with_state_management/classes/entities/provider_data_entity.dart';
import 'package:rules_engine_with_state_management/classes/entities/reimbursement_entity.dart';
import 'package:rules_engine_with_state_management/classes/interfaces_impl/rule_interface_impl/data_consistency_rule.dart';
import 'package:rules_engine_with_state_management/classes/interfaces_impl/rule_interface_impl/documentation_rule.dart';
import 'package:rules_engine_with_state_management/classes/interfaces_impl/rule_interface_impl/enabled_provider_rule.dart';
import 'package:rules_engine_with_state_management/classes/interfaces_impl/rule_interface_impl/max_amount_rule.dart';
import 'package:rules_engine_with_state_management/classes/interfaces_impl/rule_interface_impl/time_window_rule.dart';
import 'package:rules_engine_with_state_management/classes/interfaces_impl/transition_interface_impl/approve_transition.dart';
import 'package:rules_engine_with_state_management/classes/interfaces_impl/transition_interface_impl/reject_transition.dart';
import 'package:rules_engine_with_state_management/classes/interfaces_impl/transition_interface_impl/star_review_transition.dart';
import 'package:rules_engine_with_state_management/classes/interfaces_impl/transition_interface_impl/submit_transition.dart';
import 'package:rules_engine_with_state_management/classes/rules_engine.dart';
import 'package:rules_engine_with_state_management/consts/reimbursement_type_enum.dart';
import 'package:rules_engine_with_state_management/consts/status_reimbursement_enum.dart';

void main() {
  // Inyección de dependencias
  final engine = RulesEngine(
    rules: [
      DocumentationRule(),
      TimeWindowRule(),
      MaxAmountRule(),
      EnabledProviderRule(enabledProviders: ['PRV001', 'PRV002']),
      DataConsistencyRule(),
    ],
    submitTransition: SubmitTransition(),
    startReviewTransition: StartReviewTransition(),
    approveTransition: ApproveTransition(),
    rejectTransition: RejectTransition(),
  );

  var reimbursement = ReimbursementEntity(
    id: 'REQ001',
    reimbursementType: ReimbursementTypeEnum.medicationReimbursement,
    requestValue: 500000,
    eventDate: DateTime.now().subtract(const Duration(days: 10)),
    attachedDocuments: ['formula', 'factura'],
    patientDataEntity: PatientDataEntity(age: 35, id: 123456),
    providerDataEntity: ProviderDataEntity(id: 'PRV001', name: 'Clínica Central'),
    state: StatusReimbursementEnum.draft,
  );

  print('Estado inicial: ${reimbursement.state}');

  reimbursement = engine.submit(reimbursement);
  print('Acción: submit → ${reimbursement.state}');

  reimbursement = engine.startReview(reimbursement);
  print('Acción: startReview → ${reimbursement.state}');

  reimbursement = engine.evaluate(reimbursement);
  print('Evaluación: ${reimbursement.evaluationResult!.approved ? 'aprobada' : 'rechazada'}');

  reimbursement = engine.decide(reimbursement);
  print('Estado final: ${reimbursement.state}');
}