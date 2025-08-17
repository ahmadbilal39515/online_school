import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [ "source", "button" ]

  copy(event) {
    event.preventDefault()
    this.sourceTarget.select()
    this.buttonTarget.textContent = "Copied!"
    document.execCommand("copy")
  }
};
