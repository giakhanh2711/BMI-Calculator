//
//  BMI.swift
//  BMI-Calculator
//
//  Created by Le Gia Khanh on 20/7/26.
//

import UIKit

struct BMI{
    var bmi: Float
    let advice: String
    let color: UIColor
    
    init(_ bmi: Float = 0.0, advice: String, color: UIColor) {
        self.bmi = bmi
        self.advice = advice
        self.color = color
    }
}
