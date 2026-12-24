import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
    Locale('pt'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'CustoAmigo'**
  String get appName;

  /// No description provided for @tagline.
  ///
  /// In en, this message translates to:
  /// **'Responsible adoption, care that fits your budget'**
  String get tagline;

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get welcomeBack;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confirmPassword;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get newPassword;

  /// No description provided for @currentPassword.
  ///
  /// In en, this message translates to:
  /// **'Current password'**
  String get currentPassword;

  /// No description provided for @invalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'Invalid e-mail or password'**
  String get invalidCredentials;

  /// No description provided for @accountSuspended.
  ///
  /// In en, this message translates to:
  /// **'This account is suspended'**
  String get accountSuspended;

  /// No description provided for @connectionError.
  ///
  /// In en, this message translates to:
  /// **'Could not reach the server'**
  String get connectionError;

  /// No description provided for @genericError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get genericError;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get retry;

  /// No description provided for @guestText.
  ///
  /// In en, this message translates to:
  /// **'Sign in or create an account to take part.'**
  String get guestText;

  /// No description provided for @browseAsGuest.
  ///
  /// In en, this message translates to:
  /// **'Browse the animals without signing in'**
  String get browseAsGuest;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAll;

  /// No description provided for @aboutTitle.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get aboutTitle;

  /// No description provided for @aboutText.
  ///
  /// In en, this message translates to:
  /// **'Responsible, supervised pet adoption.'**
  String get aboutText;

  /// No description provided for @aboutAuthor.
  ///
  /// In en, this message translates to:
  /// **'Creator'**
  String get aboutAuthor;

  /// No description provided for @aboutBio.
  ///
  /// In en, this message translates to:
  /// **'Systems analyst and programmer from Porto Alegre, Brazil. Programming since 2000, with deep experience in retail store automation systems.'**
  String get aboutBio;

  /// No description provided for @aboutEducation.
  ///
  /// In en, this message translates to:
  /// **'Degree in Systems Analysis and Development (Anhanguera, 2022)'**
  String get aboutEducation;

  /// No description provided for @aboutAssistant.
  ///
  /// In en, this message translates to:
  /// **'AI that helped build the app'**
  String get aboutAssistant;

  /// No description provided for @aboutLicenses.
  ///
  /// In en, this message translates to:
  /// **'Open source licenses'**
  String get aboutLicenses;

  /// No description provided for @supportTitle.
  ///
  /// In en, this message translates to:
  /// **'Support Custo Amigo'**
  String get supportTitle;

  /// No description provided for @supportText.
  ///
  /// In en, this message translates to:
  /// **'Custo Amigo is free. Your donation goes to whoever develops and keeps the app running (server and improvements), not to the ONGs or animals.'**
  String get supportText;

  /// No description provided for @supportCopyCode.
  ///
  /// In en, this message translates to:
  /// **'Copy PIX code'**
  String get supportCopyCode;

  /// No description provided for @supportUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Donations are not available yet'**
  String get supportUnavailable;

  /// No description provided for @offlineData.
  ///
  /// In en, this message translates to:
  /// **'Offline. Data saved on {time}'**
  String offlineData(String time);

  /// No description provided for @requiredField.
  ///
  /// In en, this message translates to:
  /// **'Required field'**
  String get requiredField;

  /// No description provided for @invalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Invalid e-mail'**
  String get invalidEmail;

  /// No description provided for @passwordRules.
  ///
  /// In en, this message translates to:
  /// **'At least 8 characters, with letters and numbers'**
  String get passwordRules;

  /// No description provided for @passwordMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordMismatch;

  /// No description provided for @emailTaken.
  ///
  /// In en, this message translates to:
  /// **'This e-mail is already registered'**
  String get emailTaken;

  /// No description provided for @noAccountYet.
  ///
  /// In en, this message translates to:
  /// **'New here?'**
  String get noAccountYet;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get createAccount;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'I already have an account'**
  String get alreadyHaveAccount;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPassword;

  /// No description provided for @forgotPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your e-mail and we will send you a code to create a new password.'**
  String get forgotPasswordHint;

  /// No description provided for @sendCode.
  ///
  /// In en, this message translates to:
  /// **'Send code'**
  String get sendCode;

  /// No description provided for @codeSent.
  ///
  /// In en, this message translates to:
  /// **'If the e-mail exists, we sent a code to it.'**
  String get codeSent;

  /// No description provided for @haveCode.
  ///
  /// In en, this message translates to:
  /// **'I already have the code'**
  String get haveCode;

  /// No description provided for @resetCode.
  ///
  /// In en, this message translates to:
  /// **'Code from the e-mail'**
  String get resetCode;

  /// No description provided for @resetPassword.
  ///
  /// In en, this message translates to:
  /// **'Set new password'**
  String get resetPassword;

  /// No description provided for @passwordChanged.
  ///
  /// In en, this message translates to:
  /// **'Password changed. Sign in with the new one.'**
  String get passwordChanged;

  /// No description provided for @invalidCode.
  ///
  /// In en, this message translates to:
  /// **'Invalid or expired code'**
  String get invalidCode;

  /// No description provided for @iAm.
  ///
  /// In en, this message translates to:
  /// **'I am...'**
  String get iAm;

  /// No description provided for @typeAdopter.
  ///
  /// In en, this message translates to:
  /// **'Adopter'**
  String get typeAdopter;

  /// No description provided for @typeAdopterDesc.
  ///
  /// In en, this message translates to:
  /// **'I want to adopt with responsibility'**
  String get typeAdopterDesc;

  /// No description provided for @typeOrganization.
  ///
  /// In en, this message translates to:
  /// **'ONG / shelter'**
  String get typeOrganization;

  /// No description provided for @typeOrganizationDesc.
  ///
  /// In en, this message translates to:
  /// **'We rescue and place animals'**
  String get typeOrganizationDesc;

  /// No description provided for @typeClinic.
  ///
  /// In en, this message translates to:
  /// **'Veterinary clinic'**
  String get typeClinic;

  /// No description provided for @typeClinicDesc.
  ///
  /// In en, this message translates to:
  /// **'We offer care and fair prices'**
  String get typeClinicDesc;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @phone.
  ///
  /// In en, this message translates to:
  /// **'Phone / WhatsApp'**
  String get phone;

  /// No description provided for @city.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get city;

  /// No description provided for @state.
  ///
  /// In en, this message translates to:
  /// **'State'**
  String get state;

  /// No description provided for @acceptTerms.
  ///
  /// In en, this message translates to:
  /// **'I accept the terms of use and the privacy policy'**
  String get acceptTerms;

  /// No description provided for @mustAcceptTerms.
  ///
  /// In en, this message translates to:
  /// **'You need to accept the terms to continue'**
  String get mustAcceptTerms;

  /// No description provided for @hello.
  ///
  /// In en, this message translates to:
  /// **'Hello, {name}'**
  String hello(String name);

  /// No description provided for @tabHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get tabHome;

  /// No description provided for @tabProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get tabProfile;

  /// No description provided for @menu.
  ///
  /// In en, this message translates to:
  /// **'Menu'**
  String get menu;

  /// No description provided for @entities.
  ///
  /// In en, this message translates to:
  /// **'Entities'**
  String get entities;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get editProfile;

  /// No description provided for @changePassword.
  ///
  /// In en, this message translates to:
  /// **'Change password'**
  String get changePassword;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @saved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get saved;

  /// No description provided for @howItWorks.
  ///
  /// In en, this message translates to:
  /// **'How supervised adoption works'**
  String get howItWorks;

  /// No description provided for @step1.
  ///
  /// In en, this message translates to:
  /// **'Complete your adopter profile'**
  String get step1;

  /// No description provided for @step2.
  ///
  /// In en, this message translates to:
  /// **'Request the animal you liked'**
  String get step2;

  /// No description provided for @step3.
  ///
  /// In en, this message translates to:
  /// **'The ONG reviews, talks with you and may visit your home'**
  String get step3;

  /// No description provided for @step4.
  ///
  /// In en, this message translates to:
  /// **'Sign the responsible adoption term'**
  String get step4;

  /// No description provided for @step5.
  ///
  /// In en, this message translates to:
  /// **'The ONG confirms the delivery'**
  String get step5;

  /// No description provided for @step6.
  ///
  /// In en, this message translates to:
  /// **'Follow-up after 7, 30 and 90 days'**
  String get step6;

  /// No description provided for @step7.
  ///
  /// In en, this message translates to:
  /// **'If it does not work out, return the animal to the ONG. Never abandon.'**
  String get step7;

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'Animals for adoption are coming soon.'**
  String get comingSoon;

  /// No description provided for @cacauTitle.
  ///
  /// In en, this message translates to:
  /// **'Meet Cacau, our mascot'**
  String get cacauTitle;

  /// No description provided for @cacauStory.
  ///
  /// In en, this message translates to:
  /// **'Cacau was rescued, and today she wants to help her friends who are still waiting for a home. Every adoption made here is supervised, so that nobody is ever left behind again.'**
  String get cacauStory;

  /// No description provided for @yourProfile.
  ///
  /// In en, this message translates to:
  /// **'Your profile'**
  String get yourProfile;

  /// No description provided for @myArea.
  ///
  /// In en, this message translates to:
  /// **'My area'**
  String get myArea;

  /// No description provided for @navAnimals.
  ///
  /// In en, this message translates to:
  /// **'Animals'**
  String get navAnimals;

  /// No description provided for @navOrganizations.
  ///
  /// In en, this message translates to:
  /// **'ONGs & shelters'**
  String get navOrganizations;

  /// No description provided for @navClinics.
  ///
  /// In en, this message translates to:
  /// **'Vet clinics'**
  String get navClinics;

  /// No description provided for @navMyOrganization.
  ///
  /// In en, this message translates to:
  /// **'My ONG'**
  String get navMyOrganization;

  /// No description provided for @navMyAnimals.
  ///
  /// In en, this message translates to:
  /// **'My animals'**
  String get navMyAnimals;

  /// No description provided for @navMyClinic.
  ///
  /// In en, this message translates to:
  /// **'My clinic'**
  String get navMyClinic;

  /// No description provided for @animalsTitle.
  ///
  /// In en, this message translates to:
  /// **'Animals for adoption'**
  String get animalsTitle;

  /// No description provided for @organizationsTitle.
  ///
  /// In en, this message translates to:
  /// **'ONGs & shelters'**
  String get organizationsTitle;

  /// No description provided for @clinicsTitle.
  ///
  /// In en, this message translates to:
  /// **'Veterinary clinics'**
  String get clinicsTitle;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @searchAnimals.
  ///
  /// In en, this message translates to:
  /// **'Search by name, breed or color'**
  String get searchAnimals;

  /// No description provided for @searchOrganizations.
  ///
  /// In en, this message translates to:
  /// **'Search ONGs'**
  String get searchOrganizations;

  /// No description provided for @searchClinics.
  ///
  /// In en, this message translates to:
  /// **'Search clinics or services'**
  String get searchClinics;

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// No description provided for @speciesDog.
  ///
  /// In en, this message translates to:
  /// **'Dogs'**
  String get speciesDog;

  /// No description provided for @speciesCat.
  ///
  /// In en, this message translates to:
  /// **'Cats'**
  String get speciesCat;

  /// No description provided for @speciesOther.
  ///
  /// In en, this message translates to:
  /// **'Others'**
  String get speciesOther;

  /// No description provided for @speciesDogOne.
  ///
  /// In en, this message translates to:
  /// **'Dog'**
  String get speciesDogOne;

  /// No description provided for @speciesCatOne.
  ///
  /// In en, this message translates to:
  /// **'Cat'**
  String get speciesCatOne;

  /// No description provided for @speciesOtherOne.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get speciesOtherOne;

  /// No description provided for @sexFemale.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get sexFemale;

  /// No description provided for @sexMale.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get sexMale;

  /// No description provided for @sexUnknown.
  ///
  /// In en, this message translates to:
  /// **'Not informed'**
  String get sexUnknown;

  /// No description provided for @sizeSmall.
  ///
  /// In en, this message translates to:
  /// **'Small'**
  String get sizeSmall;

  /// No description provided for @sizeMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get sizeMedium;

  /// No description provided for @sizeLarge.
  ///
  /// In en, this message translates to:
  /// **'Large'**
  String get sizeLarge;

  /// No description provided for @ageMonths.
  ///
  /// In en, this message translates to:
  /// **'{n} months'**
  String ageMonths(int n);

  /// No description provided for @ageYears.
  ///
  /// In en, this message translates to:
  /// **'{n} years'**
  String ageYears(int n);

  /// No description provided for @ageUnknown.
  ///
  /// In en, this message translates to:
  /// **'Age not informed'**
  String get ageUnknown;

  /// No description provided for @species.
  ///
  /// In en, this message translates to:
  /// **'Species'**
  String get species;

  /// No description provided for @sex.
  ///
  /// In en, this message translates to:
  /// **'Sex'**
  String get sex;

  /// No description provided for @size.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get size;

  /// No description provided for @ageInMonths.
  ///
  /// In en, this message translates to:
  /// **'Age (months)'**
  String get ageInMonths;

  /// No description provided for @breed.
  ///
  /// In en, this message translates to:
  /// **'Breed'**
  String get breed;

  /// No description provided for @color.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get color;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @temperament.
  ///
  /// In en, this message translates to:
  /// **'Temperament'**
  String get temperament;

  /// No description provided for @vaccinated.
  ///
  /// In en, this message translates to:
  /// **'Vaccinated'**
  String get vaccinated;

  /// No description provided for @neutered.
  ///
  /// In en, this message translates to:
  /// **'Neutered'**
  String get neutered;

  /// No description provided for @dewormed.
  ///
  /// In en, this message translates to:
  /// **'Dewormed'**
  String get dewormed;

  /// No description provided for @goodWithKids.
  ///
  /// In en, this message translates to:
  /// **'Children'**
  String get goodWithKids;

  /// No description provided for @goodWithDogs.
  ///
  /// In en, this message translates to:
  /// **'Dogs'**
  String get goodWithDogs;

  /// No description provided for @goodWithCats.
  ///
  /// In en, this message translates to:
  /// **'Cats'**
  String get goodWithCats;

  /// No description provided for @specialNeeds.
  ///
  /// In en, this message translates to:
  /// **'Special needs'**
  String get specialNeeds;

  /// No description provided for @healthTitle.
  ///
  /// In en, this message translates to:
  /// **'Health'**
  String get healthTitle;

  /// No description provided for @getsAlongWith.
  ///
  /// In en, this message translates to:
  /// **'Gets along with'**
  String get getsAlongWith;

  /// No description provided for @rescuedBy.
  ///
  /// In en, this message translates to:
  /// **'Cared for by'**
  String get rescuedBy;

  /// No description provided for @noAnimals.
  ///
  /// In en, this message translates to:
  /// **'No animals found'**
  String get noAnimals;

  /// No description provided for @noOrganizations.
  ///
  /// In en, this message translates to:
  /// **'No ONGs found'**
  String get noOrganizations;

  /// No description provided for @noClinics.
  ///
  /// In en, this message translates to:
  /// **'No clinics found'**
  String get noClinics;

  /// No description provided for @adoptCta.
  ///
  /// In en, this message translates to:
  /// **'I want to adopt'**
  String get adoptCta;

  /// No description provided for @adoptSoonTitle.
  ///
  /// In en, this message translates to:
  /// **'Supervised adoption is coming'**
  String get adoptSoonTitle;

  /// No description provided for @adoptSoonBody.
  ///
  /// In en, this message translates to:
  /// **'Soon you will be able to send your adoption request here, and the ONG will guide you through each step.'**
  String get adoptSoonBody;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @statusPending.
  ///
  /// In en, this message translates to:
  /// **'Waiting for approval'**
  String get statusPending;

  /// No description provided for @statusApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get statusApproved;

  /// No description provided for @statusRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get statusRejected;

  /// No description provided for @statusAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get statusAvailable;

  /// No description provided for @statusInProcess.
  ///
  /// In en, this message translates to:
  /// **'In adoption process'**
  String get statusInProcess;

  /// No description provided for @statusAdopted.
  ///
  /// In en, this message translates to:
  /// **'Adopted'**
  String get statusAdopted;

  /// No description provided for @statusArchived.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get statusArchived;

  /// No description provided for @verified.
  ///
  /// In en, this message translates to:
  /// **'Verified ONG'**
  String get verified;

  /// No description provided for @pixKey.
  ///
  /// In en, this message translates to:
  /// **'PIX key'**
  String get pixKey;

  /// No description provided for @copyPix.
  ///
  /// In en, this message translates to:
  /// **'Copy PIX key'**
  String get copyPix;

  /// No description provided for @copied.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get copied;

  /// No description provided for @website.
  ///
  /// In en, this message translates to:
  /// **'Website'**
  String get website;

  /// No description provided for @instagram.
  ///
  /// In en, this message translates to:
  /// **'Instagram'**
  String get instagram;

  /// No description provided for @address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address;

  /// No description provided for @whatsapp.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp'**
  String get whatsapp;

  /// No description provided for @document.
  ///
  /// In en, this message translates to:
  /// **'CNPJ'**
  String get document;

  /// No description provided for @crmv.
  ///
  /// In en, this message translates to:
  /// **'CRMV'**
  String get crmv;

  /// No description provided for @logo.
  ///
  /// In en, this message translates to:
  /// **'Logo'**
  String get logo;

  /// No description provided for @chooseLogo.
  ///
  /// In en, this message translates to:
  /// **'Choose logo'**
  String get chooseLogo;

  /// No description provided for @openingHours.
  ///
  /// In en, this message translates to:
  /// **'Opening hours'**
  String get openingHours;

  /// No description provided for @services.
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get services;

  /// No description provided for @emergency24h.
  ///
  /// In en, this message translates to:
  /// **'24h emergency'**
  String get emergency24h;

  /// No description provided for @socialPrice.
  ///
  /// In en, this message translates to:
  /// **'Social price'**
  String get socialPrice;

  /// No description provided for @call.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get call;

  /// No description provided for @openWhatsapp.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp'**
  String get openWhatsapp;

  /// No description provided for @couldNotOpen.
  ///
  /// In en, this message translates to:
  /// **'Could not open the link'**
  String get couldNotOpen;

  /// No description provided for @orgPendingInfo.
  ///
  /// In en, this message translates to:
  /// **'Your ONG is waiting for approval. You can already prepare your animals; they appear to the public after approval.'**
  String get orgPendingInfo;

  /// No description provided for @orgRejectedInfo.
  ///
  /// In en, this message translates to:
  /// **'Your ONG was not approved. Fix the data and save again.'**
  String get orgRejectedInfo;

  /// No description provided for @orgApprovedInfo.
  ///
  /// In en, this message translates to:
  /// **'Your ONG is approved and visible to everyone.'**
  String get orgApprovedInfo;

  /// No description provided for @clinicPendingInfo.
  ///
  /// In en, this message translates to:
  /// **'Your clinic is waiting for approval. It appears to the public after approval.'**
  String get clinicPendingInfo;

  /// No description provided for @clinicRejectedInfo.
  ///
  /// In en, this message translates to:
  /// **'Your clinic was not approved. Fix the data and save again.'**
  String get clinicRejectedInfo;

  /// No description provided for @clinicApprovedInfo.
  ///
  /// In en, this message translates to:
  /// **'Your clinic is approved and visible to everyone.'**
  String get clinicApprovedInfo;

  /// No description provided for @reason.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get reason;

  /// No description provided for @completeOrgProfile.
  ///
  /// In en, this message translates to:
  /// **'Complete your ONG profile first. Then you can register animals.'**
  String get completeOrgProfile;

  /// No description provided for @newAnimal.
  ///
  /// In en, this message translates to:
  /// **'New animal'**
  String get newAnimal;

  /// No description provided for @editAnimal.
  ///
  /// In en, this message translates to:
  /// **'Edit animal'**
  String get editAnimal;

  /// No description provided for @photos.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get photos;

  /// No description provided for @addPhotos.
  ///
  /// In en, this message translates to:
  /// **'Add photos'**
  String get addPhotos;

  /// No description provided for @photosHint.
  ///
  /// In en, this message translates to:
  /// **'Up to 8 photos. The first one is the cover.'**
  String get photosHint;

  /// No description provided for @makeCover.
  ///
  /// In en, this message translates to:
  /// **'Make cover'**
  String get makeCover;

  /// No description provided for @removePhoto.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get removePhoto;

  /// No description provided for @cover.
  ///
  /// In en, this message translates to:
  /// **'Cover'**
  String get cover;

  /// No description provided for @archive.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get archive;

  /// No description provided for @archiveTitle.
  ///
  /// In en, this message translates to:
  /// **'Archive this animal?'**
  String get archiveTitle;

  /// No description provided for @archiveMessage.
  ///
  /// In en, this message translates to:
  /// **'{name} will no longer appear to the public.'**
  String archiveMessage(String name);

  /// No description provided for @archived.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get archived;

  /// No description provided for @noMyAnimals.
  ///
  /// In en, this message translates to:
  /// **'You have not registered animals yet'**
  String get noMyAnimals;

  /// No description provided for @profileSaved.
  ///
  /// In en, this message translates to:
  /// **'Profile saved'**
  String get profileSaved;

  /// No description provided for @saving.
  ///
  /// In en, this message translates to:
  /// **'Saving...'**
  String get saving;

  /// No description provided for @tooManyPhotos.
  ///
  /// In en, this message translates to:
  /// **'Maximum of 8 photos'**
  String get tooManyPhotos;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @notInformed.
  ///
  /// In en, this message translates to:
  /// **'Not informed'**
  String get notInformed;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @serverAddress.
  ///
  /// In en, this message translates to:
  /// **'Server address'**
  String get serverAddress;

  /// No description provided for @serverAddressHint.
  ///
  /// In en, this message translates to:
  /// **'Address of the CustoAmigo API, for example http://192.168.1.3:8180'**
  String get serverAddressHint;

  /// No description provided for @serverAddressNote.
  ///
  /// In en, this message translates to:
  /// **'Use the API address (the port of the API, not the port of the app web page).'**
  String get serverAddressNote;

  /// No description provided for @testConnection.
  ///
  /// In en, this message translates to:
  /// **'Test connection'**
  String get testConnection;

  /// No description provided for @connectionOk.
  ///
  /// In en, this message translates to:
  /// **'Connected to the CustoAmigo server'**
  String get connectionOk;

  /// No description provided for @connectionUnreachable.
  ///
  /// In en, this message translates to:
  /// **'Could not reach this address. Check the IP, the port and the Wi-Fi.'**
  String get connectionUnreachable;

  /// No description provided for @connectionNotApi.
  ///
  /// In en, this message translates to:
  /// **'This address answers, but it is not the CustoAmigo API. Check the port.'**
  String get connectionNotApi;

  /// No description provided for @invalidServerUrl.
  ///
  /// In en, this message translates to:
  /// **'Enter an address like http://192.168.1.3:8180'**
  String get invalidServerUrl;

  /// No description provided for @saveServer.
  ///
  /// In en, this message translates to:
  /// **'Save address'**
  String get saveServer;

  /// No description provided for @saveAnyway.
  ///
  /// In en, this message translates to:
  /// **'Save anyway'**
  String get saveAnyway;

  /// No description provided for @restoreDefault.
  ///
  /// In en, this message translates to:
  /// **'Restore default'**
  String get restoreDefault;

  /// No description provided for @defaultServerIs.
  ///
  /// In en, this message translates to:
  /// **'Default: {url}'**
  String defaultServerIs(String url);

  /// No description provided for @serverChanged.
  ///
  /// In en, this message translates to:
  /// **'Server changed. Sign in again.'**
  String get serverChanged;

  /// No description provided for @testing.
  ///
  /// In en, this message translates to:
  /// **'Testing...'**
  String get testing;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es', 'pt'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
