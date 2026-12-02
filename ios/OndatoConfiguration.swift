import Foundation
import OndatoSDK
import React

struct OndatoConfiguration {
  let identityVerificationId: String
  let mode: OndatoEnvironment
  let language: OndatoSupportedLanguage
  let showTranslationKeys: Bool
  let showComplianceTextDocSelect: Bool
  let skipRegistrationIfDriverLicense: Bool
  let enableAgreeButtonAfterScrolling: Bool
  let termsAgreementButtonTimeout: Double
  let showNoInternetConnectionView: Bool
  let disablePdfFileUpload: Bool
  let switchPrimaryButtons: Bool
  let appearance: String?
  let logLevel: Int

  static func fromDictionary(_ dict: NSDictionary) throws -> OndatoConfiguration {
    // Required fields
    guard let id = dict["identityVerificationId"] as? String, !id.isEmpty else {
      throw NSError(domain: "OndatoConfig", code: 0, userInfo: [NSLocalizedDescriptionKey: "identityVerificationId is required and must be non-empty"])
    }

    // Mode
    let mode: OndatoEnvironment = (dict["mode"] as? String)?.lowercased() == "live" ? .live : .test

    // Booleans with defaults
    let showTransKeys = dict["showTranslationKeys"] as? Bool ?? false
    let skipReg = dict["skipRegistrationIfDriverLicense"] as? Bool ?? false
    let enableAgreeButtonAfterScrolling = dict["requireScrollToEnableTermsButton"] as? Bool ?? false
    let termsAgreementButtonTimeout = (dict["termsButtonTimeout"] as? Double ?? 10000) / 1000
    let showComplianceSelect = dict["showComplianceTextDocSelect"] as? Bool ?? false
    let showNoInternet = dict["enableNetworkIssuesScreen"] as? Bool ?? true
    let disablePdf = dict["disablePdfFileUpload"] as? Bool ?? false
    let switchButtons = dict["switchPrimaryButtons"] as? Bool ?? false

    // Language
    let languageCode = dict["language"] as? String
    let language: OndatoSupportedLanguage

    switch (languageCode) {
    case "bg": language = .BG
    case "ca": language = .CA
    case "cs": language = .CS
    case "da": language = .DK
    case "de": language = .DE
    case "el": language = .EL
    case "en": language = .EN
    case "es": language = .ES
    case "et": language = .ET
    case "fi": language = .FI
    case "fr": language = .FR
    case "hr": language = .HR
    case "hu": language = .HU
    case "it": language = .IT
    case "ko": language = .KR
    case "lt": language = .LT
    case "lv": language = .LV
    case "nl": language = .NL
    case "pl": language = .PL
    case "pt-PT": language = .PT
    case "pt-BR": language = .PT
    case "ro": language = .RO
    case "ru": language = .RU
    case "sk": language = .SK
    case "sl": language = .SL
    case "sq": language = .SQ
    case "sv": language = .SV
    case "th": language = .TH
    case "uk": language = .UA
    case "vi": language = .VI
    case "zh": language = .CN
    default:
      language = .EN
    }

    // Appearance JSON
    let appearance = dict["appearance"] as? String

    // Logging level
    let logLevelString = dict["logLevel"] as? String ?? "info"
    let logLevel: Int = {
      switch logLevelString.lowercased() {
      case "debug": return 1
      case "error": return 2
      default: return 0  // info
      }
    }()

    return OndatoConfiguration(
      identityVerificationId: id,
      mode: mode,
      language: language,
      showTranslationKeys: showTransKeys,
      showComplianceTextDocSelect: showComplianceSelect,
      skipRegistrationIfDriverLicense: skipReg,
      enableAgreeButtonAfterScrolling: enableAgreeButtonAfterScrolling,
      termsAgreementButtonTimeout: termsAgreementButtonTimeout,
      showNoInternetConnectionView: showNoInternet,
      disablePdfFileUpload: disablePdf,
      switchPrimaryButtons: switchButtons,
      appearance: appearance,
      logLevel: logLevel
    )
  }
}
