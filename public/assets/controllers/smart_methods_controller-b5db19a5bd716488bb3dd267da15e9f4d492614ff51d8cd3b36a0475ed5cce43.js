import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [ "unitName", "unitNamePlural", "unitInput", "unitPluralInput",
    "structure", "totalSentence", "cumulativeSentence", "pointsSentence",
    "unitCard", "pointsCard", "verbCard",
    "verbPresentTense", "verbPastTense", "verbPastTenseValue", "verbPresentTenseValue",
    "swapInput", "pointsConversion" ]

  initialize() {
    this.showCorrectStructure()
    this.verbUnitSwap()
  }

  verbChange(event) {
    this.verbPresentTenseValueTargets.forEach( (elem) => { elem.textContent = this.verbPresentTenseTarget.value || "Verb (Present)" } )
    this.verbPastTenseValueTargets.forEach( (elem) => { elem.textContent = this.verbPastTenseTarget.value || "Verb (Past)" } )
  }

  unitChange(event) {
    const eventValue = ( typeof(event) != "undefined" ) && event.target.value
    const value = ( eventValue || this.unitInputTarget.value || "Unit of Measure")
    this.unitNameTargets.forEach( (elem) => { elem.textContent = value } )
  }

  unitPluralChange(event) {
    const eventValue = ( typeof(event) != "undefined" ) && event.target.value
    const value = ( eventValue || this.unitPluralInputTarget.value || "Units of Measure")
    this.unitNamePluralTargets.forEach( (elem) => { elem.textContent = value } )
  }

  verbUnitSwap() {
    if (this.swapInputTarget.checked) {
      document.querySelectorAll(".js-unit-swap").forEach( (elem) => { elem.before( elem.closest(".sentence-block").querySelector(".js-swap-target") ) } )
    } else {
      document.querySelectorAll(".js-unit-swap").forEach( (elem) => { elem.after( elem.closest(".sentence-block").querySelector(".js-swap-target") ) } )
    }
  }

  showCorrectStructure() {
    document.querySelectorAll(".accomplishment-sentence").forEach( (elem) => { elem.classList.add("hidden") } )

    if (this.getStructure() == "total") {
      this.activateSentence(this.totalSentenceTarget)
      this.unitCardTarget.classList.remove("hidden")
      this.verbCardTarget.classList.remove("hidden")
      document.querySelector(".accomplishment-sentence.total").classList.remove("hidden")
    } else if (this.getStructure() == "cumulative") {
      this.activateSentence(this.cumulativeSentenceTarget)
      this.unitCardTarget.classList.remove("hidden")
      this.verbCardTarget.classList.remove("hidden")
      document.querySelector(".accomplishment-sentence.cumulative").classList.remove("hidden")
    } else if ( this.getStructure() == "points" ) {
      this.activateSentence(this.pointsSentenceTarget)
      this.pointsCardTarget.classList.add("hidden")
      this.unitInputTarget.value = "point"
      this.unitPluralInputTarget.value = "points"
      this.verbPresentTenseTarget.value = "earn"
      this.verbPastTenseTarget.value = "earned"
      this.pointsConversionTarget.value = 1
      this.verbPastTenseTarget.classList.add("disabled")
      this.unitCardTarget.classList.add("hidden")
      this.verbCardTarget.classList.add("hidden")
      document.querySelector(".accomplishment-sentence.points").classList.remove("hidden")
      this.verbChange()
      this.unitChange()
      this.unitPluralChange()
    }
  }

  getStructure() {
    return this.structureTarget.querySelector('input:checked').value
  }

  activateSentence(sentence) {
    this.deactivateSentences()
    sentence.classList.remove("hidden")
  }

  deactivateSentences() {
    this.cumulativeSentenceTarget.classList.add("hidden")
    this.totalSentenceTarget.classList.add("hidden")
    this.pointsSentenceTarget.classList.add("hidden")
    this.pointsCardTarget.classList.remove("hidden")
    this.verbPastTenseTarget.classList.remove("disabled")
  }
};
