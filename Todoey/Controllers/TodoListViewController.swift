//
//  ViewController.swift
//  Todoey
//
//  Created by Philipp Muellauer on 02/12/2019.
//  Copyright © 2019 App Brewery. All rights reserved.
//

import UIKit

class TodoListViewController: UITableViewController {
    
    var itemArray: [Item] = [Item("Buy Tickets"), Item("Pay Bills"), Item("Go for a Run"), Item("Call Grandma"), Item("Model in Blender"), Item("Read a Book"), Item("Go for a Hike"), Item("Buy a Bike"), Item("Go for a Swim"), Item("Watch a Movie"), Item("Cook a Meal"), Item("Go for a Walk"), Item("Read a Book"), Item("Go for a Hike"), Item("Buy a Bike"), Item("Go for a Swim"), Item("Watch a Movie"), Item("Cook a Meal"), Item("Go for a Walk")]
    
    var defaults = UserDefaults.standard
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
        //itemArray = defaults.stringArray(forKey: "TodoListArray") ?? itemArray
        print(UserDefaults.standard.dictionaryRepresentation())
    }
    
    
    //MARK: - Tableview Datasource Methods
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return itemArray.count
    }
    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ToDoItemCell", for: indexPath)
        cell.textLabel?.text = itemArray[indexPath.row].text
        return cell
    }
    
    //MARK: - Tableview Delegae Methodsmas
    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        // Deselect the row with animation
        tableView.deselectRow(at: indexPath, animated: true)
        
        // Toggle directly in the array
        itemArray[indexPath.row].isCompleted.toggle()
        
        // Check the updated value
        if itemArray[indexPath.row].isCompleted {
            tableView.cellForRow(at: indexPath)?.accessoryType = .checkmark
        } else {
            tableView.cellForRow(at: indexPath)?.accessoryType = .none
        }
    }
    
    //MARK: - Add New Items
    
    @IBAction func addButtonPressed(_ sender: UIBarButtonItem) {
        let alert = UIAlertController(title: "Add a new Todoey item", message: nil, preferredStyle: .alert)
        
        var inputTextField: UITextField?
        alert.addTextField { textField in
            textField.placeholder = "Create new item"
            inputTextField = textField
        }
        
        let addAction = UIAlertAction(title: "Add item", style: .default) { _ in
            if let text = inputTextField?.text, !text.isEmpty {
                self.itemArray.append(Item(text))
                self.defaults.set(self.itemArray, forKey: "TodoListArray")
                self.tableView.reloadData()
            }
        }
        
        let cancelAction = UIAlertAction(title: "Cancel", style: .cancel, handler: nil)
        
        alert.addAction(addAction)
        alert.addAction(cancelAction)
        
        present(alert, animated: true)
    }
    
}
