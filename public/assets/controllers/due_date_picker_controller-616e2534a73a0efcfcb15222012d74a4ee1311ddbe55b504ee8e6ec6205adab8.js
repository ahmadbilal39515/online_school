import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [ 
    "selection", 
    "dateAndTimeWrapper", 
    "dateInput", 
    "canHaveCustomDatesInput", 
    "noDueDateAlert", 
    "autoScheduleDayInput"
  ]

  initialize() {
    this.changeSelection()
  }

  changeSelection() {
    const selection = this.getSelection()
    if (selection !== "auto_schedule") {
      this.autoScheduleDayInputTarget.value = ""
    }

    if (selection == "specific_date") {
      this.dateAndTimeWrapperTarget.classList.remove("hidden")
      this.noDueDateAlertTarget.classList.add("hidden")
      this.canHaveCustomDatesInputTarget.value = "false"
      this.autoScheduleDayInputTarget.classList.add("hidden")
    } else if (selection == "no_due_date") {
      this.dateAndTimeWrapperTarget.classList.add("hidden")
      this.noDueDateAlertTarget.classList.remove("hidden")
      this.dateInputTarget.value = ""
      this.canHaveCustomDatesInputTarget.value = "false"
      this.autoScheduleDayInputTarget.classList.add("hidden")
    } else if (selection == "student_scheduled") {
      this.dateAndTimeWrapperTarget.classList.add("hidden")
      this.noDueDateAlertTarget.classList.add("hidden")
      this.dateInputTarget.value = ""
      this.canHaveCustomDatesInputTarget.value = "true"
      this.autoScheduleDayInputTarget.classList.add("hidden")
    } else if (selection == "auto_schedule") {
      this.autoScheduleDayInputTarget.classList.remove("hidden")
      this.dateAndTimeWrapperTarget.classList.add("hidden")
      this.noDueDateAlertTarget.classList.add("hidden")
      this.dateInputTarget.value = ""
      this.canHaveCustomDatesInputTarget.value = "false"
    }
  }

  getSelection() {
    if (this.hasSelectionTarget) {
      const checked = this.selectionTarget.querySelector('input:checked')
      return checked ? checked.value : null
    }
    return null
  }

  dateInputOutOfRange() {
    return this.selectedDateAsDay() && !this.data.get("trackerDays").includes(this.selectedDateAsDay())
  }

  selectedDateAsDay() {
    return this.dateInputTarget.value && moment(Date.parse(this.dateInputTarget.value)).format("dddd")
  }
};
