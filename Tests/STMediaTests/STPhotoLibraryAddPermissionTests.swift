import Testing
@testable import STMedia

@Suite struct STPhotoLibraryAddPermissionTests {

    @MainActor
    @Test func requiredKeys() {
        let permission = STPhotoLibraryAddPermission()
        #expect(permission.requiredInfoPlistKeys == ["NSPhotoLibraryAddUsageDescription"])
    }

    @Test func statusMapping() {
        #expect(STPhotoLibraryAddPermission.map(.notDetermined) == .notDetermined)
        #expect(STPhotoLibraryAddPermission.map(.authorized) == .authorized)
        #expect(STPhotoLibraryAddPermission.map(.limited) == .limited)
        #expect(STPhotoLibraryAddPermission.map(.denied) == .denied)
        #expect(STPhotoLibraryAddPermission.map(.restricted) == .restricted)
    }
}
