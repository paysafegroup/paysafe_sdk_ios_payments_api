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

    static let current: Configuration = {
        let values = DemoCredentialsStore.load()
        let consumerId: String
        if values.consumerIdPrefix.isEmpty {
            consumerId = ""
        } else {
            consumerId = values.consumerIdPrefix + UUID().uuidString
        }

        return Configuration(
            apiKey: values.paysafeAuthorization,
            merchantBackendApiKey: values.merchantBackendAuthorization,
            accountId: values.accountId,
            profileId: values.profileId,
            consumerId: consumerId
        )
    }()
}