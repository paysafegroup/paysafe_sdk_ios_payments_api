# LotteryTicket demo credentials

Test API keys and account identifiers for the sample app must **not** be committed to Git.

## Setup

1. Copy the template into the app bundle resources path:

   ```bash
   cp LotteryTicket/Configuration/DemoCredentials.example.plist \
      LotteryTicket/Configuration/DemoCredentials.plist
   ```

2. Replace placeholder values in `DemoCredentials.plist` with Paysafe **test** credentials from your team vault or internal docs (`paysafeAuthorization`, `merchantBackendAuthorization`, `accountId`, `profileId`, `consumerIdPrefix` under each profile).

3. Ensure `DemoCredentials.plist` is included in the **LotteryTicket** target (Copy Bundle Resources). The Xcode project references this file; if it appears missing after clone, recreate it from the example as above.

## Profiles

`ActiveProfile` selects which entry under `Profiles` is loaded. Supported keys match the previous in-code presets: `venmoDataCollectionEnabled` (default), `venmoPrizePics`, and `savedCards`.

`consumerIdPrefix` is appended with a new `UUID` on each launch when non-empty (same behaviour as the old hard-coded demo config).