//
//  ArticleCellTableViewCell.swift
//  Machine Task
//
//  Created by Ayush Sharma on 23/07/25.
//

import UIKit

class ArticleCellTableViewCell: UITableViewCell {

   
    @IBOutlet weak var ArticleName: UILabel!
    
    @IBOutlet weak var ArticleContent: UILabel!
 
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
