# `Bonfire.Common.Text`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/text.ex#L1)

Helpers for handling plain or rich text (markdown, HTML, etc)

# `as_html`

Normalizes HTML content and returns a string.
Accepts string, LazyHTML struct, or HTML syntax tree as input.

Trims all leading and trailing `<p><br/></p>`, `<br/>`, and empty `<p></p>` tags.

## Examples

    iex> as_html("<p>Test</p>")
    "<p>Test</p>"

    iex> as_html("<p><br/></p><p></p><br/>")
    ""

    iex> as_html("<p><br/></p><p></p><p><br/></p><br/>")
    ""

    iex> as_html("<p><br/></p><br/>")
    ""

    iex> as_html("<p></p>")
    ""

    iex> as_html("<br/>")
    ""

    iex> as_html("<p><br/></p>Hello<br/>")
    "Hello"

    iex> as_html("<p><br/></p><p>Test</p><br/>")
    "<p>Test</p>"

    iex> as_html("<p><br/></p><p>Test</p><p></p><br/>")
    "<p>Test</p>"

    iex> as_html("<p><br/></p><p>Test</p><p>More</p><br/>")
    "<p>Test</p><p>More</p>"

    iex> as_html("<p><br/></p><p>Test</p><p>More</p><p></p><br/>")
    "<p>Test</p><p>More</p>"

    iex> as_html("<p><br/></p><p></p><p>Test</p><p>More</p><p></p><br/>")
    "<p>Test</p><p>More</p>"

    iex> as_html("<p><br/></p><p>Test</p><p>More</p><p>Even</p><br/>")
    "<p>Test</p><p>More</p><p>Even</p>"

    iex> as_html("<p><br/></p><p>Test</p><p>More</p><p>Even</p><p></p><br/>")
    "<p>Test</p><p>More</p><p>Even</p>"

    iex> as_html("<p><br/></p><p>Test</p><p>More</p><p>Even</p><p><br/></p><br/>")
    "<p>Test</p><p>More</p><p>Even</p>"

    iex> as_html("<p>Test</p><p>More</p>")
    "<p>Test</p><p>More</p>"

    iex> as_html("<p>Test</p><p></p>")
    "<p>Test</p>"

    iex> as_html("Test<br/>")
    "Test"

    iex> as_html("<p>Test</p>More<br/>")
    "<p>Test</p>More"

    iex> as_html("<p>Test</p><p>More</p><p></p>")
    "<p>Test</p><p>More</p>"

    iex> as_html("<p>Test</p><p>More</p><p><br/></p>")
    "<p>Test</p><p>More</p>"

    iex> as_html("<p>Test</p><p>More</p><p>Even</p>")
    "<p>Test</p><p>More</p><p>Even</p>"

    iex> as_html("<p>Test</p><p>More</p><p>Even</p><p></p>")
    "<p>Test</p><p>More</p><p>Even</p>"

    iex> as_html("Test<p>More</p><p>Even</p><p><br/></p>")
    "Test<p>More</p><p>Even</p>"

    iex> as_html("")
    ""

# `as_html_tree`

Converts input to a LazyHTML tree.

Accepts string, LazyHTML struct, or tree.

## Examples

    iex> as_html_tree("<b>hi</b>")
    [{"b", [], ["hi"]}]

    iex> as_html_tree([{"b", [], ["hi"]}])
    [{"b", [], ["hi"]}]

    iex> as_html_tree(LazyHTML.from_fragment("<b>hi</b>"))
    [{"b", [], ["hi"]}]

# `as_lazy_html`

Converts input to a LazyHTML struct.

Accepts string, tree, or LazyHTML struct.

## Examples

    iex> %LazyHTML{resource: _} = as_lazy_html("<b>hi</b>")
    
    iex> %LazyHTML{resource: _} = as_lazy_html([{"b", [], ["hi"]}])
    
    iex> %LazyHTML{resource: _} = as_lazy_html(%LazyHTML{resource: nil}) 

# `blank?`

Checks if a string is blank.

## Examples

    iex> blank?(nil)
    true

    iex> blank?("   ")
    true

    iex> blank?("not blank")
    false

