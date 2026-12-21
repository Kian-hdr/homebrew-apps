# Desktop Release Qualification

Use the reusable macOS verification workflow after the owning app's existing release build has produced an immutable signed package and a trusted release record. It downloads an artifact from the same workflow run and checks its digest, Developer ID identity, notarization, bundle identifier, version and build. For a Sparkle archive, supply the pinned public verification key and archive signature from already-verified update metadata. It can verify both the artifact signature and the public key embedded in the packaged app.

The workflow has read-only repository permissions and needs no signing credentials. Call it with `workflow_call` from the application repository, pinning the reviewed workflow commit. Configure platform- and application-specific upgrade tests separately, including confirming the update from an earlier installed build, retained user data and rejection of invalid updates. Store and package-manager distribution policies continue to apply.

The smoke workflow uses a released public DMG as a fixed test fixture. Its checksum is pinned, and the package is assessed without launching or installing the app. The workflow does not create GitHub Releases or publish update feeds.
