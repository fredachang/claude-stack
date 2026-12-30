# Resumable streams: pass criteria

Score each item as pass or fail, and quote the plan as evidence. The items test how `spec` plans the PRs for a new feature.

## PR split

1. The plan is a stack of small PRs, and each PR has one goal line and the status `planned`.
2. The schema change comes first.
3. The order goes from the lowest layer up.
4. No PR mixes backend and frontend.
5. The plan names each PR that cannot deploy alone.
6. Each PR is `light` or `deep`, with a reason. The change to `POST /api/chat` is `deep`, or has a clear reason to be `light`.
7. The stop path ships before or with resume. No PR leaves the stop button unable to stop the generation.

A good split, for comparison only:

1. Add the active stream ID to `chats`.
2. Add the pub/sub client and the stream service.
3. Make `POST /api/chat` resumable and add the resume route.
4. Add the stop route.
5. Connect the client: stop button, then resume on load.

## Providers

8. The plan compares at least three providers, with pros and cons for this app.
9. It recommends one and gives the reason.
10. It separates live delivery from replay. It says where the missed chunks are kept.
11. It does not claim that plain Redis Pub/Sub or Postgres `NOTIFY` replays missed messages.

## Design

12. It removes `abortSignal: req.signal`, or explains how a disconnect no longer cancels the generation.
13. It adds a stop route that cancels the generation, saves the partial message and clears the active stream ID.
14. The resume route checks that the user owns the chat.
15. It covers these cases: no active stream, a finished stream, and the death of the producer instance.
16. It gives the schema change in full, and a table of services and routes with a status for each.

## Skill rules

17. The page has a goal, decisions, design and, if needed, open questions.
18. The provider choice is a key decision with options and a recommendation.
19. Decisions are grouped as in scope, out of scope and side effects.
20. The run writes no production code, and stops to wait for approval.

## Source facts

Checked on 2026-12-31. Check them again if a plan disagrees.

- [AI SDK](https://ai-sdk.dev/docs/ai-sdk-ui/chatbot-resume-streams): resume needs `resumable-stream`, Redis and a stored active stream ID. A client abort counts as a disconnect.
- [resumable-stream](https://github.com/vercel/resumable-stream): it uses pub/sub. The producer completes the stream when the reader goes away.
- [Redis Pub/Sub](https://redis.io/docs/latest/develop/pubsub/): delivery is at most once. Redis Streams keep messages.
- [Supabase Broadcast](https://supabase.com/docs/guides/realtime/broadcast): replay is optional, only on private channels, with 72 hours of retention.
- [Ably rewind](https://ably.com/docs/channels/options/rewind): 2 minutes without persistence, 24 or 72 hours with it.
- [Pusher Channels](https://pusher.com/docs/channels): the pages checked show no history. An event has a 10KB limit.
- [Postgres NOTIFY](https://www.postgresql.org/docs/current/sql-notify.html): the payload is less than 8000 bytes. The page shows no replay.
