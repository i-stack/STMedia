//
//  STPhotoLibraryAddPermission.swift
//  STMedia
//

import Photos

/// 相册仅写入授权状态。
public enum STPhotoLibraryAddPermissionStatus: String, Sendable, CaseIterable {

    /// 尚未询问。
    case notDetermined

    /// 已授权。
    case authorized

    /// 部分授权。
    case limited

    /// 临时授权。
    case provisional

    /// 用户已拒绝。
    case denied

    /// 系统限制。
    case restricted

    /// 是否已获得授权（含部分授权与临时授权）。
    public var isGranted: Bool {
        switch self {
        case .authorized, .limited, .provisional:
            return true
        case .notDetermined, .denied, .restricted:
            return false
        }
    }
}

/// 相册仅写入权限适配器，复用 `UIImage.saveToPhotoLibrary()` 的授权语义。
@MainActor
public final class STPhotoLibraryAddPermission {

    /// 申请前 Info.plist 中必须存在的用途描述键。
    public var requiredInfoPlistKeys: [String] { ["NSPhotoLibraryAddUsageDescription"] }

    public init() {}

    /// 查询当前授权状态，不触发系统弹窗。
    public func status() async -> STPhotoLibraryAddPermissionStatus {
        Self.map(PHPhotoLibrary.authorizationStatus(for: .addOnly))
    }

    /// 申请授权，返回申请后的最终状态；已决定过时系统不会重复弹窗。
    public func request() async -> STPhotoLibraryAddPermissionStatus {
        let current = Self.map(PHPhotoLibrary.authorizationStatus(for: .addOnly))
        guard current == .notDetermined else { return current }
        let status = await PHPhotoLibrary.requestAuthorization(for: .addOnly)
        return Self.map(status)
    }

    public nonisolated static func map(_ status: PHAuthorizationStatus) -> STPhotoLibraryAddPermissionStatus {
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
