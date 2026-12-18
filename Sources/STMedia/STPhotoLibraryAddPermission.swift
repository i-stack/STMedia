//
//  STPhotoLibraryAddPermission.swift
//  STMedia
//

import Photos
import STBaseProject

/// 相册仅写入权限适配器，复用 `UIImage.saveToPhotoLibrary()` 的授权语义。
@MainActor
public final class STPhotoLibraryAddPermission: STPermission {

    public init() {}

    public var kind: STPermissionKind { .photoLibraryAddOnly }

    public var requiredInfoPlistKeys: [String] { ["NSPhotoLibraryAddUsageDescription"] }

    public func status() async -> STPermissionStatus {
        Self.map(PHPhotoLibrary.authorizationStatus(for: .addOnly))
    }

    public func request() async -> STPermissionStatus {
        let current = Self.map(PHPhotoLibrary.authorizationStatus(for: .addOnly))
        guard current == .notDetermined else { return current }
        let status = await PHPhotoLibrary.requestAuthorization(for: .addOnly)
        return Self.map(status)
    }

    public nonisolated static func map(_ status: PHAuthorizationStatus) -> STPermissionStatus {
        switch status {
        case .authorized: return .authorized
        case .limited:    return .limited
        case .notDetermined: return .notDetermined
        case .denied:     return .denied
        case .restricted: return .restricted
        @unknown default: return .denied
        }
    }
}
