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
        }
    }
}
