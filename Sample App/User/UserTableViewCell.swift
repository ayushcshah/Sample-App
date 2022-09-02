//
//  UserTableViewCell.swift
//  Sample App
//
//  Created by Ayush Shah on 9/1/22.
//

import UIKit

protocol UserCellDelegate: AnyObject{
    func sendEmail(to user:User)
}

class UserTableViewCell: UITableViewCell {

    @IBOutlet weak var profilePicture: UIImageView!
    @IBOutlet weak var firstNameLbl: UILabel!
    @IBOutlet weak var lastNameLbl: UILabel!
    weak var userCellDelegate: UserCellDelegate?
    var user: User?
    
    func configureCell(with user: User) {
        self.firstNameLbl.text = user.firstName
        self.lastNameLbl.text = user.lastName
        self.user = user
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    @IBAction func SendEmailTouchUp(_ sender: Any) {
        if let user = user,
            let userCellDelegate = userCellDelegate {
            userCellDelegate.sendEmail(to: user)
        }
    }    
}
