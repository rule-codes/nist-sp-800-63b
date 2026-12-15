public import Cardinal
public import NIST_SP_800

extension NIST.SP.`800`.`63B` {
    @frozen public enum Limit {}
}

extension NIST.SP.`800`.`63B`.Limit {
    public static var password: Cardinal { 15 }

    public static var passwordWithAnotherFactor: Cardinal { 8 }

    public static var passwordPermitted: Cardinal { 64 }

    public static var digits: Cardinal { 6 }

    public static var failures: Cardinal { 100 }

    public static var outOfBand: Duration { .seconds(10 * 60) }

    public static var sessionSecretBits: Cardinal { 64 }

    public static var recoveryCodeBits: Cardinal { 64 }

    public static var syncable: NIST.SP.`800`.`63B`.AAL { .two }
}
