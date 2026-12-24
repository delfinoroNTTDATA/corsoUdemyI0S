//
//  Bill.swift
//  Tipsy
//
//  Created by Roberto Delfino on 24/12/2026.
//

import Foundation

struct Bill {
    var billValue : Double
    var billTip : Double
    var billPerson : Int
    
    mutating func setBillValue(billValue: Double) {
        self.billValue = billValue
    }
    
    mutating func setBillTip(billTip: Double){
        self.billTip = billTip
    }
    
    mutating func setBillPerson(billPerson: Int){
        self.billPerson = billPerson
    }
    
    func generateTotal( billTotal: Double) -> Double {
        return billTotal + (billTotal * billTip)
    }
}

