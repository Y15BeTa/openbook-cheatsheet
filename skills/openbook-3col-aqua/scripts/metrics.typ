{
  let books = query(<ob-book>)
  assert(books.len() == 1, message: "Expected one sheet() using the current template")
  let book = books.first().value
  let columns = query(<ob-column>)
  assert(book.actual == book.pages and columns.len() == book.columns and books.first().location().page() == book.pages,
    message: "Unexpected page or column count")
  assert(not book.indexed or query(<ob-item>).len() > 0, message: "Requested index has no targets")
  let ids = (:)
  for x in query(<ob-item>) {
    let col = query(selector(<ob-column>).before(x.location())).last().value
    assert(col.page == x.location().page(), message: "Anchor outside column")
    let k = str(col.column)
    ids.insert(k, ids.at(k, default: ()) + (x.value.code,))
  }
  columns.enumerate().map(((i, x)) => {
    let c = x.value
    assert(c.schema == 2 and c.column == i + 1 and c.page == x.location().page() and c.fill <= 100,
      message: "Unexpected column metrics")
    let key = (page: c.page, slot: c.slot, count: c.count, codes: ids.at(str(c.column), default: ()))
    if sys.inputs.at("layout-only", default: "0") == "1" { key } else { (: ..c, ..key) }
  })
}
