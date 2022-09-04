//
//  UserModels.swift
//  Sample App
//
//  Created by Ayush Shah on 8/28/22.
//

import Foundation

struct UserResponse: Codable{
    let user: User
    let support: Support
    enum CodingKeys: String, CodingKey {
        case user = "data"
        case support
    }
}

struct Support: Codable{
    let url: String
    let text: String
}
	
struct User: Codable {
    var id :Int
    var email: String
    var firstName: String
    var lastName: String
    var avatar: String
    
    enum CodingKeys: String, CodingKey {
        case id
        case email
        case firstName = "first_name"
        case lastName = "last_name"
        case avatar
    }
}

struct Users: Codable {
    var page :Int
    var perPage: Int
    var total: Int
    var totalPages: Int
    var data: [User]
    
    enum CodingKeys: String, CodingKey {
        case page
        case perPage = "per_page"
        case total
        case totalPages = "total_pages"
        case data
    }
}
