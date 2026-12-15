import NIST_SP_800_63B
import Testing

extension NIST.SP.`800`.`63B` {
    @Suite
    struct `Authenticator Tests` {
        @Test
        func `each type has the section of revision 4`() {
            #expect(Authenticator.allCases.map(\.section) == ["3.1.1", "3.1.2", "3.1.3", "3.1.3.4", "3.1.4", "3.1.5", "3.1.6", "3.1.7"])
        }

        @Test
        func `only a password is something you know`() {
            #expect(Authenticator.allCases.filter { $0.factor == .knowledge } == [.password])
        }

        @Test
        func `the multi-factor types are out-of-band, OTP and cryptographic`() {
            #expect(Authenticator.allCases.filter(\.isMultiFactor) == [.multiFactorOutOfBand, .multiFactorOTP, .multiFactorCryptographic])
        }
    }

    @Suite
    struct `AAL Tests` {
        @Test
        func `AAL1 takes any one authenticator`() {
            for authenticator in Authenticator.allCases {
                #expect(AAL.one.isMet(by: [.authenticator(authenticator)]))
            }
            #expect(!AAL.one.isMet(by: []))
            #expect(!AAL.one.isMet(by: [.biometric]))
        }

        @Test
        func `AAL2 takes a multi-factor authenticator, or a physical one with a password or a biometric`() {
            #expect(AAL.two.isMet(by: [.authenticator(.multiFactorOTP)]))
            #expect(AAL.two.isMet(by: [.authenticator(.password), .authenticator(.lookUpSecret)]))
            #expect(AAL.two.isMet(by: [.biometric, .authenticator(.singleFactorCryptographic)]))
            #expect(!AAL.two.isMet(by: [.authenticator(.password)]))
            #expect(!AAL.two.isMet(by: [.authenticator(.outOfBand), .authenticator(.singleFactorOTP)]))
        }

        @Test
        func `AAL3 takes multi-factor cryptographic, or single-factor cryptographic with a password or a biometric`() {
            #expect(AAL.three.isMet(by: [.authenticator(.multiFactorCryptographic)]))
            #expect(AAL.three.isMet(by: [.authenticator(.singleFactorCryptographic), .authenticator(.password)]))
            #expect(AAL.three.isMet(by: [.authenticator(.singleFactorCryptographic), .biometric]))
            #expect(!AAL.three.isMet(by: [.authenticator(.multiFactorOTP)]))
            #expect(!AAL.three.isMet(by: [.authenticator(.password), .authenticator(.outOfBand)]))
        }

        @Test
        func `the reauthentication limits are those of section 2`() {
            #expect(AAL.one.overall == .seconds(30 * 24 * 3600))
            #expect(AAL.one.inactivity == nil)
            #expect(AAL.two.overall == .seconds(24 * 3600))
            #expect(AAL.two.inactivity == .seconds(3600))
            #expect(AAL.three.overall == .seconds(12 * 3600))
            #expect(AAL.three.inactivity == .seconds(15 * 60))
        }
    }

    @Suite
    struct `Limit Tests` {
        @Test
        func `the numeric limits are those of revision 4`() {
            #expect(Limit.password == 15)
            #expect(Limit.passwordWithAnotherFactor == 8)
            #expect(Limit.passwordPermitted == 64)
            #expect(Limit.digits == 6)
            #expect(Limit.failures == 100)
            #expect(Limit.outOfBand == .seconds(600))
            #expect(Limit.sessionSecretBits == 64)
            #expect(Limit.recoveryCodeBits == 64)
            #expect(Limit.syncable == .two)
        }
    }
}
