import "@hotwired/turbo-rails"

document.addEventListener("turbo:load", () => {
  // Lab 9: show the selected book ISBN in the borrowing form.
  const bookSelect = document.getElementById("borrowing_book_id")
  const isbnField = document.getElementById("selected_book_isbn")
  if (bookSelect && isbnField) {
    const updateIsbn = () => {
      const option = bookSelect.selectedOptions[0]
      isbnField.value = option?.dataset.isbn || ""
    }
    bookSelect.addEventListener("change", updateIsbn)
    updateIsbn()
  }

  // Lab 9: datalist autocomplete maps the selected reader name to member_id.
  const memberInput = document.getElementById("member_autocomplete")
  const memberIdField = document.getElementById("borrowing_member_id")
  if (memberInput && memberIdField) {
    memberInput.addEventListener("input", () => {
      const option = Array.from(document.querySelectorAll("#member_names option")).find(item => item.value === memberInput.value)
      memberIdField.value = option?.dataset.memberId || ""
    })
  }

  // Lab 12: submit catalog filters into the Turbo Frame as the user types.
  const catalogForm = document.querySelector('form[data-turbo-frame="books_catalog"]')
  const queryField = catalogForm?.querySelector('input[name="query"]')
  if (catalogForm && queryField) {
    let timer
    queryField.addEventListener("input", () => {
      window.clearTimeout(timer)
      timer = window.setTimeout(() => catalogForm.requestSubmit(), 250)
    })
    catalogForm.querySelector('select[name="author_id"]')?.addEventListener("change", () => catalogForm.requestSubmit())
    catalogForm.querySelector('select[name="available"]')?.addEventListener("change", () => catalogForm.requestSubmit())
  }
})
