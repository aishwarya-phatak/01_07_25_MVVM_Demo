//
//  ProductViewController.swift
//  01_07_25_MVVM_Demo
//
//  Created by Vishal Jagtap on 04/10/25.
//

import UIKit

class ProductViewController: UIViewController {

    var productViewModel = ProductViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        initProductviewModel()
        observeEvent()
    }
    
    func initProductviewModel(){
        productViewModel.fetchProducts()
    }
    
    func observeEvent(){
        productViewModel.eventHandler = {
            event in
        
            switch event{
                case .loading:
                    print("Loading...")
                case .loaded:
                    print("Loaded...")
                DispatchQueue.main.async {
                    //self.tableView.reload()
                }
                case .stopLoading:
                    print("stop loading")
                case .error(let error):
                    print(error)
            }
        }
    }
}
