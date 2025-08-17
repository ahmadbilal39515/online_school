import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [ "date", "time" ]

  initialize() {
  }

  recalculateDates() {
    this.element.querySelectorAll("article.badge-task").forEach( (elem) => {
      let newDate = moment(elem.getAttribute("data-due-date"), "YYYY-MM-DD HH:mm Z").add(this.dateDifference(), "minutes")
      elem.querySelector(".pill.date").textContent = newDate.format("h:mma on MMM Do, YYYY")
    })
  }

  newStartDate() {
    return moment(Date.parse(this.dateTarget.value + " " + this.timeTarget.value))
  }

  originalDate() {
    return moment(this.data.get("original-date"), "YYYY-MM-DD HH:mm Z")
  }

  dateDifference() {
    return this.newStartDate().diff(this.originalDate(), "minutes")
  }
};
