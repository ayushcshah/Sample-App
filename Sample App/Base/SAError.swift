//
//  SAError.swift
//  Sample App
//
//  Created by Ayush Shah on 9/2/22.
//

import Foundation
enum SAValidationError: Error {
    case invalidURL
    case keyNotFound
    case dataNotFound
    case transportError(Error)
    case serverError(statusCode: Int)
    case noData
    case decodingError(Error)
    case encodingError(Error)
}


extension SAValidationError: LocalizedError {
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return NSLocalizedString("Please Check URL", comment: "")
        case .keyNotFound:
            return NSLocalizedString("Error While Decoding JSON", comment: "")
        case .dataNotFound:
            return NSLocalizedString("No Data received from Server", comment: "")
        case .transportError(_):
            return NSLocalizedString("Transport Error", comment: "")
        case .serverError(statusCode: let statusCode):
            return NSLocalizedString("serverError" + String(statusCode), comment: "")
        case .noData:
            return NSLocalizedString("No Data", comment: "")
        case .decodingError(_):
            return NSLocalizedString("Decoding Error", comment: "")
        case .encodingError(_):
            return NSLocalizedString("Encoding Error", comment: "")
        }
    }
}
