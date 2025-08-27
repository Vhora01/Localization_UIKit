//
//  SingInViewController+TextFieldExtension.swift
//  Localization_UIKit
//
//  Created by Prakash on 27/08/25.
//
import UIKit

extension SingInViewController:UITextFieldDelegate{
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        return textField.resignFirstResponder()
    }
}
