# 📧 Neomutt

The email client I use is [neomutt](https://neomutt.org), which allows me to manage my Gmail account.
This configuration reads emails over IMAP and sends them over SMTP. The only part of a message stored locally
is its header, which is needed for indexing. Authentication is managed using OAuth2, which is the modern and
preferred method suggested by Google itself. To configure it, I use a 
[personal mode application](https://support.google.com/cloud/answer/15544987?hl=en) which simplifies the whole process *a lot*.

## Installation
To install the configuration files, issue the following commands:

```sh
$ mkdir -p ~/.config/neomutt ~/.cache/neomutt/headers
$ chmod 700 ~/.config/neomutt ~/.cache/neomutt
$ cp neomuttrc *.muttrc shortcuts.txt mailcap ~/.config/neomutt/
```

Also be sure to create an **aliases** file, which is used by neomutt to store your contacts. It starts out empty but it must exist:

```sh
$ touch ~/.config/neomutt/aliases
```

After that, you need to set up your name and your email address. To do that, edit `neomuttrc` and replace every instance of
`<YOUR_NAME>` and `<YOUR_EMAIL>` with your personal details.

### Creating a new application
To generate an OAuth2 token, Google requires you to register a new application. Since the resulting app will be used only by us,
the best way to do this is through the [personal mode walkthrough](https://console.cloud.google.com/auth/overview/personal) which
saves you the hassle of doing everything by hand.

When asked for the application type, choose *Desktop app* and leave the project selector empty (a new one will be created for you).
After that, the interface will give you a **client ID** and a **client secret**. Copy both of them and move to the next step.

### Generating the token
To generate the actual token we will use a script called [`mutt_oauth2.py`](https://github.com/muttmua/mutt/blob/master/contrib/mutt_oauth2.py)
provided by Mutt's developers themselves. This script will automatically encrypt and decrypt the OAuth2 token using your personal GPG key, which
must be already available and configured (if you don't have one, create it now with `gpg --full-generate-key`).

Once the GPG key is ready, download the script to `~/.config/neomutt/mutt_oauth2.py` and then adjust the following parameters with
your personal details:

```python
ENCRYPTION_PIPE = ['gpg', '--encrypt', '--recipient', 'YOUR_GPG_IDENTITY']
```

Here, replace `YOUR_GPG_IDENTITY` with the email address associated with your GPG key. Then, inside the Google section, set the application's client ID
and client secret obtained in the previous step. That is:

```python
registrations = {
    'google': {
        'authorize_endpoint': 'https://accounts.google.com/o/oauth2/auth',
        'devicecode_endpoint': 'https://oauth2.googleapis.com/device/code',
        'token_endpoint': 'https://accounts.google.com/o/oauth2/token',
        'redirect_uri': 'urn:ietf:wg:oauth:2.0:oob',
        'imap_endpoint': 'imap.gmail.com',
        'pop_endpoint': 'pop.gmail.com',
        'smtp_endpoint': 'smtp.gmail.com',
        'sasl_method': 'OAUTHBEARER',
        'scope': 'https://mail.google.com/',
        'client_id': '<CLIENT_ID>',
        'client_secret': '<CLIENT_SECRET>',
    },
```

Since the script now contains sensitive information, we should make it private:

```sh
$ cd ~/.config/neomutt
$ chmod 700 mutt_oauth2.py
```

We can start the authentication:

```sh
$ python3 mutt_oauth2.py ~/.config/neomutt/gmail.tokens --authorize
Available app and endpoint registrations: google microsoft
OAuth2 registration: google
Preferred OAuth2 flow (from ['localhostauthcode', 'devicecode']): localhostauthcode
Account e-mail address: <YOUR_EMAIL_ADDRESS>
```

After this last question, it gives you a link to open in the browser where you can grant access to your account.
Once done, the token should be available in the encrypted file `gmail.tokens`. Let's test it:

```sh
$ python3 mutt_oauth2.py ~/.config/neomutt/gmail.tokens --verbose --test
Access Token: <REDACTED>
IMAP authentication succeeded
POP authentication succeeded
SMTP authentication succeeded
```

It works! The `gmail.tokens` file, while safely encrypted with your GPG key, should **never be shared** with anyone else. The same goes for the `mutt_oauth2.py` script,
which contains the app's secrets. You will have to repeat the authorization if you change your Google password, revoke the application's access or don't use it
for six months. GPG also asks for your password from time to time. To change its cache expiration policy to 8 hours, you can add the following to `~/.gnupg/gpg-agent.conf`:

```txt
default-cache-ttl 28800
max-cache-ttl 28800
```

Then, restart the `gpg-agent` daemon with:

```sh
$ gpgconf --reload gpg-agent
```

### Folder names
This configuration is built around my Gmail account using my folder names. They are defined inside `neomuttrc`:

```ini
named-mailboxes "📥 Inbox"    "+INBOX"
named-mailboxes "📝 Drafts"   "+[Gmail]/Drafts"
named-mailboxes "📤 Sent"     "+[Gmail]/Sent Mail"
named-mailboxes "📦 All Mail" "+[Gmail]/All Mail"
named-mailboxes "🚫 Spam"     "+[Gmail]/Spam"
named-mailboxes "🚮 Trash"    "+[Gmail]/Trash"
```

If you want to change them, update this file as well as `shortcuts.muttrc`.

## Usage
We can now start to use neomutt. To do this, add the following alias to your `~/.zshrc`:

```sh
alias neomutt='TERM=xterm-direct neomutt'
```

Then, issue `neomutt` from a new terminal window. Create a new email with `m` and reply to an existing message 
using `r`. To search a message, you can either use `/` to look through senders and subjects, or `\` to search inside
the messages themselves. In the latter case, the list is returned directly from Gmail and stays reduced until you hit `X`.

The rest of the shortcuts can be accessed at any time by hitting `?`.
