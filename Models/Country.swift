//
//  Country.swift
//  ch2_stocks
//
//  Created by Juno on 23/04/26.
//

import Foundation


public struct Country: Identifiable{
    public let id = UUID()
    let name: String
    let flag: String
    let price: Double
    let change: Double
}





