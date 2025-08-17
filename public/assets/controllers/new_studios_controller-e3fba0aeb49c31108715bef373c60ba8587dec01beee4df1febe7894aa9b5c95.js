import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["templateOrBlank", "startDateWrapper", "selectedTemplateId"]

  initialize() {
    this.selectNewStudioTemplateOption()
    this.toggleStudioOffering()
  }

  selectNewStudioTemplateOption(event) {
    let selected = this.element.querySelector(".template-studio-option")
    if (event) {
      event.preventDefault()
      selected = event.target.closest(".template-studio-option")
    }

    this.element.querySelectorAll(".template-studio-option").forEach((elem) => { elem.classList.remove("active") })
    selected.classList.add("active")
    this.selectedTemplateIdTarget.value = selected.getAttribute("data-id")
    this.toggleStartDate()
  }

  toggleStartDate() {
    if (this.templateOrBlankTarget.value == "template" && this.selectedOption.getAttribute("data-start-date")) {
      this.startDateWrapperTarget.classList.remove("hidden")
      this.startDateWrapperTarget.querySelector("input").value = this.selectedOption.getAttribute("data-start-date")
      this.startDateWrapperTarget.querySelector(".js-new-studio-start-date-hint").innerHTML = this.startDateHint
    } else {
      this.startDateWrapperTarget.classList.add("hidden")
      this.startDateWrapperTarget.querySelector("input").value = ""
    }
  }

  toggleStudioOffering() {
    if (this.templateOrBlankTarget.value == "blank") {
      this.element.querySelector(".template-studio-options-wrapper").classList.add("hidden")
      this.element.querySelector(".weekly-tracker-style-wrapper").classList.remove("hidden")
      this.selectedTemplateIdTarget.value = null
    } else {
      this.element.querySelector(".template-studio-options-wrapper").classList.remove("hidden")
      this.element.querySelector(".weekly-tracker-style-wrapper").classList.add("hidden")
      this.selectedTemplateIdTarget.value = this.element.querySelector(".template-studio-option").getAttribute("data-id")
    }

    this.toggleStartDate()
  }

  get selectedOption() {
    return this.element.querySelector(".template-studio-option.active")
  }

  get startDateHint() {
    return `The template Studio has a start date of
    <span class="semi-bold">${this.selectedOption.getAttribute("data-start-day")}, ${this.selectedOption.getAttribute("data-start-date")}</span>.
    For new studios, we recommend shifting all dates to match your new studio's calendar.
    Please specify the first <span class="semi-bold">${this.selectedOption.getAttribute("data-start-day")}</span> in the first session.`
  }
};
