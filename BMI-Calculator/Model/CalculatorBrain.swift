//
//  CalculatorBrain.swift
//  BMI-Calculator
//
//  Created by Le Gia Khanh on 20/7/26.
//

import UIKit

struct CalculatorBrain{
    
    var bmi: BMI?
    let advices: [String: BMI] = ["underweight": BMI(advice: "Eat more pies 🍱", color:#colorLiteral(red: 0.501960814, green: 0.501960814, blue: 0.501960814, alpha: 1)),
                                  "normal": BMI(advice: "Congratulations! 🎉", color:#colorLiteral(red: 0.4666666687, green: 0.7647058964, blue: 0.2666666806, alpha: 1)),
                                  "overweight": BMI(advice: "Exercise more 🏃‍♀️", color: #colorLiteral(red: 0.8078431487, green: 0.02745098062, blue: 0.3333333433, alpha: 1))]
    
    mutating func calculateBMI(height: Float, weight: Float){
        let bmiValue = weight / (height * height)
        var diagnosis: String = ""
        if bmiValue < 18.5{
            diagnosis = "underweight"
        }
        else if bmiValue <= 24.9{
            diagnosis = "normal"
        }
        else{
            diagnosis = "overweight"
        }
        bmi = advices[diagnosis]
        bmi!.bmi = bmiValue
    }
    
    func getBMIValue() -> String{
        return String(format: "%.1f", bmi?.bmi ?? "0.0")
    }
    
    func getAdvice() -> String{
        return bmi?.advice ?? ""
    }
    
    func getColor() -> UIColor{
        return bmi?.color ?? UIColor.black
    }
}
