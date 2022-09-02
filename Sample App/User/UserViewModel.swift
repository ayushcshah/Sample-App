//
//  UserViewModel.swift
//  Sample App
//
//  Created by Ayush Shah on 8/28/22.
//

import Foundation

protocol UserViewDelegate: AnyObject {
    func getAllUsers(completion: @escaping ([User]) -> ())
    func getUser(with id: Int, completion: @escaping (User) -> ())
}

class UserViewModel: UserViewDelegate {

    
    func getUser(with id: Int, completion: @escaping (User) -> ()) {
        NetworkRequest.networkRequest.getUser(with: id){ user in
            completion(user)
        }
    }
    
    func getAllUsers(completion: @escaping ([User]) -> ()) {
        NetworkRequest.networkRequest.getAllUsers { users in
            completion(users)
        }
    }
}
