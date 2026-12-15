public import NIST_SP_800

extension NIST.SP.`800`.`63B` {
    @frozen public enum Evidence: Hashable {
        case authenticator(Authenticator)
        case biometric
    }
}
