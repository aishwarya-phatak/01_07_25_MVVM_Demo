//
//  ProductTableViewCell.swift
//  01_07_25_MVVM_Demo
//
//  Created by Vishal Jagtap on 06/10/25.
//

import UIKit

class ProductTableViewCell: UITableViewCell {

    @IBOutlet var productImageView: UIImageView!
    
    @IBOutlet var productIdLabel: UILabel!
    @IBOutlet var productTitleLabel: UILabel!
    @IBOutlet var productRateLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
      
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

       
    }
    
}
