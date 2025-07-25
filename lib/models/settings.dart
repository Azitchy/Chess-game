// Enum for theme options
enum ThemeOption { modern, classic, neon, threeD }

// Enum for piece style
enum PieceStyle { staunton, wood, futuristic, minimal }

// Enum for language
enum Language {
  english,
  spanish,
  french,
  german,
  russian,
  chinese,
  japanese,
  korean,
  arabic,
  hindi,
  portuguese,
  italian,
}

class AppSettings {
  ThemeOption themeOption;
  PieceStyle pieceStyle;
  Language language;
  bool isDarkMode;
  bool isMusicEnabled;
  bool isSoundEffectsEnabled;
  bool isVoiceAnnouncerEnabled;
  bool isChatEnabled;
  bool isTimerEnabled;
  bool isCloudSyncEnabled;

  AppSettings({
    this.themeOption = ThemeOption.modern,
    this.pieceStyle = PieceStyle.staunton,
    this.language = Language.english,
    this.isDarkMode = false,
    this.isMusicEnabled = true,
    this.isSoundEffectsEnabled = true,
    this.isVoiceAnnouncerEnabled = false,
    this.isChatEnabled = true,
    this.isTimerEnabled = true,
    this.isCloudSyncEnabled = true,
  });

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'themeOption': themeOption.toString(),
      'pieceStyle': pieceStyle.toString(),
      'language': language.toString(),
      'isDarkMode': isDarkMode,
      'isMusicEnabled': isMusicEnabled,
      'isSoundEffectsEnabled': isSoundEffectsEnabled,
      'isVoiceAnnouncerEnabled': isVoiceAnnouncerEnabled,
      'isChatEnabled': isChatEnabled,
      'isTimerEnabled': isTimerEnabled,
      'isCloudSyncEnabled': isCloudSyncEnabled,
    };
  }

  // Create from JSON
  factory AppSettings.fromJson(Map<String, dynamic> json) {
    return AppSettings(
      themeOption: ThemeOption.values.firstWhere(
        (e) => e.toString() == json['themeOption'],
        orElse: () => ThemeOption.modern,
      ),
      pieceStyle: PieceStyle.values.firstWhere(
        (e) => e.toString() == json['pieceStyle'],
        orElse: () => PieceStyle.staunton,
      ),
      language: Language.values.firstWhere(
        (e) => e.toString() == json['language'],
        orElse: () => Language.english,
      ),
      isDarkMode: json['isDarkMode'] ?? false,
      isMusicEnabled: json['isMusicEnabled'] ?? true,
      isSoundEffectsEnabled: json['isSoundEffectsEnabled'] ?? true,
      isVoiceAnnouncerEnabled: json['isVoiceAnnouncerEnabled'] ?? false,
      isChatEnabled: json['isChatEnabled'] ?? true,
      isTimerEnabled: json['isTimerEnabled'] ?? true,
      isCloudSyncEnabled: json['isCloudSyncEnabled'] ?? true,
    );
  }
}
