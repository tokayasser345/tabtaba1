import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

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
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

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
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en')
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Tabtaba'**
  String get appName;

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to your\naccount'**
  String get loginTitle;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Log in to access your account to continue your journey towards mental health'**
  String get loginSubtitle;

  /// No description provided for @loginEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'tabtaba Email Address'**
  String get loginEmailLabel;

  /// No description provided for @loginEmailHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get loginEmailHint;

  /// No description provided for @loginPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get loginPasswordLabel;

  /// No description provided for @loginPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'••••••••••'**
  String get loginPasswordHint;

  /// No description provided for @loginForgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get loginForgotPassword;

  /// No description provided for @loginOrSignInWith.
  ///
  /// In en, this message translates to:
  /// **'Or sign in with'**
  String get loginOrSignInWith;

  /// No description provided for @loginDontHaveAccountPrefix.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account, '**
  String get loginDontHaveAccountPrefix;

  /// No description provided for @loginSignUp.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get loginSignUp;

  /// No description provided for @loginIAgreeWithPrefix.
  ///
  /// In en, this message translates to:
  /// **'I Agree with '**
  String get loginIAgreeWithPrefix;

  /// No description provided for @loginTermsOfService.
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get loginTermsOfService;

  /// No description provided for @loginAnd.
  ///
  /// In en, this message translates to:
  /// **' and '**
  String get loginAnd;

  /// No description provided for @loginPrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get loginPrivacyPolicy;

  /// No description provided for @loginContinueButton.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get loginContinueButton;

  /// No description provided for @loginFillEmailAndPassword.
  ///
  /// In en, this message translates to:
  /// **'Please enter email and password'**
  String get loginFillEmailAndPassword;

  /// No description provided for @patientHomeMoodVibe.
  ///
  /// In en, this message translates to:
  /// **'Mood Vibe'**
  String get patientHomeMoodVibe;

  /// No description provided for @patientHomeDailyStreak.
  ///
  /// In en, this message translates to:
  /// **'Daily Streak'**
  String get patientHomeDailyStreak;

  /// No description provided for @patientHomeMeditation.
  ///
  /// In en, this message translates to:
  /// **'Meditation'**
  String get patientHomeMeditation;

  /// No description provided for @patientHomeDaysUnit.
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get patientHomeDaysUnit;

  /// No description provided for @patientHomeMinsUnit.
  ///
  /// In en, this message translates to:
  /// **'mins'**
  String get patientHomeMinsUnit;

  /// No description provided for @patientHomeWellnessSnapshot.
  ///
  /// In en, this message translates to:
  /// **'Wellness Snapshot'**
  String get patientHomeWellnessSnapshot;

  /// No description provided for @patientHomeMoodAvg.
  ///
  /// In en, this message translates to:
  /// **'Mood avg'**
  String get patientHomeMoodAvg;

  /// No description provided for @patientHomeEntries.
  ///
  /// In en, this message translates to:
  /// **'Entries'**
  String get patientHomeEntries;

  /// No description provided for @patientHomeExploreLibrary.
  ///
  /// In en, this message translates to:
  /// **'Explore Library'**
  String get patientHomeExploreLibrary;

  /// No description provided for @patientHomeMoodDepressed.
  ///
  /// In en, this message translates to:
  /// **'DEPRESSED'**
  String get patientHomeMoodDepressed;

  /// No description provided for @patientHomeMoodSad.
  ///
  /// In en, this message translates to:
  /// **'SAD'**
  String get patientHomeMoodSad;

  /// No description provided for @patientHomeMoodNeutral.
  ///
  /// In en, this message translates to:
  /// **'NEUTRAL'**
  String get patientHomeMoodNeutral;

  /// No description provided for @patientHomeMoodHappy.
  ///
  /// In en, this message translates to:
  /// **'HAPPY'**
  String get patientHomeMoodHappy;

  /// No description provided for @myProfile.
  ///
  /// In en, this message translates to:
  /// **'My Profile'**
  String get myProfile;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get fullName;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @moodVibe.
  ///
  /// In en, this message translates to:
  /// **'Mood Vibe'**
  String get moodVibe;

  /// No description provided for @streak.
  ///
  /// In en, this message translates to:
  /// **'Streak'**
  String get streak;

  /// No description provided for @meditation.
  ///
  /// In en, this message translates to:
  /// **'Meditation'**
  String get meditation;

  /// No description provided for @wellnessSnapshot.
  ///
  /// In en, this message translates to:
  /// **'Wellness Snapshot'**
  String get wellnessSnapshot;

  /// No description provided for @exploreLibrary.
  ///
  /// In en, this message translates to:
  /// **'Explore Library'**
  String get exploreLibrary;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @notification.
  ///
  /// In en, this message translates to:
  /// **'Notification'**
  String get notification;

  /// No description provided for @privacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get privacy;

  /// No description provided for @help.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get help;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get editProfile;

  /// No description provided for @profileUpdated.
  ///
  /// In en, this message translates to:
  /// **'Profile Updated'**
  String get profileUpdated;

  /// No description provided for @tapToChangePhoto.
  ///
  /// In en, this message translates to:
  /// **'Tap To Change Photo'**
  String get tapToChangePhoto;

  /// No description provided for @dailyStreak.
  ///
  /// In en, this message translates to:
  /// **'Daily Streak'**
  String get dailyStreak;

  /// No description provided for @days.
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get days;

  /// No description provided for @mins.
  ///
  /// In en, this message translates to:
  /// **'Mins'**
  String get mins;

  /// No description provided for @depressed.
  ///
  /// In en, this message translates to:
  /// **'Depressed'**
  String get depressed;

  /// No description provided for @sad.
  ///
  /// In en, this message translates to:
  /// **'Sad'**
  String get sad;

  /// No description provided for @neutral.
  ///
  /// In en, this message translates to:
  /// **'Neutral'**
  String get neutral;

  /// No description provided for @happy.
  ///
  /// In en, this message translates to:
  /// **'Happy'**
  String get happy;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @calendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get calendar;

  /// No description provided for @sessions.
  ///
  /// In en, this message translates to:
  /// **'Sessions'**
  String get sessions;

  /// No description provided for @chat.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get chat;

  /// No description provided for @relax.
  ///
  /// In en, this message translates to:
  /// **'Relax'**
  String get relax;

  /// No description provided for @stats.
  ///
  /// In en, this message translates to:
  /// **'Stats'**
  String get stats;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @schedule.
  ///
  /// In en, this message translates to:
  /// **'Schedule'**
  String get schedule;

  /// No description provided for @messages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get messages;

  /// No description provided for @earnings.
  ///
  /// In en, this message translates to:
  /// **'Earnings'**
  String get earnings;

  /// No description provided for @moodTracking.
  ///
  /// In en, this message translates to:
  /// **'Mood Tracking'**
  String get moodTracking;

  /// No description provided for @positiveVibes.
  ///
  /// In en, this message translates to:
  /// **'Positive Vibes'**
  String get positiveVibes;

  /// No description provided for @weeklyChart.
  ///
  /// In en, this message translates to:
  /// **'Weekly Chart'**
  String get weeklyChart;

  /// No description provided for @explore.
  ///
  /// In en, this message translates to:
  /// **'Explore'**
  String get explore;

  /// No description provided for @knowledgeLibrary.
  ///
  /// In en, this message translates to:
  /// **'Knowledge Library'**
  String get knowledgeLibrary;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @light.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get light;

  /// No description provided for @dark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get dark;

  /// No description provided for @system.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get system;

  /// No description provided for @englishUs.
  ///
  /// In en, this message translates to:
  /// **'English (US)'**
  String get englishUs;

  /// No description provided for @txt.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get txt;

  /// No description provided for @appointment.
  ///
  /// In en, this message translates to:
  /// **'Appointment'**
  String get appointment;

  /// No description provided for @availableTime.
  ///
  /// In en, this message translates to:
  /// **'Available Time'**
  String get availableTime;

  /// No description provided for @reminderMeBefore.
  ///
  /// In en, this message translates to:
  /// **'Reminder Me Before'**
  String get reminderMeBefore;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @paymentMethod.
  ///
  /// In en, this message translates to:
  /// **'Payment Method'**
  String get paymentMethod;

  /// No description provided for @creditDebitCard.
  ///
  /// In en, this message translates to:
  /// **'Credit / Debit Card'**
  String get creditDebitCard;

  /// No description provided for @digitalWallet.
  ///
  /// In en, this message translates to:
  /// **'Digital Wallet'**
  String get digitalWallet;

  /// No description provided for @continueText.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueText;

  /// No description provided for @checkout.
  ///
  /// In en, this message translates to:
  /// **'Checkout'**
  String get checkout;

  /// No description provided for @orderSummary.
  ///
  /// In en, this message translates to:
  /// **'Order Summary'**
  String get orderSummary;

  /// No description provided for @amountDue.
  ///
  /// In en, this message translates to:
  /// **'Amount Due'**
  String get amountDue;

  /// No description provided for @egp.
  ///
  /// In en, this message translates to:
  /// **'Egp'**
  String get egp;

  /// No description provided for @privacySecurity.
  ///
  /// In en, this message translates to:
  /// **'Privacy & Security'**
  String get privacySecurity;

  /// No description provided for @accountPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Account Privacy'**
  String get accountPrivacy;

  /// No description provided for @privateProfile.
  ///
  /// In en, this message translates to:
  /// **'Private Profile'**
  String get privateProfile;

  /// No description provided for @dataSharing.
  ///
  /// In en, this message translates to:
  /// **'Data Sharing'**
  String get dataSharing;

  /// No description provided for @dataSecurity.
  ///
  /// In en, this message translates to:
  /// **'Data Security'**
  String get dataSecurity;

  /// No description provided for @accountSafety.
  ///
  /// In en, this message translates to:
  /// **'Account Safety'**
  String get accountSafety;

  /// No description provided for @helpSupport.
  ///
  /// In en, this message translates to:
  /// **'Help & Support'**
  String get helpSupport;

  /// No description provided for @whatIsMyDashboard.
  ///
  /// In en, this message translates to:
  /// **'What Is My Dashboard?'**
  String get whatIsMyDashboard;

  /// No description provided for @howToAccessMyHistory.
  ///
  /// In en, this message translates to:
  /// **'How To Access My History?'**
  String get howToAccessMyHistory;

  /// No description provided for @howToUseTheKnowledgeZone.
  ///
  /// In en, this message translates to:
  /// **'How To Use The Knowledge Zone?'**
  String get howToUseTheKnowledgeZone;

  /// No description provided for @howToMessageMyTherapist.
  ///
  /// In en, this message translates to:
  /// **'How To Message My Therapist?'**
  String get howToMessageMyTherapist;

  /// No description provided for @stillNeedHelp.
  ///
  /// In en, this message translates to:
  /// **'Still Need Help?'**
  String get stillNeedHelp;

  /// No description provided for @wasThisHelpful.
  ///
  /// In en, this message translates to:
  /// **'Was This Helpful?'**
  String get wasThisHelpful;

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

  /// No description provided for @addCard.
  ///
  /// In en, this message translates to:
  /// **'Add Card'**
  String get addCard;

  /// No description provided for @cardNumber.
  ///
  /// In en, this message translates to:
  /// **'Card Number'**
  String get cardNumber;

  /// No description provided for @cardHolderName.
  ///
  /// In en, this message translates to:
  /// **'Card Holder Name'**
  String get cardHolderName;

  /// No description provided for @expiryDate.
  ///
  /// In en, this message translates to:
  /// **'Expiry Date'**
  String get expiryDate;

  /// No description provided for @cvv.
  ///
  /// In en, this message translates to:
  /// **'Cvv'**
  String get cvv;

  /// No description provided for @cardSaved.
  ///
  /// In en, this message translates to:
  /// **'Card Saved!'**
  String get cardSaved;

  /// No description provided for @yourCardHasBeenSavedSecurely.
  ///
  /// In en, this message translates to:
  /// **'Your Card Has Been Saved Securely.'**
  String get yourCardHasBeenSavedSecurely;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @selectPaymentMethod.
  ///
  /// In en, this message translates to:
  /// **'Select Payment Method'**
  String get selectPaymentMethod;

  /// No description provided for @vodafoneCash.
  ///
  /// In en, this message translates to:
  /// **'Vodafone Cash'**
  String get vodafoneCash;

  /// No description provided for @fawry.
  ///
  /// In en, this message translates to:
  /// **'Fawry'**
  String get fawry;

  /// No description provided for @payWithVodafoneCash.
  ///
  /// In en, this message translates to:
  /// **'Pay With Vodafone Cash'**
  String get payWithVodafoneCash;

  /// No description provided for @walletPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Wallet Phone Number'**
  String get walletPhoneNumber;

  /// No description provided for @howItWorks.
  ///
  /// In en, this message translates to:
  /// **'How It Works'**
  String get howItWorks;

  /// No description provided for @payNow.
  ///
  /// In en, this message translates to:
  /// **'Pay Now'**
  String get payNow;

  /// No description provided for @fawryPayReference.
  ///
  /// In en, this message translates to:
  /// **'Fawry Pay Reference'**
  String get fawryPayReference;

  /// No description provided for @generatedReferenceCode.
  ///
  /// In en, this message translates to:
  /// **'Generated Reference Code'**
  String get generatedReferenceCode;

  /// No description provided for @copyCode.
  ///
  /// In en, this message translates to:
  /// **'Copy Code'**
  String get copyCode;

  /// No description provided for @validity.
  ///
  /// In en, this message translates to:
  /// **'Validity'**
  String get validity;

  /// No description provided for @validFor48Hours.
  ///
  /// In en, this message translates to:
  /// **'Valid For 48 Hours'**
  String get validFor48Hours;

  /// No description provided for @paymentInstructions.
  ///
  /// In en, this message translates to:
  /// **'Payment Instructions'**
  String get paymentInstructions;

  /// No description provided for @instantConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Instant Confirmation'**
  String get instantConfirmation;

  /// No description provided for @aboutTheDoctor.
  ///
  /// In en, this message translates to:
  /// **'About The Doctor'**
  String get aboutTheDoctor;

  /// No description provided for @specialties.
  ///
  /// In en, this message translates to:
  /// **'Specialties'**
  String get specialties;

  /// No description provided for @availableSlots.
  ///
  /// In en, this message translates to:
  /// **'Available Slots'**
  String get availableSlots;

  /// No description provided for @viewCalendar.
  ///
  /// In en, this message translates to:
  /// **'View Calendar'**
  String get viewCalendar;

  /// No description provided for @bookAppointment.
  ///
  /// In en, this message translates to:
  /// **'Book Appointment'**
  String get bookAppointment;

  /// No description provided for @session.
  ///
  /// In en, this message translates to:
  /// **'Session'**
  String get session;

  /// No description provided for @tapToStart.
  ///
  /// In en, this message translates to:
  /// **'Tap To Start'**
  String get tapToStart;

  /// No description provided for @success.
  ///
  /// In en, this message translates to:
  /// **'Success!'**
  String get success;

  /// No description provided for @sessionBooked.
  ///
  /// In en, this message translates to:
  /// **'Session Booked!'**
  String get sessionBooked;

  /// No description provided for @goToHome.
  ///
  /// In en, this message translates to:
  /// **'Go To Home'**
  String get goToHome;

  /// No description provided for @addToCalendar.
  ///
  /// In en, this message translates to:
  /// **'Add To Calendar'**
  String get addToCalendar;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @sessionReminders.
  ///
  /// In en, this message translates to:
  /// **'Session Reminders'**
  String get sessionReminders;

  /// No description provided for @moodTrackingUpdates.
  ///
  /// In en, this message translates to:
  /// **'Mood Tracking Updates'**
  String get moodTrackingUpdates;

  /// No description provided for @therapistMessages.
  ///
  /// In en, this message translates to:
  /// **'Therapist Messages'**
  String get therapistMessages;

  /// No description provided for @userName.
  ///
  /// In en, this message translates to:
  /// **'User Name'**
  String get userName;

  /// No description provided for @newContentAlerts.
  ///
  /// In en, this message translates to:
  /// **'New Content Alerts'**
  String get newContentAlerts;

  /// No description provided for @personalizedTips.
  ///
  /// In en, this message translates to:
  /// **'Personalized Tips'**
  String get personalizedTips;

  /// No description provided for @boxBreathing.
  ///
  /// In en, this message translates to:
  /// **'Box Breathing'**
  String get boxBreathing;

  /// No description provided for @selfcompassionMeditation.
  ///
  /// In en, this message translates to:
  /// **'Self-Compassion Meditation'**
  String get selfcompassionMeditation;

  /// No description provided for @calmNatureSounds.
  ///
  /// In en, this message translates to:
  /// **'Calm Nature Sounds'**
  String get calmNatureSounds;

  /// No description provided for @dailyJournal.
  ///
  /// In en, this message translates to:
  /// **'Daily Journal'**
  String get dailyJournal;

  /// No description provided for @txt5MinSession.
  ///
  /// In en, this message translates to:
  /// **'5 Min Session'**
  String get txt5MinSession;

  /// No description provided for @txt10MinSession.
  ///
  /// In en, this message translates to:
  /// **'10 Min Session'**
  String get txt10MinSession;

  /// No description provided for @txt20MinSession.
  ///
  /// In en, this message translates to:
  /// **'20 Min Session'**
  String get txt20MinSession;

  /// No description provided for @openEntry.
  ///
  /// In en, this message translates to:
  /// **'Open Entry'**
  String get openEntry;

  /// No description provided for @start.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get start;

  /// No description provided for @now.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get now;

  /// No description provided for @pleaseSelectTimeAndReminder.
  ///
  /// In en, this message translates to:
  /// **'Please Select Time And Reminder'**
  String get pleaseSelectTimeAndReminder;

  /// No description provided for @thankYou.
  ///
  /// In en, this message translates to:
  /// **'Thank You!'**
  String get thankYou;

  /// No description provided for @yourAppointmentSuccessful.
  ///
  /// In en, this message translates to:
  /// **'Your Appointment Successful'**
  String get yourAppointmentSuccessful;

  /// No description provided for @youBookedAnAppointmentWith.
  ///
  /// In en, this message translates to:
  /// **'You Booked An Appointment With'**
  String get youBookedAnAppointmentWith;

  /// No description provided for @on.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get on;

  /// No description provided for @at.
  ///
  /// In en, this message translates to:
  /// **'At'**
  String get at;

  /// No description provided for @mo.
  ///
  /// In en, this message translates to:
  /// **'Mo'**
  String get mo;

  /// No description provided for @tu.
  ///
  /// In en, this message translates to:
  /// **'Tu'**
  String get tu;

  /// No description provided for @we.
  ///
  /// In en, this message translates to:
  /// **'We'**
  String get we;

  /// No description provided for @th.
  ///
  /// In en, this message translates to:
  /// **'Th'**
  String get th;

  /// No description provided for @fr.
  ///
  /// In en, this message translates to:
  /// **'Fr'**
  String get fr;

  /// No description provided for @sa.
  ///
  /// In en, this message translates to:
  /// **'Sa'**
  String get sa;

  /// No description provided for @su.
  ///
  /// In en, this message translates to:
  /// **'Su'**
  String get su;

  /// No description provided for @mon.
  ///
  /// In en, this message translates to:
  /// **'Mon'**
  String get mon;

  /// No description provided for @tue.
  ///
  /// In en, this message translates to:
  /// **'Tue'**
  String get tue;

  /// No description provided for @wed.
  ///
  /// In en, this message translates to:
  /// **'Wed'**
  String get wed;

  /// No description provided for @thu.
  ///
  /// In en, this message translates to:
  /// **'Thu'**
  String get thu;

  /// No description provided for @fri.
  ///
  /// In en, this message translates to:
  /// **'Fri'**
  String get fri;

  /// No description provided for @sat.
  ///
  /// In en, this message translates to:
  /// **'Sat'**
  String get sat;

  /// No description provided for @sun.
  ///
  /// In en, this message translates to:
  /// **'Sun'**
  String get sun;

  /// No description provided for @txt30Minit.
  ///
  /// In en, this message translates to:
  /// **'30 Minit'**
  String get txt30Minit;

  /// No description provided for @txt40Minit.
  ///
  /// In en, this message translates to:
  /// **'40 Minit'**
  String get txt40Minit;

  /// No description provided for @txt25Minit.
  ///
  /// In en, this message translates to:
  /// **'25 Minit'**
  String get txt25Minit;

  /// No description provided for @txt10Minit.
  ///
  /// In en, this message translates to:
  /// **'10 Minit'**
  String get txt10Minit;

  /// No description provided for @txt35Minit.
  ///
  /// In en, this message translates to:
  /// **'35 Minit'**
  String get txt35Minit;

  /// No description provided for @thisWeek.
  ///
  /// In en, this message translates to:
  /// **'This Week'**
  String get thisWeek;

  /// No description provided for @psychiatrist.
  ///
  /// In en, this message translates to:
  /// **'Psychiatrist'**
  String get psychiatrist;

  /// No description provided for @reviews.
  ///
  /// In en, this message translates to:
  /// **'Reviews'**
  String get reviews;

  /// No description provided for @patientMatch.
  ///
  /// In en, this message translates to:
  /// **'Patient Match'**
  String get patientMatch;

  /// No description provided for @youMatch.
  ///
  /// In en, this message translates to:
  /// **'You Match'**
  String get youMatch;

  /// No description provided for @min.
  ///
  /// In en, this message translates to:
  /// **'Min'**
  String get min;

  /// No description provided for @date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// No description provided for @time.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get time;

  /// No description provided for @sessionBookedSuccessDesc.
  ///
  /// In en, this message translates to:
  /// **'Your Session Is Booked Successfully.\nWe\'Ve Sent A Confirmation To Your Email.'**
  String get sessionBookedSuccessDesc;

  /// No description provided for @allSpecialists.
  ///
  /// In en, this message translates to:
  /// **'All Specialists'**
  String get allSpecialists;

  /// No description provided for @anxiety.
  ///
  /// In en, this message translates to:
  /// **'Anxiety'**
  String get anxiety;

  /// No description provided for @depression.
  ///
  /// In en, this message translates to:
  /// **'Depression'**
  String get depression;

  /// No description provided for @adhd.
  ///
  /// In en, this message translates to:
  /// **'Adhd'**
  String get adhd;

  /// No description provided for @ocd.
  ///
  /// In en, this message translates to:
  /// **'Ocd'**
  String get ocd;

  /// No description provided for @viewProfile.
  ///
  /// In en, this message translates to:
  /// **'View Profile'**
  String get viewProfile;

  /// No description provided for @searchByNameOrCondition.
  ///
  /// In en, this message translates to:
  /// **'Search By Name Or Condition...'**
  String get searchByNameOrCondition;

  /// No description provided for @moodAvg.
  ///
  /// In en, this message translates to:
  /// **'Mood Avg'**
  String get moodAvg;

  /// No description provided for @entries.
  ///
  /// In en, this message translates to:
  /// **'Entries'**
  String get entries;

  /// No description provided for @areSureLogout.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to logout?'**
  String get areSureLogout;

  /// No description provided for @cancelText.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancelText;

  /// No description provided for @okText.
  ///
  /// In en, this message translates to:
  /// **'Ok'**
  String get okText;

  /// No description provided for @microphonePermission.
  ///
  /// In en, this message translates to:
  /// **'Microphone permission required'**
  String get microphonePermission;

  /// No description provided for @resetFilters.
  ///
  /// In en, this message translates to:
  /// **'Reset Filters'**
  String get resetFilters;

  /// No description provided for @noSpecialistsFound.
  ///
  /// In en, this message translates to:
  /// **'No Specialists Found'**
  String get noSpecialistsFound;

  /// No description provided for @noSpecialistsDesc.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t find any therapists matching your current search or filters.'**
  String get noSpecialistsDesc;

  /// No description provided for @noMoodData.
  ///
  /// In en, this message translates to:
  /// **'No mood data yet'**
  String get noMoodData;

  /// No description provided for @noWeeklyData.
  ///
  /// In en, this message translates to:
  /// **'No weekly data'**
  String get noWeeklyData;

  /// No description provided for @noDataYet.
  ///
  /// In en, this message translates to:
  /// **'No data yet'**
  String get noDataYet;

  /// No description provided for @bookAppointmentCaps.
  ///
  /// In en, this message translates to:
  /// **'BOOK APPOINTMENT'**
  String get bookAppointmentCaps;

  /// No description provided for @therapistsList.
  ///
  /// In en, this message translates to:
  /// **'Therapists'**
  String get therapistsList;

  /// No description provided for @talkToAiAssistant.
  ///
  /// In en, this message translates to:
  /// **'Talk to AI Assistant'**
  String get talkToAiAssistant;

  /// No description provided for @activities.
  ///
  /// In en, this message translates to:
  /// **'Activities'**
  String get activities;

  /// No description provided for @avgMood.
  ///
  /// In en, this message translates to:
  /// **'Avg Mood'**
  String get avgMood;

  /// No description provided for @doneUnit.
  ///
  /// In en, this message translates to:
  /// **'done'**
  String get doneUnit;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar': return AppLocalizationsAr();
    case 'en': return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
