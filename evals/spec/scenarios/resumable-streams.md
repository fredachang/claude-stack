/spec Implement resumable streams for our AI chatbot with pub/sub. Examine the pros and cons of different providers, recommend one and spec it out.

## The app today

Treat this section as the result of `analyze`. There is no repo to read.

- **Stack.** Next.js App Router on Vercel, Vercel AI SDK, Postgres with Drizzle.
- **Data.** Table `chats` (`id`, `user_id`, `title`, `created_at`). Table `messages` (`id`, `chat_id`, `role`, `parts`, `created_at`).
- **Send.** `POST /api/chat` saves the user message, then calls `streamText` with `abortSignal: req.signal`. `onFinish` saves the assistant message.
- **Client.** The chat page loads the messages on the server and uses `useChat`. The stop button calls `stop()`.
- **Auth.** Each user can read only their own chats.
- **Infrastructure.** There is no Redis, queue or realtime service.

## The problem

If a user reloads the page or loses the connection during an answer, the answer is lost.
