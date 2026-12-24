//
//  DemoCredentialsStore.swift
//  LotteryTicket
//
//  Copyright (c) 2024 Paysafe Group
//

import Foundation

enum DemoCredentialsStore {
    struct LoadedValues {
        let paysafeAuthorization: String
        let merchantBackendAuthorization: String
        let accountId: String
        let profileId: String
        let consumerIdPrefix: String
    }

    private enum PlistKey {
        static let activeProfile = "ActiveProfile"
        static let profiles = "Profiles"
        static let paysafeAuthorization = "paysafeAuthorization"
        static let merchantBackendAuthorization = "merchantBackendAuthorization"
        static let accountId = "accountId"
        static let profileId = "profileId"
        static let consumerIdPrefix = "consumerIdPrefix"
    }

    static func load() -> LoadedValues {
        guard let url = Bundle.main.url(forResource: "DemoCredentials", withExtension: "plist"),
              let data = try? Data(contentsOf: url),
              let root = try? PropertyListSerialization.propertyList(from: data, format: nil) as? [String: Any],
              let profiles = root[PlistKey.profiles] as? [String: [String: Any]] else {
            missingCredentialsFatalError()
        }

        let activeName = root[PlistKey.activeProfile] as? String ?? "venmoDataCollectionEnabled"
        guard let profile = profiles[activeName] else {
            missingCredentialsFatalError(profileName: activeName)
        }

        return LoadedValues(
            paysafeAuthorization: profile[PlistKey.paysafeAuthorization] as? String ?? "",
            merchantBackendAuthorization: profile[PlistKey.merchantBackendAuthorization] as? String ?? "",
            accountId: profile[PlistKey.accountId] as? String ?? "",
            profileId: profile[PlistKey.profileId] as? String ?? "",
            consumerIdPrefix: profile[PlistKey.consumerIdPrefix] as? String ?? ""
        )
    }

    private static func missingCredentialsFatalError(profileName: String? = nil) {
        let profileHint = profileName.map { " Profile '\($0)' was not found." } ?? ""
        fatalError(
            """
            Missing LotteryTicket demo credentials.\(profileHint) \
            Copy Configuration/DemoCredentials.example.plist to DemoCredentials.plist, \
            add test values, and include DemoCredentials.plist in the app target. \
            See Example/LotteryTicket/DEMO_CREDENTIALS.md.
            """
        )
    }
}