//
//  APICall.swift
//  Sample App
//
//  Created by Ayush Shah on 8/28/22.
//

import Foundation

class APICall{
    
    let mainURL: String = "https://reqres.in/api/"
    let userURL: String = "users/"
    
    
    func getUser(with id: Int, completion:@escaping (UserResponse) -> ()) {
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
            print(response.data)
            DispatchQueue.main.async {
                completion(response)
            }
        }.resume()
        
    }
    
    func getAllUsers(completion:@escaping (Users) -> ()) {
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
                completion(response)
            }
        }.resume()
        
    }
}
