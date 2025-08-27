//
//  HomeViewController.swift
//  Localization_UIKit
//
//  Created by Prakash on 27/08/25.
//

import UIKit

class HomeViewController: UIViewController {
    @IBOutlet weak var btnSignout: UIButton!
    @IBOutlet weak var lblWelComeMsg: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setup()
        // Do any additional setup after loading the view.
    }
    
    private func setup(){
        btnSignout.layer.cornerRadius = 10
        lblWelComeMsg.text = NSLocalizedString("You are successfully signin", tableName: "Localizable",comment: "")
        btnSignout.setTitle(NSLocalizedString("Sign out", tableName: "Localizable",comment: ""), for: .normal)
    }
    
    @IBAction func btnSignoutClick(_ sender: UIButton) {
        let mainStoryboard: UIStoryboard = UIStoryboard(name: "Main", bundle: nil)
        let singInViewController = mainStoryboard.instantiateViewController(withIdentifier: "SingInViewController") as! SingInViewController
        self.navigationController?.viewControllers = [singInViewController]
    }

}

