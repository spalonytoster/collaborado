# Running Collaborado

The app is unchanged: it still runs on its original **Meteor 1.4.2.1** toolchain
(AngularJS 1.5 client), with the Node 4.6 and MongoDB 3.2 that Meteor ships in
its own dev bundle. Nothing is ported.

## Start

```sh
scripts/run-local.sh
```

Serves the app at <http://della.internal:3100/> (and on any interface, port
3100). Logs go to stdout.

Nothing needs to be installed on the host beforehand: the script downloads the
official Meteor 1.4.2.1 bootstrap tarball into `~/.cache/collaborado-runtime`
(override with `COLLABORADO_RUNTIME`), installs the npm dependencies with the
bundled npm, and starts `meteor run --port 3100`. The app's MongoDB
instance is started by the Meteor tool itself on 127.0.0.1:3101 with its data
in `.meteor/local/db` (git-ignored), so the seeded groups/channels/posts and
any accounts you create persist between restarts.

First run needs network access to `static.meteor.com`, `packages.meteor.com`
and the npm registry (~10 minutes). It sets `NODE_TLS_REJECT_UNAUTHORIZED=0`
because the 2016 dev bundle's Node 4.6 has a 2016 CA store and cannot verify
today's certificates for those one-time downloads.

## Stopping

`Ctrl-C` in the foreground, or `kill` the `meteor run` process; it stops its
MongoDB child too.

## Signing in

There are no seeded accounts. Create one through *Don't have an account?
Create one now* (email, login, password, name, surname, accept terms), then
sign in on the login screen.
