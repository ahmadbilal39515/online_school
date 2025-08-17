import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [ "forms", "checklist", "donutPointForm", "question",
                     "answer", "disclaimer", "questionForm" ]

  initialize() {
    this.updateChecklist()
    if (this.hasQuestionTarget) { this.updateAnswerFormState() }
  }

  updateChecklist() {
    this.updateChecklistCircleColor( this.getChecklistCircle("comfort"), this.countZonePoints("comfort") >= 1 )
    this.updateChecklistCircleColor( this.getChecklistCircle("challenge"), this.countZonePoints("challenge") >= 2 )
    this.updateChecklistCircleColor( this.getChecklistCircle("panic"), this.countZonePoints("panic") >= 1 )
    if (this.hasQuestionTarget) {
      this.updateChecklistCircleColor( this.getChecklistCircle("question"), this.hasAnsweredQuestion() )
      this.updateAnswerFormState()
    }
  }

  updateAnswerFormState() {
    if (this.donutPointsCompleted() >= 3) {
      this.questionTarget.classList.remove("disabled")
      this.disclaimerTarget.classList.add("hidden")
      if ( this.hasQuestionFormTarget ) { this.questionFormTarget.classList.remove("hidden") }
    } else {
      this.questionTarget.classList.add("disabled")
      this.disclaimerTarget.classList.remove("hidden")
      if ( this.hasQuestionFormTarget ) { this.questionFormTarget.classList.add("hidden") }
    }
  }

  donutPointsCompleted() {
    return this.checklistTarget.getElementsByClassName("check-circle complete").length
  }

  getChecklistCircle(zone) {
    return this.checklistTarget.getElementsByClassName(zone)[0]
  }

  updateChecklistCircleColor(circle, boolean) {
    boolean ? circle.classList.add("complete") : circle.classList.remove("complete")
  }

  countZonePoints(zone) {
    let total = 0
    this.donutPointFormTargets.forEach( (elem) =>
      { elem.classList.contains(zone) &&
        $(elem).find("#donut_point_content").val().length > 0 &&
        total++
      }
    )
    return total
  }

  hasAnsweredQuestion() {
    return this.hasAnswerTarget && this.answerTarget.textContent.length > 0
  }
};
