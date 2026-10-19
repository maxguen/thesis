local function is_doi_url(target)
  return target:match("^https?://doi%.org/") or target:match("^https?://dx%.doi%.org/")
end

local function inline_text(inlines)
  return pandoc.utils.stringify(pandoc.Inlines(inlines))
end

local function link_filter(link)
  if is_doi_url(link.target) then
    local text = inline_text(link.content)
    if text:match("doi%.org/") or text:match("^doi:") then
      return link
    end
  end

  return link.content
end

local function strip_non_doi_links(blocks)
  return pandoc.walk_block(pandoc.Div(blocks), {
    Link = link_filter
  }).content
end

function Div(div)
  if div.classes:includes("csl-entry") then
    div.content = strip_non_doi_links(div.content)
    return div
  end
end

function Span(span)
  if span.classes:includes("citation") then
    span.content = pandoc.walk_inline(span, {
      Link = link_filter
    }).content
    return span
  end
end
