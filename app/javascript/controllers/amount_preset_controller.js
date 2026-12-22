import { Controller } from "@hotwired/stimulus";

// Connects to data-controller="amount-preset"
export default class extends Controller {
  static targets = ["input"]
  set(event) {
    this.inputTarget.value = event.currentTarget.dataset.amount
    this.inputTarget.dispatchEvent(new Event("input", { bubbles: true }))
  }
}
