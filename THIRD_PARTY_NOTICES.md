# Third-Party Notices

## BTC Miner package

artifacts/btcminer-sv2_0.1.1-7_amd64.deb is the amd64 miner package used by the selected source container. It is distributed under the MIT License, Copyright (c) 2026 VirtusVerbis; the original copyright notice is retained inside the package at /usr/share/doc/btcminer-sv2/copyright.

The package was repacked only to remove deployment-specific documentation and replace a local maintainer contact with a reserved placeholder. Its executable payload was not modified. The package-origin UI assets remain under the package's MIT license. The separate Docker bridge and deployment files are covered by this repository's root license.

The packaged miner executable, UI executable, and autostart handler were checksum-matched against the selected live container. The separately overlaid bridge file was also checksum-matched. See SHA256SUMS.

## Base image and dependencies

The Debian base image and installed system packages retain their respective upstream licenses and notices. Consult Debian package metadata and upstream project notices for those components.
