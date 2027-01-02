# nist-sp-800-63b

An independent implementation of NIST SP 800-63B. Not affiliated with, endorsed by or certified by NIST.

Use this package when you judge a sign-in against NIST SP 800-63B, revision 4 (August 2025): the authenticator types, which combinations meet each authentication assurance level, the reauthentication limits, and the document's numeric limits on passwords, codes, attempts and session secrets.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

Only this package's own tests cover it: no public test program and no public test data does.

## Install

- `.package(url: "https://github.com/rule-codes/nist-sp-800-63b", branch: "main")`
- `.product(name: "NIST SP 800-63B", package: "nist-sp-800-63b")`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `NIST SP 800-63B` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### NIST_SP_800_63B

- `NIST.SP.800.63B` (enum)
- `NIST.SP.800.63B.AAL` (enum)
- `NIST.SP.800.63B.Authenticator` (enum)
- `NIST.SP.800.63B.Evidence` (enum)
- `NIST.SP.800.63B.Factor` (enum)
- `NIST.SP.800.63B.Limit` (enum)
- `NIST.SP.800.63B.Limit.Bits` (struct)
- `NIST.SP.800.63B.Limit.Password` (struct)

## Notice

The notices of third-party material are in [NOTICE.md](NOTICE.md).
