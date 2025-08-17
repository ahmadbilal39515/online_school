import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["urlField"]

  open() {
    console.log("Opening modal")
    this.element.classList.remove("hidden")
    if (this.hasUrlFieldTarget) {
      this.urlFieldTarget.value = window.location.href
    }
  }

  close() {
    this.element.classList.add("hidden")
  }
};
