@doc """
info_panel: The plainest info panel.
"""
def info_panel()
  cf_panel_info("Read this first.")
end

@doc """
every_panel: One panel of each kind, all with the same text.
"""
def every_panel()
  [
    cf_panel_info("x"),
    cf_panel_warning("x"),
    cf_panel_note("x"),
    cf_panel_tip("x"),
    cf_panel_success("x")
  ]
end

@doc """
rust_code: A code block that names its language.
"""
def rust_code()
  cf_code("rust", "fn x() {}")
end

@doc """
expand_with_tip: An expand that holds a panel.
"""
def expand_with_tip()
  cf_expand("Show details", cf_panel_tip("use the API token"))
end

@doc """
green_status: A status with its colour.
"""
def green_status()
  cf_status("Green", "OK")
end

@doc """
toc_two_to_three: A table of contents held to two heading levels.
"""
def toc_two_to_three()
  cf_toc(2, 3)
end

@doc """
two_tabs: Two tabs, each with its own body.
"""
def two_tabs()
  cf_tabs([%w[Overview <p>over</p>], %w[Details <p>det</p>]])
end

@doc """
done_and_todo: A task list with one task done and one open.
"""
def done_and_todo()
  cf_tasklist([[true, "done"], [false, "todo"]])
end

@doc """
two_columns: Two columns side by side.
"""
def two_columns()
  cf_two_column("<p>L</p>", "<p>R</p>")
end

@doc """
hello: The plainest paragraph.
"""
def hello()
  cf_paragraph("hello")
end

@doc """
divider: A line across the page.
"""
def divider()
  cf_hr
end

@doc """
docs_link: A link out of the wiki.
"""
def docs_link()
  cf_link("docs", "https://example.com")
end

@doc """
titled_page_link: A link to a page under a title of our own.
"""
def titled_page_link()
  cf_page_link("4112318475", "See demo")
end

@doc """
bare_page_link: A link to a page that keeps the page's own title.
"""
def bare_page_link()
  cf_page_link("12345", nil)
end

@doc """
service_table: A table with a header row and two rows.
"""
def service_table()
  cf_table(%w[Service IP], [%w[vault 1.2.3.4], %w[auth 5.6.7.8]])
end

@doc """
ordered_body: Three parts whose order the page must keep.
"""
def ordered_body()
  cf_compose([cf_panel_info("a"), cf_hr, cf_panel_tip("b")])
end

@doc """
body_of: A page's body from its parts.
"""
def body_of(parts)
  cf_compose(parts)
end

@doc """
nested_layout: Parts inside parts, three deep.
"""
def nested_layout()
  steps = cf_tasklist([[true, "render"], [false, "upload"]])
  cf_two_column(
    cf_expand("Show details", cf_panel_tip("use the API token")),
    cf_tabs(
      [["Code", cf_code("rust", "Png.render(&d, &theme)")], ["Steps", steps]]
    )
  )
end
