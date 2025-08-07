//
//  SecondViewController.swift
//  01_07_25_BackDataPassingUsingClosures_Demo
//
//  Created by Vishal Jagtap on 07/08/25.
//

import UIKit

class SecondViewController: UIViewController {
    
    @IBOutlet var firstNameTextField: UITextField!
    @IBOutlet var lastNameTextField: UITextField!
    @IBOutlet var cityTextField: UITextField!
    
    var backDataPass : ((String,String,String)->Void)?

    override func viewDidLoad() {
        super.viewDidLoad()
        
        
    }
    
    @IBAction func btnBackClick(_ sender: Any) {
        
        guard let backDataPass1 = backDataPass else {
            return
        }
        
        let extractedFirstName = self.firstNameTextField.text
        let extractedLastName = self.lastNameTextField.text
        let extractedCity = self.cityTextField.text
        
        backDataPass1(extractedFirstName ?? "Het",
                      extractedLastName ?? "Patel",
                      extractedCity ?? "Gujrat")
        
        self.navigationController?.popViewController(animated: true)
    }
}
