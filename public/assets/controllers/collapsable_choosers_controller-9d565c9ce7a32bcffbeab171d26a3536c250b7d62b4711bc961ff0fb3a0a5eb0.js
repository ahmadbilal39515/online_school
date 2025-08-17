import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [ "select", "chosen", "chosenWrapper"]

  initialize() {
    if ( this.selectTarget.value != "specific" ) {
      this.chosenWrapperTarget.classList.add("hidden")
    }

    if ( this.hasChoices() ) {
      this.selectTarget.value = "specific"
      this.chosenWrapperTarget.classList.remove("hidden")
    }
  }

  hasChoices() {
    return $(this.chosenTarget).val().length > 0
  }

  selectChange() {
    if ( this.selectTarget.value != "specific" ) {
      this.chosenWrapperTarget.classList.add("hidden")
      $(this.chosenTarget).val("")
      $(this.chosenTarget).trigger("chosen:updated")
    } else {
      this.chosenWrapperTarget.classList.remove("hidden")
    }
  }
};
