//
//  ViewController.swift
//  Sample App
//
//  Created by Ayush Shah on 8/27/22.
//

import UIKit

class ViewController: UIViewController {
    
    var users: [User] = []
    
    let cellReuseId = "cell"
    
    @IBOutlet weak var myTableView: UITableView!
    
    var apiCall: APICall = APICall()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        myTableView.register(UITableViewCell.self, forCellReuseIdentifier: cellReuseId)
        
        myTableView.delegate = self
        myTableView.dataSource = self

        apiCall.getUser(with: 1){ userResponse in
            print(userResponse)
        }
        
        apiCall.getAllUsers{ users in
            print(users)
            self.users = users.data
            self.myTableView.reloadData()
        }
    }
}

extension ViewController: UITableViewDelegate, UITableViewDataSource{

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

