---
name: nakama
description: >-
  This skill should be used when the user asks about "Nakama", "Heroic Labs",
  "Nakama server", "Nakama multiplayer", "Nakama authoritative match",
  "Nakama match handler", "Nakama matchmaker", "Nakama match listing",
  "Nakama Godot client", "Nakama Unity client", "Nakama JavaScript client",
  "Nakama TypeScript runtime", "Nakama Go runtime", "Nakama Lua runtime",
  "Nakama RPC", "Nakama hooks", "Nakama authentication", "Nakama sessions",
  "Nakama leaderboards", "Nakama tournaments", "Nakama storage",
  "Nakama friends", "Nakama groups", "Nakama chat", "Nakama parties",
  "Nakama in-app purchase validation", "Nakama Docker",
  "Nakama configuration", "Nakama console", or any topic related to building
  game backends, realtime multiplayer, or social features with the Nakama
  open-source game server.
version: 0.1.0
---

# Nakama Documentation

Index of the official Nakama documentation at https://heroiclabs.com/docs/nakama/, auto-generated daily from https://heroiclabs.com/docs/llms.txt.

This skill does not copy the docs. Heroic Labs publishes every page as Markdown at `<page URL>/llm.md`, and this skill tells you which page to fetch. `references/pages.md` lists every Nakama page with its link. `references/.index-version` gives the latest Nakama server release.

## How to Use

1. Identify the topic from the user's question. Pick the page from the tables below, or search `references/pages.md` for the full list.
2. Fetch the page's `llm.md` URL and base the answer on it.
3. Server code runs in one of three runtimes: Go, TypeScript (JavaScript) or Lua. Pages show the same example in each. Use the runtime of the user's project, and ask if it is unknown.
4. The TypeScript runtime runs on the goja VM and supports ES5 only. Compile with `"target": "es5"` and an `outFile`, and bundle npm packages with Rollup (see the TypeScript runtime page).
5. For realtime multiplayer, choose between client-relayed and server-authoritative matches first. Competitive games need authoritative matches so clients cannot cheat.
6. The docs track the latest server release in `references/.index-version`. If the user runs an older server, check the release notes page before using a newer API.

## Key Pages

### Getting Started

| Topic | Page |
|-------|------|
| Install with Docker Compose | https://heroiclabs.com/docs/nakama/getting-started/install/docker/llm.md |
| Configuration (all flags and YAML keys) | https://heroiclabs.com/docs/nakama/getting-started/configuration/llm.md |
| Docker configuration | https://heroiclabs.com/docs/nakama/getting-started/configuration/docker-configuration/llm.md |
| Nakama Console | https://heroiclabs.com/docs/nakama/getting-started/console/llm.md |
| Architecture overview | https://heroiclabs.com/docs/nakama/getting-started/architecture/llm.md |
| Upgrading | https://heroiclabs.com/docs/nakama/getting-started/upgrade/llm.md |
| Release notes | https://heroiclabs.com/docs/nakama/getting-started/release-notes/llm.md |

### Multiplayer

| Topic | Page |
|-------|------|
| Multiplayer engine overview | https://heroiclabs.com/docs/nakama/concepts/multiplayer/llm.md |
| Client-relayed multiplayer | https://heroiclabs.com/docs/nakama/concepts/multiplayer/relayed/llm.md |
| Authoritative multiplayer (match handlers, tick rate, labels) | https://heroiclabs.com/docs/nakama/concepts/multiplayer/authoritative/llm.md |
| Matchmaker | https://heroiclabs.com/docs/nakama/concepts/multiplayer/matchmaker/llm.md |
| Match listing | https://heroiclabs.com/docs/nakama/concepts/multiplayer/match-listing/llm.md |
| Query syntax (matchmaker and labels) | https://heroiclabs.com/docs/nakama/concepts/multiplayer/query-syntax/llm.md |
| Session-based multiplayer (dedicated game servers) | https://heroiclabs.com/docs/nakama/concepts/multiplayer/session-based/llm.md |
| Lobby system guide | https://heroiclabs.com/docs/nakama/guides/concepts/lobby/llm.md |
| Skill-based matchmaking guide | https://heroiclabs.com/docs/nakama/guides/concepts/skill-based-matchmaking/llm.md |
| Parties | https://heroiclabs.com/docs/nakama/concepts/parties/llm.md |
| Headless game servers talking to Nakama | https://heroiclabs.com/docs/nakama/guides/concepts/headless-server-auth/llm.md |

