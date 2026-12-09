//
//  ViewController.swift
//  CounterApp
//
//  Created by Paul Baty on 12/9/26.
//

import UIKit

final class ViewController: UIViewController {
    private var count = 0
    
    private let countLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 34, weight: .bold)
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private lazy var incrementButton: UIButton = {
        var config = UIButton.Configuration.filled()
        config.title = "Increment"
        let action = UIAction { [weak self] _ in
            self?.incrementCount()
        }
        let button = UIButton(configuration: config, primaryAction: action)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        
        let stackView = UIStackView(arrangedSubviews: [countLabel, incrementButton])
        stackView.axis = .vertical
        stackView.spacing = 20
        stackView.alignment = .center
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(stackView)
        
        NSLayoutConstraint.activate([
            stackView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            stackView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            stackView.leadingAnchor.constraint(greaterThanOrEqualTo: view.leadingAnchor, constant: 16),
            stackView.trailingAnchor.constraint(lessThanOrEqualTo: view.trailingAnchor, constant: -16)
        ])
        
        updateCountLabel()
    }
        
    private func incrementCount() {
        count += 1
        updateCountLabel()
    }
    
    private func updateCountLabel() {
        countLabel.text = "Count: \(count)"
    }
}
