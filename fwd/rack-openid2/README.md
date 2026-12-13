# 🚪 rack-openid2 (wrapper)

`rack-openid2` was a fork of [`rack-openid`](https://github.com/ruby-openid/rack-openid).
The fork has been merged back, and `rack-openid` is the canonical gem again.

From 2.1.0 on, this gem contains no code. It depends on `rack-openid` and keeps
`require "rack-openid2"` working.

## Switch to rack-openid

```console
bundle remove rack-openid2 && bundle add rack-openid
```

No code changes are needed: the namespace (`Rack::OpenID`) and require paths are the same.

## License

Same as `rack-openid`: [MIT](MIT.md).
