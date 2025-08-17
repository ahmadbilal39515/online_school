import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [ "switchInput", "collapsable"]

  initialize() {
    this.collapse(false, true)
  }

  collapse(event, onInitialize=false) {
    if ( this.switchInputTarget.checked ) {
      this.collapsableTarget.classList.remove("hidden")
      this.toggleOnRequiredInputs()
      this.switchInputTarget.closest(".subtitle.with-separator").classList.remove("inactive")
      $(document.body).trigger("sticky_kit:recalc")
    } else {
      if (!onInitialize && this.hasUndeleteableContent()) {
        this.showUndeleteableContent(event)
        return false
      }
      this.collapsableTarget.classList.add("hidden")
      this.collapsableTarget.querySelectorAll("input, trix-editor").forEach( (elem) => { elem.value = "" } )
      this.toggleOffRequiredInputs()
      this.switchInputTarget.closest(".subtitle.with-separator").classList.add("inactive")
    }
  }

  // Private

  showUndeleteableContent(event) {
    this.collapsableTarget.querySelectorAll("input[data-behavior=undeleteable], trix-editor[data-behavior=undeleteable]").forEach( (elem) => {
      if (elem.value) {
        this.shake(elem)
        if (elem.tagName == "TRIX-EDITOR") { this.shake(elem.previousSibling) }
      }
    } )
    event.preventDefault()
  }

  hasUndeleteableContent() {
    let boolean = false
    this.collapsableTarget.querySelectorAll("input[data-behavior=undeleteable], trix-editor[data-behavior=undeleteable]").forEach( (elem) => { if (elem.value) { boolean = true } } )
    return boolean
  }

  shake(elem) {
    elem.classList.add("shake", "box-shadow-required")
    setTimeout(function(){ elem.classList.remove("shake", "box-shadow-required") }, 1000)
  }

  toggleOnRequiredInputs() {
    this.collapsableTarget.querySelectorAll("input[data-tbrequired]").forEach( (elem) => {
      elem.setAttribute('required', 'required')
      elem.removeAttribute('data-tbrequired')
    } )
  }

  toggleOffRequiredInputs() {
    this.collapsableTarget.querySelectorAll("input[required]").forEach( (elem) => {
      elem.removeAttribute('required')
      elem.setAttribute("data-tbrequired", true)
    } )
  }
};
