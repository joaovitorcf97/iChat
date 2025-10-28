//
//  Message.swift
//  iChat
//
//  Created by João Vitor on 28/10/25.
//

import Foundation

struct Message: Hashable {
    let uuid: String
    let text: String
    let isMe: Bool
}
