public import Cardinal
public import NIST_SP_800

extension NIST.SP.`800`.`63B`.Limit {
    @frozen public struct Password {
        public init() {}
    }
}

extension NIST.SP.`800`.`63B`.Limit.Password {
    public var alone: Cardinal { 15 }

    public var paired: Cardinal { 8 }

    public var permitted: Cardinal { 64 }
}

extension NIST.SP.`800`.`63B`.Limit.Password: Swift.Equatable {}
extension NIST.SP.`800`.`63B`.Limit.Password: Swift.Hashable {}
