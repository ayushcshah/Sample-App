//
//  ViewController.swift
//  Sample App
//
//  Created by Ayush Shah on 8/27/22.
//

import UIKit

class UsersViewController: UIViewController {
    
    let userCellIdentifier = "userCell"
    
    var users: [User] = []
    var usersViewModel: UsersViewModel = UsersViewModel()
    
    
    @IBOutlet weak var usersTableView: UITableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        usersTableView.dataSource = self
        usersTableView.delegate = self
        

// Register Cell
//        myTableView.register(UserTableViewCell.self, forCellReuseIdentifier: cellReuseId)
        usersViewModel.delegate = self
        usersViewModel.getAllUsers()
    }
}

extension UsersViewController: UITableViewDataSource {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.users.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let userCell = usersTableView.dequeueReusableCell(withIdentifier: userCellIdentifier, for: indexPath) as!
                    UsersTableViewCell
        userCell.configureCell(with: users[indexPath.row])
        userCell.usersCellDelegate = self
        return userCell
    }
}

extension UsersViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let storyBoard = UIStoryboard(name: "Main", bundle: nil)
        let userVC = storyBoard.instantiateViewController(withIdentifier: "UserViewController") as! UserViewController
        userVC.modalPresentationStyle = .fullScreen
        userVC.user = users[indexPath.row]
        present(userVC, animated: true, completion: nil)
    }
}

extension UsersViewController: UsersCellDelegate {
    func sendEmail(to user: User) {
        print("Send Email to " + user.email)
    }
}

extension UsersViewController: UsersViewDelegate {
    func OnFailureGetUsers(error: String) {
     print(error)
    }
    
    func OnSuccessGetUsers(users: [User]) {
        self.users = users
        Task {
            self.usersTableView.reloadData()
        }
    }
}
