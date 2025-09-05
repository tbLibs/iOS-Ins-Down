//
//  String+ex.swift
//  ins
//
//  Created by 陶博 on 2025/9/5.
//

import Foundation

extension String {
    func local() -> String {
        NSLocalizedString(self, comment: "")
    }
}
