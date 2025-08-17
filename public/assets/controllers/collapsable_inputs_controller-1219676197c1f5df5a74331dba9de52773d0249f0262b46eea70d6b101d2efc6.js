import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [ "parent", "collapsible"]

  initialize() {
    this.collapse()
  }

  collapse(e) {
    if (this.shouldHide()) {
      this.hideInputs()
    } else {
      this.showInputs()
    }
  }

  shouldHide() {
    if ( this.parentTarget.getAttribute("data-collapse-value") ) {
      return this.parentTarget.value == this.parentTarget.getAttribute("data-collapse-value")
    } else {
      return this.parentTarget.value != this.parentTarget.getAttribute("data-expand-value")
    }
  }

  hideInputs(){
    this.collapsibleTarget.classList.add("hidden")
    this.element.querySelectorAll("input[required]").forEach( (elem) => {
      elem.removeAttribute('required')
      elem.setAttribute("data-tbrequired", true)
    } )
    if (this.clearOnCollapse) {
      this.element.querySelectorAll("input, trix-editor").forEach( (elem) => { elem.value = "" } )
    }
  }

  showInputs() {
    this.collapsibleTarget.classList.remove("hidden")
    this.element.querySelectorAll("input[data-tbrequired]").forEach( (elem) => {
      elem.setAttribute('required', 'required')
      elem.removeAttribute('data-tbrequired')
    } )
  }

  get clearOnCollapse() {
   return this.data.get("clear")
 }
};
