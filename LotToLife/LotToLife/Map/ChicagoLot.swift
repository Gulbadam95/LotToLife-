//
//  ChicagoLot.swift
//  LotToLife
//
//  Created by Gulbadam Rejepova on 3/1/26.
//

import Foundation
import CoreLocation

struct ChicagoLot: Identifiable, Decodable {
    let id: String
    let address: String
    let zip: String?
    let ward: String?
    let sq_ft: String?
    let zoning_classification: String?
    let location: Location?

    struct Location: Decodable {
        let latitude: String?
        let longitude: String?
    }

    var coordinate: CLLocationCoordinate2D? {
        guard
            let latString = location?.latitude,
            let lonString = location?.longitude,
            let lat = Double(latString),
            let lon = Double(lonString)
        else { return nil }

        return CLLocationCoordinate2D(latitude: lat, longitude: lon)
    }

    enum CodingKeys: String, CodingKey {
        case id = "pin"
        case address
        case zip
        case ward
        case sq_ft
        case zoning_classification
        case location
    }
}
