# Design

**The look of Besfort, in two CSS files.** No build step and no script. Light theme only in these files (`besfort.ai` and `besfort.ai/links` also support a dark theme).

![Eight colors with their names and values, headings in Inter Display, a status label and two buttons](preview.png)

## Use

Copy `tokens.css`, `design.css` and `fonts/` into your project:

```html
<link rel="stylesheet" href="tokens.css">
<link rel="stylesheet" href="design.css">
```

With Tailwind v4, take only `tokens.css` and change `:root` to `@theme`.

Open `index.html` in a browser to see every color, heading and component.

## License

MIT, see [LICENSE](LICENSE). The fonts Inter and JetBrains Mono are under the SIL Open Font License, see [fonts/OFL.txt](fonts/OFL.txt). The Besfort name and logo are not included, see [TRADEMARKS.md](TRADEMARKS.md).
