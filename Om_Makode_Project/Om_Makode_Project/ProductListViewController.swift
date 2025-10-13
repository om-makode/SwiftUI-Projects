//
//  ProductListViewController.swift
//  Om_Makode_Project
//
//  Created by next on 09/10/25.
//

import UIKit

class ProductListViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {

    @IBOutlet weak var tableView: UITableView!
    
    var products: [Product] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Products"
        tableView.delegate = self
        tableView.dataSource = self
        fetchProducts()
        
        // Save current screen
        UserDefaults.standard.set("list", forKey: "lastScreen")
        UserDefaults.standard.removeObject(forKey: "lastProductId")
    }
    
    func fetchProducts() {
        guard let url = URL(string: "https://fakestoreapi.com/products") else { return }
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            guard let data = data, error == nil else { return }
            
            do {
                let decoded = try JSONDecoder().decode([Product].self, from: data)
                DispatchQueue.main.async {
                    self.products = decoded
                    self.tableView.reloadData()
                }
            } catch {
                print("Decoding error:", error)
            }
        }.resume()
    }
    
    // MARK: - TableView
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        products.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ProductCell") ??
                   UITableViewCell(style: .subtitle, reuseIdentifier: "ProductCell")
        let product = products[indexPath.row]
        cell.textLabel?.text = product.title
        cell.detailTextLabel?.text = "$\(product.price)"
        cell.accessoryType = .disclosureIndicator
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let product = products[indexPath.row]
        navigateToDetail(product: product)
    }
    
    func navigateToDetail(product: Product) {
        if let vc = storyboard?.instantiateViewController(withIdentifier: "ProductDetailsViewController") as? ProductDetailsViewController {
            vc.product = product
            
            // Save state
            UserDefaults.standard.set("detail", forKey: "lastScreen")
            UserDefaults.standard.set(product.id, forKey: "lastProductId")
            
            navigationController?.pushViewController(vc, animated: true)
        }
    }
}

