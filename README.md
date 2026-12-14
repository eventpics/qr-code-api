# EventPics QR Code API and MCP server

Turn a link or a text into a QR code picture with nothing but a URL, or let an AI assistant such as Claude or ChatGPT do it for you. No key, no sign-up, PNG and SVG, including a heart shaped and a round QR code.

<p>
  <img src="https://event.pics/qr.png?data=https%3A%2F%2Fevent.pics%2Fqr&size=240" width="160" height="160" alt="Standard QR code">
  <img src="https://event.pics/qr.png?data=https%3A%2F%2Fevent.pics%2Fqr&design=heart&size=240" width="160" height="160" alt="Heart shaped QR code">
  <img src="https://event.pics/qr.png?data=https%3A%2F%2Fevent.pics%2Fqr&design=circle&fg=d6246e&size=240" width="160" height="160" alt="Round QR code">
  <img src="https://event.pics/qr.png?data=https%3A%2F%2Fevent.pics%2Fqr&fg=1a3c6e&dots=classy-rounded&eyes=dot&size=240" width="160" height="160" alt="QR code with custom colour and shapes">
</p>

Full documentation: [event.pics/qr](https://event.pics/qr)

The image API in 80 seconds (video):

<a href="https://youtu.be/B6hvuPt8SYU"><img src="https://i.ytimg.com/vi/B6hvuPt8SYU/mqdefault.jpg" width="320" height="180" alt="Video: Free QR Code API, PNG or SVG from one URL, no API key"></a>

## The image API

```
https://event.pics/qr.png?data=https://example.com
https://event.pics/qr.svg?data=https://example.com&design=heart
https://event.pics/qr.png?data=https://example.com&design=circle
```

The picture is computed from the URL, so the URL itself is the QR code: put it in an `<img>` tag, a document or a print file and it keeps working. `data` is the only parameter you need.

| Parameter | Values | Default |
|---|---|---|
| `data` | the link or text, up to 1200 characters | |
| `design` | `standard`, `heart`, `circle` | `standard` |
| `ring` | `1`, `0`: circle design only, `0` leaves out the thin ring | `1` |
| `dots` | `square`, `dots`, `rounded`, `extra-rounded`, `classy`, `classy-rounded` | `rounded` |
| `eyes`, `eyesInner` | `square`, `dot`, `extra-rounded`, `rounded`, `dots` | `extra-rounded` |
| `fg` | hex such as `1a3c6e` or a basic colour name | black, red for the heart |
| `bg` | hex, colour name or `transparent` | white |
| `ecl` | `L`, `M`, `Q`, `H` (the heart always uses `H`) | `Q`, `H` with a logo |
| `size` | 100 to 3000 pixels | 1024 for PNG, 512 for SVG |
| `margin` | empty border in modules, 0 to 20 | 2 (heart and circle never go below 2) |
| `logo` | link to a PNG, JPEG, GIF or SVG (up to 1 MB) for the centre of the code; not for the heart | none |
| `download` | `1` sends the picture as a file | |

`heart` is a real QR code shaped like a heart (always error correction `H`, no logo). `circle` puts the square code in a disc of decorative modules closed by a thin ring; it can carry a logo. The default border of 2 modules is read reliably by phone cameras; the QR specification recommends 4, so use `margin=4` if a scanner or print shop insists.

URL-encode `data` (and `logo`) when the link has its own `?`, `&`, `#` or `+`. Values the API cannot use are corrected instead of rejected, and the `x-ep-qr-notes` response header says what was changed. Machine readable description: [openapi.json](https://event.pics/openapi.json).

A logo is fetched once, embedded in the picture and placed so the code stays within its error correction budget. If it cannot be loaded you still get the code, without the logo, and `x-ep-qr-notes` says why. Codes with a logo are cached for a day instead of a year. Example:

```
https://event.pics/qr.png?data=https%3A%2F%2Fevent.pics&logo=https%3A%2F%2Fevent.pics%2Ffavicon.png
```

Examples: [`examples/curl.sh`](examples/curl.sh), [`examples/embed.html`](examples/embed.html).

No code needed to try it: the [QR code generator](https://event.pics/en/qr-code-generator.html#apiLinkBox) sets every option with buttons and shows the matching image link. It also reads the same parameters from its own address, so [`/en/qr-code-generator.html?data=https://example.com&design=circle`](https://event.pics/en/qr-code-generator.html?data=https://example.com&design=circle) opens it with those settings, ready to adjust.

## The MCP server

```
https://mcp.event.pics/qr
```

Streamable HTTP, no authentication. One tool, `create_qr_code`, with the same options as the image API. It answers with permanent links to the PNG and the SVG, a download link and a small preview image. In ChatGPT and Claude the code appears right in the chat with buttons for the download, the PNG and the SVG (an MCP Apps view).

- **Claude** (claude.ai and the desktop app): [add it from the Claude connector directory](https://claude.ai/directory/connectors/eventpics-qr-codes) with one click, or add a custom connector with the address above.
- **Claude Code:** `claude mcp add --transport http eventpics-qr https://mcp.event.pics/qr`
- **ChatGPT:** in developer mode, create a connector with the address and choose no authentication.
- **Cursor, VS Code and other clients** that read `mcp.json`: see [`examples/mcp.json`](examples/mcp.json).

Listed in the [official MCP registry](https://registry.modelcontextprotocol.io/v0.1/servers?search=pics.event/qr) as `pics.event/qr` ([`server.json`](server.json)), in the [Claude connector directory](https://claude.ai/directory/connectors/eventpics-qr-codes), on [Glama](https://glama.ai/mcp/connectors/pics.event/qr), on [mcp.so](https://mcp.so/servers/eventpics-qr-codes) and on [mcpservers.org](https://mcpservers.org/servers/event-pics-qr).

## What it does not do

- **No short links and no redirects.** The code contains exactly what you put into `data`, so it keeps working even without EventPics.
- **No scan tracking.** Nobody is counted when the code is scanned.

## Can I rely on it long term?

- **A finished code never depends on us.** A downloaded or printed QR code contains your link directly, with no redirect through EventPics. Phones read it without contacting this service, so it keeps working whatever happens to the API.
- **Only live image links use the API.** An `<img>` pointing to `event.pics/qr.png` is drawn when it is shown. For print, packaging or anything critical, download the picture once and keep the file. Pictures never change, so you may cache them for good.
- **No server of ours that could fail.** The API runs entirely on Cloudflare's network in over 300 cities, without an origin server or a database. Each request is answered by a nearby data centre, the network routes around one that is down, and pictures drawn before come straight from the cache.
- **Permanent addresses.** No version in the path, and the URL pattern will not be versioned away. The same renderer draws the codes in the EventPics QR code generator and print templates.

## Privacy and limits

Query strings are not logged. Finished pictures are kept in the CDN cache so the same request is answered faster. Pictures that have to be drawn fresh are limited per minute and IP address; cached pictures are unlimited. Details: [privacy policy, section 10.6](https://event.pics/en/privacy.html).

Because the content is part of the link, confidential data such as Wi-Fi passwords is better encoded with the [QR code generator](https://event.pics/en/qr-code-generator.html), which works entirely in your browser.

## Related

- [QR code generator](https://event.pics/en/qr-code-generator.html) with preview, logo, print templates and the matching image link (also in German, Spanish, French, Italian and Portuguese)
- [EventPics upload API](https://github.com/eventpics/api) for photo booths and photographers (a different API, with a key)
- [EventPics](https://event.pics), the photo sharing app for weddings and parties

## Support

support@event.pics

## License

The examples in this repository are MIT licensed, see [LICENSE](LICENSE). The API and the MCP server are a hosted service of EventPics.
