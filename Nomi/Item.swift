//
//  Item.swift
//  Nomi
//
//  Created by Edwin Yael Jimenez Serrano on 11/06/26.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
