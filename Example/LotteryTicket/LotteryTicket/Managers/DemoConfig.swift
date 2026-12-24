//
//  DemoConfig.swift
//  LotteryTicket
//
//  Copyright (c) 2024 Paysafe Group
//

import PaysafeCardPayments
import Foundation

enum DemoConfig {
    /// Merchant backend API key
    static let merchantBackendApiKey = FeatureData.current.merchantBackendApiKey
    /// Paysafe API key
    static let apiKey = FeatureData.current.apiKey
    /// Cards account id
    static let cardsAccountId = FeatureData.current.accountId
    /// Venmo account id
    static let venmoAccountId = FeatureData.current.accountId
    /// Venmo / Braintree profile id
    static let venmoProfileId = FeatureData.current.profileId
    /// Venmo / Braintree consumer id
    static let venmoConsumerId = FeatureData.current.consumerId
    /// Apple Pay merchant identifier
    static let applePayMerchantIdentifier = "merchant.com.paysafe.app"
    /// Customer profile id
    static let profileId = FeatureData.current.profileId
    /// Paysafe environment
    static let environment: PaysafeEnvironment = .test
}

enum FeatureData {
    struct Configuration {
        let apiKey: String
        let merchantBackendApiKey: String
        let accountId: String
        let profileId: String
        let consumerId: String
    }

    static let current: Configuration = loadCurrent()

    private static func loadCurrent() -> Configuration {
        guard let url = Bundle.main.url(forResource: "DemoCredentials", withExtension: "plist"),
              let data = try? Data(contentsOf: url),
              let root = try? PropertyListSerialization.propertyList(from: data, format: nil) as? [String: Any],
              let profiles = root["Profiles"] as? [String: [String: Any]] else {
            missingCredentialsFatalError()
        }

        let activeName = root["ActiveProfile"] as? String ?? "venmoDataCollectionEnabled"
        guard let profile = profiles[activeName] else {
            missingCredentialsFatalError(profileName: activeName)
        }

        return configuration(from: profile)
    }

    private static func configuration(from profile: [String: Any]) -> Configuration {
        let apiKey = profile["apiKey"] as? String ?? ""
        let merchantBackendApiKey = profile["merchantBackendApiKey"] as? String ?? ""
        let accountId = profile["accountId"] as? String ?? ""
        let profileId = profile["profileId"] as? String ?? ""
        let consumerIdPrefix = profile["consumerIdPrefix"] as? String ?? ""
        let consumerId: String
        if consumerIdPrefix.isEmpty {
            consumerId = ""
        } else {
            consumerId = consumerIdPrefix + UUID().uuidString
        }

        return Configuration(
            apiKey: apiKey,
            merchantBackendApiKey: merchantBackendApiKey,
            accountId: accountId,
            profileId: profileId,
            consumerId: consumerId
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