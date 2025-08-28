//
//  DDOBPageCell.swift
//  ins
//
//  Created by 陶博 on 2025/8/26.
//

import UIKit
import FSPagerView
import UIAdapter

class DDOBPageCell: FSPagerViewCell {
    
    @IBOutlet weak var mainImageView: UIImageView!
    
    @IBOutlet weak var titleLb: UILabel!
    
    @IBOutlet weak var contentLb: UILabel!
    
    @IBOutlet weak var imageWidth: NSLayoutConstraint!
    
    @IBOutlet weak var imageHeight: NSLayoutConstraint!
    
    @IBOutlet weak var imageTop: NSLayoutConstraint!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        
        imageWidth.constant = 200.zoom()
        imageHeight.constant = 170.zoom()
        imageTop.constant = 44.zoom()
    }

}
