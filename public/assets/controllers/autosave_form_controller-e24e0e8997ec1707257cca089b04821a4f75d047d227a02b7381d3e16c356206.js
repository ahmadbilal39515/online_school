import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  inputChange() {
    Rails.fire(this.element, 'submit')
  }

  formSubmit() {
    Rails.fire(this.element, 'submit')
  }
};
