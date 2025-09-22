//
//  NetworkRequest.swift
//  Sample App
//
//  Created by Ayush Shah on 8/28/22.
//

import Foundation

class NetworkRequest{
    
    let mainURL: String = "http://127.0.0.1:5000/"
    let userURL: String = "users/"
    private var imageTask: URLSessionDataTask!
    
    static let networkRequest = NetworkRequest()
    let imageCache = NSCache<AnyObject, AnyObject>()
    
    func getUser(with id: Int, completion:@escaping (Result<User, Error>) -> ()) {
        guard let url = URL(string: mainURL + userURL + String(id)) else {
            print("Invalid url...")
            completion(.failure(SAValidationError.invalidURL))
            return
        }
        // Add header
        var request =  URLRequest(url: url)
        request.setValue("reqres-free-v1", forHTTPHeaderField: "x-api-key")
        
        URLSession.shared.dataTask(with: request) { data, response, error in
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
                DispatchQueue.main.async {
                    completion(.success(response.data))
                }
            } catch{
                completion(.failure(SAValidationError.keyNotFound))
            }
        }.resume()
    }
    
    func getAllUsers(completion:@escaping (Result<[User], Error>) -> ()) {
        guard let url = URL(string: mainURL + userURL + "?per_page=12") else {
            print("Invalid url...")
            completion(.failure(SAValidationError.invalidURL))
            return
        }
        // Add header
        var request =  URLRequest(url: url)
        request.setValue("reqres-free-v1", forHTTPHeaderField: "x-api-key")
        
        URLSession.shared.dataTask(with: request) { data, response, error in
            
            
            if let error = error {
                completion(.failure(error))
            }
            
            guard let data = data else {
                completion(.failure(SAValidationError.dataNotFound))
                return
            }
            do {
                let response: Users = try JSONDecoder().decode(Users.self,
                                                               from: data)
                print(response.data)
                completion(.success(response.data))
                
            } catch{
                completion(.failure(SAValidationError.keyNotFound))
            }
        }.resume()
    }
    
    func getImages(from url:URL, with completion: @escaping(Result<AnyObject, SAValidationError>) -> ()) {
        var imageTask = NetworkRequest.networkRequest.imageTask
        if let task = imageTask {
            task.cancel()
        }
        let imageCache = NetworkRequest.networkRequest.imageCache
        
        if let imageFromCache = imageCache.object(forKey:url.absoluteString  as AnyObject){
            print("Cache Image: " + url.absoluteString)
            completion(Result.success(imageFromCache))
            return
        }
        imageTask = URLSession.shared.dataTask(with: url) {data, response, error in
            if let error = error as? SAValidationError {
                print("Raise Error. Invalid Data and Show Default Image")
                DispatchQueue.main.async {
                    completion(Result.failure(error))
                }
                return
            }
            if let response = response as? HTTPURLResponse, !(200...299).contains(response.statusCode) {
                DispatchQueue.main.async {
                    completion(.failure(.serverError(statusCode: response.statusCode)))
                }
                return
            }
            guard
                let data = data
            else {
                print("Raise Error. Invalid Data and Show Default Image")
                DispatchQueue.main.async {
                    completion(Result.failure(SAValidationError.dataNotFound))
                }
                return
            }
            print("Downloaded Image: " + url.absoluteString )
            let anyObjectImage = data as AnyObject
            self.imageCache.setObject(anyObjectImage, forKey: url.absoluteString as AnyObject)
            DispatchQueue.main.async {
                completion(.success(anyObjectImage))
            }
        }
        imageTask?.resume()
    }
}
