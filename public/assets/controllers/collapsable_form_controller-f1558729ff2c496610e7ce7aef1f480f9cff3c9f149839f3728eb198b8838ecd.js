import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [ "button", "content", "cancel", "form" ]

  expand(e) {
    e.preventDefault()
    this.buttonTarget.classList.add("hidden")
    this.contentTarget.classList.remove("hidden")
  }

  collapse(e) {
    e.preventDefault()
    this.buttonTarget.classList.remove("hidden")
    this.contentTarget.classList.add("hidden")
    this.formTarget.reset()
  }
};
