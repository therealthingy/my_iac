# Ansible Playbook 4 setting up my machines


- cache ssh key 4 playbook run

- revise networking

- cloud-init conflicts

- add packages:
  - nfs-common
  - prometheus-node-exporter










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
- `.zshrc`:
  - `video-trim_keep` fct.:
    - FIX !!!!!!!!!!!!!!!!!!!!11!!1!1111
    - allow omitting hours
    - validate: monotonically increasing
    - preview option ?!?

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
- install [git-crypt](https://github.com/AGWA/git-crypt/blob/master/INSTALL.md)
    PROBLEM: openssl1.x

- RPI: Replace [`timeshift-autosnap-apt`](https://github.com/wmutschl/timeshift-autosnap-apt/tree/main) w/ [`apt-btrfs-snapshot`](https://packages.ubuntu.com/search?keywords=apt-btrfs)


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
      - ~~Later  (1507396839)~~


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
#### ANSIBLE HOST
- Install:
  ```shell
  pipx install ansible
  ansible-galaxy install -r requirements.yml      # "dependencies" 4 playbook
  ```

- OPTIONAL: Add own systems to be managed in dedicated local inventory: `cp inventory.yml ~/.ansible-inventory.yml`

#### GNU/Linux clients
- (0.) Distro specific "preps":
  - Debian: **`su` &rarr; `apt install sudo  &&  /sbin/usermod -aG sudo <username>  &&  /sbin/reboot`**
  - Ubuntu (non Server): **`sudo apt install -y ssh`**

- (1.) SSH login 4 Ansible:
  - (1.1.) Generate new ssh key using custom script `ssh-key_generate` (which adds entry automatically to `.ssh/config`)
  - (1.2.) Add `HostNamne <hostname>`
  - (1.3.) Copy new key to new system: **`ssh-copy-id -i ~/.ssh/<identity-file>.pub <user>@<ip>`**
  - (1.4.) IF SSH PORT SHALL BE CHANGED: Add AFTER initial ansible run: `Port 2233`

- MISC:
  - LUKS+dracut:
    - `sudo apt install --no-install-recommends dracut`
      NOTE: `lvm2` is required when installed on LVM
    - `sudo apt purge initramfs-tools`
    - Add `/etc/dracut.conf.d/10-luks.conf`:
      ```
      install_items+=" /etc/crypttab "
      add_device+=" /dev/disk/by-uuid/8820747e-c23f-4e29-849f-75994cd1cf12 "   # UUID from `/etc/crypttab`
      add_dracutmodules+=" systemd crypt "
      ```

    - OPTIONAL:
      - ( TODO:[`dracut-sshd`](https://github.com/gsauthof/dracut-sshd.): )
        - `sudo apt install -y dracut-network`     # NOTE: `systemd-network0d
        ` must also be installed …
        - `/etc/systemd/network/90-dracut-luks-sshd.network`:
          ```
          [Match]
          Name=enp2s0

          [Network]
          DHCP=ipv4
          ```
        - `/etc/dracut.conf.d/11-luks_sshd.conf`:
          ```
          install_items+=" /etc/systemd/network/90-dracut-luks-sshd.network "
          add_dracutmodules+=" systemd-networkd "
          ```
        - `sudo cp ~/.ssh/authorized_keys /etc/dracut-sshd/authorized_keys`
        - `git clone https://github.com/gsauthof/dracut-sshd.git /tmp/1234`
        - `cp -ri /tmp/1234/46sshd /usr/lib/dracut/modules.d`

    - `sudo dpkg-reconfigure linux-image-$(uname -r)`

    - VERIFY:
      - `sudo lsinitrd -m`
      - ( `sudo bootctl status` )
      - ( `sudo bootctl list` )

  - ( UBUNTU SERVER -- **extend lvm** (if formatted incorrect): )
    ```bash
    sudo  lvextend -l +100%FREE /dev/ubuntu-vg/ubuntu-lv
    sudo resize2fs /dev/mapper/ubuntu–vg-ubuntu–lv
    ```

#### WINDOWS clients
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

  - WORKAROUND 4 &mldr;
    - Ubuntu 25.10+ **sudo-rs** ansible "[ERROR]: Task failed: Timeout (32s) waiting for privilege escalation prompt:" problem:
      ```
      export ANSIBLE_BECOME_EXE=sudo.ws
      ```
      or add in the inventory file:
      ```
      ansible_become_exe: sudo.ws  # Ubuntu 26.04 sudo-rs "Timeout (32s) waiting for privilege escalation prompt" workaround
      ```
    - ( Darwin Ansible host python homebrew: "package xyz has invalid interpreter /usr/bin/python3.XX\r\n": ~~`pip freeze | xargs pip uninstall -y`~~`pipx uninstall-all` )
    - AFTER UPGRADING: `netplan apply` failing (Network-Manager not available)  /  no netplan yml file:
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


#### POST Ansible Run (i.e., not automated steps)
##### *clients*
- Enable installed Gnome extensions (via 'Extensions app')  (!!  TODO: AUTOMATE  !!)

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
