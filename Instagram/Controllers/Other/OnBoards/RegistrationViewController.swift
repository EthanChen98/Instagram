//
//  RegistrationViewController.swift
//  Instagram
//
//  Created by Leo Chen on 6/23/21.
//

import UIKit

class RegistrationViewController: UIViewController {

    struct Constants {
        static let cornerRadius: CGFloat = 8.0
    }

    private let emailField: UITextField = makeField(placeholder: "Email address", keyboardType: .emailAddress)
    private let usernameField: UITextField = makeField(placeholder: "Username")
    private let passwordField: UITextField = makeField(placeholder: "Password", isSecure: true)
    private let confirmPasswordField: UITextField = makeField(placeholder: "Confirm password", isSecure: true)

    private static func makeField(
        placeholder: String,
        keyboardType: UIKeyboardType = .default,
        isSecure: Bool = false
    ) -> UITextField {
        let field = UITextField()
        field.placeholder = placeholder
        field.returnKeyType = .next
        field.leftViewMode = .always
        field.leftView = UIView(frame: CGRect(x: 0, y: 0, width: 10, height: 0))
        field.autocapitalizationType = .none
        field.autocorrectionType = .no
        field.isSecureTextEntry = isSecure
        field.keyboardType = keyboardType
        field.layer.masksToBounds = true
        field.layer.cornerRadius = Constants.cornerRadius
        field.backgroundColor = .secondarySystemBackground
        field.layer.borderWidth = 1.0
        field.layer.borderColor = UIColor.secondaryLabel.cgColor
        return field
    }

    private let registerButton: UIButton = {
        let button = UIButton()
        button.setTitle("Sign Up", for: .normal)
        button.layer.masksToBounds = true
        button.layer.cornerRadius = Constants.cornerRadius
        button.backgroundColor = .systemGreen
        button.setTitleColor(.white, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 16, weight: .semibold)
        return button
    }()

    private let alreadyHaveAccountButton: UIButton = {
        let button = UIButton()
        button.setTitle("Already have an account? Log In", for: .normal)
        button.setTitleColor(.secondaryLabel, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 14)
        return button
    }()

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "Create Account"
        label.font = .systemFont(ofSize: 28, weight: .bold)
        label.textAlignment = .center
        return label
    }()

    private let subtitleLabel: UILabel = {
        let label = UILabel()
        label.text = "Sign up to see photos and videos from your friends."
        label.font = .systemFont(ofSize: 14)
        label.textColor = .secondaryLabel
        label.numberOfLines = 2
        label.textAlignment = .center
        return label
    }()

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground

        [emailField, usernameField, passwordField, confirmPasswordField].forEach {
            $0.delegate = self
            view.addSubview($0)
        }
        view.addSubview(titleLabel)
        view.addSubview(subtitleLabel)
        view.addSubview(registerButton)
        view.addSubview(alreadyHaveAccountButton)

        registerButton.addTarget(self, action: #selector(didTapRegister), for: .touchUpInside)
        alreadyHaveAccountButton.addTarget(self, action: #selector(didTapBack), for: .touchUpInside)
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        let padding: CGFloat = 25
        let fieldHeight: CGFloat = 52

        titleLabel.frame = CGRect(x: padding, y: view.safeAreaInsets.top + 40, width: view.width - padding * 2, height: 36)
        subtitleLabel.frame = CGRect(x: padding, y: titleLabel.bottom + 8, width: view.width - padding * 2, height: 40)
        emailField.frame = CGRect(x: padding, y: subtitleLabel.bottom + 30, width: view.width - padding * 2, height: fieldHeight)
        usernameField.frame = CGRect(x: padding, y: emailField.bottom + 10, width: view.width - padding * 2, height: fieldHeight)
        passwordField.frame = CGRect(x: padding, y: usernameField.bottom + 10, width: view.width - padding * 2, height: fieldHeight)
        confirmPasswordField.frame = CGRect(x: padding, y: passwordField.bottom + 10, width: view.width - padding * 2, height: fieldHeight)
        registerButton.frame = CGRect(x: padding, y: confirmPasswordField.bottom + 20, width: view.width - padding * 2, height: fieldHeight)
        alreadyHaveAccountButton.frame = CGRect(x: padding, y: registerButton.bottom + 12, width: view.width - padding * 2, height: 40)
    }

    // MARK: - Actions

    @objc private func didTapRegister() {
        [emailField, usernameField, passwordField, confirmPasswordField].forEach { $0.resignFirstResponder() }

        guard let email = emailField.text, !email.isEmpty,
              let username = usernameField.text, !username.isEmpty,
              let password = passwordField.text, password.count >= 8,
              let confirm = confirmPasswordField.text, confirm == password else {
            showAlert(message: "Please fill in all fields correctly.\nPassword must be at least 8 characters and both passwords must match.")
            return
        }

        // Registration logic goes here
        showAlert(message: "Account created successfully!")
    }

    @objc private func didTapBack() {
        dismiss(animated: true)
    }

    private func showAlert(message: String) {
        let alert = UIAlertController(title: nil, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}

// MARK: - UITextFieldDelegate

extension RegistrationViewController: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        switch textField {
        case emailField: usernameField.becomeFirstResponder()
        case usernameField: passwordField.becomeFirstResponder()
        case passwordField: confirmPasswordField.becomeFirstResponder()
        case confirmPasswordField: didTapRegister()
        default: break
        }
        return true
    }
}
