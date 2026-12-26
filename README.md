# x

X's API v2 as one typed interface: each call is one value, printed as a request and read back.

Class: composition.

## Install

- `.package(url: "https://github.com/rule-interfaces/x", branch: "main")`
- `.product(name: "X", package: "x")`
- `.product(name: "X HTTP Client", package: "x")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "X Test Support", package: "x")`

## Products

- `X` (library)
- `X HTTP Client` (library)
- `X Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### X

- `X.API` (typealias)
- `X.Consent` (struct)
- `X.Path` (struct)
- `X.Path.Account` (struct)
- `X.Path.AccountActivity` (struct)
- `X.Path.AccountActivity.Subscriptions` (struct)
- `X.Path.AccountActivity.Subscriptions.Count` (struct)
- `X.Path.AccountActivity.Webhook` (struct)
- `X.Path.AccountActivity.Webhook.Subscriptions` (struct)
- `X.Path.AccountActivity.Webhook.Subscriptions.All` (struct)
- `X.Path.AccountActivity.Webhook.Subscriptions.All.List` (struct)
- `X.Path.AccountActivity.Webhook.User` (struct)
- `X.Path.AccountActivity.Webhook.User.All` (struct)
- `X.Path.AccountActivity.Webhooks` (struct)
- `X.Path.Activity` (struct)
- `X.Path.Activity.Stream` (struct)
- `X.Path.Activity.Subscription` (struct)
- `X.Path.Activity.Subscriptions` (struct)
- `X.Path.Article` (struct)
- `X.Path.Articles` (struct)
- `X.Path.Articles.Draft` (struct)
- `X.Path.Bots` (struct)
- `X.Path.Bots.Item` (struct)
- `X.Path.Bots.Item.Token` (struct)
- `X.Path.Broadcasts` (struct)
- `X.Path.Broadcasts.Categories` (struct)
- `X.Path.Broadcasts.Chat` (struct)
- `X.Path.Broadcasts.Chat.Moderators` (struct)
- `X.Path.Broadcasts.Chat.Moderators.Item` (struct)
- `X.Path.Broadcasts.Chat.Mutes` (struct)
- `X.Path.Broadcasts.Chat.Mutes.Item` (struct)
- `X.Path.Broadcasts.Item` (struct)
- `X.Path.Broadcasts.Item.Chat` (struct)
- `X.Path.Broadcasts.Item.Chat.Mutes` (struct)
- `X.Path.Broadcasts.Item.Chat.User` (struct)
- `X.Path.Broadcasts.Item.Cohosts` (struct)
- `X.Path.Broadcasts.Item.Message` (struct)
- `X.Path.Broadcasts.Item.State` (struct)
- `X.Path.Broadcasts.Item.User` (struct)
- `X.Path.Broadcasts.Scheduled` (struct)
- `X.Path.Broadcasts.Scheduled.Item` (struct)
- `X.Path.Calls` (struct)
- `X.Path.Calls.Calendar` (struct)
- `X.Path.Calls.Calendar.Link` (struct)
- `X.Path.Calls.Calendar.Links` (struct)
- `X.Path.Calls.Item` (struct)
- `X.Path.Calls.Scheduled` (struct)
- `X.Path.Calls.Scheduled.Item` (struct)
- `X.Path.Chat` (struct)
- `X.Path.Chat.Conversations` (struct)
- `X.Path.Chat.Conversations.Group` (struct)
- `X.Path.Chat.Conversations.Group.Initialize` (struct)
- `X.Path.Chat.Conversations.Item` (struct)
- `X.Path.Chat.Conversations.Item.AdminRequests` (struct)
- `X.Path.Chat.Conversations.Item.AdminSettings` (struct)
- `X.Path.Chat.Conversations.Item.Admins` (struct)
- `X.Path.Chat.Conversations.Item.Admins.Remove` (struct)
- `X.Path.Chat.Conversations.Item.Archive` (struct)
- `X.Path.Chat.Conversations.Item.Events` (struct)
- `X.Path.Chat.Conversations.Item.Invite` (struct)
- `X.Path.Chat.Conversations.Item.Invite.Disable` (struct)
- `X.Path.Chat.Conversations.Item.Invites` (struct)
- `X.Path.Chat.Conversations.Item.JoinRequests` (struct)
- `X.Path.Chat.Conversations.Item.JoinRequests.Reject` (struct)
- `X.Path.Chat.Conversations.Item.Keys` (struct)
- `X.Path.Chat.Conversations.Item.Members` (struct)
- `X.Path.Chat.Conversations.Item.Members.Remove` (struct)
- `X.Path.Chat.Conversations.Item.MessageTtl` (struct)
- `X.Path.Chat.Conversations.Item.MessageTtl.Remove` (struct)
- `X.Path.Chat.Conversations.Item.Messages` (struct)
- `X.Path.Chat.Conversations.Item.Messages.Delete` (struct)
- `X.Path.Chat.Conversations.Item.PinnedMessages` (struct)
- `X.Path.Chat.Conversations.Item.ScreenCapture` (struct)
- `X.Path.Chat.Conversations.Item.Token` (struct)
- `X.Path.Chat.Conversations.Item.User` (struct)
- `X.Path.Chat.Media` (struct)
- `X.Path.Chat.Media.Upload` (struct)
- `X.Path.Chat.Media.Upload.Initialize` (struct)
- `X.Path.Chat.Media.Upload.Item` (struct)
- `X.Path.Chat.MediaHashKey` (struct)
- `X.Path.Chat.MessageRequests` (struct)
- `X.Path.Chat.MessageRequests.Item` (struct)
- `X.Path.Chat.Settings` (struct)
- `X.Path.Communities` (struct)
- `X.Path.Communities.Item` (struct)
- `X.Path.Communities.Search` (struct)
- `X.Path.Compliance` (struct)
- `X.Path.Compliance.Jobs` (struct)
- `X.Path.Compliance.Jobs.Item` (struct)
- `X.Path.Compliance.Jobs.Item.Download` (struct)
- `X.Path.Compliance.Jobs.Item.Upload` (struct)
- `X.Path.Connections` (struct)
- `X.Path.Connections.All` (struct)
- `X.Path.DmConversation` (struct)
- `X.Path.DmConversations` (struct)
- `X.Path.DmConversations.Item` (struct)
- `X.Path.DmConversations.Item.DmEvents` (struct)
- `X.Path.DmConversations.Media` (struct)
- `X.Path.DmConversations.Participant` (struct)
- `X.Path.DmConversations.Participant.DmEvents` (struct)
- `X.Path.DmConversations.Resource` (struct)
- `X.Path.DmConversations.With` (struct)
- `X.Path.DmEvents` (struct)
- `X.Path.Endpoint` (struct)
- `X.Path.Event` (struct)
- `X.Path.Likes` (struct)
- `X.Path.Likes.Compliance` (struct)
- `X.Path.Likes.Compliance.Stream` (struct)
- `X.Path.Likes.Firehose` (struct)
- `X.Path.Likes.Firehose.Stream` (struct)
- `X.Path.Likes.Sample10` (struct)
- `X.Path.Likes.Sample10.Stream` (struct)
- `X.Path.Lists` (struct)
- `X.Path.Lists.Item` (struct)
- `X.Path.Lists.Item.Followers` (struct)
- `X.Path.Lists.Item.Members` (struct)
- `X.Path.Lists.Item.Tweets` (struct)
- `X.Path.Lists.Item.User` (struct)
- `X.Path.Media` (struct)
- `X.Path.Media.Amplify` (struct)
- `X.Path.Media.Amplify.Posts` (struct)
- `X.Path.Media.Amplify.Program` (struct)
- `X.Path.Media.Amplify.Program.Posts` (struct)
- `X.Path.Media.Amplify.Programs` (struct)
- `X.Path.Media.Analytics` (struct)
- `X.Path.Media.Library` (struct)
- `X.Path.Media.Library.Categories` (struct)
- `X.Path.Media.MediaKey` (struct)
- `X.Path.Media.Metadata` (struct)
- `X.Path.Media.Subtitles` (struct)
- `X.Path.Media.Upload` (struct)
- `X.Path.Media.Upload.Initialize` (struct)
- `X.Path.Media.Upload.Item` (struct)
- `X.Path.MediaKey` (struct)
- `X.Path.News` (struct)
- `X.Path.News.Item` (struct)
- `X.Path.News.Search` (struct)
- `X.Path.Notes` (struct)
- `X.Path.Notes.Evaluate` (struct)
- `X.Path.Notes.Item` (struct)
- `X.Path.Notes.Quota` (struct)
- `X.Path.Notes.Search` (struct)
- `X.Path.Notes.Search.NotesWritten` (struct)
- `X.Path.Notes.Search.PostsEligibleForNotes` (struct)
- `X.Path.OpenapiJson` (struct)
- `X.Path.Posts` (struct)
- `X.Path.Posts.Drafts` (struct)
- `X.Path.Posts.Drafts.Item` (struct)
- `X.Path.Region` (struct)
- `X.Path.SourceUser` (struct)
- `X.Path.SourceUser.Blocking` (struct)
- `X.Path.SourceUser.Blocking.Item` (struct)
- `X.Path.SourceUser.Following` (struct)
- `X.Path.SourceUser.Following.Item` (struct)
- `X.Path.SourceUser.Muting` (struct)
- `X.Path.SourceUser.Muting.Item` (struct)
- `X.Path.Sources` (struct)
- `X.Path.Sources.Item` (struct)
- `X.Path.Sources.Item.StreamKey` (struct)
- `X.Path.Spaces` (struct)
- `X.Path.Spaces.By` (struct)
- `X.Path.Spaces.By.CreatorIds` (struct)
- `X.Path.Spaces.Item` (struct)
- `X.Path.Spaces.Item.Buyers` (struct)
- `X.Path.Spaces.Item.Tweets` (struct)
- `X.Path.Spaces.Search` (struct)
- `X.Path.Trends` (struct)
- `X.Path.Trends.By` (struct)
- `X.Path.Trends.By.Woeid` (struct)
- `X.Path.Trends.By.WoeidStep` (struct)
- `X.Path.Trends.Locations` (struct)
- `X.Path.Tweet` (struct)
- `X.Path.Tweet.Hidden` (struct)
- `X.Path.Tweets` (struct)
- `X.Path.Tweets.Analytics` (struct)
- `X.Path.Tweets.Compliance` (struct)
- `X.Path.Tweets.Compliance.Stream` (struct)
- `X.Path.Tweets.Counts` (struct)
- `X.Path.Tweets.Counts.All` (struct)
- `X.Path.Tweets.Counts.Recent` (struct)
- `X.Path.Tweets.Firehose` (struct)
- `X.Path.Tweets.Firehose.Stream` (struct)
- `X.Path.Tweets.Firehose.Stream.Lang` (struct)
- `X.Path.Tweets.Firehose.Stream.Lang.En` (struct)
- `X.Path.Tweets.Firehose.Stream.Lang.Ja` (struct)
- `X.Path.Tweets.Firehose.Stream.Lang.Ko` (struct)
- `X.Path.Tweets.Firehose.Stream.Lang.Pt` (struct)
- `X.Path.Tweets.Item` (struct)
- `X.Path.Tweets.Item.LikingUsers` (struct)
- `X.Path.Tweets.Item.QuoteTweets` (struct)
- `X.Path.Tweets.Item.RetweetedBy` (struct)
- `X.Path.Tweets.Item.Retweets` (struct)
- `X.Path.Tweets.Label` (struct)
- `X.Path.Tweets.Label.Stream` (struct)
- `X.Path.Tweets.Sample` (struct)
- `X.Path.Tweets.Sample.Stream` (struct)
- `X.Path.Tweets.Sample10` (struct)
- `X.Path.Tweets.Sample10.Stream` (struct)
- `X.Path.Tweets.Search` (struct)
- `X.Path.Tweets.Search.All` (struct)
- `X.Path.Tweets.Search.Recent` (struct)
- `X.Path.Tweets.Search.Stream` (struct)
- `X.Path.Tweets.Search.Stream.Rules` (struct)
- `X.Path.Tweets.Search.Stream.Rules.Counts` (struct)
- `X.Path.Tweets.Search.Webhook` (struct)
- `X.Path.Tweets.Search.Webhooks` (struct)
- `X.Path.Usage` (struct)
- `X.Path.Usage.Credits` (struct)
- `X.Path.Usage.Tweets` (struct)
- `X.Path.Users` (struct)
- `X.Path.Users.By` (struct)
- `X.Path.Users.By.Username` (struct)
- `X.Path.Users.By.Username.Item` (struct)
- `X.Path.Users.Compliance` (struct)
- `X.Path.Users.Compliance.Stream` (struct)
- `X.Path.Users.Item` (struct)
- `X.Path.Users.Item.Affiliates` (struct)
- `X.Path.Users.Item.Blocking` (struct)
- `X.Path.Users.Item.Bookmarks` (struct)
- `X.Path.Users.Item.Bookmarks.Folder` (struct)
- `X.Path.Users.Item.Bookmarks.Folders` (struct)
- `X.Path.Users.Item.Bookmarks.Item` (struct)
- `X.Path.Users.Item.Broadcast` (struct)
- `X.Path.Users.Item.Broadcast.State` (struct)
- `X.Path.Users.Item.Broadcasts` (struct)
- `X.Path.Users.Item.Dm` (struct)
- `X.Path.Users.Item.Dm.Block` (struct)
- `X.Path.Users.Item.Dm.Unblock` (struct)
- `X.Path.Users.Item.FollowedLists` (struct)
- `X.Path.Users.Item.FollowedLists.Item` (struct)
- `X.Path.Users.Item.Followers` (struct)
- `X.Path.Users.Item.Following` (struct)
- `X.Path.Users.Item.LikedTweets` (struct)
- `X.Path.Users.Item.Likes` (struct)
- `X.Path.Users.Item.Likes.Item` (struct)
- `X.Path.Users.Item.ListMemberships` (struct)
- `X.Path.Users.Item.Mentions` (struct)
- `X.Path.Users.Item.Muting` (struct)
- `X.Path.Users.Item.OwnedLists` (struct)
- `X.Path.Users.Item.PinnedLists` (struct)
- `X.Path.Users.Item.PinnedLists.Item` (struct)
- `X.Path.Users.Item.PublicKeys` (struct)
- `X.Path.Users.Item.Retweets` (struct)
- `X.Path.Users.Item.Source` (struct)
- `X.Path.Users.Item.SourceTweet` (struct)
- `X.Path.Users.Item.Sources` (struct)
- `X.Path.Users.Item.Timelines` (struct)
- `X.Path.Users.Item.Timelines.ReverseChronological` (struct)
- `X.Path.Users.Item.Tweets` (struct)
- `X.Path.Users.Me` (struct)
- `X.Path.Users.Me.Followers` (struct)
- `X.Path.Users.Me.Following` (struct)
- `X.Path.Users.PersonalizedTrends` (struct)
- `X.Path.Users.PublicKeys` (struct)
- `X.Path.Users.RepostsOfMe` (struct)
- `X.Path.Users.Search` (struct)
- `X.Path.Webhook` (struct)
- `X.Path.Webhooks` (struct)
- `X.Path.Webhooks.Replay` (struct)
- `X.Token` (struct)
- `X.Token.Grant` (enum)
- `X.Token.Request` (struct)
- `X.Tokens` (struct)
- `X.Tokens.Interface` (protocol)
- `XContracts` (enum)
- `XContracts.API` (struct)
- `XContracts.API.Account` (typealias)
- `XContracts.API.AccountActivity` (typealias)
- `XContracts.API.Activity` (typealias)
- `XContracts.API.Articles` (typealias)
- `XContracts.API.Bots` (typealias)
- `XContracts.API.Broadcasts` (typealias)
- `XContracts.API.Calls` (typealias)
- `XContracts.API.Chat` (typealias)
- `XContracts.API.Communities` (typealias)
- `XContracts.API.Compliance` (typealias)
- `XContracts.API.Connections` (typealias)
- `XContracts.API.DmConversations` (typealias)
- `XContracts.API.DmEvents` (typealias)
- `XContracts.API.Interface` (protocol)
- `XContracts.API.Likes` (typealias)
- `XContracts.API.Lists` (typealias)
- `XContracts.API.Media` (typealias)
- `XContracts.API.News` (typealias)
- `XContracts.API.Notes` (typealias)
- `XContracts.API.OpenapiJson` (typealias)
- `XContracts.API.Posts` (typealias)
- `XContracts.API.Region` (typealias)
- `XContracts.API.Sources` (typealias)
- `XContracts.API.Spaces` (typealias)
- `XContracts.API.Trends` (typealias)
- `XContracts.API.Tweets` (typealias)
- `XContracts.API.Usage` (typealias)
- `XContracts.API.Users` (typealias)
- `XContracts.API.Webhooks` (typealias)

## Operations

### `X.Tokens`

- `create(_:)`: `POST /`

### `XContracts1.Account`

- `get()`: `GET /`
- `create(_:)`: `POST /`

### `XContracts1.AccountActivity.Subscriptions.Count`

- `get()`: `GET /`

### `XContracts1.AccountActivity.Webhooks.Subscriptions.All`

- `get(webhookId:)`: `GET /`
- `create(webhookId:_:)`: `POST /`
- `delete(webhookId:userId:)`: `DELETE /`

### `XContracts1.AccountActivity.Webhooks.Subscriptions.All.List`

- `get(webhookId:)`: `GET /`

### `XContracts1.Activity.Stream`

- `get(_:)`: `GET /`

### `XContracts1.Activity.Subscriptions`

- `get(_:)`: `GET /`
- `create(_:)`: `POST /`
- `delete(_:)`
- `replace(subscriptionId:_:)`: `PUT /`
- `delete(subscriptionId:)`

### `XContracts1.Articles`

- `publish(articleId:)`: `POST /`

### `XContracts1.Articles.Draft`

- `create(_:)`: `POST /`

### `XContracts1.Bots`

- `get(_:)`: `GET /`
- `create(_:)`: `POST /`
- `replace(id:_:)`: `PUT /`
- `delete(id:)`: `DELETE /`

### `XContracts1.Bots.Token`

- `create(id:_:)`: `POST /`
- `delete(id:)`: `DELETE /`

### `XContracts1.Broadcasts`

- `get(_:)`
- `create(_:)`: `POST /`
- `get(id:_:)`
- `replace(id:_:)`: `PUT /`
- `delete(id:)`: `DELETE /`

### `XContracts1.Broadcasts.Categories`

- `get()`: `GET /`

### `XContracts1.Broadcasts.Chat`

- `get(id:_:)`: `GET /`
- `create(id:_:)`: `POST /`
- `delete(id:messageId:)`: `DELETE /`

### `XContracts1.Broadcasts.Chat.Moderators`

- `get(_:)`: `GET /`
- `create(_:)`: `POST /`
- `delete(userId:)`: `DELETE /`

### `XContracts1.Broadcasts.Chat.Mutes`

- `get(_:)`: `GET /`
- `create(_:)`
- `delete(userId:_:)`
- `create(id:_:)`
- `delete(id:userId:)`

### `XContracts1.Broadcasts.Cohosts`

- `get(id:_:)`: `GET /`
- `create(id:_:)`: `POST /`
- `replace(id:userId:_:)`: `PUT /`
- `delete(id:userId:)`: `DELETE /`

### `XContracts1.Broadcasts.Scheduled`

- `get(_:)`
- `create(_:)`: `POST /`
- `get(id:)`
- `replace(id:_:)`: `PUT /`
- `delete(id:_:)`: `DELETE /`
- `live(id:)`: `POST /`

### `XContracts1.Broadcasts.State`

- `replace(id:_:)`: `PUT /`

### `XContracts1.Calls`

- `create(_:)`: `POST /`
- `get(id:_:)`: `GET /`
- `join(id:_:)`: `POST /`
- `leave(id:_:)`: `POST /`

### `XContracts1.Calls.Calendar.Link`

- `create(_:)`: `POST /`
- `delete(_:)`: `DELETE /`

### `XContracts1.Calls.Calendar.Links`

- `get()`: `GET /`

### `XContracts1.Calls.Scheduled`

- `get(_:)`
- `create(_:)`: `POST /`
- `get(id:_:)`
- `replace(id:_:)`: `PUT /`
- `delete(id:_:)`: `DELETE /`
- `rsvp(id:_:)`: `POST /`

### `XContracts1.Chat.Conversations`

- `get(_:)`
- `get(id:_:)`
- `replace(id:_:)`: `PUT /`
- `delete(id:_:)`: `DELETE /`
- `deleteId(id:_:)`: `POST /`
- `mute(id:_:)`: `POST /`
- `read(id:_:)`: `POST /`
- `typing(id:)`: `POST /`
- `unarchive(id:_:)`: `POST /`
- `unmute(id:_:)`: `POST /`
- `unread(id:)`: `POST /`

### `XContracts1.Chat.Conversations.AdminRequests`

- `get(id:_:)`: `GET /`
- `create(id:_:)`: `POST /`
- `approve(id:userId:_:)`: `POST /`
- `reject(id:userId:_:)`: `POST /`

### `XContracts1.Chat.Conversations.AdminSettings`

- `replace(id:_:)`: `PUT /`

### `XContracts1.Chat.Conversations.Admins`

- `add(id:_:)`: `POST /`

### `XContracts1.Chat.Conversations.Admins.Remove`

- `create(id:_:)`: `POST /`

### `XContracts1.Chat.Conversations.Archive`

- `create(id:_:)`: `POST /`
- `delete(id:_:)`: `DELETE /`

### `XContracts1.Chat.Conversations.Events`

- `get(id:_:)`: `GET /`

### `XContracts1.Chat.Conversations.Group`

- `create(_:)`: `POST /`

### `XContracts1.Chat.Conversations.Group.Initialize`

- `create()`: `POST /`

### `XContracts1.Chat.Conversations.Invite`

- `create(id:_:)`: `POST /`

### `XContracts1.Chat.Conversations.Invite.Disable`

- `create(id:_:)`: `POST /`

### `XContracts1.Chat.Conversations.Invites`

- `get(id:token:_:)`: `GET /`

### `XContracts1.Chat.Conversations.JoinRequests`

- `accept(id:_:)`: `POST /`

### `XContracts1.Chat.Conversations.JoinRequests.Reject`

- `create(id:_:)`: `POST /`

### `XContracts1.Chat.Conversations.Keys`

- `get(id:_:)`: `GET /`
- `create(id:_:)`: `POST /`

### `XContracts1.Chat.Conversations.Members`

- `add(id:_:)`: `POST /`

### `XContracts1.Chat.Conversations.Members.Remove`

- `create(id:_:)`: `POST /`

### `XContracts1.Chat.Conversations.MessageTtl`

- `replace(id:_:)`: `PUT /`

### `XContracts1.Chat.Conversations.MessageTtl.Remove`

- `create(id:_:)`: `POST /`

### `XContracts1.Chat.Conversations.Messages`

- `send(id:_:)`: `POST /`

### `XContracts1.Chat.Conversations.Messages.Delete`

- `create(id:_:)`: `POST /`

### `XContracts1.Chat.Conversations.PinnedMessages`

- `get(id:_:)`: `GET /`

### `XContracts1.Chat.Conversations.ScreenCapture`

- `replace(id:_:)`: `PUT /`

### `XContracts1.Chat.Media`

- `get(id:mediaHashKey:)`: `GET /`

### `XContracts1.Chat.Media.Upload`

- `append(id:_:)`: `POST /`
- `finalize(id:_:)`: `POST /`

### `XContracts1.Chat.Media.Upload.Initialize`

- `create(_:)`: `POST /`

### `XContracts1.Chat.MessageRequests`

- `get(_:)`
- `get(id:_:)`
- `accept(id:)`: `POST /`

### `XContracts1.Chat.Settings`

- `get(_:)`: `GET /`
- `replace(_:)`: `PUT /`

### `XContracts2.Communities`

- `get(id:_:)`: `GET /`

### `XContracts2.Communities.Search`

- `get(_:)`: `GET /`

### `XContracts2.Compliance.Jobs`

- `get(_:)`
- `create(_:_:)`: `POST /`
- `get(id:_:)`
- `delete(id:_:)`: `DELETE /`

### `XContracts2.Compliance.Jobs.Download`

- `get(id:_:)`: `GET /`

### `XContracts2.Compliance.Jobs.Upload`

- `replace(id:_:_:)`: `PUT /`

### `XContracts2.Connections`

- `get(_:)`: `GET /`
- `delete(_:)`
- `delete(endpointId:)`

### `XContracts2.Connections.All`

- `delete()`: `DELETE /`

### `XContracts2.DmConversations`

- `create(_:)`: `POST /`
- `messages(dmConversationId:_:)`: `POST /`

### `XContracts2.DmConversations.DmEvents`

- `get(id:_:)`: `GET /`

### `XContracts2.DmConversations.Media`

- `get(dmId:mediaId:resourceId:)`: `GET /`

### `XContracts2.DmConversations.With`

- `messages(participantId:_:)`: `POST /`

### `XContracts2.DmConversations.With.DmEvents`

- `get(participantId:_:)`: `GET /`

### `XContracts2.DmEvents`

- `get(_:)`
- `get(eventId:_:)`
- `delete(eventId:)`: `DELETE /`

### `XContracts2.Likes.Compliance.Stream`

- `get(_:)`: `GET /`

### `XContracts2.Likes.Firehose.Stream`

- `get(_:)`: `GET /`

### `XContracts2.Likes.Sample10.Stream`

- `get(_:)`: `GET /`

### `XContracts2.Lists`

- `create(_:_:)`: `POST /`
- `get(id:_:)`: `GET /`
- `replace(id:_:)`: `PUT /`
- `delete(id:)`: `DELETE /`

### `XContracts2.Lists.Followers`

- `get(id:_:)`: `GET /`

### `XContracts2.Lists.Members`

- `get(id:_:)`: `GET /`
- `create(id:_:)`: `POST /`
- `delete(id:userId:)`: `DELETE /`

### `XContracts2.Lists.Tweets`

- `get(id:_:)`: `GET /`

### `XContracts2.Media`

- `get(_:)`
- `get(mediaKey:_:)`

### `XContracts2.Media.Amplify.Posts`

- `create(_:)`: `POST /`

### `XContracts2.Media.Amplify.Programs`

- `get()`: `GET /`
- `get(programId:)`: `GET /`

### `XContracts2.Media.Amplify.Programs.Posts`

- `get(programId:)`: `GET /`

### `XContracts2.Media.Analytics`

- `get(_:)`: `GET /`

### `XContracts2.Media.Library`

- `create(_:)`: `POST /`
- `replace(mediaKey:_:)`: `PUT /`
- `delete(mediaKey:)`: `DELETE /`

### `XContracts2.Media.Library.Categories`

- `get(_:)`: `GET /`

### `XContracts2.Media.Metadata`

- `create(_:)`: `POST /`

### `XContracts2.Media.Subtitles`

- `create(_:)`: `POST /`
- `delete(_:)`: `DELETE /`

### `XContracts2.Media.Upload`

- `get(_:)`: `GET /`
- `create(_:)`: `POST /`
- `append(id:_:)`: `POST /`
- `finalize(id:)`: `POST /`

### `XContracts2.Media.Upload.Initialize`

- `create(_:)`: `POST /`

### `XContracts2.News`

- `get(id:_:)`: `GET /`

### `XContracts2.News.Search`

- `get(_:)`: `GET /`

### `XContracts2.Notes`

- `create(_:)`: `POST /`
- `delete(id:)`: `DELETE /`

### `XContracts2.Notes.Evaluate`

- `create(_:)`: `POST /`

### `XContracts2.Notes.Quota`

- `get()`: `GET /`

### `XContracts2.Notes.Search.NotesWritten`

- `get(_:)`: `GET /`

### `XContracts2.Notes.Search.PostsEligibleForNotes`

- `get(_:)`: `GET /`

### `XContracts2.OpenapiJson`

- `get()`: `GET /`

### `XContracts2.Posts.Drafts`

- `get(_:)`: `GET /`
- `create(_:)`: `POST /`
- `delete(id:)`: `DELETE /`

### `XContracts2.Region`

- `get()`: `GET /`

### `XContracts2.Sources`

- `get()`: `GET /`
- `create(_:)`: `POST /`
- `get(id:)`: `GET /`
- `replace(id:_:)`: `PUT /`
- `delete(id:)`: `DELETE /`

### `XContracts2.Sources.StreamKey`

- `get(id:)`: `GET /`

### `XContracts2.Spaces`

- `get(_:)`
- `get(id:_:)`

### `XContracts2.Spaces.Buyers`

- `get(id:_:)`: `GET /`

### `XContracts2.Spaces.By.CreatorIds`

- `get(_:)`: `GET /`

### `XContracts2.Spaces.Search`

- `get(_:)`: `GET /`

### `XContracts2.Spaces.Tweets`

- `get(id:_:)`: `GET /`

### `XContracts2.Trends.By.Woeid`

- `get(woeid:_:)`: `GET /`

### `XContracts2.Trends.Locations`

- `get(_:)`: `GET /`

### `XContracts3.Tweets`

- `get(_:)`
- `create(_:_:)`: `POST /`
- `get(id:_:)`
- `delete(id:)`: `DELETE /`

### `XContracts3.Tweets.Analytics`

- `get(_:)`: `GET /`

### `XContracts3.Tweets.Compliance.Stream`

- `get(_:)`: `GET /`

### `XContracts3.Tweets.Counts.All`

- `get(_:)`: `GET /`

### `XContracts3.Tweets.Counts.Recent`

- `get(_:)`: `GET /`

### `XContracts3.Tweets.Firehose.Stream`

- `get(_:)`: `GET /`

### `XContracts3.Tweets.Firehose.Stream.Lang.En`

- `get(_:)`: `GET /`

### `XContracts3.Tweets.Firehose.Stream.Lang.Ja`

- `get(_:)`: `GET /`

### `XContracts3.Tweets.Firehose.Stream.Lang.Ko`

- `get(_:)`: `GET /`

### `XContracts3.Tweets.Firehose.Stream.Lang.Pt`

- `get(_:)`: `GET /`

### `XContracts3.Tweets.Hidden`

- `replace(tweetId:_:)`: `PUT /`

### `XContracts3.Tweets.Label.Stream`

- `get(_:)`: `GET /`

### `XContracts3.Tweets.LikingUsers`

- `get(id:_:)`: `GET /`

### `XContracts3.Tweets.QuoteTweets`

- `get(id:_:)`: `GET /`

### `XContracts3.Tweets.RetweetedBy`

- `get(id:_:)`: `GET /`

### `XContracts3.Tweets.Retweets`

- `get(id:_:)`: `GET /`

### `XContracts3.Tweets.Sample.Stream`

- `get(_:)`: `GET /`

### `XContracts3.Tweets.Sample10.Stream`

- `get(_:)`: `GET /`

### `XContracts3.Tweets.Search.All`

- `get(_:)`: `GET /`

### `XContracts3.Tweets.Search.Recent`

- `get(_:)`: `GET /`

### `XContracts3.Tweets.Search.Stream`

- `get(_:)`: `GET /`

### `XContracts3.Tweets.Search.Stream.Rules`

- `get(_:)`: `GET /`
- `create(_:_:)`: `POST /`

### `XContracts3.Tweets.Search.Stream.Rules.Counts`

- `get(_:)`: `GET /`

### `XContracts3.Tweets.Search.Webhooks`

- `get()`: `GET /`
- `update(webhookId:)`: `POST /`
- `delete(webhookId:)`: `DELETE /`

### `XContracts3.Usage.Credits`

- `get()`: `GET /`

### `XContracts3.Usage.Tweets`

- `get(_:)`: `GET /`

### `XContracts3.Users`

- `get(_:)`
- `get(id:_:)`

### `XContracts3.Users.Affiliates`

- `get(id:_:)`: `GET /`

### `XContracts3.Users.Blocking`

- `get(id:_:)`: `GET /`
- `create(id:_:)`: `POST /`
- `delete(sourceUserId:targetUserId:)`: `DELETE /`

### `XContracts3.Users.Bookmarks`

- `get(id:_:)`: `GET /`
- `create(id:_:_:)`: `POST /`
- `delete(id:tweetId:)`: `DELETE /`

### `XContracts3.Users.Bookmarks.Folders`

- `get(id:_:)`
- `create(id:_:)`: `POST /`
- `get(id:folderId:_:)`

### `XContracts3.Users.Broadcasts`

- `get(id:_:)`
- `create(id:_:)`: `POST /`
- `get(id:broadcastId:)`
- `delete(id:broadcastId:)`: `DELETE /`

### `XContracts3.Users.Broadcasts.State`

- `replace(id:broadcastId:_:)`: `PUT /`

### `XContracts3.Users.By`

- `get(_:)`: `GET /`

### `XContracts3.Users.By.Username`

- `get(username:_:)`: `GET /`

### `XContracts3.Users.Compliance.Stream`

- `get(_:)`: `GET /`

### `XContracts3.Users.Dm.Block`

- `create(id:)`: `POST /`

### `XContracts3.Users.Dm.Unblock`

- `create(id:)`: `POST /`

### `XContracts3.Users.FollowedLists`

- `get(id:_:)`: `GET /`
- `create(id:_:)`: `POST /`
- `delete(id:listId:)`: `DELETE /`

### `XContracts3.Users.Followers`

- `get(id:_:)`: `GET /`

### `XContracts3.Users.Following`

- `get(id:_:)`: `GET /`
- `create(id:_:)`: `POST /`
- `delete(sourceUserId:targetUserId:)`: `DELETE /`

### `XContracts3.Users.LikedTweets`

- `get(id:_:)`: `GET /`

### `XContracts3.Users.Likes`

- `create(id:_:_:)`: `POST /`
- `delete(id:tweetId:)`: `DELETE /`

### `XContracts3.Users.ListMemberships`

- `get(id:_:)`: `GET /`

### `XContracts3.Users.Me`

- `get(_:)`: `GET /`

### `XContracts3.Users.Me.Followers`

- `get(_:)`: `GET /`

### `XContracts3.Users.Me.Following`

- `get(_:)`: `GET /`

### `XContracts3.Users.Mentions`

- `get(id:_:)`: `GET /`

### `XContracts3.Users.Muting`

- `get(id:_:)`: `GET /`
- `create(id:_:)`: `POST /`
- `delete(sourceUserId:targetUserId:)`: `DELETE /`

### `XContracts3.Users.OwnedLists`

- `get(id:_:)`: `GET /`

### `XContracts3.Users.PersonalizedTrends`

- `get(_:)`: `GET /`

### `XContracts3.Users.PinnedLists`

- `get(id:_:)`: `GET /`
- `create(id:_:)`: `POST /`
- `delete(id:listId:)`: `DELETE /`

### `XContracts3.Users.PublicKeys`

- `get(_:)`
- `get(id:_:)`
- `create(id:_:)`: `POST /`

### `XContracts3.Users.RepostsOfMe`

- `get(_:)`: `GET /`

### `XContracts3.Users.Retweets`

- `create(id:_:_:)`: `POST /`
- `delete(id:sourceTweetId:)`: `DELETE /`

### `XContracts3.Users.Search`

- `get(_:)`: `GET /`

### `XContracts3.Users.Sources`

- `get(id:)`
- `create(id:_:)`: `POST /`
- `get(id:sourceId:)`
- `replace(id:sourceId:_:)`: `PUT /`
- `delete(id:sourceId:)`: `DELETE /`

### `XContracts3.Users.Timelines.ReverseChronological`

- `get(id:_:)`: `GET /`

### `XContracts3.Users.Tweets`

- `get(id:_:)`: `GET /`

### `XContracts4.Webhooks`

- `get(_:)`: `GET /`
- `create(_:)`: `POST /`
- `replace(webhookId:)`: `PUT /`
- `delete(webhookId:)`: `DELETE /`

### `XContracts4.Webhooks.Replay`

- `create(_:)`: `POST /`

## Laws

- `X.API.Laws.answers(_:_:at:as:)`
- `X.API.Laws.reads(_:)`

## Notice

The contracts and types in the `Generated` folders under `Sources` are written by [rule-codes/openapi](https://github.com/rule-codes/openapi) from X's own description, [`specs/openapi.json` of xdk](https://github.com/xdevplatform/xdk/blob/5c4d7532a7b1f87d9c4f15c0fc5fb3a63a7c4ba0/specs/openapi.json) at commit `5c4d753`, fetched on 25 December 2026. The copy is `Tests/Fixtures/openapi.json`, unchanged. It keeps its own licence, MIT (`Tests/Fixtures/LICENSE`): the AGPL and commercial licence above cover only what this package adds. To write them again:

```
swift run --traits Generator "X Generator" generate --description Tests/Fixtures/openapi.json
```