### Server Framework

| Topic | Page |
|-------|------|
| Introduction (RPCs, modules) | https://heroiclabs.com/docs/nakama/server-framework/introduction/llm.md |
| TypeScript runtime setup | https://heroiclabs.com/docs/nakama/server-framework/typescript-runtime/llm.md |
| TypeScript function reference | https://heroiclabs.com/docs/nakama/server-framework/typescript-runtime/function-reference/llm.md |
| TypeScript match handler API | https://heroiclabs.com/docs/nakama/server-framework/typescript-runtime/function-reference/match-handler/llm.md |
| TypeScript match runtime API (dispatcher) | https://heroiclabs.com/docs/nakama/server-framework/typescript-runtime/function-reference/match-runtime/llm.md |
| Go runtime setup | https://heroiclabs.com/docs/nakama/server-framework/go-runtime/llm.md |
| Go function reference | https://heroiclabs.com/docs/nakama/server-framework/go-runtime/function-reference/llm.md |
| Lua runtime setup | https://heroiclabs.com/docs/nakama/server-framework/lua-runtime/llm.md |
| Lua function reference | https://heroiclabs.com/docs/nakama/server-framework/lua-runtime/function-reference/llm.md |
| Before and after hooks | https://heroiclabs.com/docs/nakama/server-framework/introduction/hooks/llm.md |
| Runtime context | https://heroiclabs.com/docs/nakama/server-framework/introduction/runtime-context/llm.md |
| Best practices | https://heroiclabs.com/docs/nakama/server-framework/introduction/best-practices/llm.md |
| Streams | https://heroiclabs.com/docs/nakama/server-framework/streams/llm.md |
| Error reference | https://heroiclabs.com/docs/nakama/server-framework/errors/llm.md |
| Testing TypeScript code with Jest | https://heroiclabs.com/docs/nakama/guides/server-framework/typescript-testing/llm.md |

### Client Libraries

| Topic | Page |
|-------|------|
| All client libraries | https://heroiclabs.com/docs/nakama/client-libraries/llm.md |
| Godot 4 | https://heroiclabs.com/docs/nakama/client-libraries/godot/llm.md |
| Godot 3 | https://heroiclabs.com/docs/nakama/client-libraries/godot-3/llm.md |
| Unity / .NET | https://heroiclabs.com/docs/nakama/client-libraries/unity/llm.md |
| Unreal | https://heroiclabs.com/docs/nakama/client-libraries/unreal/llm.md |
| JavaScript | https://heroiclabs.com/docs/nakama/client-libraries/javascript/llm.md |
| Godot multiplayer tutorial (Fish Game) | https://heroiclabs.com/docs/nakama/tutorials/godot/fishgame/llm.md |

### Players and Social

| Topic | Page |
|-------|------|
| Authentication | https://heroiclabs.com/docs/nakama/concepts/authentication/llm.md |
| Sessions | https://heroiclabs.com/docs/nakama/concepts/session/llm.md |
| Session management (refresh, expiry) | https://heroiclabs.com/docs/nakama/concepts/session/management/llm.md |
| User accounts | https://heroiclabs.com/docs/nakama/concepts/user-accounts/llm.md |
| Friends | https://heroiclabs.com/docs/nakama/concepts/friends/llm.md |
| Groups | https://heroiclabs.com/docs/nakama/concepts/groups/llm.md |
| Realtime chat | https://heroiclabs.com/docs/nakama/concepts/chat/llm.md |
| Status (online presence) | https://heroiclabs.com/docs/nakama/concepts/status/llm.md |
| Notifications | https://heroiclabs.com/docs/nakama/concepts/notifications/llm.md |
| Leaderboards | https://heroiclabs.com/docs/nakama/concepts/leaderboards/llm.md |
| Tournaments | https://heroiclabs.com/docs/nakama/concepts/tournaments/llm.md |
| Storage engine | https://heroiclabs.com/docs/nakama/concepts/storage/llm.md |
| Storage permissions | https://heroiclabs.com/docs/nakama/concepts/storage/permissions/llm.md |
| In-app purchase validation | https://heroiclabs.com/docs/nakama/concepts/iap-validation/llm.md |