# `camelise`

Converts a string to CamelCase.

## Examples

    iex> camelise("hello world")
    "HelloWorld"

# `code_syntax`

Highlights a source file with Lumis (language detected from the filename), using the same classes as markdown code blocks so it's coloured per theme by `Bonfire.UI.Common.CodeTheme`. Falls back to Phoenix.HTML if Lumis isn't available.

`opts` are extra options for the Lumis `:html_linked` formatter, e.g. `line_numbers: true` or `structure: :inline`. With `line_numbers: true` each line also gets an `id="L<n>"` and its number becomes a `#L<n>` link, so lines can be linked to and styled with `:target` without JS.

## Examples

    > code_syntax("defmodule Test do end", "test.ex")
    #=> "<pre class="lumis highlight"><code class="language-elixir" ...><span class="l-keyword-function">defmodule</span> ..."

# `contains?`

Checks if a string contains a substring.

## Examples

    iex> contains?("hello world", "world")
    true

    iex> contains?("hello world", "foo")
    false

# `contains_html?`

Checks if a string contains HTML tags.

## Examples

    iex> contains_html?("<div>Test</div>")
    true

    iex> contains_html?("Just text")
    false

    iex> contains_html?("2 < 3 and 4 > 3")
    false

# `diff_size`

Returns the number of characters changed (insertions plus deletions) between two strings, based on the Myers difference algorithm. Nils are treated as empty strings.

Note that this measures the magnitude of the change, unlike a signed net length difference (where a same-length replacement would misleadingly count as zero).

## Examples

    iex> diff_size("abc", "abc")
    0

    iex> diff_size("abc", "abcde")
    2

    iex> diff_size("abcde", "abc")
    2

    iex> diff_size("abc", "xyz")
    6

    iex> diff_size(nil, "abc")
    3

# `email_domain`

Returns the lowercased domain part of an email address, or nil when there isn't one.

## Examples

    iex> email_domain("Alice@Example.COM")
    "example.com"

    iex> email_domain("not-an-email")
    nil

# `escape_html`

Escapes text for putting into HTML, so it shows as written: unlike `text_only/1`, which takes HTML out, this keeps the text and makes it safe to show.

    iex> escape_html("Only <b>members</b> & friends")
    "Only &lt;b&gt;members&lt;/b&gt; &amp; friends"

    iex> escape_html(:ok)
    "ok"

# `excerpt`

The start of a markdown or HTML body as plain text, cut to `length` at the end of a word (see `sentence_truncate/3`).

Gives what converting the whole body and then cutting it would, but converts only its first paragraphs when they hold enough text, as converting a long article to show a few lines of it is slow. The whole body is still converted when it has no blank line to stop at (eg. most remote HTML) or defines its link addresses separately (`[text][1]`).

    iex> excerpt("It's **on**, bring food\n\nMore later", 14, "…")
    "It's on, bring…"

    iex> excerpt("It's **on**", 250, "…")
    "It's on"

