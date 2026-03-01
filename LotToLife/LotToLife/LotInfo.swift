//
//  LotInfo.swift
//  LotToLife
//
//  Created by Gulbadam Rejepova on 3/1/26.
//


import Foundation

struct LotInfo: Identifiable {
    let id = UUID()
    let pin: String
    let address: String
    let ward: String
    let zoning: String
    let size: String
}