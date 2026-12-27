// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get a11yMirrorAddRepository => 'Ajouter un dépôt';

  @override
  String get a11yMirrorActions => 'Actions sur le dépôt';

  @override
  String get a11yMirrorCopyDiagnostic => 'Copier le message d\'erreur';

  @override
  String get a11yMirrorConfirm => 'Confirmer';

  @override
  String get a11yMirrorCancel => 'Annuler';

  @override
  String get a11yMirrorRepositories => 'Liste des paramètres des miroirs';

  @override
  String get mirrorRegionTitle => 'Région du miroir';

  @override
  String get mirrorRegionAuto => 'Automatique';

  @override
  String get mirrorRegionChina => 'Chine (CN)';

  @override
  String get mirrorRegionUnitedStates => 'États-Unis (US)';

  @override
  String get mirrorRegionEurope => 'Europe (EU)';

  @override
  String get mirrorRegionCustom => 'Région personnalisée';

  @override
  String get mirrorRegionCode => 'Code de région';

  @override
  String get mirrorRegionInvalid =>
      'Utilisez lettres, chiffres, tirets ou tirets bas, en commençant par une lettre ou un chiffre.';

  @override
  String get mirrorConfigurationUnconfirmed =>
      'Paramètres envoyés ; état non confirmé';

  @override
  String get mirrorStatusUnknown => 'État du miroir inconnu';

  @override
  String get mirrorCustomRegionTitle => 'Définir la région du miroir';

  @override
  String a11yMirrorToggle(String repository) {
    return 'Interrupteur du miroir pour $repository';
  }

  @override
  String a11yMirrorRegion(String repository) {
    return 'Région du miroir pour $repository';
  }

  @override
  String get a11yMirrorDiagnostic => 'Diagnostic de configuration du miroir';

  @override
  String get a11yAnalysisRefresh => 'Actualiser';

  @override
  String get a11yAnalysisRetry => 'Réessayer';

  @override
  String get a11yAnalysisCopy => 'Copier';

  @override
  String get a11yAnalysisSort => 'Trier les modules';

  @override
  String get a11yAnalysisVersion => 'Version installée';

  @override
  String get analysisSpace => 'Analyse de l’espace';

  @override
  String get analysisApp => 'Espace et dépendances';

  @override
  String get analysisRepository => 'Espace du dépôt';

  @override
  String get analysisModulesTotal => 'Total des modules installés';

  @override
  String get analysisActual => 'Estimation répartie';

  @override
  String get analysisExclusive => 'Exclusif';

  @override
  String get analysisShared => 'Partagé';

  @override
  String get analysisLogical => 'Logique';

  @override
  String get analysisDependencies => 'Environnement';

  @override
  String get analysisEmpty => 'Aucune donnée d’analyse';

  @override
  String get analysisSearch => 'Rechercher des modules';

  @override
  String get analysisSort => 'Trier les modules';

  @override
  String get analysisAllocationNotice =>
      'Les blocs partagés sont répartis entre les modules. Ces valeurs ne représentent pas l’espace libéré par une désinstallation.';

  @override
  String get analysisInstalledVersion => 'Version installée';

  @override
  String get analysisNoMatches => 'Aucun module correspondant';

  @override
  String get analysisDescending => 'Plus grands d’abord';

  @override
  String get a11yAnalysisArea => 'Analyse de l’espace';

  @override
  String get a11yAnalysisApp => 'Espace et dépendances';

  @override
  String get appTitle => 'Linyaps Store Édition Communautaire';

  @override
  String get linuxDesktopNameNightly =>
      'Linyaps Store Édition Communautaire Nightly';

  @override
  String get linuxDesktopGenericName => 'Magasin d\'applications';

  @override
  String get linuxDesktopComment =>
      'Parcourir, installer et gérer les applications Linyaps';

  @override
  String get linuxDesktopCommentNightly =>
      'Build Nightly pour parcourir, installer et gérer les applications Linyaps';

  @override
  String get linuxDesktopKeywords => 'linyaps;magasin;applications;paquets;';

  @override
  String get linuxAppStreamDescription =>
      'Un magasin d\'applications de bureau pour parcourir, installer et gérer les applications Linyaps.';

  @override
  String get recommend => 'Recommandés';

  @override
  String get allApps => 'Toutes les applications';

  @override
  String get ranking => 'Classement';

  @override
  String get myApps => 'Mes applications';

  @override
  String get update => 'Mettre à jour';

  @override
  String get settings => 'Paramètres';

  @override
  String get category => 'Catégorie';

  @override
  String get office => 'Bureautique';

  @override
  String get system => 'Système';

  @override
  String get develop => 'Développement';

  @override
  String get entertainment => 'Divertissement';

  @override
  String get searchPlaceholder => 'Rechercher une application ici';

  @override
  String get search => 'Rechercher';

  @override
  String get refresh => 'Actualiser';

  @override
  String get linglongRecommend => 'Recommandations Linyaps';

  @override
  String get loading => 'Chargement...';

  @override
  String get installing => 'Installation...';

  @override
  String get success => 'Réussi';

  @override
  String get failed => 'Échec';

  @override
  String get cancel => 'Annuler';

  @override
  String get noMoreData => 'Aucune autre donnée';

  @override
  String get install => 'Installer';

  @override
  String get uninstall => 'Désinstaller';

  @override
  String get open => 'Ouvrir';

  @override
  String get update_action => 'Mettre à jour';

  @override
  String get run => 'Lancer';

  @override
  String get confirm => 'Confirmer';

  @override
  String get viewDetail => 'Voir les détails';

  @override
  String get screenShots => 'Captures d\'écran';

  @override
  String get versionSelect => 'Choix de la version';

  @override
  String get versionNumber => 'Numéro de version';

  @override
  String get appType => 'Type d\'application';

  @override
  String get channel => 'Canal';

  @override
  String get mode => 'Mode';

  @override
  String get repoSource => 'Source du dépôt';

  @override
  String get fileSize => 'Taille du fichier';

  @override
  String get downloadCount => 'Téléchargements';

  @override
  String get operation => 'Opération';

  @override
  String get linglongProcess => 'Processus Linyaps';

  @override
  String get baseSetting => 'Réglages de base';

  @override
  String get about => 'À propos';

  @override
  String get envMissing => 'L\'environnement Linyaps est absent de ce système';

  @override
  String get envMissingDetail =>
      'Aucun composant Linyaps n\'a été détecté ou la version est trop ancienne. Une installation préalable est requise pour utiliser le magasin.';

  @override
  String get autoInstall => 'Installation automatique';

  @override
  String get manualInstall => 'Installation manuelle';

  @override
  String get recheck => 'Revérifier';

  @override
  String get exitStore => 'Quitter le magasin';

  @override
  String get errorNetwork => 'Échec de la connexion réseau';

  @override
  String get errorNetworkDetail =>
      'Vérifiez la connexion réseau puis réessayez';

  @override
  String get errorInstallFailed => 'Échec de l\'installation';

  @override
  String get errorUninstallFailed => 'Échec de la désinstallation';

  @override
  String get errorUpdateFailed => 'Échec de la mise à jour';

  @override
  String get errorUnknown => 'Erreur inconnue';

  @override
  String get retry => 'Réessayer';

  @override
  String get downloading => 'Téléchargement...';

  @override
  String get downloadComplete => 'Téléchargement terminé';

  @override
  String get installComplete => 'Installation terminée';

  @override
  String get uninstallComplete => 'Désinstallation terminée';

  @override
  String get updateComplete => 'Mise à jour terminée';

  @override
  String get noApps => 'Aucune application';

  @override
  String get noInstalledApps => 'Aucune application installée';

  @override
  String get noInstalledAppsHint =>
      'Vous n\'avez encore installé aucune application Linyaps. Jetez un œil à la page des recommandations';

  @override
  String get noUpdateApps => 'Aucune mise à jour disponible';

  @override
  String get version => 'Version';

  @override
  String get size => 'Taille';

  @override
  String get description => 'Description';

  @override
  String get developer => 'Développeur';

  @override
  String get confirmDelete => 'Confirmer la suppression';

  @override
  String get confirmDeleteMessage =>
      'Voulez-vous vraiment supprimer cet élément ? Cette action est irréversible.';

  @override
  String get confirmUninstall => 'Confirmer la désinstallation';

  @override
  String get confirmUninstallMessage =>
      'Voulez-vous vraiment désinstaller cette application ?';

  @override
  String get noData => 'Aucune donnée';

  @override
  String get noDataDescription => 'Il n\'y a encore rien ici';

  @override
  String get pageNotFound => 'Page introuvable';

  @override
  String get pageNotFoundDescription => 'Désolé, la page est introuvable';

  @override
  String get backToHome => 'Retour à l\'accueil';

  @override
  String get searchApps => 'Rechercher des applications...';

  @override
  String get languageSettings => 'Paramètres de langue';

  @override
  String get themeSettings => 'Paramètres de thème';

  @override
  String get fontSettings => 'Paramètres de police';

  @override
  String get cacheManagement => 'Gestion du cache';

  @override
  String get storeOptions => 'Options du magasin';

  @override
  String get fontSettingsHint =>
      'Le réglage système de la police sert de valeur de base ; les ajustements ci-dessous s\'y ajoutent.';

  @override
  String get fontSizeAdjustment => 'Taille de la police';

  @override
  String get fontWeightAdjustmentLabel => 'Épaisseur de la police';

  @override
  String get fontWeightLighter => 'Plus fin';

  @override
  String get fontWeightNormal => 'Standard';

  @override
  String get fontWeightBolder => 'Plus gras';

  @override
  String fontScalePercent(int percent) {
    return '$percent%';
  }

  @override
  String get checkUpdate => 'Rechercher des mises à jour';

  @override
  String currentVersion(String version) {
    return 'Version actuelle : $version';
  }

  @override
  String newVersionFound(String tagName, String currentVersion) {
    return 'Nouvelle version $tagName détectée, version actuelle $currentVersion';
  }

  @override
  String alreadyLatest(String version) {
    return '$version est déjà la dernière version';
  }

  @override
  String get checkingUpdate => 'Recherche de mises à jour...';

  @override
  String get goDownload => 'Aller au téléchargement';

  @override
  String get updateNow => 'Mettre à jour maintenant';

  @override
  String get updateDetectingInstallation =>
      'Détection du mode d\'installation...';

  @override
  String get updateResolvingAsset => 'Sélection du paquet d\'installation...';

  @override
  String get updateDownloading => 'Téléchargement du paquet de mise à jour...';

  @override
  String get updateVerifying => 'Vérification du paquet de mise à jour...';

  @override
  String get updateInstalling => 'Installation de la mise à jour...';

  @override
  String get updateSucceeded =>
      'Mise à jour installée. Veuillez fermer puis rouvrir l\'application pour utiliser la nouvelle version';

  @override
  String get updateFailed => 'Échec de la mise à jour';

  @override
  String get updateCancelled => 'Mise à jour annulée';

  @override
  String get updateRetry => 'Réessayer';

  @override
  String get updateManualInstallHint =>
      'Mise à jour automatique impossible. Veuillez installer manuellement depuis la page de téléchargement';

  @override
  String get updateUnsupportedArch =>
      'L\'architecture actuelle ne prend pas en charge l\'installation automatique';

  @override
  String get updateChecksumMissing =>
      'Informations de somme de contrôle du paquet manquantes ; installation interrompue';

  @override
  String get updateChecksumFailed =>
      'Échec de la vérification du paquet de mise à jour ; installation interrompue';

  @override
  String get cacheSize => 'Taille du cache';

  @override
  String get startupCheckUpdate =>
      'Rechercher les mises à jour du magasin au démarrage';

  @override
  String get startupCheckUpdateDesc =>
      'Vérifie à chaque démarrage si une nouvelle version est disponible';

  @override
  String get systemNotifications => 'Notifications système';

  @override
  String get systemNotificationsDescription =>
      'Affiche le résultat de la mise à jour groupée dans une notification de bureau';

  @override
  String get userExperienceProgram => 'Programme d\'expérience utilisateur';

  @override
  String get userExperienceProgramDesc =>
      'Envoyer des statistiques d\'utilisation anonymes pour aider à améliorer le magasin';

  @override
  String get userExperienceProgramDialogIntro =>
      'En rejoignant le programme d\'expérience utilisateur, vous aidez à améliorer le magasin Linyaps. Seules quelques informations anonymes sont collectées, pour améliorer les recommandations d\'applications et le téléchargement :';

  @override
  String get userExperienceProgramDialogItemIdentity =>
      'Identifiant d\'appareil anonyme (une chaîne aléatoire qui ne permet pas de vous identifier)';

  @override
  String get userExperienceProgramDialogItemSystem =>
      'Architecture système, version du système et du noyau, nom d\'hôte, version de l\'environnement Linyaps';

  @override
  String get userExperienceProgramDialogItemApps =>
      'Liste des applications Linyaps installées, ainsi que les enregistrements d\'installation, de mise à jour et de désinstallation';

  @override
  String get userExperienceProgramDialogItemNetwork =>
      'Adresse réseau (uniquement pour les statistiques régionales)';

  @override
  String get userExperienceProgramDialogFooter =>
      'Ces informations ne sont pas associées à votre identité réelle et ne servent pas à vous identifier. Vous pouvez désactiver l\'interrupteur à tout moment ; plus aucune donnée ne sera alors envoyée.';

  @override
  String get a11yUserExperienceProgramInfo =>
      'Consulter la description des informations collectées par le programme d\'expérience utilisateur';

  @override
  String updateBatchAllSucceededTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count applications mises à jour',
      many: '$count d\'applications mises à jour',
      one: '$count application mise à jour',
    );
    return '$_temp0';
  }

  @override
  String get updateBatchFinishedTitle => 'Mise à jour groupée terminée';

  @override
  String get updateBatchNoSuccessTitle =>
      'Mise à jour des applications non terminée';

  @override
  String updateBatchResultSummary(String summary) {
    return 'Résultat : $summary';
  }

  @override
  String get updateBatchResultSeparator => ', ';

  @override
  String updateBatchSucceededCount(int count) {
    return 'Réussies : $count';
  }

  @override
  String updateBatchFailedCount(int count) {
    return 'Échecs : $count';
  }

  @override
  String updateBatchCancelledCount(int count) {
    return 'Annulées : $count';
  }

  @override
  String updateBatchInterruptedCount(int count) {
    return 'Interrompues : $count';
  }

  @override
  String get updateBatchAppNameSeparator => ', ';

  @override
  String updateBatchUpdatedApps(String names) {
    return 'Mises à jour : $names';
  }

  @override
  String updateBatchUpdatedAppsOverflow(String names, int remainingCount) {
    return 'Mises à jour : $names et $remainingCount autres applications';
  }

  @override
  String get softwareRendering => 'Rendu logiciel';

  @override
  String get softwareRenderingEnabled => 'Rendu logiciel';

  @override
  String get hardwareRenderingEnabled => 'Rendu matériel';

  @override
  String get rendererModeDetecting => 'Détection de l\'état de rendu actuel…';

  @override
  String get rendererModeDetectFailed =>
      'Impossible de déterminer l\'état de rendu actuel, mais le mode de rendu utilisé au prochain démarrage reste enregistrable.';

  @override
  String rendererModeCurrentStatus(Object mode, Object reason) {
    return 'Le $mode est actuellement utilisé. $reason';
  }

  @override
  String rendererModeReasonEnvironment(Object value) {
    return 'Le mode de rendu actuel est contrôlé par la variable d\'environnement $value.';
  }

  @override
  String get rendererModeReasonUserPreference =>
      'Le réglage enregistré est appliqué.';

  @override
  String get rendererModeReasonCpuFallback =>
      'Pour améliorer la compatibilité, cet appareil utilise le rendu logiciel par défaut.';

  @override
  String get rendererModeReasonDefault =>
      'Cet appareil utilise le rendu matériel par défaut.';

  @override
  String rendererModeEnvLocked(Object value) {
    return 'Variable d\'environnement $value détectée. Le mode de rendu actuel est contrôlé par l\'environnement système et ne peut pas être modifié ici.';
  }

  @override
  String rendererModeNextLaunchStatus(Object mode) {
    return 'Le $mode sera utilisé au prochain démarrage.';
  }

  @override
  String get rendererModeWhitelistHint =>
      'Pour un affichage plus stable, il est recommandé de conserver le rendu logiciel sur cet appareil.';

  @override
  String get rendererModeHardwareRiskHint =>
      'Le rendu matériel sera utilisé au prochain démarrage. En cas d\'affichage anormal, vous pouvez restaurer avec la commande ci-dessous.';

  @override
  String get rendererModeDisableWarningTitle =>
      'Confirmer la désactivation du rendu logiciel';

  @override
  String get rendererModeDisableWarningMessage =>
      'Si le rendu logiciel est désactivé sur cet appareil, l\'application risque de ne pas s\'afficher correctement. Pour un affichage plus stable, il est recommandé de conserver le rendu logiciel.';

  @override
  String rendererModeDetectedCpu(Object cpu) {
    return 'Processeur de cet appareil : $cpu';
  }

  @override
  String get rendererModeDisableBlackScreenHint =>
      'Si l\'application ne s\'affiche pas correctement après le prochain démarrage, exécutez la commande suivante dans un terminal, puis rouvrez l\'application.';

  @override
  String get rendererModeDataDirectoryLabel => 'Répertoire de données';

  @override
  String get rendererModeDeleteCommandLabel => 'Commande de suppression';

  @override
  String get rendererModeSaveCommandHint =>
      'Il est conseillé de copier et de conserver cette commande afin de pouvoir restaurer en cas de problème d\'affichage.';

  @override
  String get rendererModeDisableConfirm => 'Continuer la désactivation';

  @override
  String get rendererModeSavedSoftware =>
      'Passage au rendu logiciel effectué. Prendra effet au prochain démarrage.';

  @override
  String get rendererModeSavedHardware =>
      'Passage au rendu matériel effectué. Prendra effet au prochain démarrage.';

  @override
  String get rendererModeSaveFailed =>
      'Échec de l\'enregistrement du réglage de rendu. Veuillez réessayer plus tard.';

  @override
  String get showBaseServices => 'Afficher les services d\'exécution de base';

  @override
  String get autoPruneDependencies =>
      'Supprimer automatiquement les dépendances inutilisées';

  @override
  String get autoPruneDependenciesDescription =>
      'Linyaps nettoie les dépendances inutilisées après les mises à jour ou suppressions. Désactiver conserve les dépendances, sans garantir les anciennes versions des applications.';

  @override
  String get a11yAutoPruneDependencies =>
      'Supprimer automatiquement les dépendances inutilisées';

  @override
  String get showBaseServicesDesc =>
      'Affiche les services d\'exécution de base dans la liste des applications installées';

  @override
  String get cleanDeprecatedServices =>
      'Nettoyer les services de base obsolètes';

  @override
  String get cleanDeprecatedServicesDesc =>
      'Supprime les services d\'exécution de base devenus inutilisés afin de libérer de l\'espace disque';

  @override
  String get checkNewVersion => 'Vérifier les nouvelles versions';

  @override
  String get feedbackMenu => 'Commentaires';

  @override
  String get officialWebsite => 'Site officiel';

  @override
  String get communityExchange => 'Communauté';

  @override
  String get aboutDevelopers => 'À propos des développeurs';

  @override
  String get feedbackTitle => 'Commentaires';

  @override
  String get uploadLog => 'Joindre également les fichiers journaux';

  @override
  String get noPrivacyInfo =>
      'Les journaux ne contiennent aucune donnée personnelle';

  @override
  String get submitFeedback => 'Envoyer';

  @override
  String get feedbackHint => 'Veuillez décrire brièvement le problème';

  @override
  String get feedbackSuccess => 'Merci pour votre retour !';

  @override
  String get feedbackFailed =>
      'Échec de l\'envoi du commentaire. Veuillez réessayer plus tard';

  @override
  String get confirmExit => 'Confirmer la fermeture';

  @override
  String get exitWithInstalling =>
      'Des installations sont en cours. Voulez-vous vraiment quitter ?';

  @override
  String get exitBtn => 'Quitter';

  @override
  String get downloadManager => 'Gestionnaire de téléchargements';

  @override
  String get downloadTaskStatusPending => 'En attente';

  @override
  String get downloadTaskStatusDownloading => 'Téléchargement';

  @override
  String get downloadTaskStatusInstalling => 'Installation';

  @override
  String get downloadTaskStatusSuccess => 'Terminé';

  @override
  String get downloadTaskStatusFailed => 'Échec';

  @override
  String get downloadTaskStatusCancelled => 'Annulé';

  @override
  String get downloadTaskStatusInterrupted => 'Interrompu';

  @override
  String get downloadTaskStatusCurrent => 'Tâche actuelle';

  @override
  String get downloadWaitingForTask =>
      'En attente du démarrage du téléchargement';

  @override
  String downloadRealtimeSpeed(String speed) {
    return 'Vitesse actuelle $speed';
  }

  @override
  String downloadHistoryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entrées',
      many: '$count d\'entrées',
      one: '$count entrée',
    );
    return '$_temp0';
  }

  @override
  String ogInstallRequestReceived(String appName) {
    return 'Demande d\'installation reçue depuis le web : $appName';
  }

  @override
  String ogInstallEnqueued(String appName) {
    return 'Ajouté au gestionnaire de téléchargements : $appName';
  }

  @override
  String get ogInstallInvalidLink =>
      'Lien d\'installation web non reconnu ; seul og://appId est pris en charge';

  @override
  String get ogInstallEnvironmentUnavailable =>
      'L\'environnement d\'exécution Linyaps est indisponible ; l\'installation automatique depuis le web est actuellement impossible';

  @override
  String ogInstallDuplicate(String appName) {
    return '$appName est déjà dans le gestionnaire de téléchargements';
  }

  @override
  String get ogInstallDetailFailed =>
      'Impossible d\'obtenir les informations de l\'application ; installation non démarrée';

  @override
  String ogInstallDetailFailedWithError(String error) {
    return 'Impossible d\'obtenir les informations de l\'application ; installation non démarrée : $error';
  }

  @override
  String get clearRecords => 'Effacer l\'historique';

  @override
  String get noDownloadTasks => 'Aucun téléchargement en cours';

  @override
  String cannotOpenLink(String url) {
    return 'Impossible d\'ouvrir le lien : $url';
  }

  @override
  String get envCheckPassed =>
      'Installation terminée, test de l\'environnement réussi';

  @override
  String get envCheckFailed =>
      'Installation terminée, mais l\'environnement présente toujours des anomalies. Veuillez vérifier';

  @override
  String launching(String appName) {
    return 'Lancement de $appName...';
  }

  @override
  String launchFailed(String error) {
    return 'Échec du lancement : $error';
  }

  @override
  String copied(String value) {
    return 'Copié : $value';
  }

  @override
  String get shareLink => 'Partager';

  @override
  String shareMessage(String name) {
    return 'Venez découvrir l\'application « $name »';
  }

  @override
  String get linkCopied => 'Lien copié, partagez-le !';

  @override
  String get shareFailed => 'Échec du partage';

  @override
  String get createDesktopShortcut => 'Créer un raccourci sur le bureau';

  @override
  String get appDetailTitle => 'Détails de l\'application';

  @override
  String get appNotFound => 'Informations sur l\'application introuvables';

  @override
  String get noVersionHistory => 'Aucun historique de versions';

  @override
  String get installedBadge => 'Installée';

  @override
  String get versionInstallTargetMissing =>
      'Version installée correspondante introuvable. Veuillez actualiser puis réessayer';

  @override
  String uninstallFailed(String result) {
    return 'Échec de la désinstallation : $result';
  }

  @override
  String uninstallSuccess(String name) {
    return '$name a été désinstallée';
  }

  @override
  String uninstallError(String error) {
    return 'Anomalie de désinstallation : $error';
  }

  @override
  String get commandCopied =>
      'Commande copiée dans le presse-papiers. Collez-la dans un terminal pour l\'exécuter';

  @override
  String get copy => 'Copier';

  @override
  String get copyLog => 'Copier le journal';

  @override
  String get copySucceeded => 'Copie réussie';

  @override
  String get copyErrorMessage => 'Copier le message d\'erreur';

  @override
  String get skipCheck => 'Ignorer la vérification';

  @override
  String get loadFailed => 'Échec du chargement';

  @override
  String get shortcutCreated => 'Raccourci créé';

  @override
  String get appComments => 'Commentaires';

  @override
  String get appCommentsEmpty =>
      'Aucun commentaire pour l\'instant. Écrivez le premier !';

  @override
  String get commentInputHint =>
      'Partagez votre expérience de cette application';

  @override
  String get submitComment => 'Publier le commentaire';

  @override
  String get commentVersionLabel => 'Version associée';

  @override
  String get anonymousComment => 'Visiteur anonyme';

  @override
  String get commentHelpful => 'Utile';

  @override
  String get commentNotHelpful => 'Pas utile';

  @override
  String get commentAnonymousHint =>
      'Commentaires anonymes, affichés du plus récent au plus ancien';

  @override
  String get commentSubmitSuccess => 'Commentaire envoyé';

  @override
  String commentSubmitFailed(String error) {
    return 'Échec de l\'envoi du commentaire : $error';
  }

  @override
  String shortcutCreateFailed(String error) {
    return 'Échec de la création : $error';
  }

  @override
  String get envCheckTitle => 'Test de l\'environnement';

  @override
  String get checkingLinglongEnv =>
      'Vérification de l\'environnement Linyaps...';

  @override
  String get unknownStatus => 'État inconnu';

  @override
  String get llCliVersion => 'Version de ll-cli';

  @override
  String get notDetected => 'Non détecté';

  @override
  String get errorMessage => 'Message d\'erreur';

  @override
  String get repoShowFailureTitle =>
      'Échec d\'exécution de la commande de lecture du dépôt';

  @override
  String repoShowFailureCommand(String command) {
    return 'Échec de l\'exécution de $command pour lire la configuration du dépôt Linyaps.';
  }

  @override
  String get repoShowFailureReason =>
      'Cette commande lit la configuration du dépôt via le service système org.deepin.linglong.PackageManager.service ; elle échoue si le service n\'est pas en cours d\'exécution.';

  @override
  String get repoShowFailureInstalledQuestion =>
      'L\'environnement applicatif est-il déjà installé ?';

  @override
  String get repoShowFailureRestartHint =>
      'Si ll-cli et l\'environnement applicatif sont déjà installés, essayez de redémarrer ce service système puis de revérifier.';

  @override
  String get restartPackageManagerService =>
      'Essayer de redémarrer org.deepin.linglong.PackageManager.service';

  @override
  String get restartingPackageManagerService =>
      'Redémarrage de org.deepin.linglong.PackageManager.service...';

  @override
  String get packageManagerServiceRestartPassed =>
      'Service redémarré, test de l\'environnement réussi';

  @override
  String get packageManagerServiceRestartStillFailed =>
      'Le service a redémarré, mais l\'environnement présente toujours des anomalies. Consultez le message d\'erreur';

  @override
  String packageManagerServiceRestartFailed(String error) {
    return 'Échec du redémarrage du service : $error';
  }

  @override
  String get installingLinglong => 'Installation...';

  @override
  String get openInstallLogDirectory => 'Ouvrir le répertoire des journaux';

  @override
  String cannotOpenDirectory(String path) {
    return 'Impossible d\'ouvrir le répertoire : $path';
  }

  @override
  String get appIntroduction => 'Présentation de l\'application';

  @override
  String get collapse => 'Réduire';

  @override
  String get expandAll => 'Tout déplier';

  @override
  String get collapseCategories => 'Réduire les catégories';

  @override
  String get expandCategories => 'Déplier les catégories';

  @override
  String get packageName => 'Nom du paquet';

  @override
  String get architecture => 'Architecture';

  @override
  String get channelLabel => 'Canal';

  @override
  String get runtime => 'Environnement d\'exécution';

  @override
  String get license => 'Licence';

  @override
  String get homepage => 'Page d\'accueil';

  @override
  String get appInfo => 'Informations sur l\'application';

  @override
  String get versionHistory => 'Historique des versions';

  @override
  String get versionListLoadFailed =>
      'Échec du chargement de la liste des versions. Veuillez réessayer';

  @override
  String get versionListUpdateFailed =>
      'Échec de la mise à jour de la liste des versions ; le dernier résultat est affiché';

  @override
  String get uninstallApp => 'Désinstaller l\'application';

  @override
  String uninstallConfirmMessage(String name) {
    return 'Voulez-vous vraiment désinstaller $name ?\nAprès la désinstallation, les données de l\'application seront supprimées ; cette action est irréversible.';
  }

  @override
  String get noDescription => 'Aucune description';

  @override
  String get categoryLabel => 'Catégorie';

  @override
  String get searchNotFound => 'Aucune application correspondante';

  @override
  String get searchTryOtherKeywords =>
      'Essayez de rechercher avec d\'autres mots-clés';

  @override
  String get searchInputHint =>
      'Saisissez un mot-clé dans le champ de recherche en haut';

  @override
  String get searchPressEnter => 'Appuyez sur Entrée pour lancer la recherche';

  @override
  String searchResultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count résultats trouvés',
      many: '$count de résultats trouvés',
      one: '$count résultat trouvé',
    );
    return '$_temp0';
  }

  @override
  String get searchInstalledApps =>
      'Rechercher parmi les applications installées';

  @override
  String get noMatchingApp => 'Aucune application correspondante trouvée';

  @override
  String noMatchingAppHint(String query) {
    return 'Aucune application liée à « $query » n\'a été trouvée';
  }

  @override
  String updateCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count applications peuvent être mises à jour',
      many: '$count d\'applications peuvent être mises à jour',
      one: '$count application peut être mise à jour',
    );
    return '$_temp0';
  }

  @override
  String ignoredUpdatesCount(int count) {
    return 'Ignorées ($count)';
  }

  @override
  String get ignoredUpdatesTitle => 'Mises à jour ignorées';

  @override
  String get ignoredUpdatesEmptyTitle => 'Aucune application ignorée';

  @override
  String get ignoredUpdatesEmptyDescription =>
      'Depuis le menu « Plus » des applications pouvant être mises à jour, vous pouvez ignorer durablement celles que vous ne souhaitez pas mettre à niveau.';

  @override
  String get ignoreAppUpdates =>
      'Ignorer les mises à jour de cette application';

  @override
  String get restoreUpdateNotifications =>
      'Réactiver les notifications de mise à jour';

  @override
  String ignoredVersion(String version) {
    return 'Version au moment de l\'ignoraison : $version';
  }

  @override
  String ignoreUpdateSuccess(String appName) {
    return 'Les prochaines mises à jour de $appName sont ignorées ; réactivables dans « Ignorées »';
  }

  @override
  String ignoreUpdateActiveTask(String appName) {
    return '$appName est déjà dans la file de mise à jour et ne peut pas être ignorée pour le moment';
  }

  @override
  String get ignoreUpdateFailed =>
      'Échec de l\'enregistrement du réglage d\'ignoraison. Veuillez réessayer';

  @override
  String get ignoreUpdateInvalidApp =>
      'Impossible d\'ignorer cette application : identifiant d\'application invalide';

  @override
  String restoreUpdateSuccess(String appName) {
    return 'Notifications de mise à jour réactivées pour $appName';
  }

  @override
  String get restoreUpdateFailed =>
      'Échec de la réactivation des notifications de mise à jour. Veuillez réessayer';

  @override
  String get restoreUpdateRefreshFailed =>
      'Les notifications ont été réactivées, mais la recherche de mises à jour a échoué. Réessayez plus tard';

  @override
  String a11yManageIgnoredUpdates(int count) {
    return 'Gérer les mises à jour ignorées, soit $count applications au total';
  }

  @override
  String a11yIgnoreAppUpdates(String appName) {
    return 'Ignorer les prochaines mises à jour de $appName';
  }

  @override
  String a11yUpdateAppMoreActions(String appName) {
    return 'Autres actions de mise à jour pour $appName';
  }

  @override
  String a11yRestoreAppUpdates(String appName) {
    return 'Réactiver les notifications de mise à jour pour $appName';
  }

  @override
  String a11yIgnoredUpdateItem(String appName, String appId, String version) {
    return '$appName, ID d\'application $appId, version au moment de l\'ignoraison $version';
  }

  @override
  String get updating => 'Mise à jour...';

  @override
  String get updateAll => 'Tout mettre à jour';

  @override
  String get updateCheckFailed => 'Échec de la recherche de mises à jour';

  @override
  String get noUpdate => 'Aucune mise à jour';

  @override
  String get allAppsUpToDate => 'Toutes vos applications sont à jour';

  @override
  String get noMore => 'Rien de plus';

  @override
  String get appTitleShort => 'Magasin Linyaps';

  @override
  String get detectingEnv => 'Détection de l\'environnement Linyaps...';

  @override
  String get stepEnvCheck => 'Test de l\'environnement';

  @override
  String get stepAppLoad => 'Chargement des applications';

  @override
  String get stepUpdateCheck => 'Recherche de mises à jour';

  @override
  String get stepQueueRecovery => 'Restauration de la file';

  @override
  String get launchFailedTitle => 'Échec du lancement';

  @override
  String get skip => 'Ignorer';

  @override
  String get cannotGetVersion =>
      'Impossible d\'obtenir les informations de version';

  @override
  String newVersionAvailable(String version, String current) {
    return 'Nouvelle version $version disponible !\nVersion actuelle : $current';
  }

  @override
  String get languageZh => '中文';

  @override
  String get languageSelfName => 'Français';

  @override
  String get themeFollowSystem => 'Suivre le système';

  @override
  String get themeLight => 'Mode clair';

  @override
  String get themeDark => 'Mode sombre';

  @override
  String get clearingCache => 'Nettoyage...';

  @override
  String get clearCache => 'Vider le cache';

  @override
  String get clearCacheDesc =>
      'Vider le cache libère de l\'espace de stockage, mais les icônes et certaines données des applications seront retéléchargées.';

  @override
  String get clearCacheConfirm => 'Confirmer le vidage du cache';

  @override
  String get clearCacheMessage => 'Voulez-vous vraiment vider tout le cache ?';

  @override
  String get cacheCleared => 'Cache vidé';

  @override
  String get clearCacheFailed => 'Échec du vidage du cache';

  @override
  String get appVersion => 'Version de l\'application';

  @override
  String get appCount => 'Nombre d\'applications référencées';

  @override
  String get operatingSystem => 'Système d\'exploitation';

  @override
  String get systemArch => 'Architecture système';

  @override
  String get linglongVersion => 'Version de Linyaps';

  @override
  String get checkNetwork => 'Vérifiez la connexion réseau puis réessayez';

  @override
  String get copyContainerCommand => 'Copier la commande d\'accès au conteneur';

  @override
  String get commandCopiedToClipboard =>
      'Commande copiée dans le presse-papiers';

  @override
  String get copyAppId => 'Copier l\'ID de l\'application';

  @override
  String stopSuccess(String name) {
    return '$name a été arrêtée';
  }

  @override
  String get stopFailed => 'Échec de l\'arrêt';

  @override
  String get processRefreshFailed =>
      'Échec de l\'actualisation de la liste des processus...';

  @override
  String get noRunningApps =>
      'Aucune application Linyaps en cours d\'exécution';

  @override
  String get notRefreshed => 'Pas encore actualisé';

  @override
  String get lastRefresh => 'Dernière actualisation';

  @override
  String get refreshing => 'Actualisation';

  @override
  String get appName => 'Nom de l\'application';

  @override
  String get versionNo => 'Numéro de version';

  @override
  String get source => 'Source';

  @override
  String get containerId => 'ID du conteneur';

  @override
  String get appRunningTitle => 'Application en cours d\'exécution';

  @override
  String get appRunningMessage =>
      'Cette application est en cours d\'exécution ; elle doit d\'abord être fermée avant désinstallation';

  @override
  String get downgradeConfirm => 'Confirmer le retour à une version antérieure';

  @override
  String get downgradeMessage =>
      'La version cible est inférieure à la version actuelle. Voulez-vous vraiment effectuer ce retour arrière ?';

  @override
  String get alreadyInstalledVersion => 'Cette version est déjà installée';

  @override
  String get waiting => 'En attente';

  @override
  String get completed => 'Terminé';

  @override
  String get remove => 'Retirer';

  @override
  String get feedbackCategories =>
      'Défaut du magasin,Mise à jour d\'application,Panne d\'application';

  @override
  String get feedbackCategory => 'Catégorie du problème';

  @override
  String get overview => 'Résumé';

  @override
  String get overviewHint => 'Décrivez brièvement le problème';

  @override
  String get detailDescription => 'Description détaillée';

  @override
  String get none => 'Aucun';

  @override
  String get clearSearch => 'Effacer le terme recherché';

  @override
  String get minimize => 'Réduire';

  @override
  String get restore => 'Restaurer';

  @override
  String get maximize => 'Agrandir';

  @override
  String get close => 'Fermer';

  @override
  String get goRecommend => 'Jetez un œil à la page des recommandations';

  @override
  String get processRefreshFailedHint =>
      'Échec de l\'actualisation de la liste des processus ; les données affichées datent du dernier rafraîchissement réussi';

  @override
  String get moreActions => 'Autres actions';

  @override
  String appRunningUninstallMessage(String name) {
    return '$name est actuellement en cours d\'exécution ; toutes les instances en cours doivent être fermées de force avant la désinstallation.\nForcer la fermeture et désinstaller ?';
  }

  @override
  String get forceCloseAndUninstall => 'Forcer la fermeture et désinstaller';

  @override
  String downgradeMessageWithVersion(
    String appName,
    String currentVersion,
    String targetVersion,
  ) {
    return '$appName v$currentVersion est actuellement installée. Vous tentez d\'installer la version inférieure v$targetVersion.\nUn retour à une version antérieure peut provoquer des dysfonctionnements. Continuer ?';
  }

  @override
  String get confirmDowngrade => 'Confirmer le retour arrière';

  @override
  String reinstallMessage(String appName, String version) {
    return '$appName v$version est déjà installée.\nRéinstaller (l\'installation existante sera écrasée) ?';
  }

  @override
  String get forceReinstall => 'Forcer la réinstallation';

  @override
  String get installingLabel => 'Installation en cours';

  @override
  String waitingCount(int count) {
    return 'En attente ($count)';
  }

  @override
  String get detailDescriptionHint =>
      'Décrivez en détail le problème rencontré';

  @override
  String get linglongCommunity => 'Communauté Linyaps';

  @override
  String appDeveloperAttribution(String developerGroup) {
    return 'Cette application est développée par $developerGroup, un groupe de développeurs de la communauté deepin';
  }

  @override
  String get unknown => 'Inconnu';

  @override
  String get copyPid => 'Copier le PID';

  @override
  String get copyContainerId => 'Copier l\'ID du conteneur';

  @override
  String get refreshProcessList => 'Actualiser la liste des processus';

  @override
  String get stopProcess => 'Arrêter le processus';

  @override
  String get checkUpdateNetworkError =>
      'Échec de la recherche de mises à jour. Vérifiez la connexion réseau';

  @override
  String get pruneServiceTitle => 'Nettoyer les services de base obsolètes';

  @override
  String get pruneServiceMessage =>
      'La commande ll-cli prune sera exécutée pour supprimer tous les services d\'exécution de base dont aucune application ne dépend plus.\n\nLe nettoyage libère de l\'espace disque, mais si d\'autres opérations sont en cours, un retéléchargement peut être nécessaire.';

  @override
  String get pruneServiceSuccess => 'Services de base obsolètes nettoyés';

  @override
  String get pruneServiceFailed =>
      'Échec du nettoyage. Veuillez réessayer plus tard';

  @override
  String get clearCacheHint =>
      'Vider le cache libère de l\'espace de stockage, mais peut obliger les applications à recharger des données.';

  @override
  String get pruneBaseServiceMessage =>
      'La commande ll-cli prune sera exécutée pour supprimer tous les services d\'exécution de base dont aucune application ne dépend plus.\n\nLe nettoyage libère de l\'espace disque, mais si d\'autres opérations sont en cours, un retéléchargement peut être nécessaire.';

  @override
  String get clean => 'Nettoyer';

  @override
  String get baseServiceCleaned => 'Services de base obsolètes nettoyés';

  @override
  String get cleanFailed => 'Échec du nettoyage. Veuillez réessayer plus tard';

  @override
  String appCountValue(int count) {
    return '$count';
  }

  @override
  String get llCliVersionLabel => 'Version de ll-cli';

  @override
  String get rankingTabDownload => 'Top téléchargements';

  @override
  String get rankingTabRising => 'Révélations';

  @override
  String get rankingTabUpdate => 'Top mises à jour';

  @override
  String get rankingTabHot => 'Top popularité';

  @override
  String get sidebarAllApps => 'Tout';

  @override
  String get sidebarRanking => 'Classement';

  @override
  String get installErrorGeneric => 'Échec de l\'installation';

  @override
  String get installErrorTimeout =>
      'Échec de l\'installation : délai d\'attente de la progression dépassé';

  @override
  String get installCancelled => 'Installation annulée';

  @override
  String get installErrorUnknown =>
      'Échec de l\'installation : erreur inconnue';

  @override
  String get installErrorAuthorizationCancelled =>
      'L\'installation nécessite une autorisation administrateur. L\'autorisation a été annulée.';

  @override
  String get installErrorHelperUnavailable =>
      'Le composant d\'autorisation est indisponible. L\'installation ne peut pas aboutir.';

  @override
  String get installErrorAuthorizationDenied =>
      'L\'installation nécessite une autorisation administrateur, mais la demande a été refusée.';

  @override
  String get passwordFreeInstallTitle =>
      'Installation sans confirmation du mot de passe';

  @override
  String get passwordFreeInstallSubtitle =>
      'Évitez la saisie du mot de passe lors de l\'installation et de la mise à jour des applications ; la désinstallation et les autres opérations suivent les réglages d\'autorisation du système.';

  @override
  String get passwordFreeInstallConfirmTitle =>
      'Activer l’installation sans mot de passe ?';

  @override
  String get passwordFreeInstallRiskDescription =>
      'Une fois activé, les utilisateurs locaux actifs peuvent installer et mettre à jour les applications Linglong sans mot de passe, et cela s\'applique aussi au terminal et à d\'autres programmes. Des programmes d\'origine inconnue peuvent installer ou remplacer des applications à votre insu ; les mises à jour peuvent aussi supprimer les anciennes versions et les contenus associés. La désinstallation, le nettoyage manuel et la modification de la configuration système suivent toujours les réglages d\'autorisation existants. Ce réglage s\'applique à tout l\'ordinateur et reste actif après la désinstallation du store ; désactivez-le ici si vous n\'en avez plus besoin.';

  @override
  String get passwordFreeInstallConfirmAction =>
      'J\'ai compris les risques, activer';

  @override
  String get passwordFreeInstallCancelAction => 'Conserver le réglage actuel';

  @override
  String get passwordFreeInstallEnabled =>
      'Installation sans mot de passe activée';

  @override
  String get passwordFreeInstallDisabled =>
      'Réglage sans mot de passe de cette fonction désactivé';

  @override
  String get passwordFreeInstallAuthCancelled =>
      'Autorisation non terminée, réglage non modifié';

  @override
  String get passwordFreeInstallNeedsSync =>
      'Affichage du dernier état enregistré ; une modification synchronisera le réglage système.';

  @override
  String get passwordFreeInstallRuleConflict =>
      'Le fichier de règles système est en conflit avec le modèle de cette fonction et n\'a pas été modifié';

  @override
  String get passwordFreeInstallUnsupported =>
      'Cet environnement ne prend pas en charge la modification des règles d\'autorisation système';

  @override
  String get passwordFreeInstallCacheSaveFailed =>
      'Le réglage système a pris effet, mais l\'état local n\'a pas été enregistré';

  @override
  String get passwordFreeInstallFailed => 'Échec de l\'opération';

  @override
  String get installErrorAppNotFoundRemote =>
      'Échec de l\'installation : application introuvable dans le dépôt distant';

  @override
  String get installErrorAppNotFoundLocal =>
      'Échec de l\'installation : application introuvable en local';

  @override
  String get installFailed => 'Échec de l\'installation';

  @override
  String get installErrorAppNotInRemote =>
      'Échec de l\'installation : application absente du dépôt distant';

  @override
  String get installErrorSameVersion =>
      'Échec de l\'installation : même version déjà installée';

  @override
  String get installErrorDowngrade =>
      'Échec de l\'installation : un retour à une version antérieure est nécessaire';

  @override
  String get installErrorModuleVersionNotAllowed =>
      'Échec de l\'installation : la version ne peut pas être spécifiée lors de l\'installation d\'un module';

  @override
  String get installErrorModuleRequiresApp =>
      'Échec de l\'installation : l\'application doit d\'abord être installée avant son module';

  @override
  String get installErrorModuleExists =>
      'Échec de l\'installation : le module existe déjà';

  @override
  String get installErrorArchMismatch =>
      'Échec de l\'installation : architecture incompatible';

  @override
  String get installErrorModuleNotInRemote =>
      'Échec de l\'installation : module absent du dépôt distant';

  @override
  String get installErrorMissingErofs =>
      'Échec de l\'installation : commande de décompression erofs manquante';

  @override
  String get installErrorUnsupportedFormat =>
      'Échec de l\'installation : format de fichier non pris en charge';

  @override
  String get installErrorNetwork => 'Échec de l\'installation : erreur réseau';

  @override
  String get installErrorInvalidRef =>
      'Échec de l\'installation : référence invalide';

  @override
  String get installErrorUnknownArch =>
      'Échec de l\'installation : architecture inconnue';

  @override
  String installErrorCode(int code) {
    return 'Échec de l\'installation : code d\'erreur $code';
  }

  @override
  String get installStatusStarting => 'Début de l\'installation';

  @override
  String get installStatusInstallingApp => 'Installation de l\'application';

  @override
  String get installStatusInstallingRuntime =>
      'Installation de l\'environnement d\'exécution';

  @override
  String get installStatusInstallingBase => 'Installation du paquet de base';

  @override
  String get installStatusDownloadingMeta => 'Téléchargement des métadonnées';

  @override
  String get installStatusDownloadingFiles => 'Téléchargement des fichiers';

  @override
  String get installStatusPostProcessing =>
      'Post-traitement de l\'installation';

  @override
  String get installStatusCompleted => 'Installation terminée';

  @override
  String get installStatusProcessing => 'Traitement en cours';

  @override
  String waitingForOperation(String operation) {
    return '$operation en attente...';
  }

  @override
  String get operationInstall => 'installation';

  @override
  String get operationUpdate => 'mise à jour';

  @override
  String operationPreparing(String operation, String appId) {
    return 'Préparation de l\'opération $operation pour $appId...';
  }

  @override
  String operationCancelled(String operation) {
    return '$operation annulée';
  }

  @override
  String operationCompleted(String operation) {
    return '$operation terminée';
  }

  @override
  String operationUnknown(String operation) {
    return 'État de $operation inconnu';
  }

  @override
  String operationConfirmFailed(String operation) {
    return 'Impossible de confirmer le résultat de l\'opération ($operation)';
  }

  @override
  String operationTimeout(String operation) {
    return '$operation a dépassé le délai d\'attente';
  }

  @override
  String operationFailed(String operation) {
    return '$operation échouée';
  }

  @override
  String get taskCrashInterrupted =>
      'L\'application a planté, tâche interrompue';

  @override
  String get taskCrashRetryHint =>
      'L\'application a planté pendant l\'exécution. Veuillez réessayer';

  @override
  String uninstallFailedWithError(String error) {
    return 'Échec de la désinstallation : $error';
  }

  @override
  String uninstallException(String error) {
    return 'Anomalie de désinstallation : $error';
  }

  @override
  String stopFailedWithError(String error) {
    return 'Échec de l\'arrêt : $error';
  }

  @override
  String stopException(String error) {
    return 'Anomalie lors de l\'arrêt : $error';
  }

  @override
  String shortcutCreatedWithPath(String path) {
    return 'Raccourci créé : $path';
  }

  @override
  String shortcutCreateFailedWithError(String error) {
    return 'Échec de la création : $error';
  }

  @override
  String pruneFailedWithError(String error) {
    return 'Échec du nettoyage : $error';
  }

  @override
  String pruneException(String error) {
    return 'Anomalie lors du nettoyage : $error';
  }

  @override
  String get getVersionFailed => 'Impossible d\'obtenir la version';

  @override
  String get llCliNotInstalled => 'll-cli n\'est pas installé';

  @override
  String get uosEnvInstallHint =>
      'Avant d\'installer l\'environnement Linyaps sur un système UOS, activez d\'abord le mode développeur du système et assurez-vous que le compte actuel peut obtenir les droits root (Paramètres – Général – Options développeur – Passer en mode développeur ; sur un système professionnel, il est conseillé de consulter le service informatique).';

  @override
  String get uosAppInstallFailureHint =>
      'S\'il s\'agit d\'un système UOS, vérifiez que le mode développeur est bien activé (Paramètres – Général – Options développeur – Passer en mode développeur ; sur un système professionnel, il est conseillé de consulter le service informatique).';

  @override
  String get appInfoUnavailable =>
      'Impossible d\'obtenir les informations de l\'application';

  @override
  String shortcutCreateException(String error) {
    return 'Échec de la création du raccourci : $error';
  }

  @override
  String get waitingForInstall => 'En attente d\'installation';

  @override
  String get cancelInstall => 'Annuler l\'installation';

  @override
  String get uninstallBlockedTitle =>
      'Désinstallation impossible pour le moment';

  @override
  String uninstallBlockedMessage(String activeTaskName) {
    return 'L\'installation ou la mise à jour de « $activeTaskName » est en cours. Linyaps ne prend pas en charge l\'exécution simultanée d\'une installation et d\'une désinstallation. Attendez la fin de la tâche en cours, ou annulez-la d\'abord avant de désinstaller.';
  }

  @override
  String get iKnow => 'J\'ai compris';

  @override
  String get viewDownloadManager => 'Ouvrir le gestionnaire de téléchargements';

  @override
  String a11ySearchByTag(Object tag) {
    return 'Rechercher par étiquette : $tag';
  }

  @override
  String a11yRemoveSearchTag(Object tag) {
    return 'Retirer l\'étiquette de recherche : $tag';
  }

  @override
  String a11yInstallApp(Object appName) {
    return 'Installer $appName';
  }

  @override
  String a11yUpdateApp(Object appName) {
    return 'Mettre à jour $appName';
  }

  @override
  String a11yOpenApp(Object appName) {
    return 'Ouvrir $appName';
  }

  @override
  String a11yUninstallApp(Object appName) {
    return 'Désinstaller $appName';
  }

  @override
  String get a11ySearchBox => 'Rechercher des applications';

  @override
  String get a11ySearchInputHint => 'Saisissez un mot-clé pour rechercher';

  @override
  String get a11yCommentInputHint => 'Saisissez le contenu du commentaire';

  @override
  String get a11ySidebarNav => 'Navigation latérale';

  @override
  String a11yAppCard(Object appName, Object version, Object status) {
    return '$appName, version $version, $status';
  }

  @override
  String a11yRankingItem(Object rank, Object appName) {
    return 'N° $rank, $appName';
  }

  @override
  String a11yProcessItem(Object name, Object pid) {
    return 'Processus $name, PID $pid';
  }

  @override
  String a11yDownloadItem(Object appName, Object percent) {
    return 'Téléchargement de $appName, progression $percent%';
  }

  @override
  String get a11yRecommendPage => 'Recommandés';

  @override
  String get a11yAllAppsPage => 'Toutes les applications';

  @override
  String get a11yRankingPage => 'Classement';

  @override
  String get a11yMyAppsPage => 'Mes applications';

  @override
  String get a11ySettingsPage => 'Paramètres';

  @override
  String get a11yAppDetailPage => 'Détails de l\'application';

  @override
  String get a11yScreenshotArea => 'Zone des captures d\'écran';

  @override
  String get a11yCommentSection => 'Zone des commentaires';

  @override
  String get a11yCarouselArea => 'Zone du carrousel';

  @override
  String get a11yAppListArea => 'Liste des applications';

  @override
  String get a11ySidebarArea => 'Barre latérale';

  @override
  String get a11ySidebarResizeHandle =>
      'Redimensionner la largeur du panneau latéral';

  @override
  String get a11ySidebarResizeHint =>
      'Faites glisser ou utilisez les flèches du clavier pour ajuster ; double-cliquez pour réinitialiser';

  @override
  String get a11yMinimize => 'Réduire';

  @override
  String get a11yMaximize => 'Agrandir';

  @override
  String get a11yRestore => 'Restaurer';

  @override
  String get a11yClose => 'Fermer';

  @override
  String get a11yPrevious => 'Précédent';

  @override
  String get a11yNext => 'Suivant';

  @override
  String get a11yTabSelected => 'Sélectionné';

  @override
  String get a11yTabNotSelected => 'Non sélectionné';

  @override
  String get a11yStatusInstalled => 'Installée';

  @override
  String get a11yStatusUpdatable => 'Peut être mise à jour';

  @override
  String get a11yStatusNotInstalled => 'Non installée';

  @override
  String get noAppsInCategory => 'Aucune application dans cette catégorie';

  @override
  String get noRanking => 'Aucun classement';

  @override
  String get noRecommend => 'Aucune recommandation';

  @override
  String get installTimeout =>
      'Délai d\'installation dépassé : aucune mise à jour de progression reçue depuis longtemps';

  @override
  String get downloadManagerSlowInstallHint =>
      'Si la progression semble lente, des dépendances nécessaires au logiciel sont peut-être en cours d\'installation. Veuillez patienter encore un peu……';

  @override
  String get dependencyProcessingSteps => 'Traitement des dépendances';

  @override
  String get dependencyCurrentlyProcessing => 'En cours';

  @override
  String get dependencyPreviouslyProcessed => 'Traité auparavant';

  @override
  String get loadingInstalledApps =>
      'Chargement des applications installées...';

  @override
  String get appDescriptionPlaceholder => 'Description de l\'application';

  @override
  String get rankingTabNewUpload => 'Nouveautés';

  @override
  String get rankingTabDownloadCount => 'Téléchargements';

  @override
  String uploadedXHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count heures',
      many: '$count d\'heures',
      one: '$count heure',
    );
    return 'Publié il y a $_temp0';
  }

  @override
  String uploadedXDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours',
      many: '$count de jours',
      one: '$count jour',
    );
    return 'Publié il y a $_temp0';
  }

  @override
  String uploadedOnDate(String date) {
    return 'Publié le $date';
  }

  @override
  String downloadedXTimes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString téléchargements',
      many: '$countString de téléchargements',
      one: '$countString téléchargement',
    );
    return '$_temp0';
  }

  @override
  String get repoManagementHintTitle => 'Gestion du dépôt uniquement';

  @override
  String get repoManagementHintMessage =>
      'Ce magasin ne peut récupérer les données d\'applications que du dépôt stable officiel. Ne supprimez pas le dépôt stable, sinon l\'installation d\'applications deviendra impossible.';

  @override
  String get envManagementTitle => 'Gestion de l\'environnement Linyaps';

  @override
  String get envManagementDescription =>
      'Analyser l\'environnement, gérer les dépôts, réparer l\'environnement de base et déplacer l\'emplacement de stockage';

  @override
  String get envManagementAnalysisTab => 'Analyse de l\'environnement';

  @override
  String get envManagementRepositoryTab => 'Gestion des dépôts';

  @override
  String get envManagementStorageTab => 'Emplacement de stockage';

  @override
  String get envManagementAnalyzing => 'Analyse de l\'environnement Linyaps...';

  @override
  String get envManagementApplying => 'Exécution de l\'opération...';

  @override
  String get envManagementNotAnalyzed =>
      'L\'analyse de l\'environnement n\'est pas encore terminée';

  @override
  String get envManagementHealthyTitle => 'Aucun problème à traiter détecté';

  @override
  String get envManagementHealthyMessage =>
      'L\'environnement de base Linyaps, les dépôts et les données locales sont actuellement en bon état.';

  @override
  String get envManagementBaseEnvironment => 'Environnement de base';

  @override
  String get envManagementRepositoryMetric => 'Dépôts';

  @override
  String get envManagementLocalData => 'Données locales';

  @override
  String get envManagementStorageLocation => 'Emplacement de stockage';

  @override
  String get envManagementNotDetected => 'Non détecté';

  @override
  String get envManagementUnknown => 'Inconnu';

  @override
  String envManagementUsagePercent(int percent) {
    return 'Utilisation $percent%';
  }

  @override
  String get envManagementEnvironmentHealthyUpgrade =>
      'Environnement sain (mise à niveau recommandée)';

  @override
  String get envManagementEnvironmentHealthy => 'Environnement sain';

  @override
  String get envManagementRepositoryReadFailed =>
      'Échec de la lecture de la configuration des dépôts';

  @override
  String get envManagementEnvironmentAbnormal => 'Environnement anormal';

  @override
  String get envRepoStatusNormal => 'Normal';

  @override
  String get envRepoStatusNotConfigured => 'Non configuré';

  @override
  String get envRepoStatusMisconfigured => 'Configuration incorrecte';

  @override
  String get envRepoStatusUnavailable => 'Indisponible';

  @override
  String get envRepoStatusUnknown => 'Inconnu';

  @override
  String get envLocalDataDetectionFailed => 'Échec de la détection';

  @override
  String get envLocalDataUnavailable => 'Indisponible';

  @override
  String get envLocalDataNormal => 'Normal';

  @override
  String get envIssueLlCliUnavailableTitle => 'll-cli indisponible';

  @override
  String get envIssueLlCliUnavailableDescription =>
      'Aucun environnement en ligne de commande Linyaps utilisable n\'a été détecté.';

  @override
  String get envIssueRepositoryNotConfiguredTitle =>
      'Aucun dépôt Linyaps configuré';

  @override
  String get envIssueRepositoryNotConfiguredDescription =>
      'Il n\'existe actuellement aucune configuration de dépôt Linyaps utilisable. Vous devez d\'abord ajouter ou réparer un dépôt.';

  @override
  String get envIssueDataPermissionTitle =>
      'Anomalie de permissions du répertoire de données Linyaps';

  @override
  String envIssueDataPermissionDescription(String serviceUser) {
    return 'll-package-manager s\'exécute sous l\'utilisateur $serviceUser, mais le propriétaire du répertoire de données Linyaps ou de fichiers d\'état essentiels est anormal, ce qui peut faire échouer la migration des dépôts, les objets téléchargés ou la création de layers.';
  }

  @override
  String get envIssueLocalDataDetectionTitle =>
      'Échec de la détection des données locales Linyaps';

  @override
  String get envIssueLocalDataDetectionDescription =>
      'La vérification de lecture des données locales linyaps n\'a pas pu être exécutée. Veuillez vérifier l\'état de ll-cli et du service package-manager.';

  @override
  String get envIssueLocalDataUnavailableTitle =>
      'Données locales Linyaps indisponibles';

  @override
  String get envIssueLocalDataUnavailableDescription =>
      'Les données des applications installées n\'ont pas pu être lues via le chemin d\'exécution linyaps, ce qui peut affecter la liste des applications, l\'installation ou l\'exécution. Vérifiez d\'abord les permissions du répertoire de données Linyaps et l\'état de l\'environnement de base, puis procédez à la réparation si nécessaire.';

  @override
  String get envIssueStorageSpaceTitle =>
      'Espace insuffisant à l\'emplacement de stockage Linyaps';

  @override
  String envIssueStorageSpaceDescription(String path, int percent) {
    return 'Le système de fichiers contenant $path est actuellement utilisé à environ $percent %. Un nettoyage ou un déplacement de l\'emplacement de stockage est recommandé.';
  }

  @override
  String get envIssueRunningAppsTitle =>
      'Des applications Linyaps sont en cours d\'exécution';

  @override
  String envIssueRunningAppsDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count applications Linyaps sont encore en cours d\'exécution.',
      many: '$count d\'applications Linyaps sont encore en cours d\'exécution.',
      one: '$count application Linyaps est encore en cours d\'exécution.',
    );
    return '$_temp0 Elles doivent être fermées avant de déplacer l\'emplacement de stockage.';
  }

  @override
  String get envRepairAction => 'Réparer';

  @override
  String get envHandleAction => 'Traiter';

  @override
  String get envRepairLocalDataTitle => 'Réparer les données locales Linyaps';

  @override
  String get envRepairLocalDataMessage =>
      'Une tentative de réparation des données locales Linyaps sera effectuée avec les droits administrateur. Si des applications ou des données de l\'environnement de base doivent être récupérées à nouveau, des téléchargements peuvent être déclenchés et l\'opération peut être longue. Continuer ?';

  @override
  String get envRepairLocalDataConfirm => 'Lancer la réparation';

  @override
  String get envRepairPermissionTitle =>
      'Réparer les permissions du répertoire de données Linyaps';

  @override
  String envRepairPermissionMessage(String rootPath, String serviceUser) {
    return 'Avec les droits administrateur, le propriétaire des répertoires essentiels et fichiers d\'état de $rootPath sera restauré sur $serviceUser, et le package-manager Linyaps sera redémarré. Continuer ?';
  }

  @override
  String get envRepairPermissionConfirm => 'Réparer les permissions';

  @override
  String get envMoveStorageTitle =>
      'Déplacer l\'emplacement de stockage Linyaps';

  @override
  String envMoveStorageMessage(String rootPath, String targetPath) {
    return '$rootPath sera copié vers $targetPath et un bind mount systemd sera créé. Veuillez vérifier que la partition cible dispose de suffisamment d\'espace libre.';
  }

  @override
  String get envMoveStorageConfirm => 'Commencer le déplacement';

  @override
  String get envAddRepositoryTitle => 'Ajouter un dépôt Linyaps';

  @override
  String get envRepositoryName => 'Nom du dépôt';

  @override
  String get envRepositoryAddress => 'Adresse du dépôt';

  @override
  String get envRepositoryAliasOptional => 'Alias (facultatif)';

  @override
  String get envAddAction => 'Ajouter';

  @override
  String get envSaveAction => 'Enregistrer';

  @override
  String get envDeleteAction => 'Supprimer';

  @override
  String envUpdateRepositoryTitle(String name) {
    return 'Modifier l\'adresse du dépôt : $name';
  }

  @override
  String envSetPriorityTitle(String name) {
    return 'Définir la priorité : $name';
  }

  @override
  String get envRepositoryPriority => 'Priorité';

  @override
  String get envPriorityMustBeNumber => 'La priorité doit être un nombre';

  @override
  String get envRemoveRepositoryTitle => 'Supprimer le dépôt';

  @override
  String envRemoveRepositoryMessage(String name) {
    return 'Voulez-vous vraiment supprimer le dépôt $name ?';
  }

  @override
  String get envRepositoryAdded => 'Dépôt ajouté';

  @override
  String envRepositoryAddFailed(String error) {
    return 'Échec de l\'ajout du dépôt : $error';
  }

  @override
  String get envRepositoryUpdated => 'Dépôt mis à jour';

  @override
  String envRepositoryUpdateFailed(String error) {
    return 'Échec de la mise à jour du dépôt : $error';
  }

  @override
  String get envPriorityUpdated => 'Priorité mise à jour';

  @override
  String envPriorityUpdateFailed(String error) {
    return 'Échec de la définition de la priorité : $error';
  }

  @override
  String get envRepositoryRemoved => 'Dépôt supprimé';

  @override
  String envRepositoryRemoveFailed(String error) {
    return 'Échec de la suppression du dépôt : $error';
  }

  @override
  String get envDefaultRepositoryUpdated => 'Dépôt par défaut mis à jour';

  @override
  String envDefaultRepositoryUpdateFailed(String error) {
    return 'Échec de la définition du dépôt par défaut : $error';
  }

  @override
  String get envMirrorEnabled => 'Miroir activé';

  @override
  String get envMirrorDisabled => 'Miroir désactivé';

  @override
  String envMirrorUpdateFailed(String error) {
    return 'Échec de la modification de l\'état du miroir : $error';
  }

  @override
  String get envOpenLogDirectoryFailed =>
      'Échec de l\'ouverture du répertoire des journaux';

  @override
  String get envRepositoryNotLoaded =>
      'Configuration des dépôts pas encore chargée';

  @override
  String envRepositoryDefaultValue(String name) {
    return 'Dépôt par défaut : $name';
  }

  @override
  String get envNotSet => 'Non défini';

  @override
  String get envAddRepository => 'Ajouter un dépôt';

  @override
  String get envNoRepositories => 'Aucune configuration de dépôt';

  @override
  String get envDefaultBadge => 'Par défaut';

  @override
  String envRepositoryDetails(String name, String priority) {
    return 'name=$name  priority=$priority';
  }

  @override
  String get envRepositoryActions => 'Actions sur le dépôt';

  @override
  String get envEditAddress => 'Modifier l\'adresse';

  @override
  String get envSetDefault => 'Définir par défaut';

  @override
  String get envSetPriority => 'Définir la priorité';

  @override
  String get envEnableMirror => 'Activer le miroir';

  @override
  String get envDisableMirror => 'Désactiver le miroir';

  @override
  String get envCurrentStorageLocation => 'Emplacement de stockage actuel';

  @override
  String get envStorageNotAnalyzed =>
      'L\'analyse de l\'emplacement de stockage n\'est pas encore terminée';

  @override
  String envStorageSummary(String path, int percent) {
    return '$path  Utilisation $percent%';
  }

  @override
  String get envNewStorageLocation => 'Nouvel emplacement de stockage';

  @override
  String get envStorageMoveMethod => 'Mode de déplacement';

  @override
  String envStorageMoveMethodDescription(String rootPath) {
    return 'Linyaps ne prend pas encore en charge la modification directe du répertoire d\'installation. Ici, les données sont copiées puis un bind mount systemd est créé pour monter le nouveau répertoire sur $rootPath.';
  }

  @override
  String get envMoveStorageAction => 'Déplacer l\'emplacement de stockage';

  @override
  String get envCloseAppsBeforeMoveTitle =>
      'Les applications doivent être fermées avant le déplacement';

  @override
  String envCloseAppsBeforeMoveMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count applications Linyaps sont encore en cours d\'exécution.',
      many: '$count d\'applications Linyaps sont encore en cours d\'exécution.',
      one: '$count application Linyaps est encore en cours d\'exécution.',
    );
    return '$_temp0';
  }

  @override
  String get envResultDataPermissionCompleted =>
      'Permissions du répertoire de données Linyaps réparées';

  @override
  String get envResultDataPermissionFailed =>
      'Échec de la réparation des permissions du répertoire de données Linyaps';

  @override
  String get envResultLocalDataUnsupported =>
      'Les composants système actuels ne prennent pas en charge le nettoyage automatique des objets problématiques ; les données locales Linyaps ne peuvent pas être réparées automatiquement. Veuillez mettre à niveau les composants système concernés ou utiliser les outils de votre distribution.';

  @override
  String get envResultLocalDataCompleted =>
      'Réparation des données locales Linyaps exécutée';

  @override
  String get envResultLocalDataCompletedLegacy =>
      'Réparation des données locales Linyaps exécutée (compatible avec les paramètres des anciennes versions du système)';

  @override
  String get envResultLocalDataFailed =>
      'Échec de la réparation des données locales Linyaps';

  @override
  String get envResultLocalDataChecksumMismatch =>
      'La revérification des données locales Linyaps a révélé une somme de contrôle d\'objet incohérente ; la réparation n\'est pas terminée après le nettoyage automatique. Si le problème persiste après un nouveau retrait, une correction des données du dépôt amont ou de la compatibilité du stockage local linyaps est généralement nécessaire.';

  @override
  String get envPartialCommitsUnknown => 'Partial commits partiels';

  @override
  String envPartialCommitsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count partial commits',
      many: '$count de partial commits',
      one: '$count partial commit',
    );
    return '$_temp0';
  }

  @override
  String envResultLocalDataRepullCompleted(String partialCommits) {
    return 'Les objets problématiques des données locales Linyaps ont été nettoyés et $partialCommits a été récupéré à nouveau ; la revérification est réussie.';
  }

  @override
  String envResultLocalDataRepullCompletedLegacy(String partialCommits) {
    return 'Les objets problématiques des données locales Linyaps ont été nettoyés et $partialCommits a été récupéré à nouveau ; la revérification est réussie (compatible avec les paramètres des anciennes versions du système).';
  }

  @override
  String envResultLocalDataRepullFailed(String partialCommits) {
    return 'Les objets problématiques traitables automatiquement des données locales Linyaps ont été nettoyés et une nouvelle récupération de $partialCommits a été tentée, mais la revérification échoue toujours. Consultez les journaux pour connaître la cause exacte de l\'échec de récupération ou de revérification de chaque ref.';
  }

  @override
  String envResultLocalDataRepullFailedLegacy(String partialCommits) {
    return 'Les objets problématiques traitables automatiquement des données locales Linyaps ont été nettoyés et une nouvelle récupération de $partialCommits a été tentée, mais la revérification échoue toujours. Consultez les journaux pour connaître la cause exacte de l\'échec de récupération ou de revérification de chaque ref (compatible avec les paramètres des anciennes versions du système).';
  }

  @override
  String envResultLocalDataRepullChecksumMismatch(String partialCommits) {
    return 'Les objets problématiques traitables automatiquement des données locales Linyaps ont été nettoyés et une nouvelle récupération de $partialCommits a été tentée, mais la revérification détecte toujours des sommes de contrôle incohérentes. Les données du dépôt amont sont peut-être incompatibles avec le mode de stockage local de linyaps.';
  }

  @override
  String envResultLocalDataRepullChecksumMismatchLegacy(String partialCommits) {
    return 'Les objets problématiques traitables automatiquement des données locales Linyaps ont été nettoyés et une nouvelle récupération de $partialCommits a été tentée, mais la revérification détecte toujours des sommes de contrôle incohérentes. Les données du dépôt amont sont peut-être incompatibles avec le mode de stockage local de linyaps (compatible avec les paramètres des anciennes versions du système).';
  }

  @override
  String envResultStorageBlockedRunningApps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count applications Linyaps sont encore en cours d\'exécution.',
      many: '$count d\'applications Linyaps sont encore en cours d\'exécution.',
      one: '$count application Linyaps est encore en cours d\'exécution.',
    );
    return '$_temp0 Veuillez les fermer avant de déplacer l\'emplacement de stockage.';
  }

  @override
  String get envResultStorageBlockedActiveTask =>
      'Des tâches d\'installation ou de mise à jour sont encore en cours dans le gestionnaire de téléchargements. Attendez leur achèvement ou annulez-les avant de déplacer l\'emplacement de stockage Linyaps.';

  @override
  String envResultStorageBlockedNamedTask(String name) {
    return '« $name » est en cours de traitement. Attendez la fin ou annulez la tâche avant de déplacer l\'emplacement de stockage Linyaps.';
  }

  @override
  String envResultStorageAlreadyBindMounted(String path) {
    return '$path est déjà un bind mount. Vérifiez d\'abord la configuration de montage existante avant de migrer.';
  }

  @override
  String envResultStorageFilesystemUnavailable(String path) {
    return 'Impossible de lire l\'espace du système de fichiers du chemin cible : $path';
  }

  @override
  String get envResultStorageSpaceUnknown =>
      'Impossible de déterminer l\'espace disque du répertoire actuel ou du chemin cible. Veuillez vérifier puis réessayer.';

  @override
  String envResultStorageInsufficientSpace(
    String requiredSpace,
    String availableSpace,
  ) {
    return 'Espace libre insuffisant sur le chemin cible : au moins $requiredSpace sont nécessaires, alors que $availableSpace sont disponibles.';
  }

  @override
  String get envResultStorageTargetNotAbsolute =>
      'Le chemin cible doit être un chemin absolu.';

  @override
  String get envResultStorageTargetContainsLineBreak =>
      'Le chemin cible ne doit pas contenir de retour à la ligne.';

  @override
  String get envResultStorageTargetUnsafeSystemPath =>
      'Le chemin cible ne peut être ni la racine du système ni le répertoire Linyaps actuel.';

  @override
  String get envResultStorageTargetInsideCurrentRoot =>
      'Le chemin cible ne peut pas se trouver à l\'intérieur du répertoire Linyaps actuel.';

  @override
  String get envResultStorageMoveCompleted =>
      'Emplacement de stockage Linyaps déplacé';

  @override
  String get envResultStorageMoveFailed =>
      'Échec du déplacement de l\'emplacement de stockage Linyaps';

  @override
  String envResultUnexpectedFailure(String error) {
    return 'Échec de l\'opération : $error';
  }

  @override
  String get errorSolutionHelpTooltip => 'Voir la solution';

  @override
  String get a11yErrorSolutionHelp =>
      'Consulter la solution de cette erreur d\'installation';

  @override
  String get errorSolutionNoSolution => 'Aucune solution pour le moment';

  @override
  String get errorSolutionQueryFailed =>
      'Échec de la consultation. Veuillez réessayer';

  @override
  String get errorSolutionRetry => 'Consulter à nouveau';

  @override
  String get errorSolutionCommunityPost => 'Poster dans la communauté';

  @override
  String get errorSolutionRepair => 'Réparation en un clic';

  @override
  String get errorSolutionClose => 'Fermer la solution';

  @override
  String get errorSolutionRemoteImage => 'Image distante de la solution';

  @override
  String get errorSolutionImageBlocked => 'Image hors réseau bloquée';

  @override
  String get errorSolutionImageLoadFailed =>
      'Échec du chargement de l\'image distante';

  @override
  String get scriptReviewTitle => 'Aperçu du contenu du script';

  @override
  String get scriptReviewSemanticLabel =>
      'Script de réparation complet sur le point d\'être exécuté';

  @override
  String get executeRepairScript => 'Confirmer et exécuter';

  @override
  String get repairExecutionTitle => 'Réparation en un clic';

  @override
  String get repairExecuting => 'Exécution du script de réparation…';

  @override
  String get repairOutputTitle => 'Sortie en temps réel';

  @override
  String get repairOutputEmpty => 'En attente de la sortie du script…';

  @override
  String repairOutputTruncated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count premières lignes',
      many: '$count premières lignes',
      one: '$count première ligne',
    );
    return 'L\'interface omet les $_temp0. Consultez le journal pour le contenu complet.';
  }

  @override
  String get repairCompleteRetry =>
      'Réparation terminée. Veuillez retenter l\'installation.';

  @override
  String repairFailedWithExitCode(int exitCode) {
    return 'Échec d\'exécution du script de réparation (code de sortie $exitCode).';
  }

  @override
  String get repairTimedOut =>
      'L\'exécution du script de réparation a dépassé 30 minutes ; l\'attente a été interrompue. Consultez les journaux pour vérifier l\'état du système.';

  @override
  String repairExecutionError(String message) {
    return 'Le script de réparation n\'a pas pu être exécuté : $message';
  }

  @override
  String get repairInvalidSignature =>
      'La signature du script de réparation est invalide ; son exécution a été bloquée.';

  @override
  String get openRepairLog => 'Ouvrir le répertoire des journaux';

  @override
  String get copyRepairOutput => 'Copier la sortie actuelle';

  @override
  String repairElapsedTime(String elapsed) {
    return 'Temps d\'exécution $elapsed';
  }

  @override
  String get envBrowseNotice =>
      'Vous pouvez continuer à parcourir la boutique, rechercher des applications et consulter leurs détails. Un environnement Linglong opérationnel est nécessaire pour installer, exécuter et gérer les applications locales ou leurs mises à jour.';

  @override
  String get continueBrowsing => 'Continuer à parcourir';

  @override
  String get envRequiredTitle => 'Environnement Linglong requis';

  @override
  String get envRequiredDescription =>
      'Cette fonction nécessite un environnement Linglong local. Installez-le ou réparez-le pour gérer les applications installées et leurs mises à jour. Vous pouvez toujours parcourir la boutique, rechercher des applications et consulter leurs détails.';

  @override
  String get configureLinglongEnvironment =>
      'Installer ou réparer l’environnement';

  @override
  String get envInstallationInProgressNotice =>
      'L’installation est en cours. Veuillez attendre la fin. Cet avis ne peut pas être fermé pendant l’installation.';

  @override
  String get a11yContinueBrowsing =>
      'Fermer l’avis sur l’environnement et continuer à parcourir la boutique';

  @override
  String get a11yConfigureLinglongEnvironment =>
      'Installer ou réparer l’environnement Linglong';

  @override
  String get a11yManualLinglongEnvironmentInstallation =>
      'Ouvrir le guide d’installation manuelle de Linglong';

  @override
  String get a11yRecheckLinglongEnvironment =>
      'Vérifier à nouveau l’environnement Linglong';

  @override
  String get a11yCopyLinglongEnvironmentDiagnostic =>
      'Copier le diagnostic de l’environnement Linglong';

  @override
  String get a11yOpenLinglongInstallLogDirectory =>
      'Ouvrir le dossier des journaux d’installation de Linglong';

  @override
  String get a11yRestartLinglongPackageManagerService =>
      'Redémarrer le service du gestionnaire de paquets Linglong';

  @override
  String get analysisStorage => 'Stockage';

  @override
  String get analysisEntryHint =>
      'Voir l’espace disque et les dépendances de la version installée';

  @override
  String get analysisFootprint => 'Espace disque estimé';

  @override
  String get analysisApplication => 'Application';

  @override
  String get analysisExtension => 'Extension';

  @override
  String get localFiles => 'Données locales';

  @override
  String get localCache => 'Cache de l’application';

  @override
  String get localPrefs => 'Préférences';

  @override
  String get localState => 'État enregistré';

  @override
  String get localContent => 'Données de l’application';

  @override
  String get localHistory => 'Données des applications désinstallées';

  @override
  String get localEmpty => 'Aucune donnée privée à nettoyer en toute sécurité';

  @override
  String get localKeep => 'Les données locales sont conservées par défaut.';

  @override
  String get localSelect => 'Sélectionnez les éléments à mettre à la corbeille';

  @override
  String get localPrivateWarning =>
      'La sélection peut inclure des identifiants, des fichiers personnels ou des conversations.';

  @override
  String get localTrash => 'Mettre à la corbeille';

  @override
  String get localUninstall => 'Désinstaller et nettoyer';

  @override
  String get localForce => 'Forcer l’arrêt, désinstaller et nettoyer';

  @override
  String get localMoved =>
      'Éléments mis à la corbeille. Videz-la pour libérer de l’espace.';

  @override
  String get localPartial =>
      'Certains éléments ont été mis à la corbeille. Les autres sont conservés.';

  @override
  String get localRetained => 'Données conservées. Actualisez et réessayez.';

  @override
  String get localBusy =>
      'Application en cours ou installation modifiée. Données conservées.';

  @override
  String get localVersions =>
      'Les données partagées sont conservées pour les autres versions.';

  @override
  String get localUnavailable =>
      'Vérification des données locales indisponible';

  @override
  String get localClosed =>
      'Fermez l’application. Seul son cache privé peut être vidé tant qu’elle est installée.';

  @override
  String localAsk(String name) {
    return 'Désinstaller $name ?';
  }

  @override
  String get upgradeDepsOnly => 'Mettre à jour uniquement les dépendances';

  @override
  String get upgradeAllDeps =>
      'Mettre à jour les dépendances de toutes les applis';

  @override
  String get upgradeAllDepsConfirmTitle =>
      'Mettre à jour les dépendances de toutes les applis';

  @override
  String get upgradeAllDepsConfirmMessage =>
      'Vérifie et met à jour les dépendances partagées (Base, Runtime, etc.) de toutes les applications Linglong installées tout en conservant la version actuelle de chaque application.\n\nRemarque : la mise à jour des dépendances partagées peut affecter d\'autres applications utilisant le même environnement. Continuer ?';

  @override
  String get upgradeAllDepsTaskName =>
      'Dépendances de toutes les applis installées';

  @override
  String get upgradeDepsActionLabel => 'Mise à jour des dépendances';

  @override
  String get favoritesTab => 'Favoris';

  @override
  String get favoriteAdd => 'Ajouter aux favoris';

  @override
  String get favoriteRemove => 'Retirer des favoris';

  @override
  String favoriteAddedMessage(String name) {
    return '« $name » ajouté aux favoris';
  }

  @override
  String favoriteRemovedMessage(String name) {
    return '« $name » retiré des favoris';
  }

  @override
  String get favoriteSaveFailed =>
      'Impossible d\'enregistrer les favoris. Veuillez réessayer.';

  @override
  String get favoritesEmptyTitle => 'Aucune application favorite';

  @override
  String get favoritesEmptyDescription =>
      'Ajoutez vos applications habituelles depuis leur page de détails ou via le clic droit sur une carte.';

  @override
  String get searchFavoriteApps => 'Rechercher dans les favoris...';
}
