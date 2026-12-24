import '../l10n/app_localizations.dart';

/// Translates the codes returned by the API (the API labels are always in the default language).
class Labels {
  Labels(this.l);
  final AppLocalizations l;

  String species(String code) => switch (code) {
        'dog' => l.speciesDogOne,
        'cat' => l.speciesCatOne,
        _ => l.speciesOtherOne,
      };

  String speciesPlural(String code) => switch (code) {
        'dog' => l.speciesDog,
        'cat' => l.speciesCat,
        _ => l.speciesOther,
      };

  String sex(String code) => switch (code) {
        'female' => l.sexFemale,
        'male' => l.sexMale,
        _ => l.sexUnknown,
      };

  String size(String? code) => switch (code) {
        'small' => l.sizeSmall,
        'medium' => l.sizeMedium,
        'large' => l.sizeLarge,
        _ => l.notInformed,
      };

  String age(int? months) {
    if (months == null) return l.ageUnknown;
    if (months < 24) return l.ageMonths(months);
    return l.ageYears(months ~/ 12);
  }

  String animalStatus(String code) => switch (code) {
        'available' => l.statusAvailable,
        'in_process' => l.statusInProcess,
        'adopted' => l.statusAdopted,
        'archived' => l.statusArchived,
        _ => l.statusPending,
      };

  String moderation(String? code) => switch (code) {
        'approved' => l.statusApproved,
        'rejected' => l.statusRejected,
        _ => l.statusPending,
      };
}
