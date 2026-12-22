public import Cardinal
public import NIST_SP_800

extension NIST.SP.`800`.`63B`.Limit {
    @frozen public struct Bits {
        public init() {}
    }
}

extension NIST.SP.`800`.`63B`.Limit.Bits {
    public var session: Cardinal { 64 }

    public var recovery: Cardinal { 64 }
}

extension NIST.SP.`800`.`63B`.Limit.Bits: Swift.Equatable {}
extension NIST.SP.`800`.`63B`.Limit.Bits: Swift.Hashable {}
