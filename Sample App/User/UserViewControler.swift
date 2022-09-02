//
//  ViewController.swift
//  Sample App
//
//  Created by Ayush Shah on 8/27/22.
//

import UIKit

class UserViewControler: UIViewController {
    
    let cellReuseId = "userCell"
    
    var users: [User] = []
    var userViewDelegate: UserViewDelegate? = UserViewModel()
    
    @IBOutlet weak var myTableView: UITableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        myTableView.dataSource = self


        if let userViewDelegate = userViewDelegate {
            userViewDelegate.getAllUsers { users in
                self.users = users
                self.myTableView.reloadData()
                
            }
        }
    }
}

extension UserViewControler: UITableViewDataSource {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.users.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = myTableView.dequeueReusableCell(withIdentifier: cellReuseId, for: indexPath) as!
                    UserTableViewCell
        cell.configureCell(with: users[indexPath.row])
        cell.userCellDelegate = self
        return cell
    }
}

extension UserViewControler: UserCellDelegate {
    func sendEmail(to user: User) {
        print("Send Email to " + user.email)
    }
}
