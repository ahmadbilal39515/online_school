import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [ "startAtValue", "endAtValue", "goalValue", "wrapper", "answerToAdditionalQuestion", "metaInfo" ]

  initialize() {
    this.updateInputStates()
    this.inputChange = _.throttle(this.inputChange, 500, { leading: false })
  }

  inputChange(e) {
    const form = $(e.target).closest("form")[0]
    Rails.fire(form, 'submit')
    this.updateInputStates()
  }

  updateInputStates() {
    this.disabledOrEnabled()
    this.updateFilledInStatus()
    this.updateMetaInfo()
    this.updateColors()
  }

  disabledOrEnabled() {
    if (this.startAtValueTarget.value.length > 0) {
      this.endAtValueTarget.classList.remove("disabled")
    } else {
      this.endAtValueTarget.classList.add("disabled")
    }
  }

  updateFilledInStatus() {
    if (this.startAtValueTarget.value.length > 0) {
      this.wrapperTarget.classList.add("start-value-filled-in")
    } else {
      this.wrapperTarget.classList.remove("start-value-filled-in")
    }

    if (this.endAtValueTarget.value.length > 0) {
      this.wrapperTarget.classList.add("end-value-filled-in")
    } else {
      this.wrapperTarget.classList.remove("end-value-filled-in")
    }

    if (this.hasAnswerToAdditionalQuestionTarget && this.answerToAdditionalQuestionTarget.value.length > 0) {
      this.hasAdditionalQuestionAnswer = true
    } else {
      this.hasAdditionalQuestionAnswer = false
    }
  }

  updateColors() {
    this.wrapperTarget.classList.remove("smart-goal--green", "smart-goal--yellow", "smart-goal--red", "smart-goal--blue");

    if (this.meetsAdditionalQuestionRequirement && this.achievedDifferential >= 0 ) {
      this.wrapperTarget.classList.add("smart-goal--green")
    } else if (this.meetsAdditionalQuestionRequirement && this.targetDifferential + this.achievedDifferential > 0 ) {
      this.wrapperTarget.classList.add("smart-goal--yellow")
    } else if (this.targetDifferential + this.achievedDifferential <= 0) {
      this.wrapperTarget.classList.add("smart-goal--red")
    } else {
      this.wrapperTarget.classList.add("smart-goal--blue")
    }
  }

  updateMetaInfo() {
    if (!this.hasMetaInfoTarget) {
      return false
    }

    const metaEndAtElement = this.endAtValueTarget.closest(".smart-goal-panel").querySelectorAll(".meta")[0]
    const metaGoalElement = this.hasGoalValueTarget && this.goalValueTarget.closest(".smart-goal-panel").querySelectorAll(".meta")[0]

    if (this.endAtStartAtDifferential) {
      metaEndAtElement.querySelectorAll(".meta--differential")[0].textContent = this.numberFormatting( this.endAtStartAtDifferential )
      if (this.endAtStartAtDifferential < 0) { metaEndAtElement.classList.add("red") } else { metaEndAtElement.classList.remove("red") };
      metaEndAtElement.classList.add("active")
    } else {
      metaEndAtElement.classList.remove("active")
    }

    if (this.hasGoalValueTarget && this.targetDifferential) {
      metaGoalElement.querySelectorAll(".meta--differential")[0].textContent = this.numberFormatting( this.targetDifferential )
      if (this.targetDifferential < 0) { metaGoalElement.classList.add("red") } else { metaGoalElement.classList.remove("red") };
      metaGoalElement.classList.add("active")
    } else if (this.hasGoalValueTarget) {
      metaGoalElement.classList.remove("active")
    }
  }

  // Private

  get achievedDifferential() {
    return parseFloat(this.endAtValueTarget.value) - this.startValue
  }

  get endAtStartAtDifferential() {
    return parseFloat(this.endAtValueTarget.value) - parseFloat(this.startAtValueTarget.value)
  }

  get targetDifferential() {
    if (this.hasGoalValueTarget) {
      return parseFloat(this.goalValueTarget.value) - parseFloat(this.startAtValueTarget.value)
    } else {
      return parseFloat(this.startAtValueTarget.value)
    }
  }

  get startValue() {
    if (this.hasGoalValueTarget) {
      return parseFloat(this.goalValueTarget.value)
    } else {
      return parseFloat(this.startAtValueTarget.value)
    }
  }

  get additionalQuestionRequirement() {
    return this.data.get("additional-question-requirement")
  }

  get hasAdditionalQuestionAnswer() {
    return this.data.get("has-additional-question-answer")
  }

  get meetsAdditionalQuestionRequirement() {
    return this.additionalQuestionRequirement != "required" || this.hasAdditionalQuestionAnswer == "true"
  }

  set hasAdditionalQuestionAnswer(value) {
    this.data.set("has-additional-question-answer", value)
  }

  numberFormatting(number) {
    return ( number > 0 ? '+' : '' ) + number
  }
};
