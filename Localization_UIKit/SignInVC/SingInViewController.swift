//
//  ViewController.swift
//  LocalizationDemo2
//
//  Created by Prakash on 19/05/24.
//
import Foundation
import UIKit
 
class SingInViewController: UIViewController {

    @IBOutlet weak var btnSignIn: UIButton!
    @IBOutlet weak var txtEmail: UITextField!
    @IBOutlet weak var txtPassword: UITextField!
    
    @IBOutlet weak var lblSignIn: UILabel!
    @IBOutlet weak var lblEmail: UILabel!
    @IBOutlet weak var lblPassword: UILabel!

    
    override func viewDidLoad() {
        super.viewDidLoad()
        setup()
    }
    private func setup(){
//        txtEmail.text = "abc@gmail.com"
//        txtPassword.text = "12@asA4sdfsdfsd"
        btnSignIn.layer.cornerRadius = 10
        lblSignIn.text = NSLocalizedString("Sign In", tableName: "Localizable",comment: "")
        lblEmail.text = NSLocalizedString("Email", tableName: "Localizable",comment: "")
        lblPassword.text = NSLocalizedString("Password", tableName: "Localizable",comment: "")
        btnSignIn.setTitle(NSLocalizedString("Sign In", tableName: "Localizable",comment: ""), for: .normal)
    }
    
    @IBAction func btnOKClick(_ sender: UIButton) {
       let _ = SingInValidator(strEmail: txtEmail.text!, strPassword: txtPassword.text!) { strMessage, status in
            if !status{
                self.displayAlert(strMsgTitle: "", strMsg: strMessage)
            }else{
                let mainStoryboard: UIStoryboard = UIStoryboard(name: "Main", bundle: nil)
                let homeViewController = mainStoryboard.instantiateViewController(withIdentifier: "HomeViewController") as! HomeViewController
                self.navigationController?.viewControllers = [homeViewController]
            }
        }
    }
    
    private func displayAlert(strMsgTitle:String,strMsg:String){
        let alertTitle = NSLocalizedString(strMsgTitle, tableName: "Localizable",comment: "")
        let alertMsg = NSLocalizedString(strMsg, tableName: "Localizable",comment: "")

        let alertActionTitle = NSLocalizedString("OK", tableName: "Localizable",comment: "")
        let alert = UIAlertController(title: alertTitle, message: alertMsg, preferredStyle: .alert)
        let action = UIAlertAction(title: alertActionTitle, style: .cancel) { _ in
            
        }
        alert.addAction(action)
        present(alert, animated: true)
    }

}

