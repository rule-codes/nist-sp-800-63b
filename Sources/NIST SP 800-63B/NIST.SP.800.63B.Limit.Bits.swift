public import Cardinal
public import NIST_SP_800

extension NIST.SP.`800`.`63B`.Limit {
    @frozen public struct Bits: Sendable {
        public init() {}
    }
}

extension NIST.SP.`800`.`63B`.Limit.Bits {
    public var session: Cardinal { 64 }

    public var recovery: Cardinal { 64 }
}
