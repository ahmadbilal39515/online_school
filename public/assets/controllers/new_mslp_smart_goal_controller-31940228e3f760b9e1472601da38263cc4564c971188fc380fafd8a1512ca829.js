import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [ "newGoalButton" ]

  initialize() {
  }

  addGoal() {
    if (!this.newGoalButtonTarget.classList.contains("loading")) {
      this.newGoalButtonTarget.classList.add("loading")
      Rails.fire(this.element, 'submit')
    }
  }
};
