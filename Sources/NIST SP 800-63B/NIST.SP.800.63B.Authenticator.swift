public import NIST_SP_800

extension NIST.SP.`800`.`63B` {
    @frozen public enum Authenticator: Hashable, CaseIterable {
        case password
        case lookUpSecret
        case outOfBand
        case multiFactorOutOfBand
        case singleFactorOTP
        case multiFactorOTP
        case singleFactorCryptographic
        case multiFactorCryptographic
    }
}

extension NIST.SP.`800`.`63B`.Authenticator {
    public var section: String {
        switch self {
        case .password: "3.1.1"
        case .lookUpSecret: "3.1.2"
        case .outOfBand: "3.1.3"
        case .multiFactorOutOfBand: "3.1.3.4"
        case .singleFactorOTP: "3.1.4"
        case .multiFactorOTP: "3.1.5"
        case .singleFactorCryptographic: "3.1.6"
        case .multiFactorCryptographic: "3.1.7"
        }
    }

    public var factor: NIST.SP.`800`.`63B`.Factor {
        self == .password ? .knowledge : .possession
    }

    public var isMultiFactor: Bool {
        switch self {
        case .multiFactorOutOfBand, .multiFactorOTP, .multiFactorCryptographic: true
        case .password, .lookUpSecret, .outOfBand, .singleFactorOTP, .singleFactorCryptographic: false
        }
    }
}
