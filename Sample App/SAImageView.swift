//
//  SAImageView.swift
//  Sample App
//
//  Created by Ayush Shah on 9/3/22.
//

import UIKit

class SAImageView: UIImageView {
    
    let spinner = UIActivityIndicatorView(style: .medium)
    
    func loadImageFrom(URL strUrl:String,
                       with defaultImage:UIImage = UIImage(named: "defaultProfile")!) -> () {
        
        image = nil
        addSpinner()
        guard let url = URL(string: strUrl) else {
            print("Raise Error. InValid URL and Show Default Image")
            image = defaultImage
            removeSpineer()
            return
        }
        NetworkRequest.networkRequest.getImages(from: url) {[weak self] result in
            switch result{
            case .success(let data):
                guard let imageData = data as? Data else {
                    print("Raise Error. InValid URL and Show Default Image")
                    self?.image = defaultImage
                    self?.removeSpineer()
                    return
                }
                self?.image = UIImage(data: imageData)
                self?.removeSpineer()
                break

            case .failure(let error):
                print("Raise Error. Show Default Image" + error.localizedDescription)
                self?.image = defaultImage
                self?.removeSpineer()
                break
                
            }
        }
    }
    
    func addSpinner() {
        
        addSubview(spinner)
        spinner.translatesAutoresizingMaskIntoConstraints = false
        spinner.centerYAnchor.constraint(equalTo: centerYAnchor).isActive = true
        spinner.centerXAnchor.constraint(equalTo: centerXAnchor).isActive = true
        
        spinner.startAnimating()
    }
    
    func removeSpineer(){
        spinner.removeFromSuperview()
    }
}
