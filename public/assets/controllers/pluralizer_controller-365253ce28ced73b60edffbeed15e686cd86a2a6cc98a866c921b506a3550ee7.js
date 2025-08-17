import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [ "number", "word" ]

  initialize() {
    this.nounChange()
  }

  nounChange() {
    if (parseInt(this.numberTarget.textContent || this.numberTarget.value) == 1) {
      return this.wordTarget.textContent = this.singular
    } else {
      return this.wordTarget.textContent = this.plural
    }
  }

  get singular() {
    return this.data.get("singular")
  }

  get plural() {
    return this.data.get("plural")
  }
};
