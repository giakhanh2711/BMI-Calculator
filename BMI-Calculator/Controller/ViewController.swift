//
//  ViewController.swift
//  BMI-Calculator
//
//  Created by Le Gia Khanh on 9/7/26.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var curHeightUILabel: UILabel!
    @IBOutlet weak var curWeightUILabel: UILabel!
    
    var height: Float = 0.0
    var weight: Float = 0.0
    var calculatorBrain = CalculatorBrain()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }


    @IBAction func heightSliderChanged(_ sender: UISlider) {
        height = sender.value
        curHeightUILabel.text = String(format: "%.2f", height) + "m"
    }
    
    
    @IBAction func weightSliderChanged(_ sender: UISlider) {
        weight = sender.value
        curWeightUILabel.text = "\(Int(weight))Kg"
    }
    
    
    @IBAction func calculateButtonPressed(_ sender: UIButton) {
        calculatorBrain.calculateBMI(height: height, weight: weight)
        performSegue(withIdentifier: "goToResult", sender: self)
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "goToResult"{
            let resultVC = segue.destination as! SecondViewController
            resultVC.updateUIValue(bmiValue: calculatorBrain.getBMIValue(),
                                   bmiValueColor: calculatorBrain.getColor(),
                                   advice: calculatorBrain.getAdvice())
        }
    }
    
    
    
}

