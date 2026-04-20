//
//  Question.swift
//  project5trivvey
//
//  Created by Lane Durham on 4/19/26.
//

import SwiftUI

struct Question: Codable, Identifiable {
    let id = UUID()
    let question: String
    let A: String
    let B: String
    let C: String
    let D: String
    let answer: String
}
