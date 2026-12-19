//
//  STImageError.swift
//  STMedia
//
//  Created by 寒江孤影 on 2018/3/14.
//

import Foundation
import STBaseProject

public enum STImageError: LocalizedError {
    case invalidData
    case photoLibraryPermissionDenied

    public var errorDescription: String? {
        switch self {
        case .invalidData: return "Invalid image data"
        case .photoLibraryPermissionDenied: return "Photo library permission denied"
        }
    }
}

extension STImageError: STErrorConvertible {

    public var stError: STError {
        let code: Int
        switch self {
        case .invalidData:                  code = 0
        case .photoLibraryPermissionDenied: code = 1
        }
        return STError(
            domain: .mediaImage,
            code: code,
            message: errorDescription ?? "",
            underlying: self
        )
    }
}
