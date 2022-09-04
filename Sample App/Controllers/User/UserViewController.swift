//
//  UserViewController.swift
//  Sample App
//
//  Created by Ayush Shah on 9/3/22.
//

import UIKit

class UserViewController: UIViewController {

    var user:User?
    public static let storyboardId = "UserViewController"
    
    @IBOutlet weak var imgProfile: SAImageView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        guard let user = user else {
            print("User Not Found")
            return
        }
        imgProfile.loadImageFrom(URL: user.avatar)
        print(user)
    }
    
    @IBAction func closeButtonClick(_ sender: Any) {
        self.dismiss(animated: true, completion: nil)
    }
    
}
