public import Cardinal
public import NIST_SP_800

extension NIST.SP.`800`.`63B` {
    @frozen public enum Limit {}
}

extension NIST.SP.`800`.`63B`.Limit {
    public static var password: Password { Password() }

    public static var digits: Cardinal { 6 }

    public static var failures: Cardinal { 100 }

    public static var outOfBand: Duration { .seconds(10 * 60) }

    public static var bits: Bits { Bits() }

    public static var syncable: NIST.SP.`800`.`63B`.AAL { .two }
}
