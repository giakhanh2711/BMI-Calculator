//
//  SecondViewController.swift
//  BMI-Calculator
//
//  Created by Le Gia Khanh on 15/7/26.
//

import UIKit

class SecondViewController : UIViewController {
    
    var bmiValue: String?
    var bmiValueColor: UIColor?
    var advice: String?

    @IBOutlet weak var bmiLabel: UILabel!
    @IBOutlet weak var adviceLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        bmiLabel.textColor = bmiValueColor
        bmiLabel.text = bmiValue
        adviceLabel.text = advice
    }
    
    func updateUIValue(bmiValue: String="0.0", bmiValueColor:UIColor=UIColor.black,
                                advice: String=""){
        
        self.bmiValue = bmiValue
        self.bmiValueColor = bmiValueColor
        self.advice = advice
    }
    
    @IBAction func recalculateButtonPressed(_ sender: UIButton) {
        dismiss(animated: true, completion: nil)
    }
    
}
