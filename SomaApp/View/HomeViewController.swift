//
//  HomeViewController.swift
//  SomaApp
//
//  Created by wafaa farrag on 18/07/2026.
//


import UIKit
import Combine

final class HomeViewController: UIViewController {

    @IBOutlet private weak var tableView: UITableView!
    
    private var viewModel: HomeViewModel!

    private var products: [Product] = []

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "Products"

        setupTableView()
        fetchProducts()
        
    }

    private func setupBining() {
        viewModel.$errorMessage.sink { error in
        
        }
    }
    private func setupTableView() {
        tableView.dataSource = self

        tableView.register(
            UINib(
                nibName: "ProductTableViewCell",
                bundle: nil
            ),
            forCellReuseIdentifier:
                ProductTableViewCell.reuesIdentifier
        )

        tableView.rowHeight =
            UITableView.automaticDimension

        tableView.estimatedRowHeight = 120
    }

    private func fetchProducts() {
        guard let url = URL(
            string: "https://dummyjson.com/products"
        ) else {
            print("Invalid URL")
            return
        }

        URLSession.shared.dataTask(with: url) {
            [weak self] data,
            response,
            error in

            if let error {
                print(
                    "Network error:",
                    error.localizedDescription
                )
                return
            }

            guard
                let httpResponse =
                    response as? HTTPURLResponse,
                (200...299).contains(
                    httpResponse.statusCode
                )
            else {
                print("Invalid response")
                return
            }

            guard let data else {
                print("Missing data")
                return
            }

            do {
                let responseModel =
                    try JSONDecoder().decode(
                        ProductResponse.self,
                        from: data
                    )

                self?.products =
                    responseModel.products

                DispatchQueue.main.async {
                    self?.tableView.reloadData()
                }

            } catch {
                print(
                    "Decoding error:",
                    error.localizedDescription
                )
            }
        }
        .resume()
    }
    
    func showAlert(message: String) {
        
        guard presentedViewController == nil else {
            return
        }
        
     let alertCon =   UIAlertController(title: nil, message: message, preferredStyle: .alert)
        
        alertCon.addAction(UIAlertAction.init(title: "OK", style: .default))
        
        present( alertCon, animated: true)
        
    }
}
extension HomeViewController:
    UITableViewDataSource {

    func tableView(
        _ tableView: UITableView,
        numberOfRowsInSection section: Int
    ) -> Int {
        products.count
    }

    func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {

        guard let cell =
                tableView.dequeueReusableCell(
                    withIdentifier:
                        ProductTableViewCell.reuesIdentifier,
                    for: indexPath
                ) as? ProductTableViewCell
        else {
            return UITableViewCell()
        }

        let product = products[indexPath.row]

       // cell.configure(with: product)

        return cell
    }
}
