//
//  Constants.swift
//  FlashChat
//
//  Created by Roberto Delfino on 26/12/2026.
//

import Foundation

struct K {
    static let registerSegue = "RegisterChatControl"
    static let loginSegue = "LoginChatControl"
    static let title = "⚡️FlashChat"
    static let cellIdentifier = "ReusableCell"
    static let cellNibName = "MessageCell"
    
    struct BrandaColors {
        static let purple = "BrandPurple"
        static let lightPurple = "BrandLightPurple"
        static let blue = "BrandBlue"
        static let lightBlue = "BrandLightBlue"
    }
    
    struct FStore {
        static let collectionName = "messages"
        static let senderField = "sender"
        static let bodyField = "body"
        static let dateField = "date"
    }
}
