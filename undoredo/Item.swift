//
//  Models.swift
//  undoredo
//
//  Created by umeki on 2025/10/29.
//

import Foundation
import SwiftData

@Model
final class DataA {
    var title: String
    var createdAt: Date

    init(title: String, createdAt: Date = .now) {
        self.title = title
        self.createdAt = createdAt
    }
}

@Model
final class DataB {
    var note: String
    var createdAt: Date

    init(note: String, createdAt: Date = .now) {
        self.note = note
        self.createdAt = createdAt
    }
}
