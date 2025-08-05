//
//  NewsViewController.swift
//  Machine Task
//
//  Created by Ayush Sharma on 23/07/25.
//

import UIKit

class NewsViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {

    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var approveButton: UIButton!

    var userRole: String = ""
    let viewModel = NewsViewModel()
    var selectedArticleIDs: Set<String> = []
    var selectedIDs = Set<String>()
  
    var username: String = UserDefaults.standard.string(forKey: "username") ?? ""
   
  

    override func viewDidLoad() {
        super.viewDidLoad()
        
        applyCornerRadius()
        tableView.delegate = self
        tableView.dataSource = self
        viewModel.fetchArticlesFromCoreData(forRole: userRole, username: username)
        tableView.reloadData()
    }

    private func applyCornerRadius() {
        approveButton.applyCornerRadius(10)
        tableView.register(UINib(nibName: "ArticleCellTableViewCell", bundle: nil), forCellReuseIdentifier: "ArticleCellTableViewCell")
    }
    
    

      func numberOfSections(in tableView: UITableView) -> Int {
          return viewModel.numberOfSections(forRole: userRole)
      }

      func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
          return viewModel.numberOfRows(in: section, forRole: userRole)
      }

      func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
          return userRole == "Reviewer" ? viewModel.titleForHeader(in: section) : nil
      }

      func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
          let cell = tableView.dequeueReusableCell(withIdentifier: "ArticleCellTableViewCell", for: indexPath) as! ArticleCellTableViewCell
        
          if let article = viewModel.article(at: indexPath, role: userRole) {
              let desc = article.articleContent ?? ""
              cell.ArticleContent.text = String(desc.prefix(100))
            //  cell.?.text = String(desc.prefix(100))
              if userRole == "Reviewer" {
                  let isChecked = selectedIDs.contains(article.articleId ?? "")
                  cell.accessoryType = isChecked ? .checkmark : .none
              } else {
                  cell.detailTextLabel?.text = "Approved: \(article.approveCount)"
              }
          }
          return cell
      }

      func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
          guard userRole == "Reviewer",
                let article = viewModel.article(at: indexPath, role: userRole),
                let articleId = article.articleId else { return }

          if selectedIDs.contains(articleId) {
              selectedIDs.remove(articleId)
          } else {
              selectedIDs.insert(articleId)
          }
          tableView.reloadRows(at: [indexPath], with: .automatic)
      }

      func scrollViewDidScroll(_ scrollView: UIScrollView) {
          let offsetY = scrollView.contentOffset.y
          let contentHeight = scrollView.contentSize.height
          if offsetY > contentHeight - scrollView.frame.size.height - 100 {
              viewModel.paginateNextBatch(forRole: userRole, username: username)
              tableView.reloadData()
          }
      }

 
    @IBAction func approveButtonTapped(_ sender: UIButton) {
     //   guard let user = UserDefaults.standard.string(forKey: "username") else { return }
    //    viewModel.markApprove(selected: Array(selectedArticleIDs), currentUser: user)
        
   //     Utility.showAlert(on: self, title: "Suceess", message: "Marked approved successfully.")
        
        
        guard userRole == "Reviewer" else { return }
               viewModel.markApprove(for: selectedIDs, currentUser: username)
               Utility.showAlert(on: self, title: "Success", message: "Marked articles as approved.")
           }

       
    }
    
    
    
    

   


