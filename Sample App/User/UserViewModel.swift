//
//  UserViewModel.swift
//  Sample App
//
//  Created by Ayush Shah on 9/3/22.
//

import Foundation

protocol UserViewDelegate: AnyObject {
    func OnSuccessGetUser(user: User) -> Void
    func OnFailureGetUser(error: String) -> Void
}


class UserViewModel {
    weak var delegate: UserViewDelegate?
    let networkRequest = NetworkRequest.networkRequest
    
    
    func getUser(with id: Int) {
        networkRequest.getUser(with: id) { [weak self] result in
            switch result {
            case .success(let user):
                print(user.email)
                self?.delegate?.OnSuccessGetUser(user: user)
            case .failure(let error):
                print(error.localizedDescription)
                self?.delegate?.OnFailureGetUser(error: error.localizedDescription)
            }
        }
    }
}
