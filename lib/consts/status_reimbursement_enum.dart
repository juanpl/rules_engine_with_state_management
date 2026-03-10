enum StatusReimbursementEnum {
  draft,
  submitted,
  underReview,
  approved,
  rejected;

  bool get esTerminal => this == approved || this == rejected;
}

extension StatusReimbursementEnumExtension on StatusReimbursementEnum {
  String get value {
    switch (this) {
      case StatusReimbursementEnum.draft:
        return 'draft';
      case StatusReimbursementEnum.submitted:
        return 'submitted'; 
      case StatusReimbursementEnum.underReview:
        return 'underReview'; 
      case StatusReimbursementEnum.approved:
        return 'approved';
      case StatusReimbursementEnum.rejected:
        return 'rejected'; 
    }
  }

  String get name {
    switch (this) {
      case StatusReimbursementEnum.draft:
        return 'solicitud en construcción, incompleta, no evaluable';
      case StatusReimbursementEnum.submitted:
        return 'solicitud radicada, lista para evaluación'; 
      case StatusReimbursementEnum.underReview:
        return 'evaluación en curso o en cola de evaluación'; 
      case StatusReimbursementEnum.approved:
        return 'decisión final positiva';
      case StatusReimbursementEnum.rejected:
        return 'decisión final negativa'; 
    }
  }
}

