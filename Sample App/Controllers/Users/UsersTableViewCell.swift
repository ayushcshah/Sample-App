//
//  UserTableViewCell.swift
//  Sample App
//
//  Created by Ayush Shah on 9/1/22.
//

import UIKit

protocol UsersCellDelegate: AnyObject{
    func sendEmail(to user:User)
}

class UsersTableViewCell: UITableViewCell {
//TODO: Convert Prototype to Nib File.
    @IBOutlet weak var profilePicture: SAImageView!
    @IBOutlet weak var firstNameLbl: UILabel!
    @IBOutlet weak var lastNameLbl: UILabel!// lblLastName
    
//TODO:    Make IBOutlet for the button and then programatically call Touch up from CellforRowat.
    weak var usersCellDelegate: UsersCellDelegate?
    var user: User?
    
    func configureCell(with user: User) {
        self.firstNameLbl.text = user.firstName
        self.lastNameLbl.text = user.lastName
        self.profilePicture.loadImageFrom(URL: user.avatar)
        self.user = user
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
    @IBAction func sendEmailButtonAction(_ sender: Any) {
        if let user = user,
            let usersCellDelegate = usersCellDelegate {
            usersCellDelegate.sendEmail(to: user)
        }
    }    
}
