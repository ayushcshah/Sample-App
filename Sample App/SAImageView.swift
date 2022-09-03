//
//  SAImageView.swift
//  Sample App
//
//  Created by Ayush Shah on 9/3/22.
//

import UIKit

class SAImageView: UIImageView {
    
    func loadImageFrom(URL strUrl:String,
                       with defaultImage:UIImage = UIImage(named: "defaultProfile")!) -> () {
        
        self.image = nil
        guard let url = URL(string: strUrl) else {
            print("Raise Error. InValid URL and Show Default Image")
            self.image = defaultImage
            return
        }
        NetworkRequest.networkRequest.getImages(from: url) { result in
            switch result{
            case .success(let data):
                guard let imageData = data as? Data else {
                    print("Raise Error. InValid URL and Show Default Image")
                    self.image = defaultImage
                    return
                }
                self.image = UIImage(data: imageData)
                break

            case .failure(let error):
                print("Raise Error. Show Default Image" + error.localizedDescription)
                self.image = defaultImage
                break
                
            }
        }
    }
}
