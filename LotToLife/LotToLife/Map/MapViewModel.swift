//
//  MapViewModel.swift
//  LotToLife
//
//  Created by Gulbadam Rejepova on 3/1/26.
//

import Foundation

@MainActor
final class MapViewModel: ObservableObject {

    @Published var lots: [ChicagoLot] = []
    @Published var selectedLot: ChicagoLot?
    
    var lotsWithCoordinates: [ChicagoLot] {
        lots.filter { $0.coordinate != nil }
    }
    
    func fetchLots() async {
        let urlString = """
        https://data.cityofchicago.org/resource/aksk-kv3p.json?\
        $limit=500&\
        $where=location IS NOT NULL
        """

        guard let url = URL(string: urlString) else {
            print("Invalid URL")
            return
        }

        do {
            let (data, response) = try await URLSession.shared.data(from: url)

            guard let httpResponse = response as? HTTPURLResponse,
                  httpResponse.statusCode == 200 else {
                print("Bad server response")
                return
            }

            let decoded = try JSONDecoder().decode([ChicagoLot].self, from: data)

            // Only keep lots with valid coordinates
            self.lots = decoded.filter { $0.coordinate != nil }

        } catch {
            print("Fetch error:", error.localizedDescription)
        }
    }
}
