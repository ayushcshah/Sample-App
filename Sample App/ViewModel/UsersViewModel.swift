//
//  UserViewModel.swift
//  Sample App
//
//  Created by Ayush Shah on 8/28/22.
//

import Foundation

protocol UsersViewDelegate: AnyObject {
    func OnSuccessGetUsers(users: [User]) -> Void
    func OnFailureGetUsers(error: String) -> Void
}

class UsersViewModel {
    
    weak var delegate: UsersViewDelegate?
    let networkRequest = NetworkRequest.networkRequest
    
    func getAllUsers() {
        networkRequest.getAllUsers { [weak self] result in
            
            switch result {
            case .success(let users):
                self?.delegate?.OnSuccessGetUsers(users: users)
            case .failure(let error):
                print(error.localizedDescription)
                self?.delegate?.OnFailureGetUsers(error: error.localizedDescription)
            }
        }
    }
}
