import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [ "milestone" ]

  initialize() {
    this.expandNextMilestone()
  }

  // private

  expandNextMilestone() {
    let keepLooking = true
    this.milestoneTargets.forEach( (elem) => {
      if (elem.classList.contains("in_progress")) { keepLooking = false }

      if (keepLooking && elem.classList.contains("not_yet_started")) {
        $(elem.querySelector(".collapse")).collapse("show")
        keepLooking = false
      }
    })
  }
};
