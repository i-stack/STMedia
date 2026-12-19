import Testing
import STBaseProject
@testable import STMedia

@Suite struct STImageErrorTests {

    @Test func errorMapping() {
        #expect(STImageError.invalidData.stError.domain == .mediaImage)
        #expect(STImageError.invalidData.stError.code == 0)
        #expect(STImageError.photoLibraryPermissionDenied.stError.code == 1)
    }

    @Test func messageMatchesLocalizedDescription() {
        let samples: [any Error] = [
            STImageError.invalidData,
            STImageError.photoLibraryPermissionDenied
        ]
        for sample in samples {
            #expect(sample.stError.message == sample.localizedDescription)
        }
    }
}
