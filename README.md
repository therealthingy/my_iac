# Packer templates + [~~Terraform~~OpenTofu provisioning](provision/)
## Proxmox
- PREREQ.s:
  - User:
    - Create role: Datacenter &rarr; Permissions &rarr; Roles &rarr;
      Name: `TerraformProvision`
      Privileges:
        ```
        Datastore.Allocate
        Datastore.AllocateSpace
        Datastore.AllocateTemplate
        Datastore.Audit
        Mapping.Use
        Pool.Allocate
        Pool.Audit
        SDN.Use
        Sys.Audit
        Sys.Console
        Sys.Modify
        Sys.PowerMgmt
        VM.Allocate
        VM.Audit
        VM.Clone
        VM.Config.CDROM
        VM.Config.CPU
        VM.Config.Cloudinit
        VM.Config.Disk
        VM.Config.HWType
        VM.Config.Memory
        VM.Config.Network
        VM.Config.Options
        VM.GuestAgent.Audit
        #VM.Migrate
        #VM.Monitor
        VM.PowerMgmt
        ```
    - Create Group: Datacenter &rarr; Permissions &rarr; Groups &rarr; Add group `terraform`
    - Create `Group Permission`: `/`, Group: `terraform`, Role: `TerraformProvision`
    - Create user: Datacenter &rarr; Users &rarr; Add user `terraform` w/ Group: `terraform`
  - Create `API Tokens`:
    - User: `terraform`, Token ID: `terraform`, uncheck `Privilege Separation`
    - Copy token

- COMMANDs:
  ```bash
  terraform init

  terraform {fmt,validate}

  terraform show
  terraform state subcommand

  [TF_LOG=DEBUG] terraform {plan,apply} [--auto-approve]
  terraform destroy [--auto-approve]
  ```

- ADVICE:
  - SSD wear:
    - Use `file_format` `raw` (not `qcow2`) 2 avoid COW-on-COW
    - Place the vm raw images into an own btrfs subvolume ?!



# [Configuration (via Ansible)](config/)
## TODOs
### Windows
- CONFIG  FF settings:
  - Do not restore tabs     !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
  - Vertical tabs

- SSH hardening

- Add settings from: Shutup10

- Start menu: Unpin "Pinned" bloat (WhatsApp, LinkedIn, etc.)

- File extension associations

- DefaultUser:
  - Wrapper 4 DefaultUser 2 dedup code
  - Consider using it 4 all "HKCU:" settings

- SW:
  - Brave global installation

- OPTIONAL SW:
  - Microsoft Office Professional Plus 2021 - de-de + en-us lang pack
  - SyncTrayzor


