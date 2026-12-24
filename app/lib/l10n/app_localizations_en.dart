// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'CustoAmigo';

  @override
  String get tagline => 'Responsible adoption, care that fits your budget';

  @override
  String get welcomeBack => 'Welcome back';

  @override
  String get signIn => 'Sign in';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get confirmPassword => 'Confirm password';

  @override
  String get newPassword => 'New password';

  @override
  String get currentPassword => 'Current password';

  @override
  String get invalidCredentials => 'Invalid e-mail or password';

  @override
  String get accountSuspended => 'This account is suspended';

  @override
  String get connectionError => 'Could not reach the server';

  @override
  String get genericError => 'Something went wrong';

  @override
  String get retry => 'Try again';

  @override
  String get guestText => 'Sign in or create an account to take part.';

  @override
  String get browseAsGuest => 'Browse the animals without signing in';

  @override
  String get seeAll => 'See all';

  @override
  String get aboutTitle => 'About';

  @override
  String get aboutText => 'Responsible, supervised pet adoption.';

  @override
  String get aboutAuthor => 'Creator';

  @override
  String get aboutBio =>
      'Systems analyst and programmer from Porto Alegre, Brazil. Programming since 2000, with deep experience in retail store automation systems.';

  @override
  String get aboutEducation =>
      'Degree in Systems Analysis and Development (Anhanguera, 2022)';

  @override
  String get aboutAssistant => 'AI that helped build the app';

  @override
  String get aboutLicenses => 'Open source licenses';

  @override
  String get supportTitle => 'Support Custo Amigo';

  @override
  String get supportText =>
      'Custo Amigo is free. Your donation goes to whoever develops and keeps the app running (server and improvements), not to the ONGs or animals.';

  @override
  String get supportCopyCode => 'Copy PIX code';

  @override
  String get supportUnavailable => 'Donations are not available yet';

  @override
  String offlineData(String time) {
    return 'Offline. Data saved on $time';
  }

  @override
  String get requiredField => 'Required field';

  @override
  String get invalidEmail => 'Invalid e-mail';

  @override
  String get passwordRules => 'At least 8 characters, with letters and numbers';

  @override
  String get passwordMismatch => 'Passwords do not match';

  @override
  String get emailTaken => 'This e-mail is already registered';

  @override
  String get noAccountYet => 'New here?';

  @override
  String get createAccount => 'Create account';

  @override
  String get alreadyHaveAccount => 'I already have an account';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get forgotPasswordHint =>
      'Enter your e-mail and we will send you a code to create a new password.';

  @override
  String get sendCode => 'Send code';

  @override
  String get codeSent => 'If the e-mail exists, we sent a code to it.';

  @override
  String get haveCode => 'I already have the code';

  @override
  String get resetCode => 'Code from the e-mail';

  @override
  String get resetPassword => 'Set new password';

  @override
  String get passwordChanged => 'Password changed. Sign in with the new one.';

  @override
  String get invalidCode => 'Invalid or expired code';

  @override
  String get iAm => 'I am...';

  @override
  String get typeAdopter => 'Adopter';

  @override
  String get typeAdopterDesc => 'I want to adopt with responsibility';

  @override
  String get typeOrganization => 'ONG / shelter';

  @override
  String get typeOrganizationDesc => 'We rescue and place animals';

  @override
  String get typeClinic => 'Veterinary clinic';

  @override
  String get typeClinicDesc => 'We offer care and fair prices';

  @override
  String get name => 'Name';

  @override
  String get phone => 'Phone / WhatsApp';

  @override
  String get city => 'City';

  @override
  String get state => 'State';

  @override
  String get acceptTerms => 'I accept the terms of use and the privacy policy';

  @override
  String get mustAcceptTerms => 'You need to accept the terms to continue';

  @override
  String hello(String name) {
    return 'Hello, $name';
  }

  @override
  String get tabHome => 'Home';

  @override
  String get tabProfile => 'Profile';

  @override
  String get menu => 'Menu';

  @override
  String get entities => 'Entities';

  @override
  String get signOut => 'Sign out';

  @override
  String get language => 'Language';

  @override
  String get editProfile => 'Edit profile';

  @override
  String get changePassword => 'Change password';

  @override
  String get save => 'Save';

  @override
  String get saved => 'Saved';

  @override
  String get howItWorks => 'How supervised adoption works';

  @override
  String get step1 => 'Complete your adopter profile';

  @override
  String get step2 => 'Request the animal you liked';

  @override
  String get step3 => 'The ONG reviews, talks with you and may visit your home';

  @override
  String get step4 => 'Sign the responsible adoption term';

  @override
  String get step5 => 'The ONG confirms the delivery';

  @override
  String get step6 => 'Follow-up after 7, 30 and 90 days';

  @override
  String get step7 =>
      'If it does not work out, return the animal to the ONG. Never abandon.';

  @override
  String get comingSoon => 'Animals for adoption are coming soon.';

  @override
  String get cacauTitle => 'Meet Cacau, our mascot';

  @override
  String get cacauStory =>
      'Cacau was rescued, and today she wants to help her friends who are still waiting for a home. Every adoption made here is supervised, so that nobody is ever left behind again.';

  @override
  String get yourProfile => 'Your profile';

  @override
  String get myArea => 'My area';

  @override
  String get navAnimals => 'Animals';

  @override
  String get navOrganizations => 'ONGs & shelters';

  @override
  String get navClinics => 'Vet clinics';

  @override
  String get navMyOrganization => 'My ONG';

  @override
  String get navMyAnimals => 'My animals';

  @override
  String get navMyClinic => 'My clinic';

  @override
  String get animalsTitle => 'Animals for adoption';

  @override
  String get organizationsTitle => 'ONGs & shelters';

  @override
  String get clinicsTitle => 'Veterinary clinics';

  @override
  String get search => 'Search';

  @override
  String get searchAnimals => 'Search by name, breed or color';

  @override
  String get searchOrganizations => 'Search ONGs';

  @override
  String get searchClinics => 'Search clinics or services';

  @override
  String get filterAll => 'All';

  @override
  String get speciesDog => 'Dogs';

  @override
  String get speciesCat => 'Cats';

  @override
  String get speciesOther => 'Others';

  @override
  String get speciesDogOne => 'Dog';

  @override
  String get speciesCatOne => 'Cat';

  @override
  String get speciesOtherOne => 'Other';

  @override
  String get sexFemale => 'Female';

  @override
  String get sexMale => 'Male';

  @override
  String get sexUnknown => 'Not informed';

  @override
  String get sizeSmall => 'Small';

  @override
  String get sizeMedium => 'Medium';

  @override
  String get sizeLarge => 'Large';

  @override
  String ageMonths(int n) {
    return '$n months';
  }

  @override
  String ageYears(int n) {
    return '$n years';
  }

  @override
  String get ageUnknown => 'Age not informed';

  @override
  String get species => 'Species';

  @override
  String get sex => 'Sex';

  @override
  String get size => 'Size';

  @override
  String get ageInMonths => 'Age (months)';

  @override
  String get breed => 'Breed';

  @override
  String get color => 'Color';

  @override
  String get description => 'Description';

  @override
  String get temperament => 'Temperament';

  @override
  String get vaccinated => 'Vaccinated';

  @override
  String get neutered => 'Neutered';

  @override
  String get dewormed => 'Dewormed';

  @override
  String get goodWithKids => 'Children';

  @override
  String get goodWithDogs => 'Dogs';

  @override
  String get goodWithCats => 'Cats';

  @override
  String get specialNeeds => 'Special needs';

  @override
  String get healthTitle => 'Health';

  @override
  String get getsAlongWith => 'Gets along with';

  @override
  String get rescuedBy => 'Cared for by';

  @override
  String get noAnimals => 'No animals found';

  @override
  String get noOrganizations => 'No ONGs found';

  @override
  String get noClinics => 'No clinics found';

  @override
  String get adoptCta => 'I want to adopt';

  @override
  String get adoptSoonTitle => 'Supervised adoption is coming';

  @override
  String get adoptSoonBody =>
      'Soon you will be able to send your adoption request here, and the ONG will guide you through each step.';

  @override
  String get ok => 'OK';

  @override
  String get statusPending => 'Waiting for approval';

  @override
  String get statusApproved => 'Approved';

  @override
  String get statusRejected => 'Rejected';

  @override
  String get statusAvailable => 'Available';

  @override
  String get statusInProcess => 'In adoption process';

  @override
  String get statusAdopted => 'Adopted';

  @override
  String get statusArchived => 'Archived';

  @override
  String get verified => 'Verified ONG';

  @override
  String get pixKey => 'PIX key';

  @override
  String get copyPix => 'Copy PIX key';

  @override
  String get copied => 'Copied';

  @override
  String get website => 'Website';

  @override
  String get instagram => 'Instagram';

  @override
  String get address => 'Address';

  @override
  String get whatsapp => 'WhatsApp';

  @override
  String get document => 'CNPJ';

  @override
  String get crmv => 'CRMV';

  @override
  String get logo => 'Logo';

  @override
  String get chooseLogo => 'Choose logo';

  @override
  String get openingHours => 'Opening hours';

  @override
  String get services => 'Services';

  @override
  String get emergency24h => '24h emergency';

  @override
  String get socialPrice => 'Social price';

  @override
  String get call => 'Call';

  @override
  String get openWhatsapp => 'WhatsApp';

  @override
  String get couldNotOpen => 'Could not open the link';

  @override
  String get orgPendingInfo =>
      'Your ONG is waiting for approval. You can already prepare your animals; they appear to the public after approval.';

  @override
  String get orgRejectedInfo =>
      'Your ONG was not approved. Fix the data and save again.';

  @override
  String get orgApprovedInfo => 'Your ONG is approved and visible to everyone.';

  @override
  String get clinicPendingInfo =>
      'Your clinic is waiting for approval. It appears to the public after approval.';

  @override
  String get clinicRejectedInfo =>
      'Your clinic was not approved. Fix the data and save again.';

  @override
  String get clinicApprovedInfo =>
      'Your clinic is approved and visible to everyone.';

  @override
  String get reason => 'Reason';

  @override
  String get completeOrgProfile =>
      'Complete your ONG profile first. Then you can register animals.';

  @override
  String get newAnimal => 'New animal';

  @override
  String get editAnimal => 'Edit animal';

  @override
  String get photos => 'Photos';

  @override
  String get addPhotos => 'Add photos';

  @override
  String get photosHint => 'Up to 8 photos. The first one is the cover.';

  @override
  String get makeCover => 'Make cover';

  @override
  String get removePhoto => 'Remove';

  @override
  String get cover => 'Cover';

  @override
  String get archive => 'Archive';

  @override
  String get archiveTitle => 'Archive this animal?';

  @override
  String archiveMessage(String name) {
    return '$name will no longer appear to the public.';
  }

  @override
  String get archived => 'Archived';

  @override
  String get noMyAnimals => 'You have not registered animals yet';

  @override
  String get profileSaved => 'Profile saved';

  @override
  String get saving => 'Saving...';

  @override
  String get tooManyPhotos => 'Maximum of 8 photos';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get notInformed => 'Not informed';

  @override
  String get cancel => 'Cancel';

  @override
  String get serverAddress => 'Server address';

  @override
  String get serverAddressHint =>
      'Address of the CustoAmigo API, for example http://192.168.1.3:8180';

  @override
  String get serverAddressNote =>
      'Use the API address (the port of the API, not the port of the app web page).';

  @override
  String get testConnection => 'Test connection';

  @override
  String get connectionOk => 'Connected to the CustoAmigo server';

  @override
  String get connectionUnreachable =>
      'Could not reach this address. Check the IP, the port and the Wi-Fi.';

  @override
  String get connectionNotApi =>
      'This address answers, but it is not the CustoAmigo API. Check the port.';

  @override
  String get invalidServerUrl =>
      'Enter an address like http://192.168.1.3:8180';

  @override
  String get saveServer => 'Save address';

  @override
  String get saveAnyway => 'Save anyway';

  @override
  String get restoreDefault => 'Restore default';

  @override
  String defaultServerIs(String url) {
    return 'Default: $url';
  }

  @override
  String get serverChanged => 'Server changed. Sign in again.';

  @override
  String get testing => 'Testing...';
}
