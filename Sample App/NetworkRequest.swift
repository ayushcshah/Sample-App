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
    
    func getUser(with id: Int, completion:@escaping (User) -> ()) {
        guard let url = URL(string: mainURL + userURL + String(id)) else {
            print("Invalid url...")
            return
        }
        URLSession.shared.dataTask(with: url) { data, response, error in
            guard let response: UserResponse = try? JSONDecoder().decode(UserResponse.self,
                                                                         from: data!) else {
                print("Error Parsing Json")
                return
            }
            print(response.user)
            DispatchQueue.main.async {
                completion(response.user)
            }
        }.resume()
        
    }
    
    func getAllUsers(completion:@escaping ([User]) -> ()) {
        guard let url = URL(string: mainURL + userURL) else {
            print("Invalid url...")
            return
        }
        URLSession.shared.dataTask(with: url) { data, response, error in
            guard let response: Users = try? JSONDecoder().decode(Users.self,
                                                                  from: data!) else {
                print("Error Parsing Json")
                return
            }
            print(response)
            DispatchQueue.main.async {
                completion(response.data)
            }
        }.resume()
        
    }
}
