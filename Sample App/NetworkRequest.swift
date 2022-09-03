//
//  NetworkRequest.swift
//  Sample App
//
//  Created by Ayush Shah on 8/28/22.
//

import Foundation

class NetworkRequest{
    
    let mainURL: String = "https://reqres.in/api/"
    let userURL: String = "users/"
    
    static let networkRequest = NetworkRequest()
    
    func getUser(with id: Int, completion:@escaping (Result<User, Error>) -> ()) {
        guard let url = URL(string: mainURL + userURL + String(id)) else {
            print("Invalid url...")
            completion(.failure(SAValidationError.invalidURL))
            return
        }
        URLSession.shared.dataTask(with: url) { data, response, error in
            do {
                if let error = error {
                    completion(.failure(error))
                }
                guard let data = data else {
                    completion(.failure(SAValidationError.dataNotFound))
                    return
                }
                
                let response: UserResponse = try JSONDecoder().decode(UserResponse.self,
                                                                      from: data)
                print(response.user)
                DispatchQueue.main.async {
                    completion(.success(response.user))
                }
            } catch{
                completion(.failure(SAValidationError.keyNotFound))
            }
        }.resume()
    }
    
    func getAllUsers(completion:@escaping (Result<[User], Error>) -> ()) {
        guard let url = URL(string: mainURL + userURL) else {
            print("Invalid url...")
            completion(.failure(SAValidationError.invalidURL))
            return
        }
        URLSession.shared.dataTask(with: url) { data, response, error in
            
            do {
                if let error = error {
                    completion(.failure(error))
                }
                
                guard let data = data else {
                    completion(.failure(SAValidationError.dataNotFound))
                    return
                }
                
                let response: Users = try JSONDecoder().decode(Users.self,
                                                               from: data)
                print(response.data)
                DispatchQueue.main.async {
                    completion(.success(response.data))
                }
            } catch{
                completion(.failure(SAValidationError.keyNotFound))
            }
        }.resume()
    }
}
