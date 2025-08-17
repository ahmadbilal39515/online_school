import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [ "allRecipientsToggle", "recipientsInput" ]

  initialize() {
  }

  allRecipientsToggle(e) {
    e.preventDefault()

    if (this.allRecipientsToggleTarget.getAttribute("data-show") == "all") {
      this.optionsArray.forEach( (elem) => { elem.selected = true } )
      this.allRecipientsToggleTarget.setAttribute("data-show", "none")
      this.allRecipientsToggleTarget.textContent = "Remove everyone"
    } else {
      this.optionsArray.forEach( (elem) => { elem.selected = false } )
      this.allRecipientsToggleTarget.setAttribute("data-show", "all")
      this.allRecipientsToggleTarget.textContent = "Add everyone"
    }

    this.recipientsInputTarget.dispatchEvent(new CustomEvent("chosen:updated"))
  }

  get optionsArray() {
    return Array.from(this.recipientsInputTarget.getElementsByTagName("option"))
  }
};
