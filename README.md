# NEXUS GO: name-only APK rebrand builder

This project rebuilds the supplied APK after changing only the Android application label to `NEXUS GO`.

## What it changes
- Android launcher/application display name: `NEXUS GO`

## What it does not intentionally change
- Package/application ID
- DEX code
- Native libraries
- Unity assets
- Existing iPogo features
- App permissions

APKTool must decode and rebuild the package, so it may repackage resources and metadata. This is not a byte-for-byte-preserving operation.

## Signature and install notes
Any modification to an APK invalidates its original signature. The rebuilt APK must be signed with a new key. This means:
- It may not install as an update over the original app.
- You may need to uninstall the original first, which can remove local app data.
- Apps that verify their signing certificate or package integrity may refuse to run.
- This workflow cannot guarantee that all original functionality will work after repackaging.

The original uploaded APK is not included in this ZIP. Add it to the repository as `input/ipogo-28.8.apk` using Git LFS.

## GitHub setup

1. Create a new GitHub repository and upload the contents of this ZIP.
2. Install/enable Git LFS for the repository.
3. Add the APK at `input/ipogo-28.8.apk` using Git LFS. A normal GitHub file upload is unsuitable for a 186 MB APK.
4. Create a signing keystore on a trusted device:
   ```bash
   keytool -genkeypair -v -keystore nexus-go.jks -alias nexusgo -keyalg RSA -keysize 2048 -validity 10000
   ```
5. Base64-encode `nexus-go.jks` and add these repository Actions secrets:
   - `NEXUS_KEYSTORE_BASE64`: base64 contents of the JKS file
   - `NEXUS_STORE_PASSWORD`: keystore password
   - `NEXUS_KEY_ALIAS`: `nexusgo` (or the alias you chose)
   - `NEXUS_KEY_PASSWORD`: key password
6. Open **Actions → Build NEXUS GO (name-only rebrand) → Run workflow**.
7. Download the `NEXUS-GO-APK` artifact.

Keep the keystore and passwords private and backed up. Use the same key for future updates.

## Scope
This workflow is limited to changing the displayed Android application name. It does not modify or add gameplay, spoofing, automation, or anti-detection functionality.
