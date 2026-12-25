# x

X's API v2 as one typed interface: each call is one value, printed as a request and read back.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/x", branch: "main")`
- `.product(name: "X", package: "x")`
- `.product(name: "X HTTP Client", package: "x")`
- `.product(name: "X Test Support", package: "x")`

## Products

- `X` (library)
- `X HTTP Client` (library)
- `X Test Support` (library)

## Source

The contracts and types in `Sources/X/Generated` are written by [rule-codes/openapi](https://github.com/rule-codes/openapi) from X's own description, [`specs/openapi.json` of xdk](https://github.com/xdevplatform/xdk/blob/5c4d7532a7b1f87d9c4f15c0fc5fb3a63a7c4ba0/specs/openapi.json) at commit `5c4d753`, fetched on 25 December 2026. The copy is `Tests/Fixtures/openapi.json`, unchanged. It keeps its own licence, MIT (`Tests/Fixtures/LICENSE`): the AGPL and commercial licence above cover only what this package adds. To write them again:

```
swift run --traits Generator "X Generator" generate --description Tests/Fixtures/openapi.json
```

The profile, `Tests/Fixtures/profile.json`, leaves out the optional `Idempotency-Key` request header.

## Traits

- `HTTPClient`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### X

- `X` (enum)
- `X.API` (struct)
- `X.API.Interface` (protocol)
- `X.Consent` (struct)
- `X.Cursor` (struct)
- `X.Data` (struct)
- `X.Error` (struct)
- `X.Error.Problem` (struct)
- `X.Failure` (enum)
- `X.Failure.Refusal` (struct)
- `X.Failure.Refusal.Body` (typealias)
- `X.Failure.Refusal.Buffer` (typealias)
- `X.Failure.Refusal.Failure` (typealias)
- `X.Failure.Refusal.Input` (typealias)
- `X.Failure.Refusal.Output` (typealias)
- `X.List` (struct)
- `X.Meta` (struct)
- `X.Post` (struct)
- `X.Post.Attachments` (struct)
- `X.Post.Create` (struct)
- `X.Post.Create.Media` (struct)
- `X.Post.ID` (struct)
- `X.Post.Page` (struct)
- `X.Post.Page.Target` (struct)
- `X.Post.Page.Target.Buffer` (typealias)
- `X.Post.Page.Target.Failure` (typealias)
- `X.Post.Page.Target.Input` (typealias)
- `X.Post.Page.Target.Output` (typealias)
- `X.Posts` (struct)
- `X.Posts.Interface` (protocol)
- `X.Token` (struct)
- `X.Token.Grant` (enum)
- `X.Token.Request` (struct)
- `X.Tokens` (struct)
- `X.Tokens.Interface` (protocol)
- `X.Upload` (struct)
- `X.Upload.Category` (enum)
- `X.Upload.Command` (enum)
- `X.Upload.Command.Buffer` (typealias)
- `X.Upload.Command.Failure` (typealias)
- `X.Upload.Command.Input` (typealias)
- `X.Upload.Command.Output` (typealias)
- `X.Upload.ID` (struct)
- `X.Upload.Initialize` (struct)
- `X.Upload.Key` (struct)
- `X.Upload.Part` (struct)
- `X.Upload.Part.Multipart` (struct)
- `X.Upload.Part.Multipart.Buffer` (typealias)
- `X.Upload.Part.Multipart.Failure` (typealias)
- `X.Upload.Part.Multipart.Input` (typealias)
- `X.Upload.Part.Multipart.Output` (typealias)
- `X.Upload.Processing` (struct)
- `X.Upload.Processing.Problem` (struct)
- `X.Upload.Processing.Problem.Code` (struct)
- `X.Upload.Processing.State` (enum)
- `X.Uploads` (struct)
- `X.Uploads.Interface` (protocol)
- `X.User` (struct)
- `X.User.ID` (struct)
- `X.Users` (struct)
- `X.Users.Interface` (protocol)

### X_Test_Support

- `X.API.Laws` (enum)

## Operations

### `X.Posts`

- `create(_:)`: `POST /`
- `list(_:)`: `GET /`

### `X.Tokens`

- `create(_:)`: `POST /`

### `X.Uploads`

- `initialize(_:)`: `POST /`
- `append(id:_:)`: `POST /{id}`
- `finalize(id:)`: `POST /{id}`
- `status(id:)`: `GET /`

### `X.Users`

- `me()`: `GET /`

## Laws

- `X.API.Laws.answers(_:_:at:as:)`
- `X.API.Laws.reads(_:)`
