//
//  ViewController.swift
//  Sample App
//
//  Created by Ayush Shah on 8/27/22.
//

import UIKit

class UserViewControler: UIViewController {
    
    let cellReuseId = "cell"
    
    var users: [User] = []
    var userViewDelegate: UserViewDelegate?
    
    @IBOutlet weak var myTableView: UITableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        myTableView.register(UITableViewCell.self, forCellReuseIdentifier: cellReuseId)
        
        myTableView.delegate = self
        myTableView.dataSource = self
        userViewDelegate = UserViewModel()

        if let userViewDelegate = userViewDelegate {
            userViewDelegate.getAllUsers { users in
                self.users = users
                self.myTableView.reloadData()
                
            }
        }
    }
}

extension UserViewControler: UITableViewDelegate, UITableViewDataSource {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.users.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = myTableView.dequeueReusableCell(withIdentifier: cellReuseId, for: indexPath)
        cell.textLabel?.text = self.users[indexPath.row].firstName
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        print("You tapped cell number \(users[indexPath.row]).")
    }
}
