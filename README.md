# nist-sp-800-63b

Use this package when you judge a sign-in against NIST SP 800-63B, revision 4 (August 2025): the authenticator types, which combinations meet each authentication assurance level, the reauthentication limits, and the document's numeric limits on passwords, codes, attempts and session secrets.

Class: standard.

## Install

- `.package(url: "https://github.com/rule-codes/nist-sp-800-63b", branch: "main")`
- `.product(name: "NIST SP 800-63B", package: "nist-sp-800-63b")`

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

## Laws

- The values are those of NIST SP 800-63B, revision 4, *Digital Identity Guidelines: Authentication and Authenticator Management* (August 2025).
- AAL1 is met by any one authenticator. AAL2 is met by a multi-factor authenticator, or by a look-up secret, an out-of-band device, a single-factor OTP or a single-factor cryptographic authenticator together with a password or a biometric comparison. AAL3 is met by a multi-factor cryptographic authenticator, or by a single-factor cryptographic one together with a password or a biometric comparison (section 2).
- A biometric comparison is never an authenticator by itself.
- Reauthentication: AAL1 at most 30 days overall; AAL2 at most 24 hours overall and 1 hour inactive; AAL3 at most 12 hours overall and 15 minutes inactive.
- A password used alone is at least 15 characters, and with another factor at least 8; a verifier permits at least 64 (section 3.1.1).
- Look-up secrets, out-of-band secrets and OTPs are at least six decimal digits or equivalent. An out-of-band secret is valid for 10 minutes and accepted once.
- Email is not an out-of-band channel: "Email SHALL NOT be used for out-of-band authentication."
- At most 100 consecutive failed attempts with one authenticator on one account (section 3.2.2).
- Session secrets and saved recovery codes have at least 64 bits from an approved random bit generator.
- A syncable authenticator reaches at most AAL2 (appendix B).
