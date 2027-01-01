// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get a11yMirrorAddRepository => 'Repository hinzufügen';

  @override
  String get a11yMirrorActions => 'Repository-Aktionen';

  @override
  String get a11yMirrorCopyDiagnostic => 'Fehlermeldung kopieren';

  @override
  String get a11yMirrorConfirm => 'Bestätigen';

  @override
  String get a11yMirrorCancel => 'Abbrechen';

  @override
  String get a11yMirrorRepositories => 'Liste der Spiegelkonfigurationen';

  @override
  String get mirrorRegionTitle => 'Spiegelregion';

  @override
  String get mirrorRegionAuto => 'Automatisch';

  @override
  String get mirrorRegionChina => 'China (CN)';

  @override
  String get mirrorRegionUnitedStates => 'USA (US)';

  @override
  String get mirrorRegionEurope => 'Europa (EU)';

  @override
  String get mirrorRegionCustom => 'Eigene Region';

  @override
  String get mirrorRegionCode => 'Regionscode';

  @override
  String get mirrorRegionInvalid =>
      'Buchstaben, Zahlen, Bindestriche oder Unterstriche; mit Buchstabe oder Zahl beginnen.';

  @override
  String get mirrorConfigurationUnconfirmed =>
      'Einstellungen übermittelt; Status noch nicht bestätigt';

  @override
  String get mirrorStatusUnknown => 'Spiegelstatus unbekannt';

  @override
  String get mirrorCustomRegionTitle => 'Spiegelregion festlegen';

  @override
  String a11yMirrorToggle(String repository) {
    return 'Spiegelschalter für $repository';
  }

  @override
  String a11yMirrorRegion(String repository) {
    return 'Spiegelregion für $repository';
  }

  @override
  String get a11yMirrorDiagnostic => 'Diagnose der Spiegelkonfiguration';

  @override
  String get a11yAnalysisRefresh => 'Aktualisieren';

  @override
  String get a11yAnalysisRetry => 'Erneut versuchen';

  @override
  String get a11yAnalysisCopy => 'Kopieren';

  @override
  String get a11yAnalysisSort => 'Module sortieren';

  @override
  String get a11yAnalysisVersion => 'Installierte Version';

  @override
  String get analysisSpace => 'Speicheranalyse';

  @override
  String get analysisApp => 'Speicher und Abhängigkeiten';

  @override
  String get analysisRepository => 'Repository-Belegung';

  @override
  String get analysisModulesTotal => 'Installierte Module insgesamt';

  @override
  String get analysisActual => 'Anteilig geschätzt';

  @override
  String get analysisExclusive => 'Exklusiv';

  @override
  String get analysisShared => 'Gemeinsam';

  @override
  String get analysisLogical => 'Logisch';

  @override
  String get analysisDependencies => 'Umgebung';

  @override
  String get analysisEmpty => 'Keine Analysedaten';

  @override
  String get analysisSearch => 'Module suchen';

  @override
  String get analysisSort => 'Module sortieren';

  @override
  String get analysisAllocationNotice =>
      'Gemeinsame Blöcke werden auf Module verteilt. Diese Werte geben keinen durch Deinstallation freigebbaren Speicher an.';

  @override
  String get analysisInstalledVersion => 'Installierte Version';

  @override
  String get analysisNoMatches => 'Keine passenden Module';

  @override
  String get analysisDescending => 'Größte zuerst';

  @override
  String get a11yAnalysisArea => 'Speicheranalyse';

  @override
  String get a11yAnalysisApp => 'Speicher und Abhängigkeiten';

  @override
  String get appTitle => 'Linyaps Store Community Edition';

  @override
  String get linuxDesktopNameNightly =>
      'Linyaps Store Community Edition Nightly';

  @override
  String get linuxDesktopGenericName => 'App-Store';

  @override
  String get linuxDesktopComment =>
      'Linyaps-Anwendungen durchsuchen, installieren und verwalten';

  @override
  String get linuxDesktopCommentNightly =>
      'Nightly-Build zum Durchsuchen, Installieren und Verwalten von Linyaps-Anwendungen';

  @override
  String get linuxDesktopKeywords => 'linyaps;store;anwendungen;pakete;';

  @override
  String get linuxAppStreamDescription =>
      'Ein Desktop-Store zum Durchsuchen, Installieren und Verwalten von Linyaps-Anwendungen.';

  @override
  String get recommend => 'Empfehlungen';

  @override
  String get allApps => 'Alle Apps';

  @override
  String get ranking => 'Rangliste';

  @override
  String get myApps => 'Meine Apps';

  @override
  String get update => 'Aktualisieren';

  @override
  String get settings => 'Einstellungen';

  @override
  String get category => 'Kategorie';

  @override
  String get office => 'Büro';

  @override
  String get system => 'System';

  @override
  String get develop => 'Entwicklung';

  @override
  String get entertainment => 'Unterhaltung';

  @override
  String get searchPlaceholder => 'Hier nach Apps suchen';

  @override
  String get search => 'Suchen';

  @override
  String get refresh => 'Aktualisieren';

  @override
  String get linglongRecommend => 'Linyaps-Empfehlungen';

  @override
  String get loading => 'Wird geladen...';

  @override
  String get installing => 'Wird installiert...';

  @override
  String get success => 'Erfolgreich';

  @override
  String get failed => 'Fehlgeschlagen';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get noMoreData => 'Keine weiteren Daten';

  @override
  String get install => 'Installieren';

  @override
  String get uninstall => 'Deinstallieren';

  @override
  String get open => 'Öffnen';

  @override
  String get update_action => 'Aktualisieren';

  @override
  String get run => 'Starten';

  @override
  String get confirm => 'Bestätigen';

  @override
  String get viewDetail => 'Details anzeigen';

  @override
  String get screenShots => 'Screenshots';

  @override
  String get versionSelect => 'Version wählen';

  @override
  String get versionNumber => 'Versionsnummer';

  @override
  String get appType => 'App-Typ';

  @override
  String get channel => 'Kanal';

  @override
  String get mode => 'Modus';

  @override
  String get repoSource => 'Repository-Quelle';

  @override
  String get fileSize => 'Dateigröße';

  @override
  String get downloadCount => 'Download-Zähler';

  @override
  String get operation => 'Aktion';

  @override
  String get linglongProcess => 'Linyaps-Prozesse';

  @override
  String get baseSetting => 'Grundeinstellungen';

  @override
  String get about => 'Über';

  @override
  String get envMissing => 'Auf diesem System fehlt die Linyaps-Umgebung';

  @override
  String get envMissingDetail =>
      'Es wurden keine Linyaps-Komponenten gefunden oder die Version ist zu niedrig. Bitte zuerst installieren, um den Store nutzen zu können.';

  @override
  String get autoInstall => 'Automatisch installieren';

  @override
  String get manualInstall => 'Manuell installieren';

  @override
  String get recheck => 'Erneut prüfen';

  @override
  String get exitStore => 'Store beenden';

  @override
  String get errorNetwork => 'Netzwerkverbindung fehlgeschlagen';

  @override
  String get errorNetworkDetail =>
      'Bitte Netzwerkverbindung prüfen und erneut versuchen';

  @override
  String get errorInstallFailed => 'Installation fehlgeschlagen';

  @override
  String get errorUninstallFailed => 'Deinstallation fehlgeschlagen';

  @override
  String get errorUpdateFailed => 'Aktualisierung fehlgeschlagen';

  @override
  String get errorUnknown => 'Unbekannter Fehler';

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get downloading => 'Wird heruntergeladen...';

  @override
  String get downloadComplete => 'Download abgeschlossen';

  @override
  String get installComplete => 'Installation abgeschlossen';

  @override
  String get uninstallComplete => 'Deinstallation abgeschlossen';

  @override
  String get updateComplete => 'Aktualisierung abgeschlossen';

  @override
  String get noApps => 'Keine Apps vorhanden';

  @override
  String get noInstalledApps => 'Keine installierten Apps vorhanden';

  @override
  String get noInstalledAppsHint =>
      'Sie haben noch keine Linyaps-Apps installiert. Werfen Sie einen Blick auf die Empfehlungsseite';

  @override
  String get noUpdateApps => 'Keine Updates verfügbar';

  @override
  String get version => 'Version';

  @override
  String get size => 'Größe';

  @override
  String get description => 'Beschreibung';

  @override
  String get developer => 'Entwickler';

  @override
  String get confirmDelete => 'Löschen bestätigen';

  @override
  String get confirmDeleteMessage =>
      'Diesen Eintrag wirklich löschen? Diese Aktion kann nicht rückgängig gemacht werden.';

  @override
  String get confirmUninstall => 'Deinstallation bestätigen';

  @override
  String get confirmUninstallMessage => 'Diese App wirklich deinstallieren?';

  @override
  String get noData => 'Keine Daten';

  @override
  String get noDataDescription => 'Hier gibt es noch keinen Inhalt';

  @override
  String get pageNotFound => 'Seite nicht gefunden';

  @override
  String get pageNotFoundDescription =>
      'Entschuldigung, die Seite wurde nicht gefunden';

  @override
  String get backToHome => 'Zurück zur Startseite';

  @override
  String get searchApps => 'Apps suchen...';

  @override
  String get languageSettings => 'Spracheinstellungen';

  @override
  String get themeSettings => 'Design-Einstellungen';

  @override
  String get fontSettings => 'Schriftarteinstellungen';

  @override
  String get cacheManagement => 'Cache-Verwaltung';

  @override
  String get storeOptions => 'Store-Optionen';

  @override
  String get fontSettingsHint =>
      'Die Systemschrifteinstellung bildet den Basiswert; die folgenden Anpassungen werden darauf aufaddiert.';

  @override
  String get fontSizeAdjustment => 'Schriftgröße';

  @override
  String get fontWeightAdjustmentLabel => 'Schriftstärke';

  @override
  String get fontWeightLighter => 'Dünner';

  @override
  String get fontWeightNormal => 'Standard';

  @override
  String get fontWeightBolder => 'Dicker';

  @override
  String fontScalePercent(int percent) {
    return '$percent%';
  }

  @override
  String get checkUpdate => 'Nach Updates suchen';

  @override
  String currentVersion(String version) {
    return 'Aktuelle Version: $version';
  }

  @override
  String newVersionFound(String tagName, String currentVersion) {
    return 'Neue Version $tagName gefunden, aktuelle Version $currentVersion';
  }

  @override
  String alreadyLatest(String version) {
    return '$version ist bereits die neueste Version';
  }

  @override
  String get checkingUpdate => 'Updates werden gesucht...';

  @override
  String get goDownload => 'Zum Download';

  @override
  String get updateNow => 'Jetzt aktualisieren';

  @override
  String get updateDetectingInstallation => 'Installationsart wird erkannt...';

  @override
  String get updateResolvingAsset => 'Installationspaket wird ausgewählt...';

  @override
  String get updateDownloading => 'Update-Paket wird heruntergeladen...';

  @override
  String get updateVerifying => 'Update-Paket wird überprüft...';

  @override
  String get updateInstalling => 'Update wird installiert...';

  @override
  String get updateSucceeded =>
      'Update installiert. Bitte schließen Sie die App und öffnen Sie sie erneut, um die neue Version zu verwenden';

  @override
  String get updateFailed => 'Aktualisierung fehlgeschlagen';

  @override
  String get updateCancelled => 'Aktualisierung abgebrochen';

  @override
  String get updateRetry => 'Erneut versuchen';

  @override
  String get updateManualInstallHint =>
      'Automatische Aktualisierung nicht möglich. Bitte auf der Download-Seite manuell installieren';

  @override
  String get updateUnsupportedArch =>
      'Die aktuelle Architektur unterstützt keine automatische Installation';

  @override
  String get updateChecksumMissing =>
      'Prüfsummeninformationen des Update-Pakets fehlen; Installation abgebrochen';

  @override
  String get updateChecksumFailed =>
      'Prüfsummenprüfung des Update-Pakets fehlgeschlagen; Installation abgebrochen';

  @override
  String get cacheSize => 'Cache-Größe';

  @override
  String get startupCheckUpdate => 'Beim Start nach Store-Updates suchen';

  @override
  String get startupCheckUpdateDesc =>
      'Prüft bei jedem Start, ob eine neue Version verfügbar ist';

  @override
  String get systemNotifications => 'Systembenachrichtigungen';

  @override
  String get systemNotificationsDescription =>
      'Zeigt nach Abschluss der Sammelaktualisierung das Ergebnis als Desktop-Benachrichtigung an';

  @override
  String get userExperienceProgram => 'Nutzererfahrungsprogramm';

  @override
  String get userExperienceProgramDesc =>
      'Anonyme Nutzungsstatistiken senden und helfen, den Store zu verbessern';

  @override
  String get userExperienceProgramDialogIntro =>
      'Mit dem Beitritt zum Nutzererfahrungsprogramm helfen Sie, den Linyaps Store besser zu machen. Es werden nur wenige anonyme Informationen gesammelt, um App-Empfehlungen und das Download-Erlebnis zu verbessern:';

  @override
  String get userExperienceProgramDialogItemIdentity =>
      'Anonyme Geräte-Kennung (eine zufällige Zeichenfolge, keine Identifizierung möglich)';

  @override
  String get userExperienceProgramDialogItemSystem =>
      'Systemarchitektur, System- und Kernel-Version, Hostname, Version der Linyaps-Umgebung';

  @override
  String get userExperienceProgramDialogItemApps =>
      'Liste der installierten Linyaps-Apps sowie deren Installations-, Aktualisierungs- und Deinstallationsverlauf';

  @override
  String get userExperienceProgramDialogItemNetwork =>
      'Netzwerkadresse (nur für Regionsstatistiken)';

  @override
  String get userExperienceProgramDialogFooter =>
      'Diese Informationen werden nicht mit Ihrer echten Identität verknüpft und nicht zur Identifizierung verwendet. Sie können den Schalter jederzeit ausschalten; danach werden keine Daten mehr übertragen.';

  @override
  String get a11yUserExperienceProgramInfo =>
      'Hinweise zu den vom Nutzererfahrungsprogramm gesammelten Daten anzeigen';

  @override
  String updateBatchAllSucceededTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Anwendungen aktualisiert',
      one: '$count Anwendung aktualisiert',
    );
    return '$_temp0';
  }

  @override
  String get updateBatchFinishedTitle => 'Sammelaktualisierung beendet';

  @override
  String get updateBatchNoSuccessTitle =>
      'App-Aktualisierung nicht abgeschlossen';

  @override
  String updateBatchResultSummary(String summary) {
    return 'Ergebnis: $summary';
  }

  @override
  String get updateBatchResultSeparator => ', ';

  @override
  String updateBatchSucceededCount(int count) {
    return 'Erfolgreich: $count';
  }

  @override
  String updateBatchFailedCount(int count) {
    return 'Fehlgeschlagen: $count';
  }

  @override
  String updateBatchCancelledCount(int count) {
    return 'Abgebrochen: $count';
  }

  @override
  String updateBatchInterruptedCount(int count) {
    return 'Unterbrochen: $count';
  }

  @override
  String get updateBatchAppNameSeparator => ', ';

  @override
  String updateBatchUpdatedApps(String names) {
    return 'Aktualisiert: $names';
  }

  @override
  String updateBatchUpdatedAppsOverflow(String names, int remainingCount) {
    return 'Aktualisiert: $names und $remainingCount weitere Apps';
  }

  @override
  String get softwareRendering => 'Software-Rendering';

  @override
  String get softwareRenderingEnabled => 'Software-Rendering';

  @override
  String get hardwareRenderingEnabled => 'Hardware-Rendering';

  @override
  String get rendererModeDetecting =>
      'Aktueller Rendering-Status wird erkannt…';

  @override
  String get rendererModeDetectFailed =>
      'Der aktuelle Rendering-Status konnte nicht ermittelt werden. Die beim nächsten Start verwendete Rendering-Art kann dennoch gespeichert werden.';

  @override
  String rendererModeCurrentStatus(Object mode, Object reason) {
    return 'Derzeit wird $mode verwendet. $reason';
  }

  @override
  String rendererModeReasonEnvironment(Object value) {
    return 'Der aktuelle Rendering-Modus wird durch die Umgebungsvariable $value gesteuert.';
  }

  @override
  String get rendererModeReasonUserPreference =>
      'Es gilt die gespeicherte Einstellung.';

  @override
  String get rendererModeReasonCpuFallback =>
      'Zur Verbesserung der Kompatibilität verwendet dieses Gerät standardmäßig Software-Rendering.';

  @override
  String get rendererModeReasonDefault =>
      'Dieses Gerät verwendet standardmäßig Hardware-Rendering.';

  @override
  String rendererModeEnvLocked(Object value) {
    return 'Umgebungsvariable $value erkannt. Der Rendering-Modus wird vom System gesteuert und kann hier nicht geändert werden.';
  }

  @override
  String rendererModeNextLaunchStatus(Object mode) {
    return 'Beim nächsten Start wird $mode verwendet.';
  }

  @override
  String get rendererModeWhitelistHint =>
      'Für eine stabilere Darstellung wird auf diesem Gerät empfohlen, Software-Rendering beizubehalten.';

  @override
  String get rendererModeHardwareRiskHint =>
      'Beim nächsten Start wird Hardware-Rendering verwendet. Falls die Oberfläche nicht korrekt angezeigt wird, können Sie mit dem folgenden Befehl wiederherstellen.';

  @override
  String get rendererModeDisableWarningTitle =>
      'Software-Rendering deaktivieren bestätigen';

  @override
  String get rendererModeDisableWarningMessage =>
      'Wenn Software-Rendering auf diesem Gerät deaktiviert wird, kann die App möglicherweise nicht korrekt angezeigt werden. Für eine stabilere Darstellung wird empfohlen, Software-Rendering beizubehalten.';

  @override
  String rendererModeDetectedCpu(Object cpu) {
    return 'Prozessor dieses Geräts: $cpu';
  }

  @override
  String get rendererModeDisableBlackScreenHint =>
      'Falls die App nach dem nächsten Start nicht korrekt angezeigt wird, führen Sie den folgenden Befehl im Terminal aus und öffnen Sie die App erneut.';

  @override
  String get rendererModeDataDirectoryLabel => 'Datenverzeichnis';

  @override
  String get rendererModeDeleteCommandLabel => 'Löschbefehl';

  @override
  String get rendererModeSaveCommandHint =>
      'Kopieren und speichern Sie diesen Befehl am besten, um im Fehlerfall wiederherstellen zu können.';

  @override
  String get rendererModeDisableConfirm => 'Weiter deaktivieren';

  @override
  String get rendererModeSavedSoftware =>
      'Auf Software-Rendering umgestellt. Wirkt beim nächsten Start.';

  @override
  String get rendererModeSavedHardware =>
      'Auf Hardware-Rendering umgestellt. Wirkt beim nächsten Start.';

  @override
  String get rendererModeSaveFailed =>
      'Speichern der Rendering-Einstellung fehlgeschlagen. Bitte später erneut versuchen.';

  @override
  String get showBaseServices => 'Basis-Laufzeitdienste anzeigen';

  @override
  String get autoPruneDependencies =>
      'Ungenutzte Abhängigkeiten automatisch entfernen';

  @override
  String get autoPruneDependenciesDescription =>
      'Linyaps bereinigt ungenutzte Abhängigkeiten nach Updates oder Deinstallationen. Deaktivieren behält Abhängigkeiten, garantiert aber keine früheren App-Versionen.';

  @override
  String get a11yAutoPruneDependencies =>
      'Ungenutzte Abhängigkeiten automatisch entfernen';

  @override
  String get showBaseServicesDesc =>
      'Zeigt zugrunde liegende Basis-Laufzeitdienste in der Liste der installierten Apps';

  @override
  String get cleanDeprecatedServices => 'Veraltete Basisdienste bereinigen';

  @override
  String get cleanDeprecatedServicesDesc =>
      'Entfernt nicht mehr genutzte Basis-Laufzeitdienste und gibt Speicherplatz frei';

  @override
  String get checkNewVersion => 'Neue Version prüfen';

  @override
  String get feedbackMenu => 'Feedback';

  @override
  String get officialWebsite => 'Website';

  @override
  String get communityExchange => 'Community';

  @override
  String get aboutDevelopers => 'Über die Entwickler';

  @override
  String get feedbackTitle => 'Feedback';

  @override
  String get uploadLog => 'Logdateien mitsenden';

  @override
  String get noPrivacyInfo => 'Die Logs enthalten keine persönlichen Daten';

  @override
  String get submitFeedback => 'Absenden';

  @override
  String get feedbackHint => 'Bitte Problem kurz beschreiben';

  @override
  String get feedbackSuccess => 'Danke für Ihr Feedback!';

  @override
  String get feedbackFailed =>
      'Feedback konnte nicht gesendet werden. Bitte später erneut versuchen';

  @override
  String get confirmExit => 'Beenden bestätigen';

  @override
  String get exitWithInstalling =>
      'Es laufen Installationsaufgaben. Wirklich beenden?';

  @override
  String get exitBtn => 'Beenden';

  @override
  String get downloadManager => 'Download-Verwaltung';

  @override
  String get downloadTaskStatusPending => 'Ausstehend';

  @override
  String get downloadTaskStatusDownloading => 'Wird heruntergeladen';

  @override
  String get downloadTaskStatusInstalling => 'Wird installiert';

  @override
  String get downloadTaskStatusSuccess => 'Abgeschlossen';

  @override
  String get downloadTaskStatusFailed => 'Fehlgeschlagen';

  @override
  String get downloadTaskStatusCancelled => 'Abgebrochen';

  @override
  String get downloadTaskStatusInterrupted => 'Unterbrochen';

  @override
  String get downloadTaskStatusCurrent => 'Aktuelle Aufgabe';

  @override
  String get downloadWaitingForTask => 'Warte auf Start des Download-Vorgangs';

  @override
  String downloadRealtimeSpeed(String speed) {
    return 'Aktuelle Geschwindigkeit $speed';
  }

  @override
  String downloadHistoryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge',
      one: '$count Eintrag',
    );
    return '$_temp0';
  }

  @override
  String ogInstallRequestReceived(String appName) {
    return 'Installationsanfrage aus dem Web erhalten: $appName';
  }

  @override
  String ogInstallEnqueued(String appName) {
    return 'Zur Download-Verwaltung hinzugefügt: $appName';
  }

  @override
  String get ogInstallInvalidLink =>
      'Web-Installationslink nicht erkennbar; nur og://appId wird unterstützt';

  @override
  String get ogInstallEnvironmentUnavailable =>
      'Die Linyaps-Laufzeitumgebung ist nicht verfügbar; die automatische Web-Installation ist derzeit nicht möglich';

  @override
  String ogInstallDuplicate(String appName) {
    return '$appName ist bereits in der Download-Verwaltung';
  }

  @override
  String get ogInstallDetailFailed =>
      'App-Informationen konnten nicht abgerufen werden; Installation nicht gestartet';

  @override
  String ogInstallDetailFailedWithError(String error) {
    return 'App-Informationen konnten nicht abgerufen werden; Installation nicht gestartet: $error';
  }

  @override
  String get clearRecords => 'Einträge löschen';

  @override
  String get noDownloadTasks => 'Keine Download-Vorgänge';

  @override
  String cannotOpenLink(String url) {
    return 'Link konnte nicht geöffnet werden: $url';
  }

  @override
  String get envCheckPassed =>
      'Installation abgeschlossen, Umgebungstest bestanden';

  @override
  String get envCheckFailed =>
      'Installation abgeschlossen, aber die Umgebung ist weiterhin fehlerhaft. Bitte prüfen';

  @override
  String launching(String appName) {
    return '$appName wird gestartet...';
  }

  @override
  String launchFailed(String error) {
    return 'Start fehlgeschlagen: $error';
  }

  @override
  String copied(String value) {
    return 'Kopiert: $value';
  }

  @override
  String get shareLink => 'Teilen';

  @override
  String shareMessage(String name) {
    return 'Schauen Sie sich die App „$name“ an';
  }

  @override
  String get linkCopied => 'Link kopiert – viel Spaß beim Teilen';

  @override
  String get shareFailed => 'Teilen fehlgeschlagen';

  @override
  String get createDesktopShortcut => 'Desktop-Verknüpfung erstellen';

  @override
  String get appDetailTitle => 'App-Details';

  @override
  String get appNotFound => 'App-Informationen nicht gefunden';

  @override
  String get noVersionHistory => 'Kein Versionsverlauf vorhanden';

  @override
  String get installedBadge => 'Installiert';

  @override
  String get versionInstallTargetMissing =>
      'Passende installierte Version nicht gefunden. Bitte aktualisieren und erneut versuchen';

  @override
  String uninstallFailed(String result) {
    return 'Deinstallation fehlgeschlagen: $result';
  }

  @override
  String uninstallSuccess(String name) {
    return '$name wurde deinstalliert';
  }

  @override
  String uninstallError(String error) {
    return 'Deinstallationsfehler: $error';
  }

  @override
  String get commandCopied =>
      'Befehl in die Zwischenablage kopiert. Bitte im Terminal einfügen und ausführen';

  @override
  String get copy => 'Kopieren';

  @override
  String get copyLog => 'Log kopieren';

  @override
  String get copySucceeded => 'Kopieren erfolgreich';

  @override
  String get copyErrorMessage => 'Fehlermeldung kopieren';

  @override
  String get skipCheck => 'Prüfung überspringen';

  @override
  String get loadFailed => 'Laden fehlgeschlagen';

  @override
  String get shortcutCreated => 'Verknüpfung erstellt';

  @override
  String get appComments => 'Kommentare';

  @override
  String get appCommentsEmpty =>
      'Noch keine Kommentare – schreiben Sie den ersten';

  @override
  String get commentInputHint => 'Teilen Sie Ihre Erfahrungen mit dieser App';

  @override
  String get submitComment => 'Kommentar senden';

  @override
  String get commentVersionLabel => 'Zugehörige Version';

  @override
  String get anonymousComment => 'Anonymer Gast';

  @override
  String get commentHelpful => 'Hilfreich';

  @override
  String get commentNotHelpful => 'Nicht hilfreich';

  @override
  String get commentAnonymousHint =>
      'Anonyme Kommentare, sortiert nach neuesten';

  @override
  String get commentSubmitSuccess => 'Kommentar gesendet';

  @override
  String commentSubmitFailed(String error) {
    return 'Kommentar konnte nicht gesendet werden: $error';
  }

  @override
  String shortcutCreateFailed(String error) {
    return 'Erstellen fehlgeschlagen: $error';
  }

  @override
  String get envCheckTitle => 'Umgebungstest';

  @override
  String get checkingLinglongEnv => 'Linyaps-Umgebung wird geprüft...';

  @override
  String get unknownStatus => 'Unbekannter Status';

  @override
  String get llCliVersion => 'll-cli-Version';

  @override
  String get notDetected => 'Nicht erkannt';

  @override
  String get errorMessage => 'Fehlermeldung';

  @override
  String get repoShowFailureTitle =>
      'Ausführung des Repository-Lesebefehls fehlgeschlagen';

  @override
  String repoShowFailureCommand(String command) {
    return 'Fehler beim Ausführen von $command zum Lesen der Linyaps-Repository-Konfiguration.';
  }

  @override
  String get repoShowFailureReason =>
      'Dieser Befehl liest die Repository-Konfiguration über den Systemdienst org.deepin.linglong.PackageManager.service. Läuft der Dienst nicht, wird ein Fehler zurückgegeben.';

  @override
  String get repoShowFailureInstalledQuestion =>
      'App-Umgebung bereits installiert?';

  @override
  String get repoShowFailureRestartHint =>
      'Wenn ll-cli und die App-Umgebung bereits installiert sind, versuchen Sie, den Systemdienst neu zu starten, und prüfen Sie erneut.';

  @override
  String get restartPackageManagerService =>
      'Versuchen, org.deepin.linglong.PackageManager.service neu zu starten';

  @override
  String get restartingPackageManagerService =>
      'org.deepin.linglong.PackageManager.service wird neu gestartet...';

  @override
  String get packageManagerServiceRestartPassed =>
      'Dienst neu gestartet, Umgebungstest bestanden';

  @override
  String get packageManagerServiceRestartStillFailed =>
      'Dienst neu gestartet, aber die Umgebung ist weiterhin fehlerhaft. Bitte Fehlermeldung beachten';

  @override
  String packageManagerServiceRestartFailed(String error) {
    return 'Neustart des Dienstes fehlgeschlagen: $error';
  }

  @override
  String get installingLinglong => 'Wird installiert...';

  @override
  String get openInstallLogDirectory => 'Log-Verzeichnis öffnen';

  @override
  String cannotOpenDirectory(String path) {
    return 'Verzeichnis konnte nicht geöffnet werden: $path';
  }

  @override
  String get appIntroduction => 'App-Beschreibung';

  @override
  String get collapse => 'Einklappen';

  @override
  String get expandAll => 'Alles ausklappen';

  @override
  String get collapseCategories => 'Kategorien einklappen';

  @override
  String get expandCategories => 'Kategorien ausklappen';

  @override
  String get packageName => 'Paketname';

  @override
  String get architecture => 'Architektur';

  @override
  String get channelLabel => 'Kanal';

  @override
  String get runtime => 'Laufzeitumgebung';

  @override
  String get license => 'Lizenz';

  @override
  String get homepage => 'Homepage';

  @override
  String get appInfo => 'App-Informationen';

  @override
  String get versionHistory => 'Versionsverlauf';

  @override
  String get versionListLoadFailed =>
      'Versionsliste konnte nicht geladen werden. Bitte erneut versuchen';

  @override
  String get versionListUpdateFailed =>
      'Versionsliste konnte nicht aktualisiert werden; letztes Ergebnis wird angezeigt';

  @override
  String get uninstallApp => 'App deinstallieren';

  @override
  String uninstallConfirmMessage(String name) {
    return '$name wirklich deinstallieren?\nNach der Deinstallation werden App-Daten gelöscht; dies kann nicht rückgängig gemacht werden.';
  }

  @override
  String get noDescription => 'Keine Beschreibung';

  @override
  String get categoryLabel => 'Kategorie';

  @override
  String get searchNotFound => 'Keine passenden Apps gefunden';

  @override
  String get searchTryOtherKeywords =>
      'Versuchen Sie, mit anderen Stichwörtern zu suchen';

  @override
  String get searchInputHint => 'Stichwort in das Suchfeld oben eingeben';

  @override
  String get searchPressEnter => 'Mit Enter die App-Suche starten';

  @override
  String searchResultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Ergebnisse gefunden',
      one: '$count Ergebnis gefunden',
    );
    return '$_temp0';
  }

  @override
  String get searchInstalledApps => 'Installierte Apps durchsuchen';

  @override
  String get noMatchingApp => 'Keine passende App gefunden';

  @override
  String noMatchingAppHint(String query) {
    return 'Keine Apps zu „$query“ gefunden';
  }

  @override
  String updateCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Apps können aktualisiert werden',
      one: '$count App kann aktualisiert werden',
    );
    return '$_temp0';
  }

  @override
  String ignoredUpdatesCount(int count) {
    return 'Ignoriert ($count)';
  }

  @override
  String get ignoredUpdatesTitle => 'Ignorierte Updates';

  @override
  String get ignoredUpdatesEmptyTitle => 'Keine ignorierten Apps';

  @override
  String get ignoredUpdatesEmptyDescription =>
      'Über das „Mehr“-Menü aktualisierbarer Apps können Sie Apps dauerhaft vom Upgrade ausnehmen.';

  @override
  String get ignoreAppUpdates => 'Updates dieser App ignorieren';

  @override
  String get restoreUpdateNotifications =>
      'Update-Benachrichtigungen wiederherstellen';

  @override
  String ignoredVersion(String version) {
    return 'Version bei Ignorieren: $version';
  }

  @override
  String ignoreUpdateSuccess(String appName) {
    return 'Künftige Updates von $appName werden ignoriert; unter „Ignoriert“ wiederherstellbar';
  }

  @override
  String ignoreUpdateActiveTask(String appName) {
    return '$appName ist bereits in der Update-Warteschlange und kann derzeit nicht ignoriert werden';
  }

  @override
  String get ignoreUpdateFailed =>
      'Speichern der Update-Ignorier-Einstellung fehlgeschlagen. Bitte erneut versuchen';

  @override
  String get ignoreUpdateInvalidApp =>
      'Diese App kann nicht ignoriert werden: App-Kennung ungültig';

  @override
  String restoreUpdateSuccess(String appName) {
    return 'Update-Benachrichtigungen für $appName wiederhergestellt';
  }

  @override
  String get restoreUpdateFailed =>
      'Wiederherstellen der Update-Benachrichtigungen fehlgeschlagen. Bitte erneut versuchen';

  @override
  String get restoreUpdateRefreshFailed =>
      'Update-Benachrichtigungen wurden wiederhergestellt, aber die Updatesuche ist fehlgeschlagen. Bitte später erneut versuchen';

  @override
  String a11yManageIgnoredUpdates(int count) {
    return 'Ignorierte Updates verwalten, insgesamt $count Apps';
  }

  @override
  String a11yIgnoreAppUpdates(String appName) {
    return 'Künftige Updates von $appName ignorieren';
  }

  @override
  String a11yUpdateAppMoreActions(String appName) {
    return 'Weitere Update-Aktionen für $appName';
  }

  @override
  String a11yRestoreAppUpdates(String appName) {
    return 'Update-Benachrichtigungen für $appName wiederherstellen';
  }

  @override
  String a11yIgnoredUpdateItem(String appName, String appId, String version) {
    return '$appName, App-ID $appId, Version bei Ignorieren $version';
  }

  @override
  String get updating => 'Wird aktualisiert...';

  @override
  String get updateAll => 'Alle aktualisieren';

  @override
  String get updateCheckFailed => 'Updatesuche fehlgeschlagen';

  @override
  String get noUpdate => 'Keine Updates';

  @override
  String get allAppsUpToDate => 'Alle Ihre Apps sind auf dem neuesten Stand';

  @override
  String get noMore => 'Nichts weiter';

  @override
  String get appTitleShort => 'Linyaps Store';

  @override
  String get detectingEnv => 'Linyaps-Umgebung wird erkannt...';

  @override
  String get stepEnvCheck => 'Umgebungstest';

  @override
  String get stepAppLoad => 'Apps laden';

  @override
  String get stepUpdateCheck => 'Update-Prüfung';

  @override
  String get stepQueueRecovery => 'Warteschlange wiederherstellen';

  @override
  String get launchFailedTitle => 'Start fehlgeschlagen';

  @override
  String get skip => 'Überspringen';

  @override
  String get cannotGetVersion => 'Versionsinformationen nicht abrufbar';

  @override
  String newVersionAvailable(String version, String current) {
    return 'Neue Version $version verfügbar!\nAktuelle Version: $current';
  }

  @override
  String get languageZh => '中文';

  @override
  String get languageSelfName => 'Deutsch';

  @override
  String get themeFollowSystem => 'System folgen';

  @override
  String get themeLight => 'Helles Design';

  @override
  String get themeDark => 'Dunkles Design';

  @override
  String get clearingCache => 'Wird geleert...';

  @override
  String get clearCache => 'Cache leeren';

  @override
  String get clearCacheDesc =>
      'Leeren des Caches gibt Speicherplatz frei, aber App-Symbole und einige Daten werden erneut heruntergeladen.';

  @override
  String get clearCacheConfirm => 'Cache leeren bestätigen';

  @override
  String get clearCacheMessage => 'Wirklich den gesamten Cache leeren?';

  @override
  String get cacheCleared => 'Cache geleert';

  @override
  String get clearCacheFailed => 'Cache leeren fehlgeschlagen';

  @override
  String get appVersion => 'App-Version';

  @override
  String get appCount => 'Anzahl erfasster Apps';

  @override
  String get operatingSystem => 'Betriebssystem';

  @override
  String get systemArch => 'Systemarchitektur';

  @override
  String get linglongVersion => 'Linyaps-Version';

  @override
  String get checkNetwork =>
      'Bitte Netzwerkverbindung prüfen und erneut versuchen';

  @override
  String get copyContainerCommand => 'Container-Befehl kopieren';

  @override
  String get commandCopiedToClipboard => 'Befehl in die Zwischenablage kopiert';

  @override
  String get copyAppId => 'App-ID kopieren';

  @override
  String stopSuccess(String name) {
    return '$name wurde gestoppt';
  }

  @override
  String get stopFailed => 'Stoppen fehlgeschlagen';

  @override
  String get processRefreshFailed =>
      'Aktualisierung der Prozessliste fehlgeschlagen...';

  @override
  String get noRunningApps => 'Derzeit laufen keine Linyaps-Apps';

  @override
  String get notRefreshed => 'Noch nicht aktualisiert';

  @override
  String get lastRefresh => 'Letzte Aktualisierung';

  @override
  String get refreshing => 'Wird aktualisiert';

  @override
  String get appName => 'App-Name';

  @override
  String get versionNo => 'Versionsnummer';

  @override
  String get source => 'Quelle';

  @override
  String get containerId => 'Container-ID';

  @override
  String get appRunningTitle => 'App läuft';

  @override
  String get appRunningMessage =>
      'Diese App läuft derzeit und muss vor der Deinstallation geschlossen werden';

  @override
  String get downgradeConfirm => 'Downgrade bestätigen';

  @override
  String get downgradeMessage =>
      'Die Zielversion ist niedriger als die aktuelle. Wirklich ein Downgrade durchführen?';

  @override
  String get alreadyInstalledVersion => 'Diese Version ist bereits installiert';

  @override
  String get waiting => 'Warten';

  @override
  String get completed => 'Abgeschlossen';

  @override
  String get remove => 'Entfernen';

  @override
  String get feedbackCategories => 'Store-Fehler,App-Update,App-Störung';

  @override
  String get feedbackCategory => 'Problemkategorie';

  @override
  String get overview => 'Überblick';

  @override
  String get overviewHint => 'Bitte Problem kurz beschreiben';

  @override
  String get detailDescription => 'Detaillierte Beschreibung';

  @override
  String get none => 'Keine';

  @override
  String get clearSearch => 'Suchbegriff löschen';

  @override
  String get minimize => 'Minimieren';

  @override
  String get restore => 'Wiederherstellen';

  @override
  String get maximize => 'Maximieren';

  @override
  String get close => 'Schließen';

  @override
  String get goRecommend => 'Werfen Sie einen Blick auf die Empfehlungsseite';

  @override
  String get processRefreshFailedHint =>
      'Aktualisierung der Prozessliste fehlgeschlagen. Angezeigt werden die Daten der letzten erfolgreichen Abfrage';

  @override
  String get moreActions => 'Weitere Aktionen';

  @override
  String appRunningUninstallMessage(String name) {
    return '$name läuft derzeit. Vor der Deinstallation müssen alle laufenden Instanzen zwangsweise beendet werden.\nErzwingen und deinstallieren?';
  }

  @override
  String get forceCloseAndUninstall => 'Erzwingen und deinstallieren';

  @override
  String downgradeMessageWithVersion(
    String appName,
    String currentVersion,
    String targetVersion,
  ) {
    return 'Derzeit ist $appName v$currentVersion installiert. Sie versuchen, die niedrigere Version v$targetVersion zu installieren.\nEin Downgrade kann zu Funktionsstörungen führen. Fortfahren?';
  }

  @override
  String get confirmDowngrade => 'Downgrade bestätigen';

  @override
  String reinstallMessage(String appName, String version) {
    return '$appName v$version ist bereits installiert.\nErneut installieren (überschreibt die bestehende Installation)?';
  }

  @override
  String get forceReinstall => 'Neuinstallation erzwingen';

  @override
  String get installingLabel => 'Wird installiert';

  @override
  String waitingCount(int count) {
    return 'Warten ($count)';
  }

  @override
  String get detailDescriptionHint =>
      'Bitte beschreiben Sie das aufgetretene Problem ausführlich';

  @override
  String get linglongCommunity => 'Linyaps-Community';

  @override
  String appDeveloperAttribution(String developerGroup) {
    return 'Diese Anwendung wird von $developerGroup, einer Gruppe von Entwicklern der deepin-Community, entwickelt';
  }

  @override
  String get unknown => 'Unbekannt';

  @override
  String get copyPid => 'PID kopieren';

  @override
  String get copyContainerId => 'Container-ID kopieren';

  @override
  String get refreshProcessList => 'Prozessliste aktualisieren';

  @override
  String get stopProcess => 'Prozess stoppen';

  @override
  String get checkUpdateNetworkError =>
      'Updatesuche fehlgeschlagen. Bitte Netzwerkverbindung prüfen';

  @override
  String get pruneServiceTitle => 'Ungenutzte Komponenten entfernen?';

  @override
  String get pruneServiceMessage =>
      'Der Befehl ll-cli prune wird ausgeführt und entfernt alle Basis-Laufzeitdienste, die von keiner App mehr benötigt werden.\n\nNach der Bereinigung wird Speicherplatz frei; laufen jedoch andere Vorgänge, kann ein erneuter Download nötig sein.';

  @override
  String get pruneServiceSuccess => 'Veraltete Basisdienste bereinigt';

  @override
  String get pruneServiceFailed =>
      'Bereinigung fehlgeschlagen. Bitte später erneut versuchen';

  @override
  String get clearCacheHint =>
      'Leeren des Caches gibt Speicherplatz frei, kann aber dazu führen, dass Apps Daten neu laden müssen.';

  @override
  String get pruneBaseServiceMessage =>
      'Die Bereinigung entfernt Komponenten, die Ihre Apps nicht mehr verwenden, und gibt Speicherplatz frei.\n\nWenn Sie mehrere Versionen einer App installiert haben, bleibt möglicherweise nur eine übrig. Wählen Sie „Abbrechen“, um alle Versionen zu behalten.';

  @override
  String get clean => 'Bereinigen';

  @override
  String get baseServiceCleaned => 'Veraltete Basisdienste bereinigt';

  @override
  String get cleanFailed =>
      'Bereinigung fehlgeschlagen. Bitte später erneut versuchen';

  @override
  String appCountValue(int count) {
    return '$count';
  }

  @override
  String get llCliVersionLabel => 'll-cli-Version';

  @override
  String get rankingTabDownload => 'Download-Rangliste';

  @override
  String get rankingTabRising => 'Aufsteiger-Rangliste';

  @override
  String get rankingTabUpdate => 'Update-Rangliste';

  @override
  String get rankingTabHot => 'Beliebtheits-Rangliste';

  @override
  String get sidebarAllApps => 'Alle';

  @override
  String get sidebarRanking => 'Rangliste';

  @override
  String get installErrorGeneric => 'Installation fehlgeschlagen';

  @override
  String get installErrorTimeout =>
      'Installation fehlgeschlagen: Fortschritt-Timeout';

  @override
  String get installCancelled => 'Installation abgebrochen';

  @override
  String get installErrorUnknown =>
      'Installation fehlgeschlagen: Unbekannter Fehler';

  @override
  String get installErrorAuthorizationCancelled =>
      'Für die Installation ist eine Administratorautorisierung erforderlich. Die Autorisierung wurde abgebrochen.';

  @override
  String get installErrorHelperUnavailable =>
      'Die Autorisierungskomponente ist nicht verfügbar. Die Installation kann nicht abgeschlossen werden.';

  @override
  String get installErrorAuthorizationDenied =>
      'Die Installation erfordert eine Administratorautorisierung, aber die Anfrage wurde abgelehnt.';

  @override
  String get passwordFreeInstallTitle =>
      'Installation ohne Passwortbestätigung';

  @override
  String get passwordFreeInstallSubtitle =>
      'Beim Installieren und Aktualisieren von Apps entfällt die Passworteingabe; Deinstallieren und andere Vorgänge folgen weiterhin den Systemautorisierungseinstellungen.';

  @override
  String get passwordFreeInstallConfirmTitle =>
      'Passwortbestätigung aktivieren?';

  @override
  String get passwordFreeInstallRiskDescription =>
      'Nach dem Aktivieren können aktive lokale Benutzer Linglong-Apps ohne Passwort installieren und aktualisieren; das gilt auch für das Terminal und andere Programme. Programme unbekannter Herkunft können Apps ohne Ihr Wissen installieren oder ersetzen; Aktualisierungen können zudem alte Versionen und zugehörige Inhalte entfernen. Einzelnes Deinstallieren, manuelles Aufräumen und Ändern der Systemkonfiguration folgen weiterhin den bestehenden Autorisierungseinstellungen. Diese Einstellung gilt für den gesamten Computer und bleibt auch nach dem Deinstallieren des Stores erhalten; deaktivieren Sie sie hier, wenn Sie sie nicht mehr benötigen.';

  @override
  String get passwordFreeInstallConfirmAction =>
      'Ich habe die Risiken verstanden, aktivieren';

  @override
  String get passwordFreeInstallCancelAction =>
      'Aktuelle Einstellung beibehalten';

  @override
  String get passwordFreeInstallEnabled =>
      'Passwortfreie Installation aktiviert';

  @override
  String get passwordFreeInstallDisabled =>
      'Passwortfreie Einstellung dieser Funktion deaktiviert';

  @override
  String get passwordFreeInstallAuthCancelled =>
      'Autorisierung nicht abgeschlossen, Einstellung nicht geändert';

  @override
  String get passwordFreeInstallNeedsSync =>
      'Angezeigt wird der zuletzt gespeicherte Zustand; eine Änderung synchronisiert die Systemeinstellung.';

  @override
  String get passwordFreeInstallRuleConflict =>
      'Die Systemregeldatei steht im Konflikt mit der Vorlage dieser Funktion und wurde nicht geändert';

  @override
  String get passwordFreeInstallUnsupported =>
      'Diese Umgebung unterstützt das Ändern von Systemautorisierungsregeln nicht';

  @override
  String get passwordFreeInstallCacheSaveFailed =>
      'Die Systemeinstellung ist aktiv, der lokale Status wurde jedoch nicht gespeichert';

  @override
  String get passwordFreeInstallFailed => 'Vorgang fehlgeschlagen';

  @override
  String get installErrorAppNotFoundRemote =>
      'Installation fehlgeschlagen: App im Remote-Repository nicht gefunden';

  @override
  String get installErrorAppNotFoundLocal =>
      'Installation fehlgeschlagen: App lokal nicht gefunden';

  @override
  String get installFailed => 'Installation fehlgeschlagen';

  @override
  String get installErrorAppNotInRemote =>
      'Installation fehlgeschlagen: App nicht im Remote-Repository';

  @override
  String get installErrorSameVersion =>
      'Installation fehlgeschlagen: Gleiche Version bereits installiert';

  @override
  String get installErrorDowngrade =>
      'Installation fehlgeschlagen: Downgrade erforderlich';

  @override
  String get installErrorModuleVersionNotAllowed =>
      'Installation fehlgeschlagen: Bei Modulinstallation ist keine Versionsangabe erlaubt';

  @override
  String get installErrorModuleRequiresApp =>
      'Installation fehlgeschlagen: Für die Modulinstallation muss die App zuerst installiert sein';

  @override
  String get installErrorModuleExists =>
      'Installation fehlgeschlagen: Modul bereits vorhanden';

  @override
  String get installErrorArchMismatch =>
      'Installation fehlgeschlagen: Architektur stimmt nicht überein';

  @override
  String get installErrorModuleNotInRemote =>
      'Installation fehlgeschlagen: Modul nicht im Remote-Repository';

  @override
  String get installErrorMissingErofs =>
      'Installation fehlgeschlagen: erofs-Entpackbefehl fehlt';

  @override
  String get installErrorUnsupportedFormat =>
      'Installation fehlgeschlagen: Dateiformat nicht unterstützt';

  @override
  String get installErrorNetwork =>
      'Installation fehlgeschlagen: Netzwerkfehler';

  @override
  String get installErrorInvalidRef =>
      'Installation fehlgeschlagen: Ungültige Referenz';

  @override
  String get installErrorUnknownArch =>
      'Installation fehlgeschlagen: Unbekannte Architektur';

  @override
  String installErrorCode(int code) {
    return 'Installation fehlgeschlagen: Fehlercode $code';
  }

  @override
  String get installStatusStarting => 'Installation wird gestartet';

  @override
  String get installStatusInstallingApp => 'App wird installiert';

  @override
  String get installStatusInstallingRuntime =>
      'Laufzeitumgebung wird installiert';

  @override
  String get installStatusInstallingBase => 'Basispaket wird installiert';

  @override
  String get installStatusDownloadingMeta => 'Metadaten werden heruntergeladen';

  @override
  String get installStatusDownloadingFiles => 'Dateien werden heruntergeladen';

  @override
  String get installStatusPostProcessing => 'Nachbearbeitung der Installation';

  @override
  String get installStatusCompleted => 'Installation abgeschlossen';

  @override
  String get installStatusProcessing => 'Wird verarbeitet';

  @override
  String waitingForOperation(String operation) {
    return 'Warte auf $operation...';
  }

  @override
  String get operationInstall => 'Installation';

  @override
  String get operationUpdate => 'Aktualisierung';

  @override
  String operationPreparing(String operation, String appId) {
    return '$operation von $appId wird vorbereitet...';
  }

  @override
  String operationCancelled(String operation) {
    return '$operation abgebrochen';
  }

  @override
  String operationCompleted(String operation) {
    return '$operation abgeschlossen';
  }

  @override
  String operationUnknown(String operation) {
    return 'Status von $operation unbekannt';
  }

  @override
  String operationConfirmFailed(String operation) {
    return 'Ergebnis der $operation konnte nicht bestätigt werden';
  }

  @override
  String operationTimeout(String operation) {
    return '$operation hat das Zeitlimit überschritten';
  }

  @override
  String operationFailed(String operation) {
    return '$operation fehlgeschlagen';
  }

  @override
  String get taskCrashInterrupted => 'App abgestürzt, Aufgabe unterbrochen';

  @override
  String get taskCrashRetryHint =>
      'Die App ist während der Ausführung abgestürzt. Bitte erneut versuchen';

  @override
  String uninstallFailedWithError(String error) {
    return 'Deinstallation fehlgeschlagen: $error';
  }

  @override
  String uninstallException(String error) {
    return 'Deinstallationsfehler: $error';
  }

  @override
  String stopFailedWithError(String error) {
    return 'Beenden fehlgeschlagen: $error';
  }

  @override
  String stopException(String error) {
    return 'Fehler beim Beenden: $error';
  }

  @override
  String shortcutCreatedWithPath(String path) {
    return 'Verknüpfung erstellt: $path';
  }

  @override
  String shortcutCreateFailedWithError(String error) {
    return 'Erstellen fehlgeschlagen: $error';
  }

  @override
  String pruneFailedWithError(String error) {
    return 'Bereinigung fehlgeschlagen: $error';
  }

  @override
  String pruneException(String error) {
    return 'Fehler bei der Bereinigung: $error';
  }

  @override
  String get getVersionFailed => 'Version konnte nicht ermittelt werden';

  @override
  String get llCliNotInstalled => 'll-cli ist nicht installiert';

  @override
  String get uosEnvInstallHint =>
      'Bevor Sie die Linyaps-Umgebung unter UOS installieren, aktivieren Sie bitte zuerst den Entwicklermodus des Systems und stellen Sie sicher, dass das aktuelle Konto Root-Rechte erhalten kann (Einstellungen – Allgemein – Entwickleroptionen – Entwicklermodus aktivieren; auf Firmensystemen empfiehlt sich Rücksprache mit der IT).';

  @override
  String get uosAppInstallFailureHint =>
      'Falls dies ein UOS-System ist, prüfen Sie bitte, ob der Entwicklermodus aktiviert ist (Einstellungen – Allgemein – Entwickleroptionen – Entwicklermodus aktivieren; auf Firmensystemen empfiehlt sich Rücksprache mit der IT).';

  @override
  String get appInfoUnavailable => 'App-Informationen nicht abrufbar';

  @override
  String shortcutCreateException(String error) {
    return 'Verknüpfung konnte nicht erstellt werden: $error';
  }

  @override
  String get waitingForInstall => 'Warte auf Installation';

  @override
  String get cancelInstall => 'Installation abbrechen';

  @override
  String get uninstallBlockedTitle => 'Deinstallation derzeit nicht möglich';

  @override
  String uninstallBlockedMessage(String activeTaskName) {
    return 'Derzeit wird „$activeTaskName“ installiert/aktualisiert. Linyaps unterstützt die gleichzeitige Ausführung von Installation und Deinstallation nicht. Bitte warten Sie, bis die Aufgabe abgeschlossen ist, oder brechen Sie sie zuerst ab und deinstallieren Sie anschließend.';
  }

  @override
  String get iKnow => 'Verstanden';

  @override
  String get viewDownloadManager => 'Download-Verwaltung öffnen';

  @override
  String a11ySearchByTag(Object tag) {
    return 'Nach Tag suchen: $tag';
  }

  @override
  String a11yRemoveSearchTag(Object tag) {
    return 'Such-Tag entfernen: $tag';
  }

  @override
  String a11yInstallApp(Object appName) {
    return '$appName installieren';
  }

  @override
  String a11yUpdateApp(Object appName) {
    return '$appName aktualisieren';
  }

  @override
  String a11yOpenApp(Object appName) {
    return '$appName öffnen';
  }

  @override
  String a11yUninstallApp(Object appName) {
    return '$appName deinstallieren';
  }

  @override
  String get a11ySearchBox => 'Apps suchen';

  @override
  String get a11ySearchInputHint => 'Stichwort zur Suche eingeben';

  @override
  String get a11yCommentInputHint => 'Kommentartext eingeben';

  @override
  String get a11ySidebarNav => 'Seitenleisten-Navigation';

  @override
  String a11yAppCard(Object appName, Object version, Object status) {
    return '$appName, Version $version, $status';
  }

  @override
  String a11yRankingItem(Object rank, Object appName) {
    return 'Platz $rank, $appName';
  }

  @override
  String a11yProcessItem(Object name, Object pid) {
    return 'Prozess $name, PID $pid';
  }

  @override
  String a11yDownloadItem(Object appName, Object percent) {
    return 'Download $appName, Fortschritt $percent%';
  }

  @override
  String get a11yRecommendPage => 'Empfehlungen';

  @override
  String get a11yAllAppsPage => 'Alle Apps';

  @override
  String get a11yRankingPage => 'Rangliste';

  @override
  String get a11yMyAppsPage => 'Meine Apps';

  @override
  String get a11ySettingsPage => 'Einstellungen';

  @override
  String get a11yAppDetailPage => 'App-Details';

  @override
  String get a11yScreenshotArea => 'Screenshot-Bereich';

  @override
  String get a11yCommentSection => 'Kommentare';

  @override
  String get a11yCarouselArea => 'Karussell-Bereich';

  @override
  String get a11yAppListArea => 'App-Liste';

  @override
  String get a11ySidebarArea => 'Seitenleiste';

  @override
  String get a11ySidebarResizeHandle => 'Seitenleistenbreite anpassen';

  @override
  String get a11ySidebarResizeHint =>
      'Zum Anpassen ziehen oder die Pfeiltasten verwenden; Doppelklick setzt zurück';

  @override
  String get a11yMinimize => 'Minimieren';

  @override
  String get a11yMaximize => 'Maximieren';

  @override
  String get a11yRestore => 'Wiederherstellen';

  @override
  String get a11yClose => 'Schließen';

  @override
  String get a11yPrevious => 'Zurück';

  @override
  String get a11yNext => 'Weiter';

  @override
  String get a11yTabSelected => 'Ausgewählt';

  @override
  String get a11yTabNotSelected => 'Nicht ausgewählt';

  @override
  String get a11yStatusInstalled => 'Installiert';

  @override
  String get a11yStatusUpdatable => 'Aktualisierbar';

  @override
  String get a11yStatusNotInstalled => 'Nicht installiert';

  @override
  String get noAppsInCategory => 'In dieser Kategorie gibt es keine Apps';

  @override
  String get noRanking => 'Keine Rangliste';

  @override
  String get noRecommend => 'Keine Empfehlungen';

  @override
  String get installTimeout =>
      'Installation-Timeout: Lange keine Fortschrittsaktualisierung erhalten';

  @override
  String get downloadManagerSlowInstallHint =>
      'Wenn der Fortschritt langsam erscheint, werden möglicherweise erforderliche Abhängigkeiten installiert. Bitte noch etwas Geduld……';

  @override
  String get dependencyProcessingSteps => 'Abhängigkeitsverarbeitung';

  @override
  String get dependencyCurrentlyProcessing => 'Wird verarbeitet';

  @override
  String get dependencyPreviouslyProcessed => 'Zuvor verarbeitet';

  @override
  String get loadingInstalledApps => 'Installierte Apps werden geladen...';

  @override
  String get appDescriptionPlaceholder => 'App-Beschreibung';

  @override
  String get rankingTabNewUpload => 'Neu veröffentlicht';

  @override
  String get rankingTabDownloadCount => 'Downloads';

  @override
  String uploadedXHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Stunden',
      one: '$count Stunde',
    );
    return 'Vor $_temp0 veröffentlicht';
  }

  @override
  String uploadedXDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tagen',
      one: '$count Tag',
    );
    return 'Vor $_temp0 veröffentlicht';
  }

  @override
  String uploadedOnDate(String date) {
    return 'Veröffentlicht am $date';
  }

  @override
  String downloadedXTimes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString-mal heruntergeladen';
  }

  @override
  String get repoManagementHintTitle => 'Nur Repository-Verwaltung verfügbar';

  @override
  String get repoManagementHintMessage =>
      'Dieser Store kann nur App-Daten aus dem offiziellen stable-Repository abrufen. Bitte das stable-Repository nicht löschen, da sonst keine Apps mehr installiert werden können.';

  @override
  String get envManagementTitle => 'Linyaps-Umgebungsverwaltung';

  @override
  String get envManagementDescription =>
      'Umgebung analysieren, Repositorys verwalten, Basisumgebung reparieren und Speicherort verschieben';

  @override
  String get envManagementAnalysisTab => 'Umgebungsanalyse';

  @override
  String get envManagementRepositoryTab => 'Repository-Verwaltung';

  @override
  String get envManagementStorageTab => 'Speicherort';

  @override
  String get envManagementAnalyzing => 'Linyaps-Umgebung wird analysiert...';

  @override
  String get envManagementApplying => 'Aktion wird ausgeführt...';

  @override
  String get envManagementNotAnalyzed =>
      'Umgebungsanalyse noch nicht abgeschlossen';

  @override
  String get envManagementHealthyTitle =>
      'Keine behandlungsbedürftigen Probleme gefunden';

  @override
  String get envManagementHealthyMessage =>
      'Linyaps-Basisumgebung, Repositorys und lokale Daten sind derzeit in ordnungsgemäßem Zustand.';

  @override
  String get envManagementBaseEnvironment => 'Basisumgebung';

  @override
  String get envManagementRepositoryMetric => 'Repositorys';

  @override
  String get envManagementLocalData => 'Lokale Daten';

  @override
  String get envManagementStorageLocation => 'Speicherort';

  @override
  String get envManagementNotDetected => 'Nicht erkannt';

  @override
  String get envManagementUnknown => 'Unbekannt';

  @override
  String envManagementUsagePercent(int percent) {
    return 'Auslastung $percent%';
  }

  @override
  String get envManagementEnvironmentHealthyUpgrade =>
      'Umgebung in Ordnung (Upgrade empfohlen)';

  @override
  String get envManagementEnvironmentHealthy => 'Umgebung in Ordnung';

  @override
  String get envManagementRepositoryReadFailed =>
      'Lesen der Repository-Konfiguration fehlgeschlagen';

  @override
  String get envManagementEnvironmentAbnormal => 'Umgebung fehlerhaft';

  @override
  String get envRepoStatusNormal => 'Normal';

  @override
  String get envRepoStatusNotConfigured => 'Nicht konfiguriert';

  @override
  String get envRepoStatusMisconfigured => 'Falsch konfiguriert';

  @override
  String get envRepoStatusUnavailable => 'Nicht verfügbar';

  @override
  String get envRepoStatusUnknown => 'Unbekannt';

  @override
  String get envLocalDataDetectionFailed => 'Erkennung fehlgeschlagen';

  @override
  String get envLocalDataUnavailable => 'Nicht verfügbar';

  @override
  String get envLocalDataNormal => 'Normal';

  @override
  String get envIssueLlCliUnavailableTitle => 'll-cli nicht verfügbar';

  @override
  String get envIssueLlCliUnavailableDescription =>
      'Es wurde keine nutzbare Linyaps-Kommandozeilenumgebung erkannt.';

  @override
  String get envIssueRepositoryNotConfiguredTitle =>
      'Kein Linyaps-Repository konfiguriert';

  @override
  String get envIssueRepositoryNotConfiguredDescription =>
      'Derzeit gibt es keine nutzbare Repository-Konfiguration. Bitte zuerst ein Repository hinzufügen oder reparieren.';

  @override
  String get envIssueDataPermissionTitle =>
      'Fehlerhafte Berechtigungen im Linyaps-Datenverzeichnis';

  @override
  String envIssueDataPermissionDescription(String serviceUser) {
    return 'll-package-manager läuft als Benutzer $serviceUser, aber der Eigentümer des Linyaps-Datenverzeichnisses oder wichtiger Statusdateien ist fehlerhaft. Dies kann Repository-Migrationen, Download-Objekte oder das Erstellen von Layern beeinträchtigen.';
  }

  @override
  String get envIssueLocalDataDetectionTitle =>
      'Erkennung der Linyaps-Lokaldaten fehlgeschlagen';

  @override
  String get envIssueLocalDataDetectionDescription =>
      'Die Leseprüfung der linyaps-Lokaldaten konnte nicht ausgeführt werden. Bitte den Status von ll-cli und dem package-manager-Dienst prüfen.';

  @override
  String get envIssueLocalDataUnavailableTitle =>
      'Linyaps-Lokaldaten nicht verfügbar';

  @override
  String get envIssueLocalDataUnavailableDescription =>
      'Installierte App-Daten konnten nicht über den linyaps-Laufzeitpfad gelesen werden. App-Liste, Installation oder Ausführung können beeinträchtigt sein. Bitte zuerst Berechtigungen des Linyaps-Datenverzeichnisses und Zustand der Basisumgebung prüfen und dann bei Bedarf reparieren.';

  @override
  String get envIssueStorageSpaceTitle =>
      'Zu wenig Speicherplatz am Linyaps-Speicherort';

  @override
  String envIssueStorageSpaceDescription(String path, int percent) {
    return 'Das Dateisystem mit $path ist derzeit zu etwa $percent% ausgelastet. Bitte aufräumen oder den Speicherort verschieben.';
  }

  @override
  String get envIssueRunningAppsTitle => 'Linyaps-Apps laufen derzeit';

  @override
  String envIssueRunningAppsDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Linyaps-Anwendungen',
      one: '$count Linyaps-Anwendung',
    );
    return 'Derzeit laufen noch $_temp0. Vor dem Verschieben des Speicherorts müssen diese geschlossen werden.';
  }

  @override
  String get envRepairAction => 'Reparieren';

  @override
  String get envHandleAction => 'Behandeln';

  @override
  String get envRepairLocalDataTitle => 'Linyaps-Lokaldaten reparieren';

  @override
  String get envRepairLocalDataMessage =>
      'Mit Administratorrechten wird versucht, die Linyaps-Lokaldaten zu reparieren. Werden Apps oder Basisumgebungsdaten erkannt, die neu geladen werden müssen, kann es zu Downloads und längerer Dauer kommen. Fortfahren?';

  @override
  String get envRepairLocalDataConfirm => 'Reparatur ausführen';

  @override
  String get envRepairPermissionTitle =>
      'Berechtigungen des Linyaps-Datenverzeichnisses reparieren';

  @override
  String envRepairPermissionMessage(String rootPath, String serviceUser) {
    return 'Mit Administratorrechten werden die Eigentümer wichtiger Verzeichnisse und Statusdateien unter $rootPath wieder auf $serviceUser gesetzt und der Linyaps package-manager neu gestartet. Fortfahren?';
  }

  @override
  String get envRepairPermissionConfirm => 'Berechtigungen reparieren';

  @override
  String get envMoveStorageTitle => 'Linyaps-Speicherort verschieben';

  @override
  String envMoveStorageMessage(String rootPath, String targetPath) {
    return '$rootPath wird nach $targetPath kopiert und ein systemd-bind-mount erstellt. Bitte sicherstellen, dass die Zielpartition genügend freien Speicherplatz hat.';
  }

  @override
  String get envMoveStorageConfirm => 'Verschieben starten';

  @override
  String get envAddRepositoryTitle => 'Linyaps-Repository hinzufügen';

  @override
  String get envRepositoryName => 'Repository-Name';

  @override
  String get envRepositoryAddress => 'Repository-Adresse';

  @override
  String get envRepositoryAliasOptional => 'Alias (optional)';

  @override
  String get envAddAction => 'Hinzufügen';

  @override
  String get envSaveAction => 'Speichern';

  @override
  String get envDeleteAction => 'Löschen';

  @override
  String envUpdateRepositoryTitle(String name) {
    return 'Repository-Adresse ändern: $name';
  }

  @override
  String envSetPriorityTitle(String name) {
    return 'Priorität festlegen: $name';
  }

  @override
  String get envRepositoryPriority => 'Priorität';

  @override
  String get envPriorityMustBeNumber => 'Die Priorität muss eine Zahl sein';

  @override
  String get envRemoveRepositoryTitle => 'Repository löschen';

  @override
  String envRemoveRepositoryMessage(String name) {
    return 'Repository $name wirklich löschen?';
  }

  @override
  String get envRepositoryAdded => 'Repository hinzugefügt';

  @override
  String envRepositoryAddFailed(String error) {
    return 'Hinzufügen des Repositorys fehlgeschlagen: $error';
  }

  @override
  String get envRepositoryUpdated => 'Repository aktualisiert';

  @override
  String envRepositoryUpdateFailed(String error) {
    return 'Aktualisierung des Repositorys fehlgeschlagen: $error';
  }

  @override
  String get envPriorityUpdated => 'Priorität aktualisiert';

  @override
  String envPriorityUpdateFailed(String error) {
    return 'Festlegen der Priorität fehlgeschlagen: $error';
  }

  @override
  String get envRepositoryRemoved => 'Repository gelöscht';

  @override
  String envRepositoryRemoveFailed(String error) {
    return 'Löschen des Repositorys fehlgeschlagen: $error';
  }

  @override
  String get envDefaultRepositoryUpdated => 'Standard-Repository aktualisiert';

  @override
  String envDefaultRepositoryUpdateFailed(String error) {
    return 'Festlegen des Standard-Repositorys fehlgeschlagen: $error';
  }

  @override
  String get envMirrorEnabled => 'Spiegel aktiviert';

  @override
  String get envMirrorDisabled => 'Spiegel deaktiviert';

  @override
  String envMirrorUpdateFailed(String error) {
    return 'Ändern des Spiegelstatus fehlgeschlagen: $error';
  }

  @override
  String get envOpenLogDirectoryFailed =>
      'Log-Verzeichnis konnte nicht geöffnet werden';

  @override
  String get envRepositoryNotLoaded =>
      'Repository-Konfiguration noch nicht geladen';

  @override
  String envRepositoryDefaultValue(String name) {
    return 'Standard-Repository: $name';
  }

  @override
  String get envNotSet => 'Nicht festgelegt';

  @override
  String get envAddRepository => 'Repository hinzufügen';

  @override
  String get envNoRepositories => 'Keine Repository-Konfiguration vorhanden';

  @override
  String get envDefaultBadge => 'Standard';

  @override
  String envRepositoryDetails(String name, String priority) {
    return 'name=$name  priority=$priority';
  }

  @override
  String get envRepositoryActions => 'Repository-Aktionen';

  @override
  String get envEditAddress => 'Adresse ändern';

  @override
  String get envSetDefault => 'Als Standard festlegen';

  @override
  String get envSetPriority => 'Priorität festlegen';

  @override
  String get envEnableMirror => 'Spiegel aktivieren';

  @override
  String get envDisableMirror => 'Spiegel deaktivieren';

  @override
  String get envCurrentStorageLocation => 'Aktueller Speicherort';

  @override
  String get envStorageNotAnalyzed =>
      'Analyse des Speicherorts noch nicht abgeschlossen';

  @override
  String envStorageSummary(String path, int percent) {
    return '$path  Auslastung $percent%';
  }

  @override
  String get envNewStorageLocation => 'Neuer Speicherort';

  @override
  String get envStorageMoveMethod => 'Verschiebeart';

  @override
  String envStorageMoveMethodDescription(String rootPath) {
    return 'Linyaps unterstützt derzeit keine direkte Änderung des Installationsverzeichnisses. Hier werden die Daten kopiert und anschließend ein systemd-bind-mount erstellt, der das neue Verzeichnis in $rootPath einhängt.';
  }

  @override
  String get envMoveStorageAction => 'Speicherort verschieben';

  @override
  String get envCloseAppsBeforeMoveTitle =>
      'Vor dem Verschieben müssen Apps geschlossen werden';

  @override
  String envCloseAppsBeforeMoveMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Linyaps-Anwendungen',
      one: '$count Linyaps-Anwendung',
    );
    return 'Derzeit laufen noch $_temp0.';
  }

  @override
  String get envResultDataPermissionCompleted =>
      'Berechtigungen des Linyaps-Datenverzeichnisses repariert';

  @override
  String get envResultDataPermissionFailed =>
      'Reparatur der Berechtigungen des Linyaps-Datenverzeichnisses fehlgeschlagen';

  @override
  String get envResultLocalDataUnsupported =>
      'Die aktuellen Systemkomponenten unterstützen das automatische Bereinigen problematischer Objekte nicht; die Linyaps-Lokaldaten können nicht automatisch repariert werden. Bitte die Systemkomponenten aktualisieren oder Distributionswerkzeuge verwenden.';

  @override
  String get envResultLocalDataCompleted =>
      'Reparatur der Linyaps-Lokaldaten ausgeführt';

  @override
  String get envResultLocalDataCompletedLegacy =>
      'Reparatur der Linyaps-Lokaldaten ausgeführt (kompatibel mit Parametern älterer Systemversionen)';

  @override
  String get envResultLocalDataFailed =>
      'Reparatur der Linyaps-Lokaldaten fehlgeschlagen';

  @override
  String get envResultLocalDataChecksumMismatch =>
      'Bei der erneuten Prüfung der Linyaps-Lokaldaten wurde eine abweichende Prüfsumme eines Objekts festgestellt; nach der automatischen Bereinigung war die Reparatur nicht abgeschlossen. Tritt das nach erneutem Laden wieder auf, ist in der Regel eine Korrektur der Upstream-Repository-Daten oder der linyaps-Lokalspeicherkompatibilität nötig.';

  @override
  String get envPartialCommitsUnknown => 'Teilweise partial commits';

  @override
  String envPartialCommitsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count partial commits',
      one: '$count partial commit',
    );
    return '$_temp0';
  }

  @override
  String envResultLocalDataRepullCompleted(String partialCommits) {
    return 'Problematische Objekte der Linyaps-Lokaldaten wurden bereinigt und $partialCommits neu geladen; die erneute Prüfung war erfolgreich.';
  }

  @override
  String envResultLocalDataRepullCompletedLegacy(String partialCommits) {
    return 'Problematische Objekte der Linyaps-Lokaldaten wurden bereinigt und $partialCommits neu geladen; die erneute Prüfung war erfolgreich (kompatibel mit Parametern älterer Systemversionen).';
  }

  @override
  String envResultLocalDataRepullFailed(String partialCommits) {
    return 'Automatisch behandelbare problematische Objekte der Linyaps-Lokaldaten wurden bereinigt und ein erneutes Laden von $partialCommits versucht, doch die erneute Prüfung schlug weiterhin fehl. Bitte im Log die Ursache für das fehlgeschlagene Laden bzw. die fehlgeschlagene Prüfung der jeweiligen refs nachsehen.';
  }

  @override
  String envResultLocalDataRepullFailedLegacy(String partialCommits) {
    return 'Automatisch behandelbare problematische Objekte der Linyaps-Lokaldaten wurden bereinigt und ein erneutes Laden von $partialCommits versucht, doch die erneute Prüfung schlug weiterhin fehl. Bitte im Log die Ursache für das fehlgeschlagene Laden bzw. die fehlgeschlagene Prüfung der jeweiligen refs nachsehen (kompatibel mit Parametern älterer Systemversionen).';
  }

  @override
  String envResultLocalDataRepullChecksumMismatch(String partialCommits) {
    return 'Automatisch behandelbare problematische Objekte der Linyaps-Lokaldaten wurden bereinigt und ein erneutes Laden von $partialCommits versucht, doch die erneute Prüfung ergab weiterhin abweichende Prüfsummen. Möglicherweise sind die Upstream-Repository-Daten mit dem linyaps-Lokalspeichermodus inkompatibel.';
  }

  @override
  String envResultLocalDataRepullChecksumMismatchLegacy(String partialCommits) {
    return 'Automatisch behandelbare problematische Objekte der Linyaps-Lokaldaten wurden bereinigt und ein erneutes Laden von $partialCommits versucht, doch die erneute Prüfung ergab weiterhin abweichende Prüfsummen. Möglicherweise sind die Upstream-Repository-Daten mit dem linyaps-Lokalspeichermodus inkompatibel (kompatibel mit Parametern älterer Systemversionen).';
  }

  @override
  String envResultStorageBlockedRunningApps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Linyaps-Anwendungen',
      one: '$count Linyaps-Anwendung',
    );
    return 'Es laufen noch $_temp0. Bitte schließen Sie diese, bevor Sie den Speicherort verschieben.';
  }

  @override
  String get envResultStorageBlockedActiveTask =>
      'In der Download-Verwaltung laufen noch Installations- oder Aktualisierungsaufgaben. Bitte warten, abbrechen und erst dann den Linyaps-Speicherort verschieben.';

  @override
  String envResultStorageBlockedNamedTask(String name) {
    return 'Derzeit wird „$name“ verarbeitet. Bitte warten, bis es abgeschlossen ist, oder die Aufgabe abbrechen, bevor Sie den Linyaps-Speicherort verschieben.';
  }

  @override
  String envResultStorageAlreadyBindMounted(String path) {
    return '$path ist bereits ein Bind-Mount. Bitte zuerst die bestehende Mount-Konfiguration prüfen, bevor migriert wird.';
  }

  @override
  String envResultStorageFilesystemUnavailable(String path) {
    return 'Speicherplatz des Dateisystems am Zielpfad nicht lesbar: $path';
  }

  @override
  String get envResultStorageSpaceUnknown =>
      'Speicherplatz des aktuellen Verzeichnisses oder Zielpfads konnte nicht ermittelt werden. Bitte prüfen und erneut versuchen.';

  @override
  String envResultStorageInsufficientSpace(
    String requiredSpace,
    String availableSpace,
  ) {
    return 'Am Zielpfad ist nicht genug Speicherplatz frei. Es werden mindestens $requiredSpace benötigt, verfügbar sind derzeit $availableSpace.';
  }

  @override
  String get envResultStorageTargetNotAbsolute =>
      'Der Zielpfad muss ein absoluter Pfad sein.';

  @override
  String get envResultStorageTargetContainsLineBreak =>
      'Der Zielpfad darf keine Zeilenumbrüche enthalten.';

  @override
  String get envResultStorageTargetUnsafeSystemPath =>
      'Der Zielpfad darf weder das Systemstammverzeichnis noch das aktuelle Linyaps-Verzeichnis sein.';

  @override
  String get envResultStorageTargetInsideCurrentRoot =>
      'Der Zielpfad darf nicht innerhalb des aktuellen Linyaps-Verzeichnisses liegen.';

  @override
  String get envResultStorageMoveCompleted => 'Linyaps-Speicherort verschoben';

  @override
  String get envResultStorageMoveFailed =>
      'Verschieben des Linyaps-Speicherorts fehlgeschlagen';

  @override
  String envResultUnexpectedFailure(String error) {
    return 'Aktion fehlgeschlagen: $error';
  }

  @override
  String get errorSolutionHelpTooltip => 'Lösungsvorschlag anzeigen';

  @override
  String get a11yErrorSolutionHelp =>
      'Lösungsvorschlag für diesen Installationsfehler nachschlagen';

  @override
  String get errorSolutionNoSolution => 'Noch kein Lösungsvorschlag';

  @override
  String get errorSolutionQueryFailed =>
      'Abfrage fehlgeschlagen. Bitte erneut versuchen';

  @override
  String get errorSolutionRetry => 'Erneut abfragen';

  @override
  String get errorSolutionCommunityPost => 'In der Community fragen';

  @override
  String get errorSolutionRepair => 'Ein-Klick-Reparatur';

  @override
  String get errorSolutionClose => 'Lösungsvorschlag schließen';

  @override
  String get errorSolutionRemoteImage => 'Remote-Bild der Lösung';

  @override
  String get errorSolutionImageBlocked =>
      'Nicht-netzwerkseitiges Bild wurde blockiert';

  @override
  String get errorSolutionImageLoadFailed =>
      'Remote-Bild konnte nicht geladen werden';

  @override
  String get scriptReviewTitle => 'Vorschau des Skriptinhalts';

  @override
  String get scriptReviewSemanticLabel =>
      'Vollständiges Reparaturskript, das gleich ausgeführt wird';

  @override
  String get executeRepairScript => 'Bestätigen und ausführen';

  @override
  String get repairExecutionTitle => 'Ein-Klick-Reparatur';

  @override
  String get repairExecuting => 'Reparaturskript wird ausgeführt…';

  @override
  String get repairOutputTitle => 'Live-Ausgabe';

  @override
  String get repairOutputEmpty => 'Warte auf Skriptausgabe…';

  @override
  String repairOutputTruncated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Zeilen',
      one: '$count Zeile',
    );
    return 'Die Oberfläche lässt die ersten $_temp0 weg. Den vollständigen Inhalt finden Sie im Log.';
  }

  @override
  String get repairCompleteRetry =>
      'Reparatur abgeschlossen. Bitte die Installation erneut versuchen.';

  @override
  String repairFailedWithExitCode(int exitCode) {
    return 'Ausführung des Reparaturskripts fehlgeschlagen (Exit-Code $exitCode).';
  }

  @override
  String get repairTimedOut =>
      'Die Ausführung des Reparaturskripts überschritt 30 Minuten; das Warten wurde beendet. Bitte im Log den Systemzustand prüfen.';

  @override
  String repairExecutionError(String message) {
    return 'Reparaturskript konnte nicht ausgeführt werden: $message';
  }

  @override
  String get repairInvalidSignature =>
      'Die Signatur des Reparaturskripts ist ungültig; die Ausführung wurde blockiert.';

  @override
  String get openRepairLog => 'Log-Verzeichnis öffnen';

  @override
  String get copyRepairOutput => 'Aktuelle Ausgabe kopieren';

  @override
  String repairElapsedTime(String elapsed) {
    return 'Laufzeit $elapsed';
  }

  @override
  String get envBrowseNotice =>
      'Du kannst den Store weiter durchsuchen, nach Apps suchen und Details ansehen. Zum Installieren, Ausführen und Verwalten lokaler Apps sowie für App-Updates wird eine funktionierende Linglong-Umgebung benötigt.';

  @override
  String get continueBrowsing => 'Weiter stöbern';

  @override
  String get envRequiredTitle => 'Linglong-Umgebung erforderlich';

  @override
  String get envRequiredDescription =>
      'Diese Funktion benötigt eine lokale Linglong-Umgebung. Installiere oder repariere sie, um installierte Apps und App-Updates zu verwalten. Du kannst weiterhin im Store stöbern, nach Apps suchen und Details ansehen.';

  @override
  String get configureLinglongEnvironment =>
      'Umgebung installieren oder reparieren';

  @override
  String get envInstallationInProgressNotice =>
      'Die Installation läuft. Bitte warte bis zum Abschluss. Dieser Hinweis kann während der Installation nicht geschlossen werden.';

  @override
  String get a11yContinueBrowsing =>
      'Umgebungshinweis schließen und weiter im Store stöbern';

  @override
  String get a11yConfigureLinglongEnvironment =>
      'Linglong-Umgebung installieren oder reparieren';

  @override
  String get a11yManualLinglongEnvironmentInstallation =>
      'Anleitung zur manuellen Linglong-Installation öffnen';

  @override
  String get a11yRecheckLinglongEnvironment =>
      'Linglong-Umgebung erneut prüfen';

  @override
  String get a11yCopyLinglongEnvironmentDiagnostic =>
      'Diagnose der Linglong-Umgebung kopieren';

  @override
  String get a11yOpenLinglongInstallLogDirectory =>
      'Ordner mit Linglong-Installationsprotokollen öffnen';

  @override
  String get a11yRestartLinglongPackageManagerService =>
      'Linglong-Paketmanagerdienst neu starten';

  @override
  String get analysisStorage => 'Speicher';

  @override
  String get analysisEntryHint =>
      'Speicherbelegung und Abhängigkeiten der installierten Version anzeigen';

  @override
  String get analysisFootprint => 'Geschätzter Speicherbedarf';

  @override
  String get analysisApplication => 'Anwendung';

  @override
  String get analysisExtension => 'Erweiterung';

  @override
  String get localFiles => 'Lokale Daten';

  @override
  String get localCache => 'App-Cache';

  @override
  String get localPrefs => 'Einstellungen';

  @override
  String get localState => 'Gespeicherter Zustand';

  @override
  String get localContent => 'App-Daten';

  @override
  String get localHistory => 'Daten deinstallierter Apps';

  @override
  String get localEmpty => 'Keine sicher entfernbaren privaten Daten';

  @override
  String get localKeep => 'Lokale Daten bleiben standardmäßig erhalten.';

  @override
  String get localSelect => 'Zum Verschieben in den Papierkorb auswählen';

  @override
  String get localPrivateWarning =>
      'Die Auswahl kann Anmeldedaten, persönliche Dateien oder Chats enthalten.';

  @override
  String get localTrash => 'In den Papierkorb';

  @override
  String get localUninstall => 'Deinstallieren und bereinigen';

  @override
  String get localForce => 'Beenden erzwingen, deinstallieren und bereinigen';

  @override
  String get localMoved =>
      'In den Papierkorb verschoben. Leere ihn, um Speicher freizugeben.';

  @override
  String get localPartial =>
      'Einige Elemente wurden in den Papierkorb verschoben, der Rest blieb erhalten.';

  @override
  String get localRetained =>
      'Daten behalten. Aktualisieren und erneut versuchen.';

  @override
  String get localBusy =>
      'App in Gebrauch oder Installation geändert. Daten behalten.';

  @override
  String get localVersions =>
      'Lokale Daten bleiben für andere Versionen erhalten.';

  @override
  String get localUnavailable => 'Lokale Daten nicht prüfbar';

  @override
  String get localClosed =>
      'App zuerst schließen. Nur der private Cache kann geleert werden.';

  @override
  String localAsk(String name) {
    return '$name deinstallieren?';
  }

  @override
  String get upgradeDepsOnly => 'Nur Abhängigkeiten aktualisieren';

  @override
  String get upgradeAllDeps => 'Abhängigkeiten aller Apps aktualisieren';

  @override
  String get upgradeAllDepsConfirmTitle =>
      'Abhängigkeiten aller Apps aktualisieren';

  @override
  String get upgradeAllDepsConfirmMessage =>
      'Prüft und aktualisiert gemeinsame Abhängigkeiten (z. B. Base und Runtime) aller installierten Linglong-Apps, während die App-Versionen selbst unverändert bleiben.\n\nHinweis: Das Aktualisieren gemeinsamer Abhängigkeiten kann andere Apps beeinflussen, die dieselbe Laufzeitumgebung nutzen. Fortfahren?';

  @override
  String get upgradeAllDepsTaskName =>
      'Abhängigkeiten aller installierten Apps';

  @override
  String get upgradeDepsActionLabel => 'Abhängigkeits-Update';

  @override
  String get favoritesTab => 'Favoriten';

  @override
  String get favoriteAdd => 'Zu Favoriten hinzufügen';

  @override
  String get favoriteRemove => 'Aus Favoriten entfernen';

  @override
  String favoriteAddedMessage(String name) {
    return '„$name“ zu Favoriten hinzugefügt';
  }

  @override
  String favoriteRemovedMessage(String name) {
    return '„$name“ aus Favoriten entfernt';
  }

  @override
  String get favoriteSaveFailed =>
      'Favoriten konnten nicht gespeichert werden. Bitte erneut versuchen.';

  @override
  String get favoritesEmptyTitle => 'Noch keine Favoriten';

  @override
  String get favoritesEmptyDescription =>
      'Füge häufig genutzte Apps über die Detailseite oder per Rechtsklick auf eine App-Karte hinzu.';

  @override
  String get searchFavoriteApps => 'Favoriten durchsuchen...';
}
