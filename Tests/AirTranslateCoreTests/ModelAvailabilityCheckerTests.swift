import Foundation
import Speech
import Testing
@testable import AirTranslate

@Suite
struct ModelAvailabilityCheckerTests {
    @Test
    func installedSpeechLocaleStaysInstalledWhenAssetInventoryReportsSupportedAfterRelease() {
        #expect(
            ModelAvailabilityChecker.speechAvailabilityState(
                for: .supported,
                isInstalledLocale: true
            ) == .installed
        )
        #expect(
            ModelAvailabilityChecker.speechAvailabilityState(
                for: .supported,
                isInstalledLocale: false
            ) == .downloadRequired
        )
        #expect(
            ModelAvailabilityChecker.speechAvailabilityState(
                for: .installed,
                isInstalledLocale: false
            ) == .installed
        )
        #expect(
            ModelAvailabilityChecker.speechAvailabilityState(
                for: .downloading,
                isInstalledLocale: true
            ) == .downloading
        )
        #expect(
            ModelAvailabilityChecker.speechAvailabilityState(
                for: .unsupported,
                isInstalledLocale: true
            ) == .unsupported
        )
    }

    @Test
    func localeMatchingNormalizesBCP47UnderscoreAndHyphenForms() {
        let installed = [
            Locale(identifier: "en_US"),
            Locale(identifier: "ko_KR"),
            Locale(identifier: "ja_JP"),
        ]
        #expect(ModelAvailabilityChecker.containsLocale(Locale(identifier: "en-US"), in: installed))
        #expect(ModelAvailabilityChecker.containsLocale(Locale(identifier: "ko-KR"), in: installed))
        #expect(!ModelAvailabilityChecker.containsLocale(Locale(identifier: "es-ES"), in: installed))
    }
}
