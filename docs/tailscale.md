# Tailscale

One private network (a *tailnet*) for the MacBook, the Mac mini and the PC,
plus the iPhone. Each device reaches the others by name from anywhere, and
nothing is opened to the internet.

There is nothing to "create": the tailnet is the Tailscale account. Every device
that signs in with the same account joins it.

## Mac (laptop and Mac mini)

`bootstrap.sh --apply` installs the official app (`cask "tailscale-app"`). Then,
once per machine:

1. Open **Tailscale** from Applications. It lives in the menu bar.
2. Allow the VPN configuration when macOS asks (System Settings → Privacy &
   Security, if the prompt is missed).
3. **Log in** with the shared account.
4. In the menu bar icon: Settings → enable **Launch at login**.

On the **Mac mini**, also disable key expiry for it in the admin console
(<https://login.tailscale.com/admin/machines> → the machine → *Disable key
expiry*). Otherwise it drops out of the tailnet after 180 days until someone
logs in on it again.

The app is used instead of the `tailscale` Homebrew formula: the formula is only
a CLI and a daemon that must be run as a root service by hand, and the two
conflict. The app's CLI is available in the shell as `tailscale` (alias in
`zsh/zshrc`).

## PC (Windows)

Install Tailscale on Windows itself, not inside WSL: `winget install
Tailscale.Tailscale`, then log in with the same account. WSL reaches the
tailnet through Windows.

## Check

```bash
tailscale status            # lists every device in the tailnet
tailscale ping mac-mini     # use the names shown by `tailscale status`
ssh user@mac-mini           # needs Remote Login enabled on the Mac mini
```

To SSH into a Mac, enable System Settings → General → Sharing → **Remote
Login** on it. Tailscale only provides the network; macOS still handles the
login. With MagicDNS (on by default) the device name works as a host name.

## Not covered here

ACLs, exit nodes and subnet routes: the default policy (all own devices can
reach each other) is enough for now.
