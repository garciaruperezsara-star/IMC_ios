//
//  ViewController.swift
//  IMC_CALCULATOR
//
//  Created by Mananas on 4/11/25.
//

import UIKit


class ViewController: UIViewController {
    
    
    @IBOutlet weak var heightText: UILabel!
    @IBOutlet weak var heightScrollbar: UISlider!
    
    @IBOutlet weak var resultText: UILabel!

    @IBOutlet weak var weightText: UILabel!
    @IBOutlet weak var weightStepper: UIStepper!
    
    var weight : Int = 60
    var height : Double = 1.50

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view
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
        
        resultText.textColor = .black
    }
    
}
