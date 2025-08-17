import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [ "achievedValue", "startAtValue", "endAtValue",
    "achievedDifferential", "targetDifferential", "pointsEarned", "pointsConversionRate", "circle",
    "answerToAdditionalQuestion", "categoryChooser"
  ]

  initialize() {
    this.updateAchievedDifferential()
    this.updateTargetDifferential()
    this.valueChange = _.throttle(this.valueChange, 500, { leading: false })
  }

  updateAchievedDifferential() {
    if (this.hasAchievedValueTarget) {
      this.updateCircleColor()
    }
    if (this.hasAchievedDifferentialTarget) {
      this.achievedDifferentialTarget.textContent = this.calculateAchievedDifferential()
    }
  }

  updateTargetDifferential() {
    if (this.hasTargetDifferentialTarget) {
      this.targetDifferentialTarget.textContent = this.calculateTargetDifferential()
    }
  }

  categoryChange() {
    const form = $(this.element).find("form")[0]
    Rails.fire(form, 'submit')
  }

  smartMethodChange() {
    const form = $(this.element).find("form")[0]
    Rails.fire(form, 'submit')
  }

  valueChange() {
    this.updateAchievedDifferential()
    this.updateTargetDifferential()
    this.element.querySelectorAll("[data-controller='pluralizer']").forEach( (elem) => { elem.dispatchEvent(new Event('change')) } )

    const form = $(this.element).find("form")[0]
    Rails.fire(form, 'submit')
  }

  updateCircleColor() {
    this.circleTarget.classList.remove("green", "yellow", "red");
    if (this.hasAnswerToAdditionalQuestionTarget && this.answerToAdditionalQuestionTarget.value == "") {
      if (this.element.classList.contains("overdue")) { this.circleTarget.classList.add("red") }
      return
    }
    if (parseFloat(this.achievedValueTarget.value) >= parseFloat(this.endAtValueTarget.value)) {
      this.circleTarget.classList.add("green")
    } else if (parseFloat(this.achievedValueTarget.value) > this.startValue) {
      this.circleTarget.classList.add("yellow")
    } else if ( this.element.classList.contains("overdue") ) {
      this.circleTarget.classList.add("red")
    }
  }

  remove() {
    this.element.hide()
  }

  // Private Methods

  calculateAchievedDifferential() {
    let value = ( parseFloat(this.achievedValueTarget.value || 0) - this.startValue || 0 )
    return Math.max(0, value)
  }

  calculateTargetDifferential() {
    if (this.hasEndAtValueTarget) {
      let value = ( parseFloat(this.endAtValueTarget.value || 0) - this.startValue || 0)
      return Math.max(0, value)
    } else {
      return this.startValue || 0
    }
  }

  get startValue() {
    return parseFloat(this.startAtValueTarget.value) || 0
  }
};
