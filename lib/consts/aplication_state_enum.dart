enum ApplicationStateEnum {
  draft,
  submitted,
  underReview,
  approved,
  rejected;

  bool get isTerminal => this == approved || this == rejected;
}


extension ApplicationStateEnumExtension on ApplicationStateEnum {
  String get value {
    switch (this) {
      case ApplicationStateEnum.draft:
        return 'draft';
      case ApplicationStateEnum.submitted:
        return 'submitted'; 
      case ApplicationStateEnum.underReview:
        return 'underReview';
      case ApplicationStateEnum.approved:
        return 'underReview';
      case ApplicationStateEnum.rejected:
        return 'underReview';   
    }
  }

  String get name {
    switch (this) {
      case ApplicationStateEnum.draft:
        return 'solicitud en construcción, incompleta, no evaluable';
      case ApplicationStateEnum.submitted:
        return 'solicitud radicada, lista para evaluación'; 
      case ApplicationStateEnum.underReview:
        return 'evaluación en curso o en cola de evaluación';
      case ApplicationStateEnum.approved:
        return 'decisión final positiva';
      case ApplicationStateEnum.rejected:
        return 'decisión final negativa';   
    }
  }
}

