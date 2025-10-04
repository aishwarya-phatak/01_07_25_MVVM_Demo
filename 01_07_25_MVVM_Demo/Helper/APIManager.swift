//
//  APIManager.swift
//  01_07_25_MVVM_Demo
//
//  Created by Vishal Jagtap on 04/10/25.
//

import UIKit

enum DataError : Error{
    case invalidURL
    case invalidResponse
    case invalidDecoding
    case network(Error?)
}

typealias ProductDataCompletionHandler = (Result<[Product], DataError>) -> Void

final class APIManager {
    
    static let shared = APIManager()
    
    private init() {}
    
    func fetchProducts(completionHandler : @escaping ProductDataCompletionHandler){
        let url = URL(string: Constants.urlString)
        let dataTask = URLSession.shared.dataTask(with: url!) { (data, response, error) in
            
            do{
                let products = try JSONDecoder().decode([Product].self, from: data!)
                completionHandler(.success(products))
            }catch(let exception){
                completionHandler(.failure(.invalidResponse))
            }
        }
        dataTask.resume()
    }
}
