//
//  ProductViewController.swift
//  01_07_25_MVVM_Demo
//
//  Created by Vishal Jagtap on 04/10/25.
//

import UIKit
import Kingfisher

class ProductViewController: UIViewController {

    @IBOutlet var productsTableView: UITableView!
    var productViewModel = ProductViewModel()
    let reuseIdentifierForCell: String = "ProductTableViewCell"
    
    override func viewDidLoad() {
        super.viewDidLoad()
        registerCellWithTableView()
        initProductviewModel()
        observeEvent()
    
    }
    
    func registerCellWithTableView(){
        productsTableView.dataSource = self
        productsTableView.delegate = self
        let uiNib = UINib(nibName: reuseIdentifierForCell, bundle: nil)
        self.productsTableView.register(uiNib, forCellReuseIdentifier: reuseIdentifierForCell)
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
                    self.productsTableView.reloadData()
                }
                case .stopLoading:
                    print("stop loading")
                case .error(let error):
                    print(error)
            }
        }
    }
}

extension ProductViewController : UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        productViewModel.products.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let productTableViewCell = self.productsTableView.dequeueReusableCell(withIdentifier: reuseIdentifierForCell, for: indexPath) as! ProductTableViewCell
        
        productTableViewCell.productIdLabel.text = "\(productViewModel.products[indexPath.row].id)"
        productTableViewCell.productTitleLabel.text = productViewModel.products[indexPath.row].title
        productTableViewCell.productRateLabel.text = "\(productViewModel.products[indexPath.row].rating.rate)"
        
        let imageUrl = URL(string: productViewModel.products[indexPath.row].image)
        productTableViewCell.productImageView.kf.setImage(with: imageUrl)
        
        return productTableViewCell
    }
}


extension ProductViewController : UITableViewDelegate{
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 125.0
    }
}
