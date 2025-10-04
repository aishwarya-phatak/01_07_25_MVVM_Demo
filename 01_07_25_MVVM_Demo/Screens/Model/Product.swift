//
//  Product.swift
//  01_07_25_MVVM_Demo
//
//  Created by Vishal Jagtap on 04/10/25.
//

struct Product : Decodable{
    var id : Int
    var title : String
    var price : Double
    var description: String
    var category : String
    var image : String
    var rating : Rating
}

struct Rating : Decodable{
    var rate : Double
    var count : Int
}