### GENERAL
- Firefox settings:
  ```
  extensions:
      # URL on addons.mozilla.org
      - ublock-origin
      - consent-o-matic
      - umatrix
      - darkreader
      - save-page-we
      - privacy-redirect
      #- startpage-private-search
  # Privacy friendly settings reference: https://github.com/arkenfox/user.js/blob/master/user.js
  # TODOs:
  #   - Rmv 'Import bookmarks from another browser to Firefox' from bookmarks bar  (`browser.uiCustomization.state` -> ""PersonalToolbar":["import-button","personal-bookmarks"]")
  #   - DEFAULT SEARCH ENGINE  (https://superuser.com/questions/1372679/how-to-set-duckduckgo-as-default-search-engine-using-user-js)
  preferences:
      browser.aboutConfig.showWarning: false
      browser.discovery.enabled: false # Disable "Recommend extensions / features as you browse"
      browser.newtabpage.activity-stream.asrouter.userprefs.cfr.addons: false
      browser.newtabpage.activity-stream.asrouter.userprefs.cfr.features: false
      privacy.sanitize.timeSpan: 0 # Changes Burger menu -> History -> 'Clear recent history' … -> 'Time range to clear': 'Everything'
      # Privacy - Safe browsing
      browser.safebrowsing.downloads.enabled: false
      browser.safebrowsing.downloads.remote.block_potentially_unwanted: false
      browser.safebrowsing.downloads.remote.block_uncommon: false
      browser.safebrowsing.malware.enabled: false
      browser.safebrowsing.phishing.enabled: false
      #browser.shell.checkDefaultBrowser: false
      browser.toolbars.bookmarks.visibility: "always" # Show bookmarks bar (always, newtab, never)
      browser.startup.page: 1 # 0=blank, 1=home (DEFAULT), 2=last visited page, 3=resume previous session
      browser.startup.homepage: "{{ 'https://ipleak.net/' if 'clients_media' in group_names else 'about:home' }}"
      browser.newtabpage.enabled: true
      browser.newtab.preload: false
      browser.newtabpage.activity-stream.feeds.topsites: false # We have already bookmark bar, hence shortcuts are useless
      browser.newtabpage.activity-stream.feeds.telemetry: false
      browser.newtabpage.activity-stream.telemetry: false
      browser.newtabpage.activity-stream.feeds.snippets: false
      browser.newtabpage.activity-stream.feeds.section.topstories: false
      browser.newtabpage.activity-stream.section.highlights.includePocket: false
      browser.newtabpage.activity-stream.showSponsored: false
      browser.newtabpage.activity-stream.feeds.discoverystreamfeed: false
      browser.newtabpage.activity-stream.showSponsoredTopSites: false
      browser.newtabpage.activity-stream.default.sites: ""
      browser.newtabpage.activity-stream.feeds.section.topstories.options: ""
      dom.gamepad.enabled: false
      dom.vr.enabled: false
      dom.vibrator.enabled: false
      extensions.pocket.enabled: false
      extensions.pocket.api: ""
      extensions.pocket.oAuthConsumerKey: ""
      extensions.pocket.site: "''"
      geo.provider.network.url: "https://location.services.mozilla.com/v1/geolocate?key=%MOZILLA_API_KEY%"
      geo.provider.ms-windows-location: false # Windows
      geo.provider.use_corelocation: false # Mac
      geo.provider.use_gpsd: false # Linux
      browser.region.network.url: ""
      browser.region.update.enabled: false
      intl.accept_languages: "en-US, en"
      javascript.use_us_english_locale: true
      extensions.getAddons.showPane: false
      extensions.htmlaboutaddons.recommendations.enabled: false
      datareporting.policy.dataSubmissionEnabled: false
      datareporting.healthreport.uploadEnabled: false
      toolkit.telemetry.unified: false
      toolkit.telemetry.enabled: false
      toolkit.telemetry.server: "data:,"
      toolkit.telemetry.archive.enabled: false
      toolkit.telemetry.newProfilePing.enabled: false
      toolkit.telemetry.shutdownPingSender.enabled: false
      toolkit.telemetry.updatePing.enabled: false
      toolkit.telemetry.bhrPing.enabled: false
      toolkit.telemetry.firstShutdownPing.enabled: false
      toolkit.telemetry.coverage.opt-out: true
      toolkit.coverage.opt-out: true
      toolkit.coverage.endpoint.base: ""
      browser.ping-centre.telemetry: false
      app.shield.optoutstudies.enabled: false
      app.normandy.enabled: false
      app.normandy.api_url: ""
      breakpad.reportURL: ""
      browser.tabs.crashReporting.sendReport: false
      browser.tabs.warnOnOpen: false
      browser.tabs.warnOnClose: false
      browser.tabs.firefox-view: false # Disable 'Firefox View'
      browser.crashReports.unsubmittedCheck.autoSubmit2: false
      browser.safebrowsing.downloads.remote.enabled: false
      #browser.places.speculativeConnect.enabled: false
      browser.fixup.alternate.enabled: false # disable location bar domain guessing
      browser.search.suggest.enabled: false # location bar
      browser.urlbar.suggest.searches: false
      browser.urlbar.speculativeConnect.enabled: false
      browser.urlbar.suggest.quicksuggest.nonsponsored: false
      browser.urlbar.suggest.quicksuggest.sponsored: false
      browser.formfill.enable: false # Search & form history
      extensions.formautofill.addresses.enabled: false # Autofill
      extensions.formautofill.available: "off"
      extensions.formautofill.creditCards.available: false
      extensions.formautofill.creditCards.enabled: false
      extensions.formautofill.heuristics.enabled: false
      signon.rememberSignons: false # disable auto-filling username & password form fields
      signon.autofillForms: false
      #security.ssl.require_safe_negotiation: true
      #security.tls.enable_0rtt_data: false
      beacon.enabled: false
      privacy.sanitize.sanitizeOnShutdown: true
      privacy.clearOnShutdown.cache: true
      privacy.clearOnShutdown.downloads: true
      privacy.clearOnShutdown.formdata: true
      privacy.clearOnShutdown.history: true
      privacy.clearOnShutdown.sessions: true
      privacy.clearOnShutdown.offlineApps: false
      privacy.resistFingerprinting: true
      privacy.resistFingerprinting.block_mozAddonManager: true
      browser.messaging-system.whatsNewPanel.enabled: false
      identity.fxaccounts.enabled: false

  extensions: # NOTE: URL on addons.mozilla.org
    - video-downloader-profession
    - video-downloadhelper
    - buster-captcha-solver
    - duplicate-tabs-closer
  ```

