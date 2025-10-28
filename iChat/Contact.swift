//
//  Contact.swift
//  iChat
//
//  Created by João Vitor on 28/10/25.
//

import Foundation

struct Contact: Hashable {
    let uuid: String
    let name: String
    let profileURL: String
    var lastMessage: String?
    var timestamp: UInt?
    
    init(uuid: String, name: String, profileURL: String) {
        self.uuid = uuid
        self.name = name
        self.profileURL = profileURL
    }
    
    init(uuid: String, name: String, profileURL: String, lastMessage: String? = nil, timestamp: UInt? = nil) {
        self.uuid = uuid
        self.name = name
        self.profileURL = profileURL
        self.lastMessage = lastMessage
        self.timestamp = timestamp
    }
}
