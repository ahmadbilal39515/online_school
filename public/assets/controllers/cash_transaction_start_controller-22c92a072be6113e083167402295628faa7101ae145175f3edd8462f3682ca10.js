import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [ "amount", "amountWrapper" ]

  initialize() {
    this.resetAmout()
  }

  amountChange(e) {
    let thekeycode = e.which ? e.keyCode : e.charCode

    // Allow only numbers
    if (thekeycode <= 47 || thekeycode >= 58) {
      e.preventDefault()
      return
    }

    // Allow only 3 digits
    if (this.amountTarget.value.length >= 5) {
      e.preventDefault()
      return
    }

    if (this.amountTarget.value === "0") {
      e.preventDefault();
      this.amountTarget.value = String.fromCharCode(e.keyCode);
      this.amountTarget.value.replace(this.amountTarget.value, "");
    }
  }

  submit(e) {
    if (this.amountTarget.value <= 0) {
      e.preventDefault()
      const wrapper = this.amountWrapperTarget
      this.resetAmout()

      wrapper.classList.add("shake")
      setTimeout(function(){ wrapper.classList.remove("shake") }, 1000)
    }
  }

  resetAmout() {
    this.amountTarget.value = 0
    this.amountTarget.focus()
    this.amountTarget.setSelectionRange(1, 1)
  }
};
