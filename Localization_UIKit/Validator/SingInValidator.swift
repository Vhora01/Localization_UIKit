//
//  Untitled.swift
//  Localization_UIKit
//
//  Created by Prakash on 27/08/25.
//
import Foundation

struct Messages{
    static let emailBlankMessage = "please enter email address."
    static let passBlankMessage = "please enter password."
    static let emailValidation = "please enter valid email address."
    static let passwordLength = "password length should not more than 8 characters."
    static let passwordUpperCaseChar = "password should contain atleast one uppercase character."
    static let passwordLowerCaseChar = "password should contain atleast one lowercase character."
    static let passwordDigit = "password should contain atleast one digit character."
    static let passwordSpecialChar = "password should contain atleast one special character."
}

class SingInValidator{
    private let completion :(String,Bool)->Void
    
    init(strEmail:String,strPassword:String,completion: @escaping (String, Bool) -> Void) {
        self.completion = completion
        guard !strEmail.isEmpty else {
            self.completion(Messages.emailBlankMessage,false)
            return
        }
        guard !strPassword.isEmpty else {
            self.completion(Messages.passBlankMessage,false)
            return
        }
        guard isValidEmail(strEmail) else {
            self.completion(Messages.emailValidation,false)
            return
        }
        self.validatePasswordProgrammatically(strPassword)
    }
    private func isValidEmail(_ email: String) -> Bool {
        let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        let emailPredicate = NSPredicate(format: "SELF MATCHES %@", emailRegex)
        return emailPredicate.evaluate(with: email)
    }
    private func validatePasswordProgrammatically(_ password: String)  {
        // Minimum length
        guard password.count >= 8 else {
            self.completion(Messages.passwordLength,false)
            return
        }

        // At least one uppercase letter
        let hasUppercase = password.contains { $0.isUppercase }
        guard hasUppercase else {
            self.completion(Messages.passwordUpperCaseChar,false)
            return
        }

        // At least one lowercase letter
        let hasLowercase = password.contains { $0.isLowercase }
        guard hasLowercase else {
            self.completion(Messages.passwordLowerCaseChar,false)
            return
        }

        // At least one digit
        let hasDigit = password.contains { $0.isNumber }
        guard hasDigit else {
            self.completion(Messages.passwordDigit,false)
            return
        }

        // At least one special character
        let specialCharacters = CharacterSet(charactersIn: "!@#$%^&*()_+-=[]{}|:;\"'<>,.?/`~")
        let hasSpecialCharacter = password.rangeOfCharacter(from: specialCharacters) != nil
        guard hasSpecialCharacter else {
            self.completion(Messages.passwordSpecialChar,false)
            return
        }

        self.completion("",true)
    }
}