#### Ubuntu
- Replace [`timeshift-autosnap-apt`](https://github.com/wmutschl/timeshift-autosnap-apt/tree/main) w/ [`apt-btrfs-snapshot`](https://packages.ubuntu.com/search?keywords=apt-btrfs)


#### Darwin
- FIX lscolors

- SWAP keys on ISO International Windows keyboard: § &harr; `   (SEE: https://apple.stackexchange.com/questions/239395/and-keys-are-swapped)

- Add apps (VSCodium & Terminal) 2 *Developer Tools*:
  - Run in terminal: `sudo spctl developer-mode enable-terminal`
  - Go 2 System Preferences, *Security & Privacy*, *Privacy tab*, go 2 *Developer Tools* & enable it

- APP settings:
  - ADD VLC config  (stored in : `~/Library/Preferences/org.videolan.vlc/vlcrc`)

- TODO: Ctrl-Shift-T New Terminal shortcut:
  - *System Settings* -> *Keyboard* (in the left sidebar) -> *Keyboard Shortcuts...* -> *Services* -> *Files and Folders* -> check *New Terminal at Folder* -> double click on *none* and enter *Control + Shift + T*
  - TODO: Use different Terminal app

- 2-be-un-/installed SW:
  - X11
  - https://github.com/Lymphatus/caesium-image-compressor  (once stable)

  - [Mac App Store apps](https://github.com/mas-cli/mas/blob/main/README.md):
    - Uninstall:
      - iMovie  (408981434)
      - GarageBand  (682658836)
    - Install:
      - uBlock Origin Lite  (6745342698)
      - Synctrain  (6553985316)
      - Keynote  (409183694)
      - Pages  (409201541)
      - Numbers  (409203825)
      - DjVu Viewer + DjVu to PDF  (755261884)
      - Immich  (1613945652)
      - AmorphousDiskMark  (1168254295;  blocked in de-DE AppStore)
      - dict.cc  (327732352)
      - Goegebra  (?)
      - Yattee  (1595136629)
      - ~~Organic Maps  (1567437057)~~

### *server*
- **SECURITY**:
  - Add restricted `www` user
  - https://christitus.com/linux-security-mistakes/  (Fail2ban)


### *home_server*
- **SSO**: [authentik](https://goauthentik.io/)
  - "highly recommend using SAML2 or OIDC when possible, LDAP should only be used as a fallback"

- pihole + unbound: DNS over TLS
  - https://git.bln41.win/b30/pudc/src/branch/main/docker-compose.yml
  - https://hub.docker.com/r/klutchell/unbound
  - https://github.com/pi-hole/docker-pi-hole#environment-variables


## "Usage"
### PRE Ansible Setup Steps
#### (0.) ANSIBLE HOST
- Install:
  ```shell
  pipx install ansible
  ansible-galaxy install -r requirements.yml      # "dependencies" 4 playbook
  ```

- OPTIONAL: Add own systems to be managed in dedicated local inventory: `cp inventory.yml ~/.ansible-inventory.yml`

#### (1.) Distro specific "preps"
##### Debian
- **`su -` &rarr; `apt install sudo`  &rarr;  `usermod -aG sudo <username>`  &rarr;  `reboot`**

###### SETUP w/ LUKS encrypted root partition w/ TPM auto unlock
- NOTE -- "boot chain/-path":
  ```
  UEFI firmware
     ↓
  `shim-signed`
     ↓
  ~~systemd-boot~~
     ↓
  UKI (Unified Kernel Image)
     ├ kernel
     ├ initramfs (dracut)
     └ cmdline
     ↓
  `systemd-cryptsetup`
     ↓
  TPM2 unlock of the LUKS root
  ```

  - (1.) [`shim-signed`](https://packages.debian.org/sid/shim-signed) = First stage bootloader
    - Signed by M$'s CA, hence trusted by firmware
    - Checks the "user-managed MOK list" stored in UEFI variables
    - Chainloads UKI

  - (2.) UKI:
    - Generated using *dracut* + *systemd-ukify*
    - Single UEFI-PE-efi file containing:
      - UEFI-boot-stub `systemd-stub` (serving as bootloader + performs boot measurements 4 TPM), a &mldr;
      - Linux kernel image, an &mldr;
      - initrd,
      - &mldr;

  - NOTE: [`systemd-boot`](https://packages.debian.org/sid/systemd-boot) (`systemd-bootx64.efi`) provides …
    - automatic discovery of multiple kernel versions (in `EFI/Linux/`),
    - a menu 2 pick older kernels (e.g., if an update fails), and
    - fallback support (using boot-counting)

- NOTE: LUKS disk auto-unlock using TPM:
  | PCR  |                                |                                                 |
  | ---- | ------------------------------ | ----------------------------------------------- |
  | 0    | ( firmware code )              |                                                 |
  | 1    | ( firmware configuration )     |                                                 |
  | 2    | ( option ROMs )                |                                                 |
  | 7    | Secure Boot state & certs      | Secure Boot state, trusted signing keys (Platform Key (*PK*), Key Exchange Key (*KEK*), + signature *db*), revocation list (dbx) + *db* key used 2 verify booted binary (code execution enforcement -- stops unsigned code (which just could replay the *PCR 11* values)) from running (as later stages measure themselves) |
  | 11   | UKI sections & boot phases     | UKI's kernel, initrd, & CLI (measured by `systemd-stub`), boot phase transitions (e.g., `enter-initrd`; s.t. the key is no longer unsealable after boot; measured by `systemd-pcrphase-initrd.service`) |
  | 14   | Shim MOK certificates & hashes | Required when using `shim`                      |

- [Debian install](https://mutschler.dev/linux/debian-btrfs-trixie/):
  - Use netinst-aller &rarr; `Advanced options …` &rarr; `Expert install`:
  - `Partition disks`:
    - `Guided - use entire disk and set up encrypted LVM` &rarr; `All files in one partition`
    - Root partition:
      - `Use as`: `btrfs journaling file system`
      - `Mount options`: `relatime`, `compress`, `ssd`, & `discard`
  - `Select and install software`: `SSH server` & `standard system utilities`
  - `Install the systemd-boot boot loader`

- [Post install](https://github.com/jmue/debian-fde#3-post-install-pre-flight-checks):
  - sudoers config: See ABOVE

  - Create BTRFS sub-volumes:
    - ```bash
      su -

      # VERIFY:
      # btrfs subvolume list /

      # Mount top-level BTRFS volume:
      mount -o subvolid=5 /dev/mapper/gg--deb--vm--vg-root /mnt

      # Create the `@` subvolume:
      btrfs subvolume snapshot /mnt/@rootfs /mnt/@

      # Create the `@home` subvolume:
      btrfs subvolume create /mnt/@home
      # OPTIONAL: BTRFS PVE storage pool:
      btrfs subvolume create /mnt/@pve-local-btrfs

      # Move home dir:
      mv /mnt/@/home/* /mnt/@home/
      ```
    - Update `/mnt/@/etc/fstab`:
      ```
      # Update the line:                                                                       v (instead of `@rootfs`)
      /dev/mapper/gg--deb--vm--vg-root /               btrfs   relatime,compress,ssd,discard,subvol=@ 0       0
      # Add the line 4 home:                                                                         vvv
      /dev/mapper/gg--deb--vm--vg-root /home           btrfs   relatime,compress,ssd,discard,subvol=@home 0       0
      # OPTIOANL 4 PVE BTRFS STORAGE POOL: vvv                                                                          vvv
      /dev/mapper/gg--deb--vm--vg-root /var/lib/pve/local-btrfs           btrfs   relatime,compress,ssd,discard,subvol=@pve-local-btrfs 0       0
      ```
  - Generate new initramfs (using dracut) + update bootloader:
    - ```bash
      # Unmount `/mnt`
      umount /mnt
      ```
    - ```bash
      # Remount `@`:
      mount -o subvol=@ /dev/mapper/gg--deb--vm--vg-root /mnt

      # Prepare *chroot env*:
      for i in /dev /dev/pts /proc /sys /run; do mount -B $i /mnt$i; done
      chroot /mnt

      # Mount all fs:
      mount -av
      ```

    - Update `/etc/kernel/cmdline` 2 reference updated  `subvol=@`  (instead of `@rootfs`)

    - ```bash
      apt install --no-install-recommends -y dracut
      apt purge -y initramfs-tools

      # Generate new initramfs (using `dracut`):
      dpkg-reconfigure linux-image-~~$(uname -r)~~

      # NOTE: VERIFY:
      #   lsinitrd -m
      #   bootctl {status,list}

      # Enable TRIM:
      systemctl enable fstrim.timer

      exit
      ```

  - `reboot`

  - ```bash
    # Delete old `@rootfs` subvolume:
    sudo mount -o subvolid=5 /dev/mapper/gg--deb--vm--vg-root /mnt
    sudo btrfs subvolume delete /mnt/@rootfs
    ```

  - Lock system down:
    - Firmware:
      - CAPTAIN OBVIOUS: Enable Secure Boot
      - Set a strong UEFI admin password
      - Enable IOMMU- / Thunderbolt DMA protection
      - Boot order:
        - Disable USB- & network external boot options
        - Set `Debian` (File: `EFI/debian/shimaa64.efi`) as first boot entry
    - Update *dbx*: `fwupdmgr refresh && fwupdmgr update` (`apt install -y fwupd`)
    - Verify Secure Boot  (+ list supported "security-related HW features"):
      ```bash
      sudo mokutil --sb-state
      # sudo fwupdtool security
      ```

  - UKI:
    - ```bash
      sudo apt install -y systemd-ukify  tpm2-tools

      # Auto-generate UKI whenever the kernel updates:
      sudo tee /etc/kernel/install.conf << EOF
      layout=uki
      initrd_generator=dracut
      uki_generator=ukify
      EOF

      # Force `dpkg-reconfigure linux-image-xxx` and `apt install` 2 behave similar (otherwise the latter may break the LUKS passphrase prompt)
      sudo tee /etc/dracut.conf.d/hostonly.conf << EOF
      hostonly="yes"
      EOF

      # UKI config:
      sudo tee /etc/kernel/uki.conf << EOF
      [UKI]
      Cmdline=@/etc/kernel/cmdline
      SecureBootPrivateKey=/etc/efi-keys/secure-boot-key.pem
      SecureBootCertificate=/etc/efi-keys/secure-boot-certificate.pem
      [PCRSignature:initrd]
      Phases=enter-initrd
      PCRPrivateKey=/etc/systemd/tpm2-pcr-private-key-initrd.pem
      PCRPublicKey=/etc/systemd/tpm2-pcr-public-key-initrd.pem
      [PCRSignature:system]
      Phases=enter-initrd:leave-initrd enter-initrd:leave-initrd:sysinit enter-initrd:leave-initrd:sysinit:ready
      PCRPrivateKey=/etc/systemd/tpm2-pcr-private-key-system.pem
      PCRPublicKey=/etc/systemd/tpm2-pcr-public-key-system.pem
      EOF
      ```
    - ```bash
      # Secure Boot (shim *MOK* (*machine owner key*)):
      #   - Generate the "Secure Boot keys":
      sudo mkdir -p /etc/efi-keys
      sudo ukify genkey --config=/etc/kernel/uki.conf

      #   - Enroll them in MOK:
      #     - Convert the certificate 2 DER format 4 *MOK enrollment*:
      sudo openssl x509 \
        -in /etc/efi-keys/secure-boot-certificate.pem \
        -outform der \
        -out /tmp/secure-boot-certificate.der

      #     - OPTIONAL: Clear old certs
      sudo mokutil --reset
      sudo reboot
      # MOK manager -> `Reset MOK`

      #     - Import it:
      sudo mokutil --import /tmp/secure-boot-certificate.der

      # Delete old Type #1 (.conf) entries  +  old UKIs (Type #2; may resulting in not working LUKS passphrase prompt):
      sudo bash -c 'rm /boot/efi/loader/entries/*.conf  ;  rm /boot/efi/EFI/Linux/*.efi'

      # Generate the UKI Image:
      sudo dpkg-reconfigure linux-image-$(uname -r)
      ```
    - `sudo reboot`
    - MOK manager &rarr; `Enroll MOK`
    - NOTE -- "DEBUGGING":
      - Inspect UKI: `sudo ukify inspect /boot/efi/EFI/Linux/*.efi`
      - Reboot (after firmware has been locked down):
        - `efibootmgr {-v,--bootnext xxxx}`
        - `systemctl reboot --boot-loader-entry=help`

  - TPM2 binding 4 disk unlock:
    - ```bash
      sudo systemd-cryptenroll \
        --tpm2-device=auto \
        --wipe-slot=tpm2 \
        --tpm2-pcrs=7+14 \
        --tpm2-public-key=/etc/systemd/tpm2-pcr-public-key-initrd.pem \
        --tpm2-public-key-pcrs=11 \
        /dev/nvme0n1p3
      ```
    - NOTE -- "DEBUGGING":
      - LUKS:
        - List slots: `sudo cryptsetup luksDump /dev/nvme0n1p3`
        - Wipe slot (e.g., TPM enrollment): ~~`sudo systemd-cryptenroll /dev/nvme0n1p3 [--wipe-slot 3]`~~`sudo cryptsetup luksKillSlot /dev/sdX <slot>`
        - Add shorter passphrase 4 debugging: `sudo cryptsetup luksAddKey [--new-key-slot x] /dev/sdX [/path/to/keyfile]`
      - TPM:
        - Show PCR values:
          - `sudo systemd-analyze pcrs`
          - ( `sudo tpm2_pcrread sha256:0,1,2,7,11` (via `tpm2-tools`) )
        - ( TPM availability: `sudo ls -l /dev/tpmrm0` )

##### Debian-based
- WORKAROUND 4  AFTER UPGRADING: `netplan apply` failing (Network-Manager not available)  /  no netplan yml file:
  ```
  # /etc/systemd/network/00-if.network:
  [Match]
  Name=enp2s0

  [Network]
  DHCP=yes

  # sudo systemctl restart systemd-networkd
  ```

- `apt` error "Error: Release file for https://packages.mozilla.org/apt/dists/mozilla/InRelease is not valid yet (invalid for another 37min 49s). Updates for this repository will not be applied."
 - Caused by …
   - Out-of-sync clock -> check via `timedatectl`
     - Can be caused by …
       - Host Sleep or VM Suspension
       - Host CPU Contention
       - Disabled or Conflicting Sync Services (systemd-timesyncd v.s., VMware Tools)
   - which is behind the `InRelease` file's timestamp, causing it to be "from the future"
 - SOLUTION: Reboot or update w/ `sudo apt -o Acquire::Check-Date=false update`

##### Ubuntu
-  (non Server): **`sudo apt install -y ssh`**

- ( UBUNTU SERVER -- **extend lvm** (if formatted incorrect): )
  ```bash
  sudo  lvextend -l +100%FREE /dev/ubuntu-vg/ubuntu-lv
  sudo resize2fs /dev/mapper/ubuntu–vg-ubuntu–lv
  ```

- WORKAROUND 4  Ubuntu 25.10+ **sudo-rs** ansible "[ERROR]: Task failed: Timeout (32s) waiting for privilege escalation prompt:" problem:
  ```
  export ANSIBLE_BECOME_EXE=sudo.ws
  ```
  or add in the inventory file:
  ```
  ansible_become_exe: sudo.ws  # Ubuntu 26.04 sudo-rs "Timeout (32s) waiting for privilege escalation prompt" workaround
  ```

##### Darwin
- ( WORKAROUND 4 Darwin Ansible host python homebrew: "package xyz has invalid interpreter /usr/bin/python3.XX\r\n": ~~`pip freeze | xargs pip uninstall -y`~~`pipx uninstall-all` )

##### WINDOWS
- WORKAROUND 4 OOBE **Windows M$ Account**:
  ```
  Shift+F10
  start ms-cxh:localonly
  ```

- Install OpenSSH:
  - https://github.com/PowerShell/Win32-OpenSSH/wiki/Install-Win32-OpenSSH
    - `winget install "openssh preview"`
    - `New-NetFirewallRule -Name sshd -DisplayName 'OpenSSH Server (sshd)' -Enabled True -Direction Inbound -Protocol TCP -Action Allow -LocalPort 22`
    - `ssh-copy-id -i ~/.ssh/<identity-file>.pub <user>@<ip>`
  - https://docs.ansible.com/projects/ansible-core/2.17/os_guide/windows_setup.html#windows-ssh-setup

#### (2.) ANSIBLE HOST
- SSH login 4 Ansible:
  - Generate new ssh key using custom script `ssh-key_generate` (which adds entry automatically to `.ssh/config`)
  - Add `HostNamne <hostname>`
  - Copy new key to new system: **`ssh-copy-id -i ~/.ssh/<identity-file>.pub <user>@<ip>`**
  - IF SSH PORT SHALL BE CHANGED: Add AFTER initial ansible run: `Port 2233`


### RUN Playbook
- Mac only user-wide settings: `ansible-playbook -i ~/.ansible-inventory.yml  ~/Documents/devel/my_iac/main.yml --limit local_mac, --tags user_config,`

- Cache SSH passphrase: `eval `ssh-agent` && ssh-add ~/.ssh/<cert-file>`

- Exec 4 specific client: **`ansible-playbook --vault-pass-file ~/.ansible-vault main.yml`**
  - Flags:
    - `--ask-vault-pass`  (when not using `--vault-pass-file <file>`)
    - **`--ask-become-pass`**  (may be required for 1st ansible run (if not set as host var '`ansible_sudo_pass`' in inventory), but not afterwards (due to passwordless sudo))
    - **`--tags "<tag>,"`: Target only tagged tasks**
    - **`--limit "host1,host2,..."`: Only specified hosts**
    - **`-i <inventory-file>`: Inventory (list ips/hostnames OR file)**
    - `-e "<key>=<value>"`: Overwrite vars
    - `--list-hosts`: Only list matching hosts


#### POST Ansible Run (i.e., not automated steps)
##### *Dev clients*
- Apps setup
  - *VSCod~~e~~ium*:
    - Install extension 'zokugun.sync-settings'
    - Command -> "Sync Settings: Open the repository settings"
    - `path: ~/.config/vscodium-settings_sync`
  - *Firefox*:
    - Go to [`about:profiles`](about:profiles) and *Launch profile in new browser* for 'default'
    - Open [`about:profiles`](about:profiles) again in a new browser window & delete the other profile, including data
    - Allow extensions
    - Right click on Bookmarks bar &rarr; *Manage bookmarks* &rarr; *Import and Backup* &rarr; *Restore* &rarr; *Choose File* &rarr; Select the hidden firefox default bookmarks file
    - Cleanup &mldr;

##### DARWIN
- Enable Trim 4 3rd party drives: `sudo trimforce enable`
  ( VERIFY: `log show --start $(date +%F) | grep -i spaceman_trim_free_blocks` )

- SETUP **Blackhole** -- Record Sysaudio:
  - Open *Audio MIDI Setup*
    - Click *Create Multi-Output Device* (REQUIRED; will be later set in System Preferences under *Sound* as *Output* device when recording)
      - Name it "bh + <device>" (e.g., built-in output)
      - Check checkbox for device + *BlackHole 16ch* (IMPORTANT: *BlackHole 16ch* must be LAST in list)
      - Select the Drift Correction checkbox for any devices not designated clock master + Make sure sample rates of ALL devices match
    - Click *Create Aggregate Device* (OPTIONAL; will be later set in Screen capture utility as *Microphone* when Mic + SysAudio (BlackHole) shall be recorded)
      - Name it "bh + <device>" (e.g., internal mic)
      - Check checkbox for device + *BlackHole 16ch* (IMPORTANT: *BlackHole 16ch* must be FIRST in list)
  - Record:
    - Record System Audio (Blackhole) only:
      - System Preferences: *Sound* &rarr; *Output* &rarr; *bh + built-in output*
      - Cmd + Shift + 5 (in Screen capture utility): *Options* &rarr; *BlackHole 16ch*
    - Record System Audio (Blackhole) + mic:
      - System Preferences: *Sound* &rarr; *Output* &rarr; *bh + built-in output*
      - Cmd + Shift + 5 (in Screen capture utility): *Options* &rarr; *bh + internal mic*


## References (Ex.s) / GUIDELINEs
### SECURE SERVER
- (1.) Use secure & encrypted communication
- (2.) Disable root login & use `sudo`
- (3.) **Remove unused software**, open **only required ports**
- (4.) Use the principle of **least privilege**
- (5.) **Update** the OS & installed software
- (6.) Use a properly-configured **firewall**
- (7.) Make sure log files are populated & rotated
- (8.) Monitor logins & block suspect IP addresses

### Darwin
- EX.s: https://github.com/geerlingguy/mac-dev-playbook

### Misc. Ansible Commands
#### Dev
- Validate playbook: `ansible-playbook main.yml --syntax-check`
- Encrypt:
  - `ansible-vault encrypt <file>`   /   `ansible-vault decrypt <file>`
  - `ansible-vault encrypt_string <string>`

#### ( Ad-hoc commands )
- `ansible <group>  -m <module>`
  - `--key-file ~/.ssh/rpi`
  - `-i inventory`
  - `--list-hosts`
  - `--become --ask-become-pass`: Privilege escalation
  - Useful modules: `ping` (not ICMP ping !!), `gather_facts`
