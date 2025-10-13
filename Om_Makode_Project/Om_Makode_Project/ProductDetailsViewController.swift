//
//  ProductDetailsViewController.swift
//  Om_Makode_Project
//
//  Created by next on 09/10/25.
//

import UIKit

class ProductDetailsViewController: UIViewController {

    
    @IBOutlet weak var productImageView: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var priceLabel: UILabel!
    @IBOutlet weak var descriptionTextView: UITextView!
    
    var product: Product?
    
    override func viewDidLoad() {
        super.viewDidLoad()

        title = "Product Detail"
        showProduct()
    }
    
    func showProduct() {
        guard let product = product else { return }
        titleLabel.text = product.title
        priceLabel.text = "$\(product.price)"
        descriptionTextView.text = product.description
        
        if let url = URL(string: product.image) {
            DispatchQueue.global().async {
                if let data = try? Data(contentsOf: url) {
                    DispatchQueue.main.async {
                        self.productImageView.image = UIImage(data: data)
                    }
                }
            }
        }
    }
}

    


        
     


