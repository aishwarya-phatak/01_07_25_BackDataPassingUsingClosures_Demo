//
//  ViewController.swift
//  01_07_25_BackDataPassingUsingClosures_Demo
//
//  Created by Vishal Jagtap on 07/08/25.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet var firstNameLabel: UILabel!
    @IBOutlet var lastNameLabel: UILabel!
    @IBOutlet var cityLabel: UILabel!
    let reuseIdentifier = "SecondViewController"

    override func viewDidLoad() {
        super.viewDidLoad()
        
        
    }
    
    @IBAction func btnNextClick(_ sender: Any) {
        let secondViewController = self.storyboard?.instantiateViewController(withIdentifier: reuseIdentifier) as! SecondViewController
        secondViewController.backDataPass = { firstName, lastName, city in
            self.firstNameLabel.text = firstName
            self.lastNameLabel.text = lastName
            self.cityLabel.text = city
        }
        
        self.navigationController?.pushViewController(secondViewController, animated: true)
    }
}