### Operations

| Topic | Page |
|-------|------|
| Deploy on DigitalOcean | https://heroiclabs.com/docs/nakama/guides/deployment/digital-ocean/llm.md |
| Metrics | https://heroiclabs.com/docs/nakama/getting-started/metrics/llm.md |
| Benchmarks | https://heroiclabs.com/docs/nakama/getting-started/benchmarks/llm.md |
| Restrict access to Nakama APIs | https://heroiclabs.com/docs/nakama/guides/server-framework/guarding-apis/llm.md |

## Quick Reference

### Local server

Copy `docker-compose.yml` from the Docker Compose page above, then run `docker compose up`.

| Port | Use |
|------|-----|
| 7350 | Client API (HTTP and realtime socket) |
| 7351 | Nakama Console, default login `admin` / `password` |
| 7349 | gRPC API |

Before going live, change `socket.server_key` (default `defaultkey`), `session.encryption_key`, `session.refresh_encryption_key`, `runtime.http_key`, `console.password` and `console.signing_key`.

### Godot 4 client

Client repo: https://github.com/heroiclabs/nakama-godot. Add `addons/com.heroiclabs.nakama/Nakama.gd` as an autoload named `Nakama`.

```gdscript
var client := Nakama.create_client("defaultkey", "127.0.0.1", 7350, "http")
var socket: NakamaSocket
var current_match_id := ""

func connect_and_queue() -> void:
    var session: NakamaSession = await client.authenticate_device_async(OS.get_unique_id())
    if session.is_exception():
        push_error(session)
        return
    socket = Nakama.create_socket_from(client)
    await socket.connect_async(session)
    socket.received_matchmaker_matched.connect(_on_matchmaker_matched)
    socket.received_match_state.connect(_on_match_state)
    await socket.add_matchmaker_async("*", 2, 8)

func _on_matchmaker_matched(matched) -> void:
    var joined = await socket.join_matched_async(matched)
    current_match_id = joined.match_id

func send_position(pos: Vector2) -> void:
    await socket.send_match_state_async(current_match_id, 1, JSON.stringify({"x": pos.x, "y": pos.y}))

func _on_match_state(state) -> void:
    print(state.op_code, " ", state.data)
```

- Every async call returns an object with `is_exception()`; check it, since GDScript has no exceptions.
- The match ID field is `match_id`. Do not name a variable `match`: it is a GDScript keyword.
- On a phone, `127.0.0.1` is the phone itself. Use the server's LAN IP or domain.

### Authoritative match (TypeScript runtime)

```typescript
function matchmakerMatched(context: nkruntime.Context, logger: nkruntime.Logger, nk: nkruntime.Nakama, matches: nkruntime.MatchmakerResult[]): string {
    return nk.matchCreate("lobby", { invited: matches });
}

let InitModule: nkruntime.InitModule = function (ctx: nkruntime.Context, logger: nkruntime.Logger, nk: nkruntime.Nakama, initializer: nkruntime.Initializer) {
    initializer.registerMatch("lobby", {
        matchInit,
        matchJoinAttempt,
        matchJoin,
        matchLeave,
        matchLoop,
        matchSignal,
        matchTerminate
    });
    initializer.registerMatchmakerMatched(matchmakerMatched);
};
```

- All 7 match handler functions are required. Their signatures are on the TypeScript match handler API page.
- `matchInit` returns `{ state, tickRate, label }`. `matchLoop` runs `tickRate` times per second and must finish before the next tick. If ticks fall behind, the server tries to catch up; if too many fall behind, it ends the match.
- A handler that returns a null state ends the match. The server also ends it on graceful shutdown (after `matchTerminate`) and, when `match.max_empty_sec` is set, once the match has been empty that long.
- Build with `npx tsc` and point the server at the output: `runtime.js_entrypoint: "build/index.js"`.
