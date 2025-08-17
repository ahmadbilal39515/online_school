import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [ "scoreInput" ]

  initialize() {
  }

  changeInputColor() {
    this.scoreInputTarget.classList.remove("danger")

    if (this.score == "") {
      return false
    } else if (this.score < -3 || this.score > 3) {
      return this.scoreInputTarget.classList.add("danger")
    }
  }

  get score() {
    return this.scoreInputTarget.value
  }
};
