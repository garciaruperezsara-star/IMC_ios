//
//  ViewController.swift
//  IMC_CALCULATOR
//
//  Created by Mananas on 4/11/25.
//

import UIKit


class ViewController: UIViewController {
    
    @IBOutlet weak var background: UIView!
    @IBOutlet weak var visualElement: UIView!
    
    @IBOutlet weak var heightText: UILabel!
    @IBOutlet weak var heightScrollbar: UISlider!
    
    @IBOutlet weak var resultText: UILabel!
    @IBOutlet weak var resultType: UILabel!
    
    @IBOutlet weak var weightText: UILabel!
    @IBOutlet weak var weightStepper: UIStepper!
    
    var weight : Int = 60
    var height : Double = 1.50

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view
        visualElement.layer.cornerRadius = 30.0
        visualElement.layer.masksToBounds = true
    }

    @IBAction func onChangeHeight(_ sender: UISlider) {
        height = Double(sender.value)
        heightText.text = String(format: "%.2f", height) + " m"
    }
    
    
    @IBAction func onWeightChange(_ sender: UIStepper) {
        weight = Int(sender.value)
        weightText.text = "\(weight) kg"
    }
    
    @IBAction func calculateIBM(_ sender: UIButton) {
        let result = Double(weight)/pow(height, 2)
       resultText.text = String(format: "%.2f", result)
        
        if result < 18.4 {
            resultText.textColor = .red
            resultType.textColor = .red
            background.backgroundColor = .red
            heightScrollbar.tintColor = .red
            resultType.text = "Underweight"
        }
        else if result > 18.5 && result < 24.9 {
            resultText.textColor = .systemMint
            resultType.textColor = .systemMint
            background.backgroundColor = .systemMint
            heightScrollbar.tintColor = .systemMint
            resultType.text = "Normal"
        }
        else if result > 25 && result < 29.9 {
            resultText.textColor = .systemYellow
            resultType.textColor = .systemYellow
            background.backgroundColor = .yellow
            heightScrollbar.tintColor = .systemYellow
            resultType.text = "Overweight"
        }
        else if result > 30 && result < 34.9 {
            resultText.textColor = .orange
            resultType.textColor = .orange
            background.backgroundColor = .orange
            heightScrollbar.tintColor = .orange
            resultType.text = "Obesity"
        }
        else if result > 35.0{
            resultText.textColor = .red
            resultType.textColor = .red
            background.backgroundColor = .black
            heightScrollbar.tintColor = .red
            resultType.text = "Extreamly obese"
        }
    }
    //coment for commit
}
