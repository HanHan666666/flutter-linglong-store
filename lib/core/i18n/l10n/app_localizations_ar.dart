// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get a11yMirrorAddRepository => 'إضافة مستودع';

  @override
  String get a11yMirrorActions => 'إجراءات المستودع';

  @override
  String get a11yMirrorCopyDiagnostic => 'نسخ رسالة الخطأ';

  @override
  String get a11yMirrorConfirm => 'تأكيد';

  @override
  String get a11yMirrorCancel => 'إلغاء';

  @override
  String get a11yMirrorRepositories => 'قائمة إعدادات مرايا المستودعات';

  @override
  String get mirrorRegionTitle => 'منطقة المرآة';

  @override
  String get mirrorRegionAuto => 'تلقائي';

  @override
  String get mirrorRegionChina => 'الصين (CN)';

  @override
  String get mirrorRegionUnitedStates => 'الولايات المتحدة (US)';

  @override
  String get mirrorRegionEurope => 'أوروبا (EU)';

  @override
  String get mirrorRegionCustom => 'منطقة مخصصة';

  @override
  String get mirrorRegionCode => 'رمز المنطقة';

  @override
  String get mirrorRegionInvalid =>
      'استخدم حروفًا أو أرقامًا أو شرطات أو شرطات سفلية، بدءًا بحرف أو رقم.';

  @override
  String get mirrorConfigurationUnconfirmed =>
      'تم إرسال الإعدادات؛ لم يتم تأكيد الحالة بعد';

  @override
  String get mirrorStatusUnknown => 'حالة المرآة غير معروفة';

  @override
  String get mirrorCustomRegionTitle => 'تعيين منطقة المرآة';

  @override
  String a11yMirrorToggle(String repository) {
    return 'مفتاح المرآة للمستودع ⁨$repository⁩';
  }

  @override
  String a11yMirrorRegion(String repository) {
    return 'منطقة المرآة للمستودع ⁨$repository⁩';
  }

  @override
  String get a11yMirrorDiagnostic => 'تشخيص إعدادات المرآة';

  @override
  String get a11yAnalysisRefresh => 'تحديث';

  @override
  String get a11yAnalysisRetry => 'إعادة المحاولة';

  @override
  String get a11yAnalysisCopy => 'نسخ';

  @override
  String get a11yAnalysisSort => 'ترتيب الوحدات';

  @override
  String get a11yAnalysisVersion => 'الإصدار المثبت';

  @override
  String get analysisSpace => 'تحليل المساحة';

  @override
  String get analysisApp => 'المساحة والاعتماديات';

  @override
  String get analysisRepository => 'استخدام المستودع';

  @override
  String get analysisModulesTotal => 'إجمالي الوحدات المثبتة';

  @override
  String get analysisActual => 'تقدير موزع';

  @override
  String get analysisExclusive => 'حصري';

  @override
  String get analysisShared => 'مشترك';

  @override
  String get analysisLogical => 'منطقي';

  @override
  String get analysisDependencies => 'بيئة التشغيل';

  @override
  String get analysisEmpty => 'لا توجد بيانات تحليل';

  @override
  String get analysisSearch => 'البحث عن الوحدات';

  @override
  String get analysisSort => 'ترتيب الوحدات';

  @override
  String get analysisAllocationNotice =>
      'توزع الكتل المشتركة بين الوحدات. لا تمثل هذه القيم المساحة التي يمكن استعادتها بإلغاء التثبيت.';

  @override
  String get analysisInstalledVersion => 'الإصدار المثبت';

  @override
  String get analysisNoMatches => 'لا توجد وحدات مطابقة';

  @override
  String get analysisDescending => 'الأكبر أولاً';

  @override
  String get a11yAnalysisArea => 'تحليل المساحة';

  @override
  String get a11yAnalysisApp => 'المساحة والاعتماديات';

  @override
  String get appTitle => 'متجر تطبيقات Linglong (الإصدار المجتمعي)';

  @override
  String get linuxDesktopNameNightly =>
      'متجر تطبيقات Linglong (الإصدار المجتمعي) Nightly';

  @override
  String get linuxDesktopGenericName => 'متجر التطبيقات';

  @override
  String get linuxDesktopComment => 'تصفح تطبيقات Linglong وتثبيتها وإدارتها';

  @override
  String get linuxDesktopCommentNightly =>
      'إصدار Nightly لتصفح تطبيقات Linglong وتثبيتها وإدارتها';

  @override
  String get linuxDesktopKeywords => 'Linglong;متجر التطبيقات;تطبيقات;حزم;';

  @override
  String get linuxAppStreamDescription =>
      'متجر تطبيقات سطح المكتب لتصفح تطبيقات Linglong وتثبيتها وإدارتها.';

  @override
  String get recommend => 'مقترحات';

  @override
  String get allApps => 'كل التطبيقات';

  @override
  String get ranking => 'الترتيب';

  @override
  String get myApps => 'تطبيقاتي';

  @override
  String get update => 'تحديث';

  @override
  String get settings => 'الإعدادات';

  @override
  String get category => 'الفئات';

  @override
  String get office => 'مكتبية';

  @override
  String get system => 'النظام';

  @override
  String get develop => 'تطوير';

  @override
  String get entertainment => 'ترفيه';

  @override
  String get searchPlaceholder => 'ابحث هنا عن التطبيقات التي تريدها';

  @override
  String get search => 'بحث';

  @override
  String get refresh => 'تحديث';

  @override
  String get linglongRecommend => 'توصيات Linglong';

  @override
  String get loading => 'جارٍ التحميل...';

  @override
  String get installing => 'جارٍ التثبيت...';

  @override
  String get success => 'نجح';

  @override
  String get failed => 'فشل';

  @override
  String get cancel => 'إلغاء';

  @override
  String get noMoreData => 'لا توجد بيانات إضافية';

  @override
  String get install => 'تثبيت';

  @override
  String get uninstall => 'إلغاء التثبيت';

  @override
  String get open => 'فتح';

  @override
  String get update_action => 'تحديث';

  @override
  String get run => 'تشغيل';

  @override
  String get confirm => 'تأكيد';

  @override
  String get viewDetail => 'عرض التفاصيل';

  @override
  String get screenShots => 'لقطات الشاشة';

  @override
  String get versionSelect => 'اختيار الإصدار';

  @override
  String get versionNumber => 'رقم الإصدار';

  @override
  String get appType => 'نوع التطبيق';

  @override
  String get channel => 'القناة';

  @override
  String get mode => 'الوضع';

  @override
  String get repoSource => 'مصدر المستودع';

  @override
  String get fileSize => 'حجم الملف';

  @override
  String get downloadCount => 'عدد التنزيلات';

  @override
  String get operation => 'إجراء';

  @override
  String get linglongProcess => 'عمليات Linglong';

  @override
  String get baseSetting => 'الإعدادات الأساسية';

  @override
  String get about => 'حول';

  @override
  String get envMissing => 'لم يتم العثور على بيئة Linglong في النظام الحالي';

  @override
  String get envMissingDetail =>
      'لم يتم العثور على مكونات Linglong في النظام أو أن إصدارها قديم جدًا؛ يلزم تثبيتها قبل استخدام المتجر.';

  @override
  String get autoInstall => 'تثبيت تلقائي';

  @override
  String get manualInstall => 'تثبيت يدوي';

  @override
  String get recheck => 'إعادة الفحص';

  @override
  String get exitStore => 'الخروج من المتجر';

  @override
  String get errorNetwork => 'فشل الاتصال بالشبكة';

  @override
  String get errorNetworkDetail =>
      'يرجى التحقق من اتصال الشبكة ثم إعادة المحاولة';

  @override
  String get errorInstallFailed => 'فشل التثبيت';

  @override
  String get errorUninstallFailed => 'فشل إلغاء التثبيت';

  @override
  String get errorUpdateFailed => 'فشل التحديث';

  @override
  String get errorUnknown => 'خطأ غير معروف';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get downloading => 'جارٍ التنزيل...';

  @override
  String get downloadComplete => 'اكتمل التنزيل';

  @override
  String get installComplete => 'اكتمل التثبيت';

  @override
  String get uninstallComplete => 'اكتمل إلغاء التثبيت';

  @override
  String get updateComplete => 'اكتمل التحديث';

  @override
  String get noApps => 'لا توجد تطبيقات';

  @override
  String get noInstalledApps => 'لا توجد تطبيقات مثبتة';

  @override
  String get noInstalledAppsHint =>
      'لم تقم بتثبيت أي تطبيقات Linglong بعد، تصفح صفحة المقترحات';

  @override
  String get noUpdateApps => 'لا توجد تحديثات متاحة';

  @override
  String get version => 'الإصدار';

  @override
  String get size => 'الحجم';

  @override
  String get description => 'الوصف';

  @override
  String get developer => 'المطور';

  @override
  String get confirmDelete => 'تأكيد الحذف';

  @override
  String get confirmDeleteMessage =>
      'هل تريد بالتأكيد حذف هذا العنصر؟ لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get confirmUninstall => 'تأكيد إلغاء التثبيت';

  @override
  String get confirmUninstallMessage =>
      'هل تريد بالتأكيد إلغاء تثبيت هذا التطبيق؟';

  @override
  String get noData => 'لا توجد بيانات';

  @override
  String get noDataDescription => 'لا يوجد محتوى هنا بعد';

  @override
  String get pageNotFound => 'الصفحة غير موجودة';

  @override
  String get pageNotFoundDescription => 'عذرًا، الصفحة غير موجودة';

  @override
  String get backToHome => 'العودة إلى الصفحة الرئيسية';

  @override
  String get searchApps => 'البحث في التطبيقات...';

  @override
  String get languageSettings => 'إعدادات اللغة';

  @override
  String get themeSettings => 'إعدادات المظهر';

  @override
  String get fontSettings => 'إعدادات الخط';

  @override
  String get cacheManagement => 'إدارة ذاكرة التخزين المؤقت';

  @override
  String get storeOptions => 'خيارات المتجر';

  @override
  String get fontSettingsHint =>
      'تعتمد إعدادات خط النظام كقيمة أساسية، ويُضاف التعديل أدناه فوقها.';

  @override
  String get fontSizeAdjustment => 'حجم الخط';

  @override
  String get fontWeightAdjustmentLabel => 'سماكة الخط';

  @override
  String get fontWeightLighter => 'أنحف';

  @override
  String get fontWeightNormal => 'عادي';

  @override
  String get fontWeightBolder => 'أسمك';

  @override
  String fontScalePercent(int percent) {
    return '⁦$percent%⁩';
  }

  @override
  String get checkUpdate => 'التحقق من التحديثات';

  @override
  String currentVersion(String version) {
    return 'الإصدار الحالي: ⁨$version⁩';
  }

  @override
  String newVersionFound(String tagName, String currentVersion) {
    return 'تم العثور على إصدار جديد ⁨$tagName⁩، الإصدار الحالي ⁨$currentVersion⁩';
  }

  @override
  String alreadyLatest(String version) {
    return 'لديك بالفعل أحدث إصدار ⁨$version⁩';
  }

  @override
  String get checkingUpdate => 'جارٍ التحقق من التحديثات...';

  @override
  String get goDownload => 'الانتقال إلى التنزيل';

  @override
  String get updateNow => 'تحديث الآن';

  @override
  String get updateDetectingInstallation => 'جارٍ التحقق من طريقة التثبيت...';

  @override
  String get updateResolvingAsset => 'جارٍ اختيار حزمة التثبيت...';

  @override
  String get updateDownloading => 'جارٍ تنزيل حزمة التحديث...';

  @override
  String get updateVerifying => 'جارٍ التحقق من حزمة التحديث...';

  @override
  String get updateInstalling => 'جارٍ تثبيت التحديث...';

  @override
  String get updateSucceeded =>
      'تم تثبيت التحديث، يرجى إغلاق التطبيق وإعادة فتحه لاستخدام الإصدار الجديد';

  @override
  String get updateFailed => 'فشل التحديث';

  @override
  String get updateCancelled => 'تم إلغاء التحديث';

  @override
  String get updateRetry => 'إعادة المحاولة';

  @override
  String get updateManualInstallHint =>
      'تعذّر التحديث التلقائي، يرجى الانتقال إلى صفحة التنزيل والتثبيت يدويًا';

  @override
  String get updateUnsupportedArch =>
      'البنية الحالية لا تدعم التثبيت التلقائي حاليًا';

  @override
  String get updateChecksumMissing =>
      'معلومات التحقق من حزمة التحديث مفقودة، تم إيقاف التثبيت';

  @override
  String get updateChecksumFailed =>
      'فشل التحقق من حزمة التحديث، تم إيقاف التثبيت';

  @override
  String get cacheSize => 'حجم ذاكرة التخزين المؤقت';

  @override
  String get startupCheckUpdate => 'التحقق من تحديثات المتجر عند بدء التشغيل';

  @override
  String get startupCheckUpdateDesc => 'التحقق عند كل تشغيل من توفر إصدار جديد';

  @override
  String get systemNotifications => 'إشعارات النظام';

  @override
  String get systemNotificationsDescription =>
      'عرض نتيجة التحديث في إشعارات سطح المكتب بعد اكتمال تحديث الكل بضغطة واحدة';

  @override
  String get userExperienceProgram => 'برنامج تحسين تجربة المستخدم';

  @override
  String get userExperienceProgramDesc =>
      'إرسال إحصائيات استخدام مجهولة للمساعدة في تحسين المتجر';

  @override
  String get userExperienceProgramDialogIntro =>
      'من خلال الانضمام إلى برنامج تحسين تجربة المستخدم، أنت تساعد في جعل متجر لينغ لونغ أفضل. نجمع فقط قدرًا صغيرًا من المعلومات المجهولة لتحسين توصيات التطبيقات وتجربة التنزيل:';

  @override
  String get userExperienceProgramDialogItemIdentity =>
      'معرّف جهاز مجهول (سلسلة عشوائية لا يمكنها التعرف عليك)';

  @override
  String get userExperienceProgramDialogItemSystem =>
      'بنية النظام وإصدار نظام التشغيل ومعلومات النواة واسم المضيف وإصدار بيئة لينغ لونغ';

  @override
  String get userExperienceProgramDialogItemApps =>
      'قائمة تطبيقات لينغ لونغ المثبتة لديك، وسجلات التثبيت والتحديث والإزالة';

  @override
  String get userExperienceProgramDialogItemNetwork =>
      'عنوان الشبكة (للإحصاءات الإقليمية فقط)';

  @override
  String get userExperienceProgramDialogFooter =>
      'لا ترتبط هذه المعلومات بهويتك الحقيقية ولا تُستخدم للتعرف عليك. يمكنك إيقاف تشغيل المفتاح في أي وقت؛ وبعد الإيقاف لن يتم إرسال أي بيانات.';

  @override
  String get a11yUserExperienceProgramInfo =>
      'عرض المعلومات التي يجمعها برنامج تحسين تجربة المستخدم';

  @override
  String updateBatchAllSucceededTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم تحديث ⁦$count⁩ تطبيقًا',
      many: 'تم تحديث ⁦$count⁩ تطبيقًا',
      few: 'تم تحديث ⁦$count⁩ تطبيقات',
      two: 'تم تحديث تطبيقين',
      one: 'تم تحديث تطبيق واحد',
      zero: 'لم يتم تحديث أي تطبيق',
    );
    return '$_temp0';
  }

  @override
  String get updateBatchFinishedTitle => 'انتهى التحديث الجماعي';

  @override
  String get updateBatchNoSuccessTitle => 'لم يكتمل تحديث التطبيقات';

  @override
  String updateBatchResultSummary(String summary) {
    return 'النتيجة: ⁨$summary⁩';
  }

  @override
  String get updateBatchResultSeparator => '،';

  @override
  String updateBatchSucceededCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'نجح ⁦$count⁩ تطبيقًا',
      many: 'نجح ⁦$count⁩ تطبيقًا',
      few: 'نجحت ⁦$count⁩ تطبيقات',
      two: 'نجح تطبيقان',
      one: 'نجح تطبيق واحد',
      zero: 'لم ينجح أي تطبيق',
    );
    return '$_temp0';
  }

  @override
  String updateBatchFailedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'فشل ⁦$count⁩ تطبيقًا',
      many: 'فشل ⁦$count⁩ تطبيقًا',
      few: 'فشلت ⁦$count⁩ تطبيقات',
      two: 'فشل تطبيقان',
      one: 'فشل تطبيق واحد',
      zero: 'لم يفشل أي تطبيق',
    );
    return '$_temp0';
  }

  @override
  String updateBatchCancelledCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'أُلغي ⁦$count⁩ تطبيقًا',
      many: 'أُلغي ⁦$count⁩ تطبيقًا',
      few: 'أُلغيت ⁦$count⁩ تطبيقات',
      two: 'أُلغي تطبيقان',
      one: 'أُلغي تطبيق واحد',
      zero: 'لم يُلغَ أي تطبيق',
    );
    return '$_temp0';
  }

  @override
  String updateBatchInterruptedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'توقف ⁦$count⁩ تطبيقًا',
      many: 'توقف ⁦$count⁩ تطبيقًا',
      few: 'توقفت ⁦$count⁩ تطبيقات',
      two: 'توقف تطبيقان',
      one: 'توقف تطبيق واحد',
      zero: 'لم يتوقف أي تطبيق',
    );
    return '$_temp0';
  }

  @override
  String get updateBatchAppNameSeparator => '،';

  @override
  String updateBatchUpdatedApps(String names) {
    return 'تم التحديث: ⁨$names⁩';
  }

  @override
  String updateBatchUpdatedAppsOverflow(String names, int remainingCount) {
    String _temp0 = intl.Intl.pluralLogic(
      remainingCount,
      locale: localeName,
      other: 'تم التحديث: ⁨$names⁩ و⁦$remainingCount⁩ تطبيقًا آخر',
      many: 'تم التحديث: ⁨$names⁩ و⁦$remainingCount⁩ تطبيقًا آخر',
      few: 'تم التحديث: ⁨$names⁩ و⁦$remainingCount⁩ تطبيقات أخرى',
      two: 'تم التحديث: ⁨$names⁩ وتطبيقان آخران',
      one: 'تم التحديث: ⁨$names⁩ وتطبيق آخر',
      zero: 'تم التحديث: ⁨$names⁩',
    );
    return '$_temp0';
  }

  @override
  String get softwareRendering => 'العرض البرمجي';

  @override
  String get softwareRenderingEnabled => 'العرض البرمجي';

  @override
  String get hardwareRenderingEnabled => 'العرض عبر الأجهزة';

  @override
  String get rendererModeDetecting => 'جارٍ التحقق من حالة العرض الحالية...';

  @override
  String get rendererModeDetectFailed =>
      'تعذّر الحصول على حالة العرض الحالية، ومع ذلك يمكنك حفظ طريقة العرض لبدء التشغيل التالي.';

  @override
  String rendererModeCurrentStatus(Object mode, Object reason) {
    return 'يُستخدم حاليًا ⁨$mode⁩. ⁨$reason⁩';
  }

  @override
  String rendererModeReasonEnvironment(Object value) {
    return 'يتم التحكم في وضع العرض الحالي بواسطة متغير البيئة ⁨$value⁩.';
  }

  @override
  String get rendererModeReasonUserPreference =>
      'الإعداد المحفوظ مطبّق حاليًا.';

  @override
  String get rendererModeReasonCpuFallback =>
      'لتحسين التوافق، يستخدم هذا الجهاز العرض البرمجي افتراضيًا.';

  @override
  String get rendererModeReasonDefault =>
      'يستخدم هذا الجهاز العرض عبر الأجهزة افتراضيًا.';

  @override
  String rendererModeEnvLocked(Object value) {
    return 'تم العثور على متغير البيئة ⁨$value⁩. يتم التحكم في وضع العرض الحالي بواسطة بيئة النظام ولا يمكن تعديله هنا.';
  }

  @override
  String rendererModeNextLaunchStatus(Object mode) {
    return 'سيتم استخدام ⁨$mode⁩ عند بدء التشغيل التالي.';
  }

  @override
  String get rendererModeWhitelistHint =>
      'يُنصح بالاحتفاظ بالعرض البرمجي على هذا الجهاز للحصول على عرض أكثر استقرارًا.';

  @override
  String get rendererModeHardwareRiskHint =>
      'سيتم استخدام العرض عبر الأجهزة عند بدء التشغيل التالي. إذا تعذّر عرض الواجهة بشكل صحيح، يمكنك الاستعادة باستخدام الأمر أدناه.';

  @override
  String get rendererModeDisableWarningTitle => 'تأكيد إيقاف العرض البرمجي';

  @override
  String get rendererModeDisableWarningMessage =>
      'قد لا يعرض التطبيق بشكل صحيح بعد إيقاف العرض البرمجي على هذا الجهاز. يُنصح بالاحتفاظ به للحصول على عرض أكثر استقرارًا.';

  @override
  String rendererModeDetectedCpu(Object cpu) {
    return 'معالج هذا الجهاز: ⁨$cpu⁩';
  }

  @override
  String get rendererModeDisableBlackScreenHint =>
      'إذا تعذّر عرض التطبيق بعد بدء التشغيل التالي، نفّذ الأمر أدناه في الطرفية ثم أعد فتح التطبيق.';

  @override
  String get rendererModeDataDirectoryLabel => 'دليل البيانات';

  @override
  String get rendererModeDeleteCommandLabel => 'أمر الحذف';

  @override
  String get rendererModeSaveCommandHint =>
      'يُنصح بنسخ هذا الأمر وحفظه مسبقًا لاستخدامه عند تعذّر عرض التطبيق.';

  @override
  String get rendererModeDisableConfirm => 'المتابعة في الإيقاف';

  @override
  String get rendererModeSavedSoftware =>
      'تم التبديل إلى العرض البرمجي، وسيسري ذلك عند بدء التشغيل التالي.';

  @override
  String get rendererModeSavedHardware =>
      'تم التبديل إلى العرض عبر الأجهزة، وسيسري ذلك عند بدء التشغيل التالي.';

  @override
  String get rendererModeSaveFailed =>
      'فشل حفظ إعدادات العرض، يرجى إعادة المحاولة لاحقًا.';

  @override
  String get showBaseServices => 'عرض الخدمات الأساسية';

  @override
  String get autoPruneDependencies => 'تنظيف التبعيات غير المستخدمة تلقائيا';

  @override
  String get autoPruneDependenciesDescription =>
      'ينظف لينابس التبعيات غير المستخدمة بعد التحديث أو الإزالة. تعطيل الخيار يحتفظ بالتبعيات ولا يضمن الاحتفاظ بإصدارات التطبيق السابقة.';

  @override
  String get a11yAutoPruneDependencies =>
      'تنظيف التبعيات غير المستخدمة تلقائيا';

  @override
  String get showBaseServicesDesc =>
      'عرض الخدمات الأساسية السفلية في قائمة التطبيقات المثبتة';

  @override
  String get cleanDeprecatedServices => 'تنظيف الخدمات الأساسية المهجورة';

  @override
  String get cleanDeprecatedServicesDesc =>
      'إزالة الخدمات الأساسية غير المستخدمة لتحرير مساحة القرص';

  @override
  String get checkNewVersion => 'التحقق من الإصدار الجديد';

  @override
  String get feedbackMenu => 'الملاحظات والاقتراحات';

  @override
  String get officialWebsite => 'الموقع الرسمي';

  @override
  String get communityExchange => 'منتدى المجتمع';

  @override
  String get aboutDevelopers => 'حول المطورين';

  @override
  String get feedbackTitle => 'الملاحظات والاقتراحات';

  @override
  String get uploadLog => 'رفع ملفات السجل أيضًا';

  @override
  String get noPrivacyInfo => 'لا تحتوي السجلات على معلومات شخصية خاصة';

  @override
  String get submitFeedback => 'إرسال';

  @override
  String get feedbackHint => 'يرجى كتابة ملخص أو وصف المشكلة';

  @override
  String get feedbackSuccess => 'شكرًا لملاحظاتك!';

  @override
  String get feedbackFailed =>
      'فشل إرسال الملاحظات، يرجى إعادة المحاولة لاحقًا';

  @override
  String get confirmExit => 'تأكيد الخروج';

  @override
  String get exitWithInstalling =>
      'توجد مهام تثبيت قيد التنفيذ، هل تريد بالتأكيد الخروج؟';

  @override
  String get exitBtn => 'خروج';

  @override
  String get downloadManager => 'إدارة التنزيلات';

  @override
  String get downloadTaskStatusPending => 'قيد الانتظار';

  @override
  String get downloadTaskStatusDownloading => 'جارٍ التنزيل';

  @override
  String get downloadTaskStatusInstalling => 'جارٍ التثبيت';

  @override
  String get downloadTaskStatusSuccess => 'مكتمل';

  @override
  String get downloadTaskStatusFailed => 'فشل';

  @override
  String get downloadTaskStatusCancelled => 'ملغى';

  @override
  String get downloadTaskStatusInterrupted => 'متوقف';

  @override
  String get downloadTaskStatusCurrent => 'المهمة الحالية';

  @override
  String get downloadWaitingForTask => 'في انتظار بدء مهمة التنزيل';

  @override
  String downloadRealtimeSpeed(String speed) {
    return 'السرعة الفعلية ⁨$speed⁩';
  }

  @override
  String downloadHistoryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '⁦$count⁩ سجلًا',
      many: '⁦$count⁩ سجلًا',
      few: '⁦$count⁩ سجلات',
      two: 'سجلان',
      one: 'سجل واحد',
      zero: 'لا سجلات',
    );
    return '$_temp0';
  }

  @override
  String ogInstallRequestReceived(String appName) {
    return 'تم استلام طلب تثبيت من صفحة الويب: ⁨$appName⁩';
  }

  @override
  String ogInstallEnqueued(String appName) {
    return 'تمت إضافته إلى إدارة التنزيلات: ⁨$appName⁩';
  }

  @override
  String get ogInstallInvalidLink =>
      'لا يمكن التعرف على رابط التثبيت من صفحة الويب، ويدعم فقط og://appId';

  @override
  String get ogInstallEnvironmentUnavailable =>
      'بيئة تشغيل Linglong غير متاحة، لا يمكن التثبيت تلقائيًا من صفحة الويب حاليًا';

  @override
  String ogInstallDuplicate(String appName) {
    return '⁨$appName⁩ موجود بالفعل في إدارة التنزيلات';
  }

  @override
  String get ogInstallDetailFailed =>
      'تعذّر الحصول على معلومات التطبيق، لم يبدأ التثبيت';

  @override
  String ogInstallDetailFailedWithError(String error) {
    return 'تعذّر الحصول على معلومات التطبيق، لم يبدأ التثبيت: ⁨$error⁩';
  }

  @override
  String get clearRecords => 'مسح السجلات';

  @override
  String get noDownloadTasks => 'لا توجد مهام تنزيل';

  @override
  String cannotOpenLink(String url) {
    return 'تعذّر فتح الرابط: ⁨$url⁩';
  }

  @override
  String get envCheckPassed => 'اكتمل التثبيت، وفحص البيئة ناجح';

  @override
  String get envCheckFailed =>
      'اكتمل التثبيت ولكن البيئة لا تزال غير طبيعية، يرجى التحقق';

  @override
  String launching(String appName) {
    return 'جارٍ تشغيل ⁨$appName⁩...';
  }

  @override
  String launchFailed(String error) {
    return 'فشل التشغيل: ⁨$error⁩';
  }

  @override
  String copied(String value) {
    return 'تم النسخ: ⁨$value⁩';
  }

  @override
  String get shareLink => 'مشاركة';

  @override
  String shareMessage(String name) {
    return 'جرّب تطبيق «⁨$name⁩»';
  }

  @override
  String get linkCopied => 'تم نسخ الرابط، شاركه الآن';

  @override
  String get shareFailed => 'فشلت المشاركة';

  @override
  String get createDesktopShortcut => 'إنشاء اختصار على سطح المكتب';

  @override
  String get appDetailTitle => 'تفاصيل التطبيق';

  @override
  String get appNotFound => 'لم يتم العثور على معلومات التطبيق';

  @override
  String get noVersionHistory => 'لا يوجد سجل إصدارات';

  @override
  String get installedBadge => 'مثبت';

  @override
  String get versionInstallTargetMissing =>
      'لم يتم العثور على الإصدار المثبت المقابل، يرجى التحديث ثم إعادة المحاولة';

  @override
  String uninstallFailed(String result) {
    return 'فشل إلغاء التثبيت: ⁨$result⁩';
  }

  @override
  String uninstallSuccess(String name) {
    return 'تم إلغاء تثبيت ⁨$name⁩';
  }

  @override
  String uninstallError(String error) {
    return 'خطأ في إلغاء التثبيت: ⁨$error⁩';
  }

  @override
  String get commandCopied =>
      'تم نسخ الأمر إلى الحافظة، يرجى لصقه في الطرفية وتنفيذه';

  @override
  String get copy => 'نسخ';

  @override
  String get copyLog => 'نسخ السجل';

  @override
  String get copySucceeded => 'تم النسخ بنجاح';

  @override
  String get copyErrorMessage => 'نسخ رسالة الخطأ';

  @override
  String get skipCheck => 'تخطي الفحص';

  @override
  String get loadFailed => 'فشل التحميل';

  @override
  String get shortcutCreated => 'تم إنشاء الاختصار';

  @override
  String get appComments => 'التعليقات';

  @override
  String get appCommentsEmpty => 'لا توجد تعليقات بعد، اكتب أول تعليق';

  @override
  String get commentInputHint => 'شارك تجربتك مع هذا التطبيق';

  @override
  String get submitComment => 'نشر تعليق';

  @override
  String get commentVersionLabel => 'الإصدار المرتبط';

  @override
  String get anonymousComment => 'زائر مجهول';

  @override
  String get commentHelpful => 'مفيد';

  @override
  String get commentNotHelpful => 'غير مفيد';

  @override
  String get commentAnonymousHint => 'تعليق مجهول، يُعرض بترتيب الأحدث أولاً';

  @override
  String get commentSubmitSuccess => 'تم إرسال التعليق';

  @override
  String commentSubmitFailed(String error) {
    return 'فشل إرسال التعليق: ⁨$error⁩';
  }

  @override
  String shortcutCreateFailed(String error) {
    return 'فشل الإنشاء: ⁨$error⁩';
  }

  @override
  String get envCheckTitle => 'فحص البيئة';

  @override
  String get checkingLinglongEnv => 'جارٍ فحص بيئة Linglong...';

  @override
  String get unknownStatus => 'حالة غير معروفة';

  @override
  String get llCliVersion => 'إصدار ll-cli';

  @override
  String get notDetected => 'غير مكتشف';

  @override
  String get errorMessage => 'رسالة الخطأ';

  @override
  String get repoShowFailureTitle => 'فشل تنفيذ أمر قراءة المستودع';

  @override
  String repoShowFailureCommand(String command) {
    return 'فشل تنفيذ ⁨$command⁩ لقراءة إعدادات مستودع Linglong.';
  }

  @override
  String get repoShowFailureReason =>
      'يتطلب هذا الأمر قراءة إعدادات المستودع عبر خدمة النظام org.deepin.linglong.PackageManager.service؛ وسيعيد فشلًا إذا لم تكن الخدمة قيد التشغيل.';

  @override
  String get repoShowFailureInstalledQuestion =>
      'هل تم تثبيت بيئة التطبيقات بالفعل؟';

  @override
  String get repoShowFailureRestartHint =>
      'إذا تم تثبيت ll-cli وبيئة التطبيقات، يمكنك محاولة إعادة تشغيل خدمة النظام هذه ثم إعادة الفحص.';

  @override
  String get restartPackageManagerService =>
      'محاولة إعادة تشغيل org.deepin.linglong.PackageManager.service';

  @override
  String get restartingPackageManagerService =>
      'جارٍ إعادة تشغيل org.deepin.linglong.PackageManager.service...';

  @override
  String get packageManagerServiceRestartPassed =>
      'أعيد تشغيل الخدمة وفحص البيئة ناجح';

  @override
  String get packageManagerServiceRestartStillFailed =>
      'أعيد تشغيل الخدمة ولكن البيئة لا تزال غير طبيعية، يرجى الاطلاع على رسالة الخطأ';

  @override
  String packageManagerServiceRestartFailed(String error) {
    return 'فشل إعادة تشغيل الخدمة: ⁨$error⁩';
  }

  @override
  String get installingLinglong => 'جارٍ التثبيت...';

  @override
  String get openInstallLogDirectory => 'فتح دليل السجلات';

  @override
  String cannotOpenDirectory(String path) {
    return 'تعذّر فتح الدليل: ⁨$path⁩';
  }

  @override
  String get appIntroduction => 'مقدمة التطبيق';

  @override
  String get collapse => 'طي';

  @override
  String get expandAll => 'توسيع الكل';

  @override
  String get collapseCategories => 'طي الفئات';

  @override
  String get expandCategories => 'توسيع الفئات';

  @override
  String get packageName => 'اسم الحزمة';

  @override
  String get architecture => 'البنية';

  @override
  String get channelLabel => 'القناة';

  @override
  String get runtime => 'بيئة التشغيل';

  @override
  String get license => 'الترخيص';

  @override
  String get homepage => 'الصفحة الرئيسية';

  @override
  String get appInfo => 'معلومات التطبيق';

  @override
  String get versionHistory => 'سجل الإصدارات';

  @override
  String get versionListLoadFailed =>
      'فشل تحميل قائمة الإصدارات، يرجى إعادة المحاولة';

  @override
  String get versionListUpdateFailed =>
      'فشل تحديث قائمة الإصدارات، يتم عرض آخر نتيجة';

  @override
  String get uninstallApp => 'إلغاء تثبيت التطبيق';

  @override
  String uninstallConfirmMessage(String name) {
    return 'هل تريد بالتأكيد إلغاء تثبيت ⁨$name⁩؟\nسيتم حذف بيانات التطبيق بعد إلغاء التثبيت ولا يمكن استعادتها.';
  }

  @override
  String get noDescription => 'لا يوجد وصف';

  @override
  String get categoryLabel => 'الفئة';

  @override
  String get searchNotFound => 'لم يتم العثور على تطبيقات ذات صلة';

  @override
  String get searchTryOtherKeywords => 'جرّب البحث بكلمات مفتاحية أخرى';

  @override
  String get searchInputHint =>
      'اكتب الكلمات المفتاحية في مربع البحث أعلى الصفحة';

  @override
  String get searchPressEnter => 'اضغط Enter لبدء البحث في التطبيقات';

  @override
  String searchResultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '⁦$count⁩ نتيجة',
      many: '⁦$count⁩ نتيجة',
      few: '⁦$count⁩ نتائج',
      two: 'نتيجتان',
      one: 'نتيجة واحدة',
      zero: 'لا نتائج',
    );
    return '$_temp0';
  }

  @override
  String get searchInstalledApps => 'البحث في التطبيقات المثبتة';

  @override
  String get noMatchingApp => 'لم يتم العثور على تطبيق مطابق';

  @override
  String noMatchingAppHint(String query) {
    return 'لم يتم العثور على تطبيقات متعلقة بـ \"⁨$query⁩\"';
  }

  @override
  String updateCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '⁦$count⁩ تطبيقًا قابلاً للتحديث',
      many: '⁦$count⁩ تطبيقًا قابلاً للتحديث',
      few: '⁦$count⁩ تطبيقات قابلة للتحديث',
      two: 'تطبيقان قابلان للتحديث',
      one: 'تطبيق واحد قابل للتحديث',
      zero: 'لا توجد تطبيقات قابلة للتحديث',
    );
    return '$_temp0';
  }

  @override
  String ignoredUpdatesCount(int count) {
    return 'متجاهل ⁦($count)⁩';
  }

  @override
  String get ignoredUpdatesTitle => 'التحديثات المتجاهلة';

  @override
  String get ignoredUpdatesEmptyTitle => 'لا توجد تطبيقات متجاهلة';

  @override
  String get ignoredUpdatesEmptyDescription =>
      'يمكنك تجاهل التطبيقات التي لا تريد ترقيتها باستمرار من قائمة المزيد في التطبيقات القابلة للتحديث.';

  @override
  String get ignoreAppUpdates => 'تجاهل تحديثات هذا التطبيق';

  @override
  String get restoreUpdateNotifications => 'استعادة تنبيهات التحديث';

  @override
  String ignoredVersion(String version) {
    return 'الإصدار عند التجاهل: ⁨$version⁩';
  }

  @override
  String ignoreUpdateSuccess(String appName) {
    return 'تم تجاهل التحديثات اللاحقة لـ ⁨$appName⁩، يمكنك استعادتها من \"المتجاهلة\"';
  }

  @override
  String ignoreUpdateActiveTask(String appName) {
    return '⁨$appName⁩ موجود بالفعل في قائمة انتظار التحديث ولا يمكن تجاهله الآن';
  }

  @override
  String get ignoreUpdateFailed =>
      'فشل حفظ إعدادات تجاهل التحديث، يرجى إعادة المحاولة';

  @override
  String get ignoreUpdateInvalidApp =>
      'لا يمكن تجاهل هذا التطبيق: معرّف التطبيق غير صالح';

  @override
  String restoreUpdateSuccess(String appName) {
    return 'تمت استعادة تنبيهات التحديث لـ ⁨$appName⁩';
  }

  @override
  String get restoreUpdateFailed =>
      'فشلت استعادة تنبيهات التحديث، يرجى إعادة المحاولة';

  @override
  String get restoreUpdateRefreshFailed =>
      'تمت استعادة تنبيهات التحديث ولكن فشل التحقق من التحديثات، يمكنك إعادة المحاولة لاحقًا';

  @override
  String a11yManageIgnoredUpdates(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'إدارة التحديثات المتجاهلة: ⁦$count⁩ تطبيقًا',
      many: 'إدارة التحديثات المتجاهلة: ⁦$count⁩ تطبيقًا',
      few: 'إدارة التحديثات المتجاهلة: ⁦$count⁩ تطبيقات',
      two: 'إدارة التحديثات المتجاهلة: تطبيقان',
      one: 'إدارة التحديثات المتجاهلة: تطبيق واحد',
      zero: 'إدارة التحديثات المتجاهلة: لا تطبيقات',
    );
    return '$_temp0';
  }

  @override
  String a11yIgnoreAppUpdates(String appName) {
    return 'تجاهل التحديثات اللاحقة لـ ⁨$appName⁩';
  }

  @override
  String a11yUpdateAppMoreActions(String appName) {
    return 'مزيد من إجراءات التحديث لـ ⁨$appName⁩';
  }

  @override
  String a11yRestoreAppUpdates(String appName) {
    return 'استعادة تنبيهات التحديث لـ ⁨$appName⁩';
  }

  @override
  String a11yIgnoredUpdateItem(String appName, String appId, String version) {
    return '⁨$appName⁩، معرّف التطبيق ⁨$appId⁩، الإصدار عند التجاهل ⁨$version⁩';
  }

  @override
  String get updating => 'جارٍ التحديث...';

  @override
  String get updateAll => 'تحديث الكل';

  @override
  String get updateCheckFailed => 'فشل التحقق من التحديثات';

  @override
  String get noUpdate => 'لا توجد تحديثات';

  @override
  String get allAppsUpToDate => 'جميع تطبيقاتك بأحدث إصدار';

  @override
  String get noMore => 'لا يوجد المزيد';

  @override
  String get appTitleShort => 'متجر تطبيقات Linglong';

  @override
  String get detectingEnv => 'جارٍ فحص بيئة Linglong...';

  @override
  String get stepEnvCheck => 'فحص البيئة';

  @override
  String get stepAppLoad => 'تحميل التطبيقات';

  @override
  String get stepUpdateCheck => 'التحقق من التحديثات';

  @override
  String get stepQueueRecovery => 'استعادة قائمة الانتظار';

  @override
  String get launchFailedTitle => 'فشل التشغيل';

  @override
  String get skip => 'تخطي';

  @override
  String get cannotGetVersion => 'تعذّر الحصول على معلومات الإصدار';

  @override
  String newVersionAvailable(String version, String current) {
    return 'تم العثور على إصدار جديد ⁨$version⁩!\nالإصدار الحالي: ⁨$current⁩';
  }

  @override
  String get languageZh => 'الصينية';

  @override
  String get languageSelfName => 'العربية';

  @override
  String get themeFollowSystem => 'متابعة النظام';

  @override
  String get themeLight => 'الوضع الفاتح';

  @override
  String get themeDark => 'الوضع الداكن';

  @override
  String get clearingCache => 'جارٍ المسح...';

  @override
  String get clearCache => 'مسح ذاكرة التخزين المؤقت';

  @override
  String get clearCacheDesc =>
      'مسح ذاكرة التخزين المؤقت يحرر مساحة التخزين، لكنه سيعيد تنزيل أيقونات التطبيقات وبعض البيانات.';

  @override
  String get clearCacheConfirm => 'تأكيد مسح ذاكرة التخزين المؤقت';

  @override
  String get clearCacheMessage =>
      'هل تريد بالتأكيد مسح جميع ذاكرة التخزين المؤقت؟';

  @override
  String get cacheCleared => 'تم مسح ذاكرة التخزين المؤقت';

  @override
  String get clearCacheFailed => 'فشل مسح ذاكرة التخزين المؤقت';

  @override
  String get appVersion => 'إصدار التطبيق';

  @override
  String get appCount => 'عدد التطبيقات المتاحة';

  @override
  String get operatingSystem => 'نظام التشغيل';

  @override
  String get systemArch => 'بنية النظام';

  @override
  String get linglongVersion => 'إصدار Linglong';

  @override
  String get checkNetwork => 'يرجى التحقق من اتصال الشبكة ثم إعادة المحاولة';

  @override
  String get copyContainerCommand => 'نسخ أمر الدخول إلى الحاوية';

  @override
  String get commandCopiedToClipboard => 'تم نسخ الأمر إلى الحافظة';

  @override
  String get copyAppId => 'نسخ معرّف التطبيق';

  @override
  String stopSuccess(String name) {
    return 'تم إيقاف ⁨$name⁩';
  }

  @override
  String get stopFailed => 'فشل الإيقاف';

  @override
  String get processRefreshFailed => 'فشل تحديث قائمة العمليات...';

  @override
  String get noRunningApps => 'لا توجد تطبيقات Linglong قيد التشغيل حاليًا';

  @override
  String get notRefreshed => 'لم يتم التحديث بعد';

  @override
  String get lastRefresh => 'آخر تحديث';

  @override
  String get refreshing => 'جارٍ التحديث';

  @override
  String get appName => 'اسم التطبيق';

  @override
  String get versionNo => 'رقم الإصدار';

  @override
  String get source => 'المصدر';

  @override
  String get containerId => 'معرّف الحاوية';

  @override
  String get appRunningTitle => 'التطبيق قيد التشغيل';

  @override
  String get appRunningMessage =>
      'هذا التطبيق قيد التشغيل، يجب إغلاقه قبل إلغاء تثبيته';

  @override
  String get downgradeConfirm => 'تأكيد الرجوع لإصدار أقدم';

  @override
  String get downgradeMessage =>
      'الإصدار المستهدف أقدم من الإصدار الحالي، هل تريد بالتأكيد الرجوع إليه؟';

  @override
  String get alreadyInstalledVersion => 'هذا الإصدار مثبت بالفعل';

  @override
  String get waiting => 'قيد الانتظار';

  @override
  String get completed => 'مكتمل';

  @override
  String get remove => 'إزالة';

  @override
  String get feedbackCategories =>
      'عيوب المتجر,تحديث التطبيقات,أعطال التطبيقات';

  @override
  String get feedbackCategory => 'فئة المشكلة';

  @override
  String get overview => 'الملخص';

  @override
  String get overviewHint => 'يرجى وصف المشكلة باختصار';

  @override
  String get detailDescription => 'الوصف التفصيلي';

  @override
  String get none => 'لا شيء';

  @override
  String get clearSearch => 'مسح كلمة البحث';

  @override
  String get minimize => 'تصغير';

  @override
  String get restore => 'استعادة';

  @override
  String get maximize => 'تكبير';

  @override
  String get close => 'إغلاق';

  @override
  String get goRecommend => 'تصفح صفحة المقترحات';

  @override
  String get processRefreshFailedHint =>
      'فشل تحديث قائمة العمليات، يتم عرض البيانات التي تم الحصول عليها بنجاح في المرة السابقة';

  @override
  String get moreActions => 'مزيد من الإجراءات';

  @override
  String appRunningUninstallMessage(String name) {
    return '⁨$name⁩ قيد التشغيل حاليًا، يجب إغلاق جميع النسخ قيد التشغيل قبل إلغاء التثبيت.\nهل تريد الإغلاق القسري وإلغاء التثبيت؟';
  }

  @override
  String get forceCloseAndUninstall => 'إغلاق قسري وإلغاء التثبيت';

  @override
  String downgradeMessageWithVersion(
    String appName,
    String currentVersion,
    String targetVersion,
  ) {
    return 'لديك حاليًا ⁨$appName⁩ ⁦v$currentVersion⁩ مثبتًا، وتحاول تثبيت إصدار أقدم ⁦v$targetVersion⁩.\nقد يتسبب تثبيت إصدار أقدم في مشاكل بالوظائف، هل تريد المتابعة؟';
  }

  @override
  String get confirmDowngrade => 'تأكيد الرجوع لإصدار أقدم';

  @override
  String reinstallMessage(String appName, String version) {
    return '⁨$appName⁩ ⁦v$version⁩ مثبت بالفعل.\nهل تريد إعادة التثبيت (سيتم استبدال التثبيت الحالي)؟';
  }

  @override
  String get forceReinstall => 'إعادة تثبيت قسرية';

  @override
  String get installingLabel => 'جارٍ التثبيت';

  @override
  String waitingCount(int count) {
    return 'قيد الانتظار ⁦($count)⁩';
  }

  @override
  String get detailDescriptionHint => 'يرجى وصف المشكلة التي تواجهها بالتفصيل';

  @override
  String get linglongCommunity => 'مجتمع Linglong';

  @override
  String appDeveloperAttribution(String developerGroup) {
    return 'طوّر هذا التطبيق فريق ⁨$developerGroup⁩ من مطوري مجتمع ⁦deepin⁩';
  }

  @override
  String get unknown => 'غير معروف';

  @override
  String get copyPid => 'نسخ PID';

  @override
  String get copyContainerId => 'نسخ معرّف الحاوية';

  @override
  String get refreshProcessList => 'تحديث قائمة العمليات';

  @override
  String get stopProcess => 'إيقاف العملية';

  @override
  String get checkUpdateNetworkError =>
      'فشل التحقق من التحديثات، يرجى التحقق من اتصال الشبكة';

  @override
  String get pruneServiceTitle => 'تنظيف الخدمات الأساسية المهجورة';

  @override
  String get pruneServiceMessage =>
      'سيتم تنفيذ أمر ll-cli prune لإزالة جميع خدمات التشغيل الأساسية التي لم تعد أي تطبيق يعتمد عليها.\n\nبعد التنظيف يمكن توفير مساحة القرص، لكن قد تحتاج إلى إعادة التنزيل إذا كانت هناك عمليات أخرى قيد التنفيذ.';

  @override
  String get pruneServiceSuccess => 'تم تنظيف الخدمات الأساسية المهجورة';

  @override
  String get pruneServiceFailed => 'فشل التنظيف، يرجى إعادة المحاولة لاحقًا';

  @override
  String get clearCacheHint =>
      'مسح ذاكرة التخزين المؤقت يحرر مساحة التخزين، لكنه قد يتسبب في إعادة تحميل التطبيق للبيانات.';

  @override
  String get pruneBaseServiceMessage =>
      'سيتم تنفيذ أمر ll-cli prune لإزالة جميع خدمات التشغيل الأساسية التي لم تعد أي تطبيق يعتمد عليها.\n\nبعد التنظيف يمكن توفير مساحة القرص، لكن قد تحتاج إلى إعادة التنزيل إذا كانت هناك عمليات أخرى قيد التنفيذ.';

  @override
  String get clean => 'تنظيف';

  @override
  String get baseServiceCleaned => 'تم تنظيف الخدمات الأساسية المهجورة';

  @override
  String get cleanFailed => 'فشل التنظيف، يرجى إعادة المحاولة لاحقًا';

  @override
  String appCountValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '⁦$count⁩ تطبيقًا',
      many: '⁦$count⁩ تطبيقًا',
      few: '⁦$count⁩ تطبيقات',
      two: 'تطبيقان',
      one: 'تطبيق واحد',
      zero: 'لا تطبيقات',
    );
    return '$_temp0';
  }

  @override
  String get llCliVersionLabel => 'إصدار ll-cli';

  @override
  String get rankingTabDownload => 'الأكثر تنزيلاً';

  @override
  String get rankingTabRising => 'الأحدث';

  @override
  String get rankingTabUpdate => 'الأكثر تحديثًا';

  @override
  String get rankingTabHot => 'الأكثر رواجًا';

  @override
  String get sidebarAllApps => 'الكل';

  @override
  String get sidebarRanking => 'الترتيب';

  @override
  String get installErrorGeneric => 'فشل التثبيت';

  @override
  String get installErrorTimeout => 'فشل التثبيت: انتهت مهلة التقدم';

  @override
  String get installCancelled => 'تم إلغاء التثبيت';

  @override
  String get installErrorUnknown => 'فشل التثبيت: خطأ غير معروف';

  @override
  String get installErrorAuthorizationCancelled =>
      'يتطلب التثبيت تصريحًا إداريًا. تم إلغاء التصريح.';

  @override
  String get installErrorHelperUnavailable =>
      'مكوّن التصريح غير متاح، لا يمكن إكمال التثبيت';

  @override
  String get installErrorAuthorizationDenied =>
      'يتطلب التثبيت تصريحًا من المسؤول، ولكن تم رفض الطلب.';

  @override
  String get passwordFreeInstallTitle => 'التثبيت دون تأكيد كلمة المرور';

  @override
  String get passwordFreeInstallSubtitle =>
      'تخطَّ إدخال كلمة المرور عند تثبيت التطبيقات وتحديثها؛ وتبقى عمليات الإزالة وغيرها وفق إعدادات التصريح في النظام.';

  @override
  String get passwordFreeInstallConfirmTitle =>
      'هل تريد تفعيل التثبيت دون كلمة مرور؟';

  @override
  String get passwordFreeInstallRiskDescription =>
      'بعد التفعيل، يمكن للمستخدمين المحليين النشطين تثبيت تطبيقات Linglong وتحديثها دون كلمة مرور، وينطبق ذلك أيضًا على الطرفية والبرامج الأخرى. قد تقوم برامج مجهولة المصدر بتثبيت التطبيقات أو استبدالها دون علمك؛ وقد تؤدي التحديثات أيضًا إلى إزالة الإصدارات القديمة والمحتوى المرتبط بها. تبقى عمليات الإزالة الفردية والتنظيف اليدوي وتغيير إعدادات النظام وفق إعدادات التصريح الحالية. ينطبق هذا الإعداد على الجهاز بالكامل ويبقى بعد إزالة المتجر؛ أوقفه من هنا إذا لم تعد بحاجة إليه.';

  @override
  String get passwordFreeInstallConfirmAction => 'أفهم المخاطر، فعّل';

  @override
  String get passwordFreeInstallCancelAction => 'الإبقاء على الإعداد الحالي';

  @override
  String get passwordFreeInstallEnabled => 'تم تفعيل التثبيت دون كلمة مرور';

  @override
  String get passwordFreeInstallDisabled =>
      'تم إيقاف إعداد عدم كلمة المرور لهذه الميزة';

  @override
  String get passwordFreeInstallAuthCancelled =>
      'لم يكتمل التصريح، ولم يتم تغيير الإعداد';

  @override
  String get passwordFreeInstallNeedsSync =>
      'يتم عرض آخر حالة محفوظة؛ وسيتم مزامنة إعداد النظام عند التغيير.';

  @override
  String get passwordFreeInstallRuleConflict =>
      'ملف قواعد النظام يتعارض مع قالب هذه الميزة ولم يتم تعديله';

  @override
  String get passwordFreeInstallUnsupported =>
      'لا تدعم البيئة الحالية تعديل قواعد التصريح في النظام';

  @override
  String get passwordFreeInstallCacheSaveFailed =>
      'تم تطبيق إعداد النظام، لكن الحالة المحلية لم تُحفظ';

  @override
  String get passwordFreeInstallFailed => 'فشلت العملية';

  @override
  String get installErrorAppNotFoundRemote =>
      'فشل التثبيت: لم يتم العثور على التطبيق في المستودع البعيد';

  @override
  String get installErrorAppNotFoundLocal =>
      'فشل التثبيت: لم يتم العثور على التطبيق محليًا';

  @override
  String get installFailed => 'فشل التثبيت';

  @override
  String get installErrorAppNotInRemote =>
      'فشل التثبيت: التطبيق غير موجود في المستودع البعيد';

  @override
  String get installErrorSameVersion => 'فشل التثبيت: نفس الإصدار مثبت بالفعل';

  @override
  String get installErrorDowngrade => 'فشل التثبيت: يتطلب تثبيت إصدار أقدم';

  @override
  String get installErrorModuleVersionNotAllowed =>
      'فشل التثبيت: لا يُسمح بتحديد إصدار عند تثبيت وحدة';

  @override
  String get installErrorModuleRequiresApp =>
      'فشل التثبيت: يجب تثبيت التطبيق قبل تثبيت الوحدة';

  @override
  String get installErrorModuleExists => 'فشل التثبيت: الوحدة موجودة بالفعل';

  @override
  String get installErrorArchMismatch => 'فشل التثبيت: عدم تطابق البنية';

  @override
  String get installErrorModuleNotInRemote =>
      'فشل التثبيت: الوحدة غير موجودة في المستودع البعيد';

  @override
  String get installErrorMissingErofs => 'فشل التثبيت: أمر فك ضغط erofs مفقود';

  @override
  String get installErrorUnsupportedFormat =>
      'فشل التثبيت: تنسيق ملف غير مدعوم';

  @override
  String get installErrorNetwork => 'فشل التثبيت: خطأ في الشبكة';

  @override
  String get installErrorInvalidRef => 'فشل التثبيت: مرجع غير صالح';

  @override
  String get installErrorUnknownArch => 'فشل التثبيت: بنية غير معروفة';

  @override
  String installErrorCode(int code) {
    return 'فشل التثبيت: رمز الخطأ ⁦$code⁩';
  }

  @override
  String get installStatusStarting => 'بدء التثبيت';

  @override
  String get installStatusInstallingApp => 'جارٍ تثبيت التطبيق';

  @override
  String get installStatusInstallingRuntime => 'جارٍ تثبيت بيئة التشغيل';

  @override
  String get installStatusInstallingBase => 'جارٍ تثبيت الحزمة الأساسية';

  @override
  String get installStatusDownloadingMeta => 'جارٍ تنزيل البيانات الوصفية';

  @override
  String get installStatusDownloadingFiles => 'جارٍ تنزيل الملفات';

  @override
  String get installStatusPostProcessing => 'معالجة ما بعد التثبيت';

  @override
  String get installStatusCompleted => 'اكتمل التثبيت';

  @override
  String get installStatusProcessing => 'جارٍ المعالجة';

  @override
  String waitingForOperation(String operation) {
    return 'في انتظار ⁨$operation⁩...';
  }

  @override
  String get operationInstall => 'تثبيت';

  @override
  String get operationUpdate => 'تحديث';

  @override
  String operationPreparing(String operation, String appId) {
    return 'جارٍ التحضير لـ ⁨$operation⁩ ⁨$appId⁩...';
  }

  @override
  String operationCancelled(String operation) {
    return 'تم إلغاء ⁨$operation⁩';
  }

  @override
  String operationCompleted(String operation) {
    return 'اكتمل ⁨$operation⁩';
  }

  @override
  String operationUnknown(String operation) {
    return 'حالة ⁨$operation⁩ غير معروفة';
  }

  @override
  String operationConfirmFailed(String operation) {
    return 'تعذّر تأكيد نتيجة ⁨$operation⁩';
  }

  @override
  String operationTimeout(String operation) {
    return 'انتهت مهلة ⁨$operation⁩';
  }

  @override
  String operationFailed(String operation) {
    return 'فشل ⁨$operation⁩';
  }

  @override
  String get taskCrashInterrupted => 'تعطل التطبيق وانقطعت المهمة';

  @override
  String get taskCrashRetryHint =>
      'تعطل التطبيق أثناء التنفيذ، يرجى إعادة المحاولة';

  @override
  String uninstallFailedWithError(String error) {
    return 'فشل إلغاء التثبيت: ⁨$error⁩';
  }

  @override
  String uninstallException(String error) {
    return 'خطأ في إلغاء التثبيت: ⁨$error⁩';
  }

  @override
  String stopFailedWithError(String error) {
    return 'فشل الإيقاف: ⁨$error⁩';
  }

  @override
  String stopException(String error) {
    return 'خطأ في الإيقاف: ⁨$error⁩';
  }

  @override
  String shortcutCreatedWithPath(String path) {
    return 'تم إنشاء الاختصار: ⁨$path⁩';
  }

  @override
  String shortcutCreateFailedWithError(String error) {
    return 'فشل الإنشاء: ⁨$error⁩';
  }

  @override
  String pruneFailedWithError(String error) {
    return 'فشل التنظيف: ⁨$error⁩';
  }

  @override
  String pruneException(String error) {
    return 'خطأ في التنظيف: ⁨$error⁩';
  }

  @override
  String get getVersionFailed => 'فشل الحصول على الإصدار';

  @override
  String get llCliNotInstalled => 'll-cli غير مثبت';

  @override
  String get uosEnvInstallHint =>
      'قبل تثبيت بيئة Linglong على نظام UOS، يرجى تفعيل وضع المطور في النظام والتأكد من أن الحساب الحالي يمكنه الحصول على صلاحيات root (الإعدادات - عام - خيارات المطور - الدخول إلى وضع المطور؛ يُنصح بالتشاور مع قسم تكنولوجيا المعلومات قبل التعامل مع أنظمة العمل).';

  @override
  String get uosAppInstallFailureHint =>
      'إذا كان النظام الحالي UOS، يرجى التأكد من تفعيل وضع المطور في النظام (الإعدادات - عام - خيارات المطور - الدخول إلى وضع المطور؛ يُنصح بالتشاور مع قسم تكنولوجيا المعلومات قبل التعامل مع أنظمة العمل).';

  @override
  String get appInfoUnavailable => 'تعذّر الحصول على معلومات التطبيق';

  @override
  String shortcutCreateException(String error) {
    return 'فشل إنشاء الاختصار: ⁨$error⁩';
  }

  @override
  String get waitingForInstall => 'في انتظار التثبيت';

  @override
  String get cancelInstall => 'إلغاء التثبيت';

  @override
  String get uninstallBlockedTitle => 'لا يمكن إلغاء التثبيت الآن';

  @override
  String uninstallBlockedMessage(String activeTaskName) {
    return 'يتم حاليًا تثبيت/تحديث «⁨$activeTaskName⁩». لا يدعم Linglong تنفيذ التثبيت وإلغاء التثبيت في الوقت نفسه. يرجى انتظار اكتمال المهمة الحالية أو إلغائها أولاً ثم إلغاء التثبيت.';
  }

  @override
  String get iKnow => 'فهمت';

  @override
  String get viewDownloadManager => 'عرض إدارة التنزيلات';

  @override
  String a11ySearchByTag(Object tag) {
    return 'البحث حسب الوسم: ⁨$tag⁩';
  }

  @override
  String a11yRemoveSearchTag(Object tag) {
    return 'إزالة وسم البحث: ⁨$tag⁩';
  }

  @override
  String a11yInstallApp(Object appName) {
    return 'تثبيت ⁨$appName⁩';
  }

  @override
  String a11yUpdateApp(Object appName) {
    return 'تحديث ⁨$appName⁩';
  }

  @override
  String a11yOpenApp(Object appName) {
    return 'فتح ⁨$appName⁩';
  }

  @override
  String a11yUninstallApp(Object appName) {
    return 'إلغاء تثبيت ⁨$appName⁩';
  }

  @override
  String get a11ySearchBox => 'البحث في التطبيقات';

  @override
  String get a11ySearchInputHint => 'اكتب كلمات مفتاحية للبحث';

  @override
  String get a11yCommentInputHint => 'اكتب محتوى التعليق';

  @override
  String get a11ySidebarNav => 'التنقل في الشريط الجانبي';

  @override
  String a11yAppCard(Object appName, Object version, Object status) {
    return '⁨$appName⁩، الإصدار ⁨$version⁩، ⁨$status⁩';
  }

  @override
  String a11yRankingItem(Object rank, Object appName) {
    return 'المرتبة ⁦$rank⁩، ⁨$appName⁩';
  }

  @override
  String a11yProcessItem(Object name, Object pid) {
    return 'عملية ⁨$name⁩، ⁦PID $pid⁩';
  }

  @override
  String a11yDownloadItem(Object appName, Object percent) {
    return 'تنزيل ⁨$appName⁩، التقدم ⁦$percent%⁩';
  }

  @override
  String get a11yRecommendPage => 'مقترحات';

  @override
  String get a11yAllAppsPage => 'كل التطبيقات';

  @override
  String get a11yRankingPage => 'الترتيب';

  @override
  String get a11yMyAppsPage => 'تطبيقاتي';

  @override
  String get a11ySettingsPage => 'الإعدادات';

  @override
  String get a11yAppDetailPage => 'تفاصيل التطبيق';

  @override
  String get a11yScreenshotArea => 'منطقة لقطات الشاشة';

  @override
  String get a11yCommentSection => 'قسم التعليقات';

  @override
  String get a11yCarouselArea => 'منطقة العرض المتناوب';

  @override
  String get a11yAppListArea => 'قائمة التطبيقات';

  @override
  String get a11ySidebarArea => 'الشريط الجانبي';

  @override
  String get a11ySidebarResizeHandle => 'تغيير عرض الشريط الجانبي';

  @override
  String get a11ySidebarResizeHint =>
      'اسحب أو استخدم مفاتيح الأسهم لتغيير العرض؛ انقر نقرًا مزدوجًا لاستعادة العرض الافتراضي';

  @override
  String get a11yMinimize => 'تصغير';

  @override
  String get a11yMaximize => 'تكبير';

  @override
  String get a11yRestore => 'استعادة';

  @override
  String get a11yClose => 'إغلاق';

  @override
  String get a11yPrevious => 'السابق';

  @override
  String get a11yNext => 'التالي';

  @override
  String get a11yTabSelected => 'محدد';

  @override
  String get a11yTabNotSelected => 'غير محدد';

  @override
  String get a11yStatusInstalled => 'مثبت';

  @override
  String get a11yStatusUpdatable => 'قابل للتحديث';

  @override
  String get a11yStatusNotInstalled => 'غير مثبت';

  @override
  String get noAppsInCategory => 'لا توجد تطبيقات في هذه الفئة';

  @override
  String get noRanking => 'لا يوجد ترتيب حاليًا';

  @override
  String get noRecommend => 'لا توجد مقترحات حاليًا';

  @override
  String get installTimeout =>
      'انتهت مهلة التثبيت: لم يتم تلقي تحديثات التقدم لفترة طويلة';

  @override
  String get downloadManagerSlowInstallHint =>
      'إذا بدا التقدم بطيئًا، فقد يكون ذلك بسبب تثبيت التبعيات الأساسية للبرنامج، يرجى الانتظار قليلاً...';

  @override
  String get dependencyProcessingSteps => 'سجل معالجة التبعيات';

  @override
  String get dependencyCurrentlyProcessing => 'قيد المعالجة';

  @override
  String get dependencyPreviouslyProcessed => 'عولج سابقًا';

  @override
  String get loadingInstalledApps => 'جارٍ تحميل التطبيقات المثبتة...';

  @override
  String get appDescriptionPlaceholder => 'وصف التطبيق';

  @override
  String get rankingTabNewUpload => 'الأحدث إضافة';

  @override
  String get rankingTabDownloadCount => 'الأكثر تنزيلاً';

  @override
  String uploadedXHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'أُضيف قبل ⁦$count⁩ ساعة',
      many: 'أُضيف قبل ⁦$count⁩ ساعة',
      few: 'أُضيف قبل ⁦$count⁩ ساعات',
      two: 'أُضيف قبل ساعتين',
      one: 'أُضيف قبل ساعة واحدة',
      zero: 'أُضيف الآن',
    );
    return '$_temp0';
  }

  @override
  String uploadedXDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'أُضيف قبل ⁦$count⁩ يومًا',
      many: 'أُضيف قبل ⁦$count⁩ يومًا',
      few: 'أُضيف قبل ⁦$count⁩ أيام',
      two: 'أُضيف قبل يومين',
      one: 'أُضيف قبل يوم واحد',
      zero: 'أُضيف اليوم',
    );
    return '$_temp0';
  }

  @override
  String uploadedOnDate(String date) {
    return 'أُضيف في ⁨$date⁩';
  }

  @override
  String downloadedXTimes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم التنزيل ⁦$countString⁩ مرة',
      many: 'تم التنزيل ⁦$countString⁩ مرة',
      few: 'تم التنزيل ⁦$countString⁩ مرات',
      two: 'تم التنزيل مرتين',
      one: 'تم التنزيل مرة واحدة',
      zero: 'لم يتم التنزيل',
    );
    return '$_temp0';
  }

  @override
  String get repoManagementHintTitle => 'يوفر إدارة المستودعات فقط';

  @override
  String get repoManagementHintMessage =>
      'يمكن لهذا المتجر الحصول على بيانات التطبيقات من مستودع stable الرسمي فقط، يرجى عدم حذف مستودع stable وإلا فلن يمكن تثبيت التطبيقات.';

  @override
  String get envManagementTitle => 'إدارة بيئة Linglong';

  @override
  String get envManagementDescription =>
      'تحليل البيئة وإدارة المستودعات وإصلاح البيئة الأساسية ونقل موقع التخزين';

  @override
  String get envManagementAnalysisTab => 'تحليل البيئة';

  @override
  String get envManagementRepositoryTab => 'إدارة المستودعات';

  @override
  String get envManagementStorageTab => 'موقع التخزين';

  @override
  String get envManagementAnalyzing => 'جارٍ تحليل بيئة Linglong...';

  @override
  String get envManagementApplying => 'جارٍ تنفيذ الإجراء...';

  @override
  String get envManagementNotAnalyzed => 'لم يكتمل تحليل البيئة بعد';

  @override
  String get envManagementHealthyTitle =>
      'لم يتم العثور على مشاكل تحتاج إلى معالجة';

  @override
  String get envManagementHealthyMessage =>
      'البيئة الأساسية لـ Linglong والمستودعات والبيانات المحلية بحالة طبيعية حاليًا.';

  @override
  String get envManagementBaseEnvironment => 'البيئة الأساسية';

  @override
  String get envManagementRepositoryMetric => 'المستودع';

  @override
  String get envManagementLocalData => 'البيانات المحلية';

  @override
  String get envManagementStorageLocation => 'موقع التخزين';

  @override
  String get envManagementNotDetected => 'غير مكتشف';

  @override
  String get envManagementUnknown => 'غير معروف';

  @override
  String envManagementUsagePercent(int percent) {
    return 'نسبة الاستخدام ⁦$percent%⁩';
  }

  @override
  String get envManagementEnvironmentHealthyUpgrade =>
      'البيئة طبيعية (يُنصح بالترقية)';

  @override
  String get envManagementEnvironmentHealthy => 'البيئة طبيعية';

  @override
  String get envManagementRepositoryReadFailed => 'فشل قراءة إعدادات المستودع';

  @override
  String get envManagementEnvironmentAbnormal => 'البيئة غير طبيعية';

  @override
  String get envRepoStatusNormal => 'طبيعي';

  @override
  String get envRepoStatusNotConfigured => 'غير مهيأ';

  @override
  String get envRepoStatusMisconfigured => 'تكوين غير صحيح';

  @override
  String get envRepoStatusUnavailable => 'غير متاح';

  @override
  String get envRepoStatusUnknown => 'غير معروف';

  @override
  String get envLocalDataDetectionFailed => 'فشل الفحص';

  @override
  String get envLocalDataUnavailable => 'غير متاح';

  @override
  String get envLocalDataNormal => 'طبيعي';

  @override
  String get envIssueLlCliUnavailableTitle => 'll-cli غير متاح';

  @override
  String get envIssueLlCliUnavailableDescription =>
      'لم يتم العثور على بيئة أوامر Linglong متاحة.';

  @override
  String get envIssueRepositoryNotConfiguredTitle =>
      'لم يتم تكوين مستودع Linglong';

  @override
  String get envIssueRepositoryNotConfiguredDescription =>
      'لا توجد إعدادات مستودع Linglong متاحة حاليًا، يجب إضافة المستودع أو إصلاحه أولاً.';

  @override
  String get envIssueDataPermissionTitle =>
      'صلاحيات دليل بيانات Linglong غير طبيعية';

  @override
  String envIssueDataPermissionDescription(String serviceUser) {
    return 'يعمل ll-package-manager بمستخدم ⁨$serviceUser⁩، لكن مالك دليل بيانات Linglong أو ملفات الحالة المهمة غير طبيعي، مما قد يسبب فشل نقل المستودع أو تنزيل الكائنات أو إنشاء الطبقات.';
  }

  @override
  String get envIssueLocalDataDetectionTitle =>
      'فشل فحص بيانات Linglong المحلية';

  @override
  String get envIssueLocalDataDetectionDescription =>
      'تعذّر تنفيذ فحص قراءة بيانات linyaps المحلية، يرجى التحقق من حالة ll-cli وخدمة package-manager.';

  @override
  String get envIssueLocalDataUnavailableTitle =>
      'بيانات Linglong المحلية غير متاحة';

  @override
  String get envIssueLocalDataUnavailableDescription =>
      'تعذّر قراءة بيانات التطبيقات المثبتة وفق مسار تشغيل linyaps، مما قد يؤثر على قائمة التطبيقات أو التثبيت أو التشغيل. يرجى التحقق أولاً من صلاحيات دليل بيانات Linglong وحالة البيئة الأساسية، ثم تنفيذ الإصلاح عند الحاجة.';

  @override
  String get envIssueStorageSpaceTitle => 'مساحة موقع تخزين Linglong غير كافية';

  @override
  String envIssueStorageSpaceDescription(String path, int percent) {
    return 'نسبة استخدام نظام الملفات الذي يوجد به ⁨$path⁩ حوالي ⁦$percent%⁩، يُنصح بالتنظيف أو نقل موقع التخزين.';
  }

  @override
  String get envIssueRunningAppsTitle => 'توجد تطبيقات Linglong قيد التشغيل';

  @override
  String envIssueRunningAppsDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'لا يزال ⁦$count⁩ تطبيقًا قيد التشغيل، يجب إغلاقها قبل نقل موقع التخزين.',
      many:
          'لا يزال ⁦$count⁩ تطبيقًا قيد التشغيل، يجب إغلاقها قبل نقل موقع التخزين.',
      few:
          'لا تزال ⁦$count⁩ تطبيقات قيد التشغيل، يجب إغلاقها قبل نقل موقع التخزين.',
      two: 'لا يزال تطبيقان قيد التشغيل، يجب إغلاقهما قبل نقل موقع التخزين.',
      one:
          'لا يزال تطبيق Linglong واحد قيد التشغيل، يجب إغلاقه قبل نقل موقع التخزين.',
      zero: 'لا توجد تطبيقات قيد التشغيل',
    );
    return '$_temp0';
  }

  @override
  String get envRepairAction => 'إصلاح';

  @override
  String get envHandleAction => 'معالجة';

  @override
  String get envRepairLocalDataTitle => 'إصلاح بيانات Linglong المحلية';

  @override
  String get envRepairLocalDataMessage =>
      'سيتم محاولة إصلاح بيانات Linglong المحلية بصلاحيات المسؤول؛ إذا تم اكتشاف بيانات تطبيقات أو بيئة أساسية تحتاج إلى إعادة سحب، فقد يستغرق ذلك وقتًا طويلاً. هل تريد المتابعة؟';

  @override
  String get envRepairLocalDataConfirm => 'تنفيذ الإصلاح';

  @override
  String get envRepairPermissionTitle => 'إصلاح صلاحيات دليل بيانات Linglong';

  @override
  String envRepairPermissionMessage(String rootPath, String serviceUser) {
    return 'سيتم استعادة ملكية الدلائل المهمة وملفات الحالة في ⁨$rootPath⁩ إلى ⁨$serviceUser⁩ بصلاحيات المسؤول، وإعادة تشغيل package-manager الخاص بـ Linglong. هل تريد المتابعة؟';
  }

  @override
  String get envRepairPermissionConfirm => 'إصلاح الصلاحيات';

  @override
  String get envMoveStorageTitle => 'نقل موقع تخزين Linglong';

  @override
  String envMoveStorageMessage(String rootPath, String targetPath) {
    return 'سيتم نسخ ⁨$rootPath⁩ إلى ⁨$targetPath⁩ وإنشاء نقطة تركيب bind عبر systemd. يرجى التأكد من وجود مساحة كافية في القسم الهدف.';
  }

  @override
  String get envMoveStorageConfirm => 'بدء النقل';

  @override
  String get envAddRepositoryTitle => 'إضافة مستودع Linglong';

  @override
  String get envRepositoryName => 'اسم المستودع';

  @override
  String get envRepositoryAddress => 'عنوان المستودع';

  @override
  String get envRepositoryAliasOptional => 'الاسم المستعار (اختياري)';

  @override
  String get envAddAction => 'إضافة';

  @override
  String get envSaveAction => 'حفظ';

  @override
  String get envDeleteAction => 'حذف';

  @override
  String envUpdateRepositoryTitle(String name) {
    return 'تعديل عنوان المستودع: ⁨$name⁩';
  }

  @override
  String envSetPriorityTitle(String name) {
    return 'تعيين الأولوية: ⁨$name⁩';
  }

  @override
  String get envRepositoryPriority => 'الأولوية';

  @override
  String get envPriorityMustBeNumber => 'يجب أن تكون الأولوية رقمًا';

  @override
  String get envRemoveRepositoryTitle => 'حذف المستودع';

  @override
  String envRemoveRepositoryMessage(String name) {
    return 'هل تريد بالتأكيد حذف المستودع ⁨$name⁩؟';
  }

  @override
  String get envRepositoryAdded => 'تمت إضافة المستودع';

  @override
  String envRepositoryAddFailed(String error) {
    return 'فشل إضافة المستودع: ⁨$error⁩';
  }

  @override
  String get envRepositoryUpdated => 'تم تحديث المستودع';

  @override
  String envRepositoryUpdateFailed(String error) {
    return 'فشل تحديث المستودع: ⁨$error⁩';
  }

  @override
  String get envPriorityUpdated => 'تم تحديث الأولوية';

  @override
  String envPriorityUpdateFailed(String error) {
    return 'فشل تعيين الأولوية: ⁨$error⁩';
  }

  @override
  String get envRepositoryRemoved => 'تم حذف المستودع';

  @override
  String envRepositoryRemoveFailed(String error) {
    return 'فشل حذف المستودع: ⁨$error⁩';
  }

  @override
  String get envDefaultRepositoryUpdated => 'تم تحديث المستودع الافتراضي';

  @override
  String envDefaultRepositoryUpdateFailed(String error) {
    return 'فشل تعيين المستودع الافتراضي: ⁨$error⁩';
  }

  @override
  String get envMirrorEnabled => 'تم تفعيل المرآة';

  @override
  String get envMirrorDisabled => 'تم تعطيل المرآة';

  @override
  String envMirrorUpdateFailed(String error) {
    return 'فشل تعديل حالة المرآة: ⁨$error⁩';
  }

  @override
  String get envOpenLogDirectoryFailed => 'فشل فتح دليل السجلات';

  @override
  String get envRepositoryNotLoaded => 'لم يتم تحميل إعدادات المستودع بعد';

  @override
  String envRepositoryDefaultValue(String name) {
    return 'المستودع الافتراضي: ⁨$name⁩';
  }

  @override
  String get envNotSet => 'غير محدد';

  @override
  String get envAddRepository => 'إضافة مستودع';

  @override
  String get envNoRepositories => 'لا توجد إعدادات مستودعات';

  @override
  String get envDefaultBadge => 'افتراضي';

  @override
  String envRepositoryDetails(String name, String priority) {
    return '⁦name=$name⁩  ⁦priority=$priority⁩';
  }

  @override
  String get envRepositoryActions => 'إجراءات المستودع';

  @override
  String get envEditAddress => 'تعديل العنوان';

  @override
  String get envSetDefault => 'تعيين كافتراضي';

  @override
  String get envSetPriority => 'تعيين الأولوية';

  @override
  String get envEnableMirror => 'تفعيل المرآة';

  @override
  String get envDisableMirror => 'تعطيل المرآة';

  @override
  String get envCurrentStorageLocation => 'موقع التخزين الحالي';

  @override
  String get envStorageNotAnalyzed => 'لم يكتمل تحليل موقع التخزين بعد';

  @override
  String envStorageSummary(String path, int percent) {
    return '⁨$path⁩  نسبة الاستخدام ⁦$percent%⁩';
  }

  @override
  String get envNewStorageLocation => 'موقع التخزين الجديد';

  @override
  String get envStorageMoveMethod => 'طريقة النقل';

  @override
  String envStorageMoveMethodDescription(String rootPath) {
    return 'لا يدعم Linglong حاليًا تغيير دليل التثبيت مباشرة. سيتم نسخ البيانات ثم إنشاء نقطة تركيب bind عبر systemd لتركيب الدليل الجديد على ⁨$rootPath⁩.';
  }

  @override
  String get envMoveStorageAction => 'نقل موقع التخزين';

  @override
  String get envCloseAppsBeforeMoveTitle => 'يلزم إغلاق التطبيقات قبل النقل';

  @override
  String envCloseAppsBeforeMoveMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'لا يزال ⁦$count⁩ تطبيقًا قيد التشغيل.',
      many: 'لا يزال ⁦$count⁩ تطبيقًا قيد التشغيل.',
      few: 'لا تزال ⁦$count⁩ تطبيقات قيد التشغيل.',
      two: 'لا يزال تطبيقان قيد التشغيل.',
      one: 'لا يزال تطبيق Linglong واحد قيد التشغيل.',
      zero: 'لا توجد تطبيقات قيد التشغيل.',
    );
    return '$_temp0';
  }

  @override
  String get envResultDataPermissionCompleted =>
      'تم إصلاح صلاحيات دليل بيانات Linglong';

  @override
  String get envResultDataPermissionFailed =>
      'فشل إصلاح صلاحيات دليل بيانات Linglong';

  @override
  String get envResultLocalDataUnsupported =>
      'مكونات النظام الحالية لا تدعم التنظيف التلقائي للكائنات المعطوبة، تعذّر الإصلاح التلقائي لبيانات Linglong المحلية، يرجى ترقية مكونات النظام ذات الصلة أو استخدام أدوات التوزيعة.';

  @override
  String get envResultLocalDataCompleted =>
      'تم تنفيذ إصلاح بيانات Linglong المحلية';

  @override
  String get envResultLocalDataCompletedLegacy =>
      'تم تنفيذ إصلاح بيانات Linglong المحلية (متوافق مع معاملات الأنظمة القديمة)';

  @override
  String get envResultLocalDataFailed => 'فشل إصلاح بيانات Linglong المحلية';

  @override
  String get envResultLocalDataChecksumMismatch =>
      'أظهرت إعادة التحقق من بيانات Linglong المحلية عدم تطابق المجموع الاختباري للكائنات، ولم يكتمل الإصلاح بعد التنظيف التلقائي؛ إذا تكررت المشكلة بعد إعادة السحب، عادة ما تكون هناك حاجة لإصلاح بيانات المستودع العلوي أو توافق التخزين المحلي لـ linyaps.';

  @override
  String get envPartialCommitsUnknown => 'partial commits جزئية';

  @override
  String envPartialCommitsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '⁦$count⁩ partial commit',
      many: '⁦$count⁩ partial commit',
      few: '⁦$count⁩ partial commits',
      two: 'partial commitان',
      one: 'partial commit واحد',
      zero: 'لا partial commits',
    );
    return '$_temp0';
  }

  @override
  String envResultLocalDataRepullCompleted(String partialCommits) {
    return 'تم تنظيف الكائنات المعطوبة من بيانات Linglong المحلية وإعادة سحب ⁨$partialCommits⁩، واجتازت إعادة التحقق.';
  }

  @override
  String envResultLocalDataRepullCompletedLegacy(String partialCommits) {
    return 'تم تنظيف الكائنات المعطوبة من بيانات Linglong المحلية وإعادة سحب ⁨$partialCommits⁩، واجتازت إعادة التحقق (متوافق مع معاملات الأنظمة القديمة).';
  }

  @override
  String envResultLocalDataRepullFailed(String partialCommits) {
    return 'تم تنظيف الكائنات المعطوبة القابلة للمعالجة تلقائيًا من بيانات Linglong المحلية ومحاولة إعادة سحب ⁨$partialCommits⁩، لكن إعادة التحقق لم تنجح بعد إعادة السحب. يرجى مراجعة السجلات لتحديد سبب فشل سحب أو التحقق من ref المحدد.';
  }

  @override
  String envResultLocalDataRepullFailedLegacy(String partialCommits) {
    return 'تم تنظيف الكائنات المعطوبة القابلة للمعالجة تلقائيًا من بيانات Linglong المحلية ومحاولة إعادة سحب ⁨$partialCommits⁩، لكن إعادة التحقق لم تنجح بعد إعادة السحب. يرجى مراجعة السجلات لتحديد سبب فشل سحب أو التحقق من ref المحدد (متوافق مع معاملات الأنظمة القديمة).';
  }

  @override
  String envResultLocalDataRepullChecksumMismatch(String partialCommits) {
    return 'تم تنظيف الكائنات المعطوبة القابلة للمعالجة تلقائيًا ومحاولة إعادة سحب ⁨$partialCommits⁩، لكن إعادة التحقق ما زالت تكشف عدم تطابق المجموع الاختباري، ربما بسبب عدم توافق بيانات المستودع العلوي مع وضع التخزين المحلي لـ linyaps.';
  }

  @override
  String envResultLocalDataRepullChecksumMismatchLegacy(String partialCommits) {
    return 'تم تنظيف الكائنات المعطوبة القابلة للمعالجة تلقائيًا ومحاولة إعادة سحب ⁨$partialCommits⁩، لكن إعادة التحقق ما زالت تكشف عدم تطابق المجموع الاختباري، ربما بسبب عدم توافق بيانات المستودع العلوي مع وضع التخزين المحلي لـ linyaps (متوافق مع معاملات الأنظمة القديمة).';
  }

  @override
  String envResultStorageBlockedRunningApps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'لا يزال ⁦$count⁩ تطبيقًا قيد التشغيل، يرجى إغلاقها ثم نقل موقع التخزين.',
      many:
          'لا يزال ⁦$count⁩ تطبيقًا قيد التشغيل، يرجى إغلاقها ثم نقل موقع التخزين.',
      few:
          'لا تزال ⁦$count⁩ تطبيقات قيد التشغيل، يرجى إغلاقها ثم نقل موقع التخزين.',
      two: 'لا يزال تطبيقان قيد التشغيل، يرجى إغلاقهما ثم نقل موقع التخزين.',
      one:
          'لا يزال تطبيق Linglong واحد قيد التشغيل، يرجى إغلاقه ثم نقل موقع التخزين.',
      zero: 'لا توجد تطبيقات قيد التشغيل.',
    );
    return '$_temp0';
  }

  @override
  String get envResultStorageBlockedActiveTask =>
      'لا تزال هناك مهام تثبيت أو تحديث في إدارة التنزيلات، يرجى انتظار اكتمالها أو إلغائها ثم نقل موقع تخزين Linglong.';

  @override
  String envResultStorageBlockedNamedTask(String name) {
    return 'يتم حاليًا معالجة «⁨$name⁩»، يرجى انتظار اكتمال المهمة أو إلغائها ثم نقل موقع تخزين Linglong.';
  }

  @override
  String envResultStorageAlreadyBindMounted(String path) {
    return '⁨$path⁩ هو بالفعل نقطة تركيب bind، يرجى التحقق من إعدادات التركيب الحالية قبل النقل.';
  }

  @override
  String envResultStorageFilesystemUnavailable(String path) {
    return 'تعذّر قراءة مساحة نظام الملفات الخاص بالمسار الهدف: ⁨$path⁩';
  }

  @override
  String get envResultStorageSpaceUnknown =>
      'تعذّر التحقق من مساحة القرص للدليل الحالي أو المسار الهدف، يرجى التحقق ثم إعادة المحاولة.';

  @override
  String envResultStorageInsufficientSpace(
    String requiredSpace,
    String availableSpace,
  ) {
    return 'المساحة المتاحة في المسار الهدف غير كافية، يلزم ⁨$requiredSpace⁩ على الأقل، والمتاح حاليًا ⁨$availableSpace⁩.';
  }

  @override
  String get envResultStorageTargetNotAbsolute =>
      'يجب أن يكون المسار الهدف مسارًا مطلقًا.';

  @override
  String get envResultStorageTargetContainsLineBreak =>
      'لا يمكن أن يحتوي المسار الهدف على حرف سطر جديد.';

  @override
  String get envResultStorageTargetUnsafeSystemPath =>
      'لا يمكن أن يكون المسار الهدف هو الدليل الجذر للنظام أو دليل Linglong الحالي.';

  @override
  String get envResultStorageTargetInsideCurrentRoot =>
      'لا يمكن أن يقع المسار الهدف داخل دليل Linglong الحالي.';

  @override
  String get envResultStorageMoveCompleted => 'تم نقل موقع تخزين Linglong';

  @override
  String get envResultStorageMoveFailed => 'فشل نقل موقع تخزين Linglong';

  @override
  String envResultUnexpectedFailure(String error) {
    return 'فشل الإجراء: ⁨$error⁩';
  }

  @override
  String get errorSolutionHelpTooltip => 'عرض الحل';

  @override
  String get a11yErrorSolutionHelp => 'البحث عن حل لخطأ التثبيت هذا';

  @override
  String get errorSolutionNoSolution => 'لا يوجد حل حاليًا';

  @override
  String get errorSolutionQueryFailed => 'فشل البحث، يرجى إعادة المحاولة';

  @override
  String get errorSolutionRetry => 'إعادة البحث';

  @override
  String get errorSolutionCommunityPost => 'نشر في المجتمع';

  @override
  String get errorSolutionRepair => 'إصلاح بضغطة واحدة';

  @override
  String get errorSolutionClose => 'إغلاق الحل';

  @override
  String get errorSolutionRemoteImage => 'صورة الحل عن بُعد';

  @override
  String get errorSolutionImageBlocked => 'تم منع الصور غير الشبكية';

  @override
  String get errorSolutionImageLoadFailed => 'فشل تحميل الصورة عن بُعد';

  @override
  String get scriptReviewTitle => 'معاينة محتوى البرنامج النصي';

  @override
  String get scriptReviewSemanticLabel =>
      'البرنامج النصي الكامل للإصلاح الذي سيتم تنفيذه';

  @override
  String get executeRepairScript => 'تأكيد وتنفيذ';

  @override
  String get repairExecutionTitle => 'إصلاح بضغطة واحدة';

  @override
  String get repairExecuting => 'جارٍ تنفيذ برنامج الإصلاح النصي...';

  @override
  String get repairOutputTitle => 'الإخراج المباشر';

  @override
  String get repairOutputEmpty => 'في انتظار إخراج البرنامج النصي...';

  @override
  String repairOutputTruncated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'تم حذف ⁦$count⁩ سطرًا أقدم من الواجهة، راجع السجل للمحتوى الكامل.',
      many: 'تم حذف ⁦$count⁩ سطرًا أقدم من الواجهة، راجع السجل للمحتوى الكامل.',
      few: 'تم حذف ⁦$count⁩ أسطر أقدم من الواجهة، راجع السجل للمحتوى الكامل.',
      two: 'تم حذف سطرين أقدم من الواجهة، راجع السجل للمحتوى الكامل.',
      one: 'تم حذف سطر واحد أقدم من الواجهة، راجع السجل للمحتوى الكامل.',
      zero: 'لا أسطر محذوفة',
    );
    return '$_temp0';
  }

  @override
  String get repairCompleteRetry => 'اكتمل الإصلاح، يرجى إعادة محاولة التثبيت.';

  @override
  String repairFailedWithExitCode(int exitCode) {
    return 'فشل تنفيذ برنامج الإصلاح النصي (رمز الخروج ⁦$exitCode⁩).';
  }

  @override
  String get repairTimedOut =>
      'تجاوز تنفيذ برنامج الإصلاح النصي 30 دقيقة وتم إيقاف الانتظار. يرجى مراجعة السجلات للتأكد من حالة النظام.';

  @override
  String repairExecutionError(String message) {
    return 'تعذّر تنفيذ برنامج الإصلاح النصي: ⁨$message⁩';
  }

  @override
  String get repairInvalidSignature =>
      'توقيع برنامج الإصلاح النصي غير صالح، تم منع التنفيذ.';

  @override
  String get openRepairLog => 'فتح دليل السجلات';

  @override
  String get copyRepairOutput => 'نسخ الإخراج الحالي';

  @override
  String repairElapsedTime(String elapsed) {
    return 'مضى ⁨$elapsed⁩';
  }

  @override
  String get envBrowseNotice =>
      'يمكنك متابعة تصفح المتجر والبحث عن التطبيقات وعرض تفاصيلها. يتطلب تثبيت التطبيقات المحلية وتشغيلها وإدارتها أو تحديثها بيئة ⁨Linglong⁩ سليمة.';

  @override
  String get continueBrowsing => 'متابعة التصفح';

  @override
  String get envRequiredTitle => 'بيئة ⁨Linglong⁩ مطلوبة';

  @override
  String get envRequiredDescription =>
      'تتطلب هذه الميزة بيئة ⁨Linglong⁩ محلية. ثبّتها أو أصلحها لإدارة التطبيقات المثبتة وتحديثاتها. يمكنك مواصلة تصفح المتجر والبحث عن التطبيقات وعرض تفاصيلها.';

  @override
  String get configureLinglongEnvironment => 'تثبيت البيئة أو إصلاحها';

  @override
  String get envInstallationInProgressNotice =>
      'التثبيت جارٍ. يرجى الانتظار حتى اكتماله. لا يمكن إغلاق هذا الإشعار أثناء التثبيت.';

  @override
  String get a11yContinueBrowsing => 'إغلاق إشعار البيئة ومتابعة تصفح المتجر';

  @override
  String get a11yConfigureLinglongEnvironment =>
      'تثبيت بيئة ⁨Linglong⁩ أو إصلاحها';

  @override
  String get a11yManualLinglongEnvironmentInstallation =>
      'فتح دليل التثبيت اليدوي لبيئة ⁨Linglong⁩';

  @override
  String get a11yRecheckLinglongEnvironment => 'إعادة فحص بيئة ⁨Linglong⁩';

  @override
  String get a11yCopyLinglongEnvironmentDiagnostic =>
      'نسخ معلومات تشخيص بيئة ⁨Linglong⁩';

  @override
  String get a11yOpenLinglongInstallLogDirectory =>
      'فتح مجلد سجل تثبيت بيئة ⁨Linglong⁩';

  @override
  String get a11yRestartLinglongPackageManagerService =>
      'إعادة تشغيل خدمة مدير حزم ⁨Linglong⁩';

  @override
  String get analysisStorage => 'التخزين';

  @override
  String get analysisEntryHint => 'عرض استخدام القرص وتبعيات الإصدار المثبّت';

  @override
  String get analysisFootprint => 'الاستخدام التقديري للقرص';

  @override
  String get analysisApplication => 'تطبيق';

  @override
  String get analysisExtension => 'إضافة';

  @override
  String get localFiles => 'البيانات المحلية';

  @override
  String get localCache => 'ذاكرة التطبيق المؤقتة';

  @override
  String get localPrefs => 'التفضيلات';

  @override
  String get localState => 'الحالة المحفوظة';

  @override
  String get localContent => 'بيانات التطبيق';

  @override
  String get localHistory => 'بيانات التطبيقات المزالة';

  @override
  String get localEmpty => 'لا توجد بيانات خاصة يمكن تنظيفها بأمان';

  @override
  String get localKeep => 'يتم الاحتفاظ بالبيانات المحلية تلقائيًا.';

  @override
  String get localSelect => 'اختر ما تريد نقله إلى المهملات';

  @override
  String get localPrivateWarning =>
      'قد يشمل التحديد بيانات الدخول أو ملفات شخصية أو محادثات.';

  @override
  String get localTrash => 'نقل إلى المهملات';

  @override
  String get localUninstall => 'إزالة وتنظيف';

  @override
  String get localForce => 'فرض الإغلاق والإزالة والتنظيف';

  @override
  String get localMoved =>
      'نُقلت البيانات إلى المهملات. أفرغ المهملات لتحرير المساحة.';

  @override
  String get localPartial => 'نُقل بعض العناصر إلى المهملات واحتُفظ بالباقي.';

  @override
  String get localRetained =>
      'تم الاحتفاظ بالبيانات. حدّث القائمة وحاول مجددًا.';

  @override
  String get localBusy =>
      'التطبيق قيد الاستخدام أو تغيّرت حالة التثبيت. تم الاحتفاظ بالبيانات.';

  @override
  String get localVersions => 'ستُحفظ البيانات المشتركة للإصدارات الأخرى.';

  @override
  String get localUnavailable => 'تعذّر فحص البيانات المحلية';

  @override
  String get localClosed =>
      'أغلق التطبيق أولاً. يمكن تنظيف ذاكرته المؤقتة الخاصة فقط ما دام مثبّتًا.';

  @override
  String localAsk(String name) {
    return 'إزالة ⁨$name⁩؟';
  }

  @override
  String get upgradeDepsOnly => 'تحديث التبعيات فقط';

  @override
  String get upgradeAllDeps => 'تحديث تبعيات جميع التطبيقات';

  @override
  String get upgradeAllDepsConfirmTitle => 'تحديث تبعيات جميع التطبيقات';

  @override
  String get upgradeAllDepsConfirmMessage =>
      'سيتم فحص وتحديث التبعيات المشتركة (مثل Base وRuntime) لجميع تطبيقات Linglong المثبّتة مع الإبقاء على إصدار كل تطبيق كما هو.\n\nملاحظة: قد يؤثر تحديث التبعيات المشتركة على تطبيقات أخرى تستخدم بيئة التشغيل نفسها. هل تريد المتابعة؟';

  @override
  String get upgradeAllDepsTaskName => 'تبعيات جميع التطبيقات المثبّتة';

  @override
  String get upgradeDepsActionLabel => 'تحديث التبعيات';

  @override
  String get favoritesTab => 'المفضلة';

  @override
  String get favoriteAdd => 'إضافة إلى المفضلة';

  @override
  String get favoriteRemove => 'إزالة من المفضلة';

  @override
  String favoriteAddedMessage(String name) {
    return 'تمت إضافة «⁨$name⁩» إلى المفضلة';
  }

  @override
  String favoriteRemovedMessage(String name) {
    return 'تمت إزالة «⁨$name⁩» من المفضلة';
  }

  @override
  String get favoriteSaveFailed =>
      'تعذّر حفظ حالة المفضلة، يرجى المحاولة لاحقًا.';

  @override
  String get favoritesEmptyTitle => 'لا توجد تطبيقات مفضلة بعد';

  @override
  String get favoritesEmptyDescription =>
      'يمكنك إضافة التطبيقات الشائعة إلى المفضلة من صفحة التفاصيل أو بالنقر بزر الفأرة الأيمن على البطاقة.';

  @override
  String get searchFavoriteApps => 'ابحث في التطبيقات المفضلة...';
}
