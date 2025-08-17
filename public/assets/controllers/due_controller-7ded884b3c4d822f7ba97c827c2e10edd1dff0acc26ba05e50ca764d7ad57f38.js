import { Controller } from "@hotwired/stimulus"

export default class extends Controller {

  initialize() {
    if (this.overdue && this.element.classList.contains("pending")) {
      this.element.classList.remove("pending")
      this.element.classList.add("overdue")
    }
  }

  get overdue() {
    return this.appTime > this.dueOn
  }

  get dueOn() {
    return new Date(this.data.get("on"))
  }

  get appTime() {
    return new Date(document.querySelector(".app-wrapper").getAttribute("data-time"))
  }
};
