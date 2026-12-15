public import NIST_SP_800

extension NIST.SP.`800`.`63B` {
    @frozen public enum AAL: Hashable, CaseIterable, Comparable {
        case one
        case two
        case three
    }
}

extension NIST.SP.`800`.`63B`.AAL {
    public var overall: Duration {
        switch self {
        case .one: .seconds(30 * 24 * 60 * 60)
        case .two: .seconds(24 * 60 * 60)
        case .three: .seconds(12 * 60 * 60)
        }
    }

    public var inactivity: Duration? {
        switch self {
        case .one: nil
        case .two: .seconds(60 * 60)
        case .three: .seconds(15 * 60)
        }
    }

    public func isMet(by evidence: Set<NIST.SP.`800`.`63B`.Evidence>) -> Bool {
        let authenticators = Set(
            evidence.compactMap { item -> NIST.SP.`800`.`63B`.Authenticator? in
                guard case .authenticator(let authenticator) = item else { return nil }
                return authenticator
            }
        )
        let activation = authenticators.contains(.password) || evidence.contains(.biometric)
        switch self {
        case .one:
            return !authenticators.isEmpty

        case .two:
            let multi: Set<NIST.SP.`800`.`63B`.Authenticator> = [.multiFactorOutOfBand, .multiFactorOTP, .multiFactorCryptographic]
            let physical: Set<NIST.SP.`800`.`63B`.Authenticator> = [.lookUpSecret, .outOfBand, .singleFactorOTP, .singleFactorCryptographic]
            return !authenticators.isDisjoint(with: multi) || (activation && !authenticators.isDisjoint(with: physical))

        case .three:
            return authenticators.contains(.multiFactorCryptographic) || (activation && authenticators.contains(.singleFactorCryptographic))
        }
    }
}
