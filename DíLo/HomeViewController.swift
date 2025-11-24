//
//  HomeViewController.swift
//  DiLo
//
//  Created by Luis M on 2025-11-24.
//

import UIKit

class HomeViewController: UIViewController {
    
    // MARK: - UI Elements
    private var backgroundGradientLayer: CAGradientLayer!
    private var titleLabel: UILabel!
    private var codeTextField: UITextField!
    private var joinButton: UIButton!
    private var createSessionButton: UIButton!
    private var containerView: UIView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Set a fallback background color
        view.backgroundColor = UIColor(red: 0.4, green: 0.2, blue: 0.8, alpha: 1.0)
        setupBackground()
        setupUI()
        setupConstraints()
        startBackgroundAnimation()
    }
    
    // MARK: - Setup Methods
    
    private func setupBackground() {
        // Create animated gradient background
        backgroundGradientLayer = CAGradientLayer()
        backgroundGradientLayer.frame = view.bounds
        backgroundGradientLayer.colors = [
            UIColor(red: 0.4, green: 0.2, blue: 0.8, alpha: 1.0).cgColor,  // Purple
            UIColor(red: 0.8, green: 0.3, blue: 0.5, alpha: 1.0).cgColor,  // Pink
            UIColor(red: 0.2, green: 0.6, blue: 0.9, alpha: 1.0).cgColor,  // Blue
            UIColor(red: 0.9, green: 0.5, blue: 0.2, alpha: 1.0).cgColor   // Orange
        ]
        backgroundGradientLayer.startPoint = CGPoint(x: 0, y: 0)
        backgroundGradientLayer.endPoint = CGPoint(x: 1, y: 1)
        backgroundGradientLayer.locations = [0.0, 0.33, 0.66, 1.0]
        view.layer.insertSublayer(backgroundGradientLayer, at: 0)
    }
    
    private func setupUI() {
        // Container view for centering content
        containerView = UIView()
        containerView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(containerView)
        
        // Title Label
        titleLabel = UILabel()
        titleLabel.text = "DiLo"
        titleLabel.font = UIFont.systemFont(ofSize: 64, weight: .bold)
        titleLabel.textColor = .white
        titleLabel.textAlignment = .center
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.layer.shadowColor = UIColor.black.cgColor
        titleLabel.layer.shadowOffset = CGSize(width: 0, height: 2)
        titleLabel.layer.shadowOpacity = 0.3
        titleLabel.layer.shadowRadius = 4
        containerView.addSubview(titleLabel)
        
        // Code Text Field
        codeTextField = UITextField()
        codeTextField.placeholder = "Enter Game Code"
        codeTextField.textAlignment = .center
        codeTextField.font = UIFont.systemFont(ofSize: 24, weight: .medium)
        codeTextField.textColor = .white
        codeTextField.backgroundColor = UIColor.white.withAlphaComponent(0.2)
        codeTextField.layer.cornerRadius = 15
        codeTextField.layer.borderWidth = 2
        codeTextField.layer.borderColor = UIColor.white.withAlphaComponent(0.5).cgColor
        codeTextField.autocapitalizationType = .allCharacters
        codeTextField.autocorrectionType = .no
        codeTextField.translatesAutoresizingMaskIntoConstraints = false
        
        // Set placeholder text color to be visible
        codeTextField.attributedPlaceholder = NSAttributedString(
            string: "Enter Game Code",
            attributes: [NSAttributedString.Key.foregroundColor: UIColor.white.withAlphaComponent(0.7)]
        )
        
        // Add padding to text field
        let paddingView = UIView(frame: CGRect(x: 0, y: 0, width: 15, height: codeTextField.frame.height))
        codeTextField.leftView = paddingView
        codeTextField.rightView = paddingView
        codeTextField.leftViewMode = .always
        codeTextField.rightViewMode = .always
        
        containerView.addSubview(codeTextField)
        
        // Join Button
        joinButton = UIButton(type: .system)
        joinButton.setTitle("Join Game", for: .normal)
        joinButton.titleLabel?.font = UIFont.systemFont(ofSize: 20, weight: .semibold)
        joinButton.setTitleColor(.white, for: .normal)
        joinButton.backgroundColor = UIColor.white.withAlphaComponent(0.3)
        joinButton.layer.cornerRadius = 15
        joinButton.layer.borderWidth = 2
        joinButton.layer.borderColor = UIColor.white.cgColor
        joinButton.translatesAutoresizingMaskIntoConstraints = false
        joinButton.addTarget(self, action: #selector(joinButtonTapped), for: .touchUpInside)
        containerView.addSubview(joinButton)
        
        // Create Session Button
        createSessionButton = UIButton(type: .system)
        createSessionButton.setTitle("Create Session", for: .normal)
        createSessionButton.titleLabel?.font = UIFont.systemFont(ofSize: 20, weight: .semibold)
        createSessionButton.setTitleColor(.white, for: .normal)
        createSessionButton.backgroundColor = UIColor.white.withAlphaComponent(0.2)
        createSessionButton.layer.cornerRadius = 15
        createSessionButton.layer.borderWidth = 2
        createSessionButton.layer.borderColor = UIColor.white.withAlphaComponent(0.7).cgColor
        createSessionButton.translatesAutoresizingMaskIntoConstraints = false
        createSessionButton.addTarget(self, action: #selector(createSessionButtonTapped), for: .touchUpInside)
        containerView.addSubview(createSessionButton)
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            // Container view
            containerView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            containerView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            containerView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 40),
            containerView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -40),
            
            // Title
            titleLabel.topAnchor.constraint(equalTo: containerView.topAnchor),
            titleLabel.centerXAnchor.constraint(equalTo: containerView.centerXAnchor),
            
            // Code Text Field
            codeTextField.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 60),
            codeTextField.leadingAnchor.constraint(equalTo: containerView.leadingAnchor),
            codeTextField.trailingAnchor.constraint(equalTo: containerView.trailingAnchor),
            codeTextField.heightAnchor.constraint(equalToConstant: 60),
            
            // Join Button
            joinButton.topAnchor.constraint(equalTo: codeTextField.bottomAnchor, constant: 20),
            joinButton.leadingAnchor.constraint(equalTo: containerView.leadingAnchor),
            joinButton.trailingAnchor.constraint(equalTo: containerView.trailingAnchor),
            joinButton.heightAnchor.constraint(equalToConstant: 55),
            
            // Create Session Button
            createSessionButton.topAnchor.constraint(equalTo: joinButton.bottomAnchor, constant: 15),
            createSessionButton.leadingAnchor.constraint(equalTo: containerView.leadingAnchor),
            createSessionButton.trailingAnchor.constraint(equalTo: containerView.trailingAnchor),
            createSessionButton.heightAnchor.constraint(equalToConstant: 55),
            createSessionButton.bottomAnchor.constraint(equalTo: containerView.bottomAnchor)
        ])
    }
    
    private func startBackgroundAnimation() {
        // Animate gradient start and end points for a dynamic effect
        let startPointAnimation = CABasicAnimation(keyPath: "startPoint")
        startPointAnimation.fromValue = CGPoint(x: 0, y: 0)
        startPointAnimation.toValue = CGPoint(x: 1, y: 1)
        startPointAnimation.duration = 8.0
        startPointAnimation.autoreverses = true
        startPointAnimation.repeatCount = .greatestFiniteMagnitude
        
        let endPointAnimation = CABasicAnimation(keyPath: "endPoint")
        endPointAnimation.fromValue = CGPoint(x: 1, y: 1)
        endPointAnimation.toValue = CGPoint(x: 0, y: 0)
        endPointAnimation.duration = 8.0
        endPointAnimation.autoreverses = true
        endPointAnimation.repeatCount = .greatestFiniteMagnitude
        
        backgroundGradientLayer.add(startPointAnimation, forKey: "startPointAnimation")
        backgroundGradientLayer.add(endPointAnimation, forKey: "endPointAnimation")
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        backgroundGradientLayer.frame = view.bounds
    }
    
    // MARK: - Button Actions
    
    @objc private func joinButtonTapped() {
        guard let code = codeTextField.text?.trimmingCharacters(in: .whitespacesAndNewlines),
              !code.isEmpty else {
            // Show alert if code is empty
            let alert = UIAlertController(title: "Enter Code", message: "Please enter a game code to join.", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default))
            present(alert, animated: true)
            return
        }
        
        // Dismiss keyboard
        codeTextField.resignFirstResponder()
        
        // TODO: Implement actual join game logic here
        // For now, transition to GameScene
        transitionToGame()
    }
    
    @objc private func createSessionButtonTapped() {
        // Dismiss keyboard if open
        codeTextField.resignFirstResponder()
        
        // TODO: Implement create session functionality
        let alert = UIAlertController(title: "Coming Soon", message: "Create session functionality will be available soon!", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
    
    private func transitionToGame() {
        // Create and present GameViewController
        let gameViewController = GameViewController()
        gameViewController.modalPresentationStyle = .fullScreen
        gameViewController.modalTransitionStyle = .crossDissolve
        present(gameViewController, animated: true)
    }
}

