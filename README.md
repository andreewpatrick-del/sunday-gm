# Sunday GM 2.0

Independent fantasy football simulator. No live scores or real injury feeds. Player names, teams and ratings are curated sample data; simulated reports are fiction. Headshots and team logos are loaded remotely and may be unavailable.

## Solo play
Open `index.html` in a web browser or serve it on a static host. The original browser local-save key is retained, so old saves on the same origin migrate automatically. Export/import an old save in Settings if moving to a different website. Online buttons require the server.

## Online play with friends
1. Unzip the full server package on a computer with Node.js 20+.
2. In the unzipped folder, run `npm start` (no dependency install required).
3. Open `http://localhost:3000` on that computer. For friends outside your local network, deploy this **Node web service** to a hosting provider, with HTTPS and persistent disk storage. Static hosts such as Netlify Drop cannot run this server. The server listens on `PORT` (default 3000); set `DATA_DIR` to a persistent directory. A Dockerfile is included for a compatible container host. Run a single server instance (file-based state).
4. Select Create online league. Use League room / Share invite to send the hosted URL or six-character code. Friends open the same hosted site, enter a name and code, then join. Unclaimed teams are controlled by CPU managers. Invite friends before drafting if they want to select all their players.
5. The commissioner can finish the draft, clear waivers, and advance weeks. Each manager can set a lineup, submit private FAAB bids, and trade with other managers. Mark ready in the room before each simulation. The commissioner can override readiness.
6. On iPhone Safari, Share > Add to Home Screen after opening the hosted URL.

## Persistence / limitations
The server saves league state and hashed manager tokens in DATA_DIR. Keep this directory persistent and back it up. Manager access uses a random bearer token saved in browser local storage; keep the same browser/profile and don't clear its website data. There is no account recovery or multi-device account system in this build. Anyone with the invite code can claim an open seat, so share privately. Use HTTPS for real remote play. This is a small private-league prototype, not audited production authentication; public hosting should add rate limiting and account management. The app polls for updates every 2.5 seconds and uses revision checks to avoid stale writes. The commissioner advances the league manually, rather than an automated calendar schedule.

## Test scope
Local HTTP API tests exercised two managers joining, draft turns and CPU picks, auto-draft, commissioner restrictions, blind FAAB bids, claim resolution, human trade acceptance, lineup optimization, readiness, synchronized results, and an entire 17-week season. Mobile browser navigation was blocked by the test environment, so native Safari and remote image loading have not been verified.
