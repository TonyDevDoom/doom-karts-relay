# Doom Karts APK relay

Deploy this folder as one public Docker web service on a host that supports
WebSockets. Keep it to one running instance: rooms are held in memory, and
restarting the service ends active races. The service listens on the `PORT`
environment variable (default 8080). Use your hosting provider's HTTPS
endpoint, and set its health check to `/health`. No account or API key is
needed by the relay. Use an always-on plan if you want lobbies available
without waiting for the service to wake up.

Once `https://YOUR-HOST/health` returns `Doom Karts race server`, give the APK
builder the public `wss://YOUR-HOST/race` address. Do not send passwords or
signing credentials. The APK has to be built and signed with this address
before players can connect. Friends install the same release, then choose
**Play → Online → Create a Room** or **Join a Room**. They never have to
open this server address on their phones. This relay does not use Treehouse
accounts, existing Treehouse lobbies, or the shared leaderboard.

If your host does not use Docker, run `node doom-karts-server.cjs` on Node 22+
and put an HTTPS reverse proxy that supports WebSocket upgrades in front of it.
