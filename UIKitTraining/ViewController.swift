//
//  ViewController.swift
//  UIKitTraining
//
//  Created by Unthinkable-mac on 09/06/26.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var nameTextField: UITextField!
    //@IBOutlet weak var helloLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        //helloLabel.text = "Hi"
    }
    
    @IBAction func submitTapped(_ sender: UIButton) {
        //let inputVal = nameTextField.text ?? ""
        //helloLabel.text = "H\(inputVal)"
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
    
        if let destinationVC =
            segue.destination as? SecondViewController {

            destinationVC.userEmail =
                nameTextField.text ?? ""
        }
    }
    

}

