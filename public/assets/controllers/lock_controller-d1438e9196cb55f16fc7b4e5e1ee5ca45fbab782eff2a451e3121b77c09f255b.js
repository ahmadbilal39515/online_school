import { Controller } from "@hotwired/stimulus"

export default class extends Controller {

  initialize() {
    if ((this.appTime < this.lockTime) || this.historyUnlocked) {
      this.element.classList.remove(this.styleClass)
    } else {
      this.element.classList.add(this.styleClass)
    }
  }

  get lockTime() {
    return new Date(this.data.get("at"))
  }

  get appTime() {
    return new Date(document.querySelector(".app-wrapper").getAttribute("data-time"))
  }

  get historyUnlocked() {
    return document.querySelector(".app-wrapper").getAttribute("data-user-edit-history") == "true"
  }

  get styleClass() {
    return this.data.get("class") || "locked"
  }
};
