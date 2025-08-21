//
//  PhotoViewModel.swift
//  NasaAPIAct
//
//  Created by AGRM  on 20/08/25.
//

import Foundation

@MainActor
class PhotoViewModel : ObservableObject{
    @Published var arrPhotos = [Photo]()
    
    func getPhotosNasa() async throws{
        
        //url object
        guard let url = URL(string: "https://api.nasa.gov/planetary/apod?api_key=DEMO_KEY&count=10") else {
            print("invalid url")
            return
        }
        
        //request
        let urlRequest = URLRequest(url: url)
        
        // llamada
        let (data, response) = try await URLSession.shared.data(for:urlRequest)
        
        guard (response as? HTTPURLResponse)?.statusCode == 200 else{
            print("error")
            return
        }
        
        //decodificar info formato json
        let results = try JSONDecoder().decode([Photo].self, from: data)
        
        print(results)
        
        //
        DispatchQueue.main.async{
            self.arrPhotos = results
        }
        
    }
}
