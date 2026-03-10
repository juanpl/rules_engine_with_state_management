enum ReimbursementTypeEnum {medicationReimbursement, outpatientProcedureReimbursement, emergencyCareReimbursement}

extension ReimbursementEnumExtension on ReimbursementTypeEnum {

  String get value {
    switch (this) {
      case ReimbursementTypeEnum.emergencyCareReimbursement:
        return 'emergencyCareReimbursement';
      case ReimbursementTypeEnum.outpatientProcedureReimbursement:
        return 'outpatientProcedureReimbursement'; 
      case ReimbursementTypeEnum.medicationReimbursement:
        return 'medicationReimbursement';   
    }
  }

  String get name {
    switch (this) {
      case ReimbursementTypeEnum.emergencyCareReimbursement:
        return 'Reembolso de Atención de Urgencias';
      case ReimbursementTypeEnum.outpatientProcedureReimbursement:
        return 'Reembolso de Procedimiento Ambulatorio'; 
      case ReimbursementTypeEnum.medicationReimbursement:
        return 'Reembolso de Medicamento';   
    }
  }
}