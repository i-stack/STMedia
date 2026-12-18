import Testing
import STBaseProject
@testable import STMedia

@Suite struct STPhotoLibraryAddPermissionTests {

    @MainActor
    @Test func kindAndRequiredKeys() {
        let permission = STPhotoLibraryAddPermission()
        #expect(permission.kind == .photoLibraryAddOnly)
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
