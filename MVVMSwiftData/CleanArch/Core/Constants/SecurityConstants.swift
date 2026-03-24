//
//  SecurityConstants.swift
//  MVVMSwiftData
//
//  Created by G Yacobu on 23/03/26.
//

import Foundation

enum SecurityConstants {
    static let jailBreakPaths: [String] = [
        "/Applications/Cydia.app",
        "/Library/MobileSubstrate/MobileSubstrate.dylib",
        "/bin/bash",
        "/usr/sbin/sshd",
        "/etc/apt"
    ]
    
    static let jailbreakTestFilePath = "/private/jailbreak_test.txt"
}
