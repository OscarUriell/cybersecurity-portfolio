# SSH (Secure Shell) settings checker

A small beginner script that looks at five SSH server settings on Ubuntu and says which ones are weak. It only reads, it does not change anything.

## Run it

    sudo ./ssh_check.sh

If you downloaded it from GitHub and it will not run, use `sudo bash ssh_check.sh`.

## Before you change settings

Keep your current session open, make sure your SSH key login works, run `sudo sshd -t`, then restart SSH. This stops you locking yourself out.

Only run it on machines you own or have permission to check.

## Help

Ideas and pull requests are welcome.

I used Claude AI to help write this.