With `skip_markdown: true` the content is known to be HTML (eg. a remote object's, which was sanitised when stored), so it's never converted, only stripped of its tags:

    iex> excerpt("2 ** 3 is <b>8</b>, 2 ** 4 is 16", 250, "…", skip_markdown: true)
    "2 ** 3 is 8, 2 ** 4 is 16"

# `extract_urls_from_html`

Extracts URLs from HTML content using LazyHTML.

Accepts string, LazyHTML struct, or tree as input.
Returns {:ok, %{html: LazyHTML struct, urls: [url, ...]}} or nil for blank input.

Filters out mention and hashtag anchors, so their URLs aren't unfurled as link previews: skips any anchor whose `class` includes `mention`, `hashtag`, `u-url` or `h-card`, or whose `rel` includes `tag`. 
`u-url`/`h-card` are microformats2 and `rel="tag"` is a standard rel; this is a heuristic net, the authoritative exclusion is the AP `tag` array handled upstream. 
Pass `include_mentions: true` to keep them.

## Examples

    iex> {:ok, %{html: %LazyHTML{resource: _}, urls: ["http://foo.com"]}} = Bonfire.Common.Text.extract_urls_from_html("<a href='http://foo.com'>foo</a>")

    iex> {:ok, %{html: %LazyHTML{resource: _}, urls: []}} = Bonfire.Common.Text.extract_urls_from_html("<div>no valid links</div><a href='/'>test</a><a href='mailto:test@example.com'>test</a>")
    
    iex> {:ok, %{html: %LazyHTML{resource: _}, urls: ["/"]}} = Bonfire.Common.Text.extract_urls_from_html("<div>including relative links</div><a href='/'>test</a>", allow_relative: true)

    iex> {:ok, %{html: %LazyHTML{resource: _}, urls: ["mailto:test@example.com"]}} = Bonfire.Common.Text.extract_urls_from_html("<div>no non-HTTP links</div><a href='/'>test</a><a href='mailto:test@example.com'>test</a>", allow_non_http: true)

    iex> {:ok, %{html: %LazyHTML{resource: _}, urls: ["ftp://test@example.com"]}} = Bonfire.Common.Text.extract_urls_from_html("<div>no non-HTTP links</div><a href='/'>test</a><a href='ftp://test@example.com'>test</a>", allow_non_http: true)

    iex> {:ok, %{urls: []}} = Bonfire.Common.Text.extract_urls_from_html(~s(<a href="https://mastodon.social/@bob" class="u-url mention">@bob</a>))

    iex> {:ok, %{urls: []}} = Bonfire.Common.Text.extract_urls_from_html(~s(<a href="https://mastodon.social/tags/x" class="mention hashtag" rel="tag">#x</a>))

    iex> {:ok, %{urls: ["https://mastodon.social/@bob"]}} = Bonfire.Common.Text.extract_urls_from_html(~s(<a href="https://mastodon.social/@bob" class="u-url mention">@bob</a>), include_mentions: true)

    iex> Bonfire.Common.Text.extract_urls_from_html(nil)
    nil

    iex> Bonfire.Common.Text.extract_urls_from_html("")
    nil

# `hash`

Hashes the input using a specified algorithm (md5 by default, which is fast but not secure).

## Examples

    iex> hash("data", algorithm: :sha256)
    "Om6weQ85rIfJTzhWst0sXREOaBFgImGpqSPTuyOtyLc"

    iex> hash("data")
    "jXd_OF09_siBXSD3SWAm3A"

# `html_parts`

The HTML twin of `markdown_parts/3`, for a body that isn't markdown (a remote post, an import), with the same return: cut at each link or image to a URL in `urls` that is alone in a top-level paragraph (`<p><a href="url">…</a></p>`, whatever the link holds, eg. Mastodon's `<span>`s, or `<p><img src="url"></p>`), or is a bare top-level `<a>` or `<img>` (as an imported embed can leave it). One in a sentence, ending a paragraph, or in a quote or list isn't cut.

Each part is the body's own HTML, whole elements, as stored; only the last gets `maybe_markdown_to_html/2`'s treatment of an HTML body (hiding trailing hashtags when asked). Without a cut it's one part, as `maybe_markdown_to_html/2` gives. A regex pass, no parse.

    iex> Bonfire.Common.Text.html_parts(~s(<p>a</p><p><a href="https://example.com/v">v</a></p><p>b</p>), ["https://example.com/v"])
    [{:html, "<p>a</p>"}, {:url, "https://example.com/v"}, {:html, "<p>b</p>"}]

# `image_urls`

The source URL of every image in `body`, in order: `![](url)` anywhere in markdown (not in code), or `<img src>` in HTML (a body that starts with `<`).

# `list_checkboxes`

Lists all checkboxes from the text.

## Examples

    > list_checkboxes("* [ ] task
* [x] done")
    [[" ", "task"], [" ", "done"]]

# `list_checked_boxes`

Lists checked boxes from the text.

## Examples

    > list_checked_boxes("* [x] done")
    [["done"]]

# `list_unchecked_boxes`

Lists unchecked boxes from the text.

## Examples

    > list_unchecked_boxes("* [ ] task")
    [["task"]]

# `make_links_absolute`

# `make_local_links_live`

# `map_label`

Picks a display label out of a remote metadata value, eg. a JSON-LD or ActivityStreams object where a string was expected: the string itself, or the first of `"name"`, `"@value"`, `"title"`, `"preferredUsername"`, `"summary"` or `"content"` that holds one, looking into nested objects. Returns nil when there is none, blank strings included.

    iex> map_label(%{"@type" => "Organization", "name" => "Nature"})
    "Nature"

    iex> map_label(%{"@type" => "Organization", "name" => nil})
    nil

# `mark_mention_links`

Marks the links to mentioned actors in `html` the way Mastodon and other microformats readers recognise a mention: `<span class="h-card"><a class="u-url mention" href="URL">`, with `URL` being the actor's `url` (its profile page). Mastodon builds a link preview from the first link it can't tell is a mention, and its web UI shows a link as a mention only when the `href` is that `url`.

`mentions` is a list of `%{hrefs: [...], url: url}`: a link whose `href` is any of `hrefs` (eg. the actor's id) is pointed at `url`. Other links are left alone.

Takes and returns an HTML string, or an HTML tree for callers already working on one. A body with nothing to mark is returned as it came, not re-serialised.

## Examples

    iex> mark_mention_links(~s(<p><a href="https://example.com/users/a">@a</a> hi</p>), [%{hrefs: ["https://example.com/users/a"], url: "https://example.com/@a"}])
    ~s(<p><span class="h-card"><a href="https://example.com/@a" class="u-url mention">@a</a></span> hi</p>)

    iex> mark_mention_links(~s(<p><span class="h-card"><a class="u-url mention" href="https://example.com/users/a">@a</a></span></p>), [%{hrefs: ["https://example.com/users/a"], url: "https://example.com/@a"}])
    ~s(<p><span class="h-card"><a class="u-url mention" href="https://example.com/@a">@a</a></span></p>)

    iex> mark_mention_links(~s(<p><a href="https://example.com/other">x</a></p>), [%{hrefs: ["https://example.com/users/a"], url: "https://example.com/@a"}])
    ~s(<p><a href="https://example.com/other">x</a></p>)

# `mark_trailing_element`

Adds `class` to the last element matching `tag` in an HTML tree if all its
non-whitespace children satisfy `match_fn`.

Operates on a LazyHTML tree (list of tuples) to avoid extra string/tree conversions.
Returns the tree unchanged if the last element doesn't match.

## Examples

    iex> match_fn = fn {"a", [{"href", "/hashtag/" <> _}], _} -> true; _ -> false end
    iex> mark_trailing_element([{"p", [], ["Hello"]}, {"p", [], [{"a", [{"href", "/hashtag/ABC"}], ["#test"]}]}], "p", "invisible", match_fn)
    [{"p", [], ["Hello"]}, {"p", [{"class", "invisible"}], [{"a", [{"href", "/hashtag/ABC"}], ["#test"]}]}]

    iex> match_fn = fn {"a", [{"href", "/hashtag/" <> _}], _} -> true; _ -> false end
    iex> mark_trailing_element([{"p", [], ["Hello"]}, {"p", [], ["not a hashtag"]}], "p", "invisible", match_fn)
    [{"p", [], ["Hello"]}, {"p", [], ["not a hashtag"]}]

# `mark_trailing_hashtags`

Marks the last paragraph of an HTML body `invisible` when it holds only links to hashtags on this instance (relative `/hashtag/…` or absolute under `base_url`), as Mastodon hides a trailing line of hashtags: the post stays tagged, but the line isn't shown under its text.

Takes and returns an HTML string, or an HTML tree for callers already working on one. A body with nothing to mark is returned as it came, not re-serialised.

## Examples

    iex> mark_trailing_hashtags(~s(<p>Hello</p>\n<p><a href="/hashtag/test">#test</a></p>\n))
    ~s(<p>Hello</p>\n<p class="invisible"><a href="/hashtag/test">#test</a></p>)

    iex> mark_trailing_hashtags(~s(<p>Hello <a href="/hashtag/test">#test</a></p>))
    ~s(<p>Hello <a href="/hashtag/test">#test</a></p>)

# `markdown_checkboxes`

Converts markdown checkboxes to HTML checkboxes.

## Examples

    > markdown_checkboxes("* [ ] task
* [x] done")
    "<ul><li><input type='checkbox'> task</li><li><input type='checkbox' checked='checked'> done</li></ul>"

# `markdown_library`

# `markdown_parts`

Renders `markdown` as `maybe_markdown_to_html/2` does, but cut at each standalone URL (see `standalone_urls/1`) that is in `urls`: `{:html, html}` for each part between, and `{:url, url}` for each cut, in order, so a caller can render a component where each URL sits. The body is parsed once, so a reference link defined in another part still resolves.

Without such a URL (or for HTML, or with another markdown library) it's one `{:html, html}` part, the same as `maybe_markdown_to_html/2` gives.

# `markdown_to_text`

Renders markdown (HTML stays as it is) and then takes the markup out, for a text shown clamped to a line or two, so `**bold**` reads "bold" and a link reads as its text. The text comes back unescaped, as a template escapes it.

    iex> markdown_to_text("We read **slowly**, see [our list](https://example.local/list)")
    "We read slowly, see our list"

    iex> markdown_to_text("<p>Fish &amp; chips</p>")
    "Fish & chips"

    iex> markdown_to_text(nil)
    nil

Paragraphs and headings are kept apart by a blank line, and line breaks and list items start a new line, so the text reads right outside the app (a calendar, an email's plain part); in HTML these show as spaces. Lists get no bullet or number, links keep their text but lose their URL, and tables run together.

    iex> markdown_to_text("It's **on**\n\nBring food")
    "It's on\n\nBring food"

    iex> markdown_to_text("<p>Fish &amp; chips<br>at 6</p><ul><li>a</li><li>b</li></ul>")
    "Fish & chips\nat 6\n\na\nb"

# `mask_markdown_code`

Replaces each code span and code block in Markdown with an opaque token, so that processing meant for prose (sanitizing, mentions and hashtags, emoji, link rewriting...) can't alter code. Returns the masked text and a function that puts the original code back.

    iex> {masked, unmask} = mask_markdown_code("say `a < \"b\"` @you")
    iex> masked =~ "`"
    false
    iex> unmask.(masked)
    "say `a < \"b\"` @you"

# `mask_markdown_images`

Like `mask_markdown_code/1`, for images (`![alt](url)`): their URL must reach the stored body as written, so it can still be matched to its media, rather than be turned into a link or a local path by processing meant for prose.

    iex> {masked, unmask} = mask_markdown_images("see ![](https://example.com/a.png) here")
    iex> masked =~ "example.com"
    false
    iex> unmask.(masked)
    "see ![](https://example.com/a.png) here"

# `maybe_emote`

Converts text to emotes if the Emote module is enabled.

## Examples

    iex> maybe_emote(":smile:", nil, [])
    "😄"

# `maybe_markdown_to_html`

Converts the input content from markdown to HTML if the markdown library is enabled.
If the content starts with an HTML tag or if the markdown library is not enabled, it skips conversion.

Pass `hide_trailing_hashtags: true` to mark a last paragraph of only hashtag links `invisible` in the HTML (see `mark_trailing_hashtags/2`), as for a post's body.

Content that starts with an HTML tag is taken to be HTML already and left as it is, unless `content_format: :markdown` says it is markdown.

    > Bonfire.Common.Text.maybe_markdown_to_html("*Hello World*", [])
    "<p><em>Hello World</em></p>"

    iex> Bonfire.Common.Text.maybe_markdown_to_html("<p>Hello</p>", [])
    "<p>Hello</p>"

    > Bonfire.Common.Text.maybe_markdown_to_html("Not markdown", [])
    "<p>Not markdown</p>"

# `maybe_render_templated`

Renders templated content if the `Solid` library is enabled.

## Examples

    > maybe_render_templated("Hello {{name}}", %{name: "World"})
    "Hello World"

# `maybe_replace`

Runs `fun` on the text only if `needle` occurs in it, otherwise returns it untouched.

Lets a caller keep an expensive rewrite (typically a regex) off the hot path, since `:binary.match/2` is far cheaper than starting the regex engine and most text contains no candidate at all.

## Examples

    iex> maybe_replace("hello world", "z", &String.upcase/1)
    "hello world"

    iex> maybe_replace("hello world", "w", &String.upcase/1)
    "HELLO WORLD"

# `maybe_sane_html`

Sanitizes HTML content to ensure it is safe.

It is recommended to call this before storing any that data is coming in from the user or from a remote instance

Uses HtmlSanitizeEx if enabled, otherwise returns input.

## Examples

    iex> Bonfire.Common.Text.maybe_sane_html("<script>alert('XSS')</script>")
    "alert('XSS')"

    iex> Bonfire.Common.Text.maybe_sane_html("<p>Safe</p>")
    "<p>Safe</p>"

    iex> Bonfire.Common.Text.maybe_sane_html("<div class='test'>Safe</div>")
    "Safe"

    iex> Bonfire.Common.Text.maybe_sane_html("<div class='invisible'>Safe</div>")
    "<div class=\"invisible\">Safe</div>"

    iex> Bonfire.Common.Text.maybe_sane_html("<span class='invisible'>Safe</span>")
    "<span class=\"invisible\">Safe</span>"

# `maybe_sane_html`

As `maybe_sane_html/1`, with the sanitising an import source's admin chose for its articles' bodies:

- `:imported`: keeps more of an imported article's structure (see `Bonfire.Common.Text.SanitizeImportedHTML`), still without anything that could run;
- `:page`: as `:imported`, also keeping utility classes, for the pages and sections an instance's writers make (see `Bonfire.Common.Text.SanitizePageHTML`);
- `:unsafe`: the HTML as it came, for a source whose authors are trusted (whoever can write raw HTML there could then run script here);
- anything else (`:strict`, nil): `maybe_sane_html/1`.

# `maybe_to_snake`

Converts input to snake_case.

## Examples

    iex> maybe_to_snake("CamelCase")
    "camel_case"

# `normalise_markdown_hard_breaks`

Collapses the backslash-only lines that a WYSIWYG editor's CommonMark serializer emits for visually-blank lines back into real blank lines.

Milkdown serializes a `hardBreak` node as `\` + newline, so a blank line entered with Shift+Enter arrives as a backslash-only line. CommonMark reads those as line breaks rather than paragraph breaks, collapsing the whole post into a single paragraph of `<br>`s (bonfire-app#2216, #2218).

A hard break sitting directly before a blank line is dropped too, since it would otherwise render as a literal `\` at the end of the paragraph. A hard break between two lines of text is left alone, because there it means what the author intended.

## Examples

    iex> normalise_markdown_hard_breaks("first\n\\\nsecond")
    "first\n\nsecond"

    iex> normalise_markdown_hard_breaks("one\\\n\\\ntwo")
    "one\n\ntwo"

    iex> normalise_markdown_hard_breaks("roses\\\nviolets")
    "roses\\\nviolets"

    iex> normalise_markdown_hard_breaks("trailing\\")
    "trailing"

    iex> normalise_markdown_hard_breaks("no backslashes here")
    "no backslashes here"

# `normalise_markdown_urls`

Removes editor-added escapes for ampersands and underscores inside Markdown URLs so link detection can recognise them. Leaves ordinary text and code untouched.

## Examples

    iex> normalise_markdown_urls(~S(https://www.youtube.com/watch?v=17MBllYf6OY\&start\_radio=1))
    "https://www.youtube.com/watch?v=17MBllYf6OY&start_radio=1"

    iex> normalise_markdown_urls(~S(keep \_literal\_ and `https://example.com/a\_b`))
    ~S(keep \_literal\_ and `https://example.com/a\_b`)

# `normalize_domain`

Normalizes a raw domain entry so it matches `email_domain/1` output: trims, drops a leading `@`, downcases.

## Examples

    iex> normalize_domain("  @Example.COM ")
    "example.com"

# `normalize_whitespace`

Collapses any run of whitespace (incl. newlines/tabs) into a single space and trims.

## Examples

    iex> normalize_whitespace("  hello\n  world\t! ")
    "hello world !"

# `own_paragraph_urls`

`markdown` with each URL that ends a line of a top-level paragraph (see `standalone_urls/1`: alone on its line, after a label, or ending the paragraph) moved to a paragraph of its own, and any lines after it to another, so it's alone in its paragraph once rendered to HTML, eg. for another instance to place its media (see `html_parts/3`). Only blank lines are inserted, where the URL starts and where its line ends, in place of the spaces before the URL (which would otherwise trail the line before it): nothing else the author typed is rewritten. One parse.

# `prepare_links_for_local_render`

Prepares links in HTML content for local (browser) rendering: makes local links use
LiveView navigation and adds `rel="nofollow noopener"` to external links that don't
already carry a `rel` attribute.

## Examples

    > prepare_links_for_local_render("<a href="/path">Link</a>")
    "<a href="/path" data-phx-link="redirect" data-phx-link-state="push">Link</a>"

# `prepare_links_for_remote_render`

# `random_string`

Generates a *random* string of a given length. 

See also `unique_string/1` and `unique_integer/1`

## Examples

    iex> random_string(5) |> String.length()
    5

    > random_string()
    #=> a string of length 10

# `regex_list`

# `replace_links`

Replaces the href attribute of <a> tags in HTML input using a replacements map.

Accepts a string, tree, or LazyHTML struct as input.
Returns the updated tree.

## Examples

  iex> Bonfire.Common.Text.replace_links("<a href='/foo'>test</a>", %{"/foo" => "/bar"})
  [{"a", [{"href", "/bar"}], ["test"]}]

  iex> Bonfire.Common.Text.replace_links([{"a", [{"href", "/foo"}], ["test"]}], %{"/foo" => "/bar"})
  [{"a", [{"href", "/bar"}], ["test"]}]

  iex> Bonfire.Common.Text.replace_links("<a href='/foo'>test</a>", %{"/baz" => "/qux"})
  [{"a", [{"href", "/foo"}], ["test"]}]

# `sanitizer_classes`

The CSS classes the HTML sanitiser keeps, per tag (ammonia's `allowed_classes` takes exact names, no wildcards): the classes our own markup uses (mentions, hashtags, emoji), and the ones the code highlighter emits.

The highlighter's lists are generated from Lumis rather than kept by hand: `language-*` from every language id and alias Lumis knows, and `l-*` from the highlight scopes of the code themes in use (scope `keyword.function` becomes class `l-keyword-function`), plus `l-line` and `l-line-number`. Built on first use and cached in `:persistent_term`, so a sanitise call only reads it.

# `sentence_truncate`

Truncates a string to a maximum length, ensuring it ends on a sentence boundary.

## Examples

    iex> sentence_truncate("Hello world. This is a test.", 12)
    "Hello world."

    iex> sentence_truncate("Hello world. This is a test.", 12, "...")
    "Hello world...."

# `slug`

Generates a URL-friendly slug from the given text.
The text is downcased, trimmed, spaces are replaced with dashes, and it is URI-encoded.

    iex> Bonfire.Common.Text.slug("Hello World!")
    "hello-world"

    iex> Bonfire.Common.Text.slug("Elixir Programming")
    "elixir-programming"

    iex> Bonfire.Common.Text.slug("Special & Characters")
    "special-characters"

    iex> Bonfire.Common.Text.slug(["Many", nil, ["Words"]])
    "many-words"

# `split_lines`

Splits a string into lines.

## Examples

    iex> split_lines("line1\nline2\r\nline3\rline4")
    ["line1", "line2", "line3", "line4"]

# `standalone_urls`

The URLs that stand alone in a top-level paragraph of `markdown`, in order: an image (`![](url)`), a link (`[text](url)`, which is how Linkify stores a bare URL), or a bare URL. This is where media placed in a body sits. A URL in a sentence, a list, a quote or code isn't one.

    > Bonfire.Common.Text.standalone_urls("Intro\n\n![](https://example.com/a.png)\n\nsee https://example.com/b here")
    ["https://example.com/a.png"]

# `strip_trailing_element`

Strips the last element matching `tag` from an HTML tree if all its non-whitespace
children satisfy `match_fn`.

Operates on a LazyHTML tree (list of tuples) to avoid extra string/tree conversions.
Returns the tree unchanged if the last element doesn't match.

## Examples

    iex> match_fn = fn {"a", [{"href", "/hashtag/" <> _}], _} -> true; _ -> false end
    iex> strip_trailing_element([{"p", [], ["Hello"]}, {"p", [], [{"a", [{"href", "/hashtag/ABC"}], ["#test"]}]}], "p", match_fn)
    [{"p", [], ["Hello"]}]

    iex> match_fn = fn {"a", [{"href", "/hashtag/" <> _}], _} -> true; _ -> false end
    iex> strip_trailing_element([{"p", [], ["Hello"]}, {"p", [], ["not a hashtag"]}], "p", match_fn)
    [{"p", [], ["Hello"]}, {"p", [], ["not a hashtag"]}]

# `strlen`

Returns the length of the input based on its type.

## Examples

    iex> strlen("hello")
    5

    iex> strlen([1, 2, 3])
    3

    iex> strlen(%{})
    0

    iex> strlen(nil)
    0

    iex> strlen(0)
    0

    iex> strlen(123)
    1

# `text_only`

Extracts plain text from HTML content.

## Examples

    iex> text_only("<div>Text</div>")
    "Text"

    iex> text_only({:safe, "<div>Safe Text</div>"})
    "Safe Text"

# `truncate`

Truncates a string to a maximum length, optionally adding a suffix.

## Examples

    iex> truncate("Hello world", 5)
    "Hello"

    iex> truncate("Hello world", 5, "...")
    "He..."

    iex> truncate("Hello world", 7, "...")
    "Hell..."

# `underscore_truncate`

Truncates the input string at the last underscore (`_`) if its length exceeds the given length.
If the input string is shorter than or equal to the given length, it returns the string as is.

    iex> Bonfire.Common.Text.underscore_truncate("abc_def_ghi", 4)
    "abc"

    iex> Bonfire.Common.Text.underscore_truncate("abc_def_ghi", 10)
    "abc_def"

    iex> Bonfire.Common.Text.underscore_truncate("abc_def_ghi", 5)
    "abc"

    iex> Bonfire.Common.Text.underscore_truncate("abc_def_ghi", 0)

# `unique_integer`

Generates a *unique* random integer.

"Unique" means that this function will not return the same integer more than once on the current BEAM runtime, meaning until the application is next restarted.

## Examples

    iex> unique_integer()

# `unique_string`

Generates a *unique* random string.

"Unique" means that this function will not return the same string more than once on the current BEAM runtime, meaning until the application is next restarted.

## Examples

    iex> unique_string()

# `unwrap_markdown_autolinks`

Undoes the markdown escaping that a WYSIWYG editor's CommonMark serializer applies to bare URLs and `@mentions`.

Milkdown wraps bare URLs in `<...>` autolinks and escapes a leading `@`, neither of which we want in the stored body.

## Examples

    iex> unwrap_markdown_autolinks("see <https://example.com/a> ok")
    "see  https://example.com/a  ok"

    iex> unwrap_markdown_autolinks("hi @<bob@example.com> there")
    "hi  @bob@example.com  there"

    iex> unwrap_markdown_autolinks("escaped \\@bob")
    "escaped @bob"

    iex> unwrap_markdown_autolinks("nothing to unwrap here")
    "nothing to unwrap here"

# `upcase_first`

Converts the first character of a binary to uppercase.

## Examples

    iex> upcase_first("hello")
    "Hello"

# `verb_infinitive`

Converts an English conjugated verb to its infinitive form using the `Verbs` library. Currently only supports irregular verbs.

## Examples

    > verb_infinitive("running")
    "run"

---

*Consult [api-reference.md](api-reference.md) for complete listing*
