//
//  ViewController.swift
//  Sample App
//
//  Created by Ayush Shah on 8/27/22.
//

import UIKit

class UsersViewController: UIViewController {
    
    let cellReuseId = "userCell"
    
    var users: [User] = []
    var usersViewModel: UsersViewModel = UsersViewModel()
    
    
    @IBOutlet weak var myTableView: UITableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        myTableView.dataSource = self
        myTableView.delegate = self
        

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
        let cell = myTableView.dequeueReusableCell(withIdentifier: cellReuseId, for: indexPath) as!
                    UsersTableViewCell
        cell.configureCell(with: users[indexPath.row])
        cell.usersCellDelegate = self
        return cell
    }
}

extension UsersViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let storyBoard = UIStoryboard(name: "Main", bundle: nil)
        let userVC = storyBoard.instantiateViewController(withIdentifier: "userViewController") as! UserViewController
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
        self.myTableView.reloadData()
    }
}
