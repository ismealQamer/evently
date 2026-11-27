// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get personalizeExperienceTitle => 'خصص تجربتك';

  @override
  String get personalizeExperienceDescription =>
      'اختر المظهر واللغة المفضلة لديك للبدء بتجربة مريحة ومخصصة تناسب أسلوبك.';

  @override
  String get language => 'اللغة';

  @override
  String get english => 'الإنجليزية';

  @override
  String get arabic => 'العربية';

  @override
  String get theme => 'المظهر';

  @override
  String get letsStart => 'لنبدأ';

  @override
  String get loginTitle => 'تسجيل الدخول إلى حسابك';

  @override
  String get createAccountTitle => 'إنشاء حسابك';

  @override
  String get forgetPasswordTitle => 'نسيت كلمة المرور';

  @override
  String get enterName => 'أدخل اسمك';

  @override
  String get enterEmail => 'أدخل بريدك الإلكتروني';

  @override
  String get enterPassword => 'أدخل كلمة المرور';

  @override
  String get confirmPassword => 'تأكيد كلمة المرور';

  @override
  String get forgetPasswordQuestion => 'هل نسيت كلمة المرور؟';

  @override
  String get login => 'تسجيل الدخول';

  @override
  String get signUp => 'إنشاء حساب';

  @override
  String get resetPassword => 'إعادة تعيين كلمة المرور';

  @override
  String get orDivider => 'أو';

  @override
  String get loginWithGoogle => 'تسجيل الدخول باستخدام Google';

  @override
  String get signUpWithGoogle => 'إنشاء حساب باستخدام Google';

  @override
  String get dontHaveAccount => 'ليس لديك حساب؟';

  @override
  String get alreadyHaveAccount => 'هل لديك حساب بالفعل؟';

  @override
  String get nameRequired => 'الاسم مطلوب';

  @override
  String get invalidNameFormat => 'يرجى إدخال اسم صحيح (حروف ومسافات فقط)';

  @override
  String get emailRequired => 'البريد الإلكتروني مطلوب';

  @override
  String get invalidEmailFormat => 'يرجى إدخال بريد إلكتروني صحيح';

  @override
  String get passwordRequired => 'كلمة المرور مطلوبة';

  @override
  String get passwordInvalid =>
      'يجب ألا تقل كلمة المرور عن 8 أحرف وتحتوي على حرف كبير وحرف صغير ورقم ورمز خاص';

  @override
  String get confirmPasswordRequired => 'يرجى تأكيد كلمة المرور';

  @override
  String get passwordConfirmationMismatch => 'كلمتا المرور غير متطابقتين';
}
