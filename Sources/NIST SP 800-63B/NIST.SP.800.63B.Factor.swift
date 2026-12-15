public import NIST_SP_800

extension NIST.SP.`800`.`63B` {
    @frozen public enum Factor: Hashable, CaseIterable {
        case knowledge
        case possession
        case inherence
    }
}
