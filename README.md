# cardio.sh homebrew Tap

## Adding the tap

The tap is private, so needs to be added separately to an install and using a custom ssh based git url.
Note that ssh agent authentication must be configured for the current user for the clone to succeed.

`brew tap cardio-sh/tap git@github.com:cardio-sh/homebrew-tap.git`

## Installing formula

Once the tap is added, all formula are available as normal.

`brew install <formula>`.

## Documentation

`brew help`, `man brew` or check [Homebrew's documentation](https://docs.brew.sh).
