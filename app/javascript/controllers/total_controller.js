import { Controller } from "@hotwired/stimulus";

// Connects to data-controller="total"
export default class extends Controller {
  static targets = ["price", "count", "output"];

  connect() {
    this.update()
  }

  update() {
    const price = parseInt(this.priceTarget.value, 10) || 0
    const count = parseInt(this.countTarget.value, 10) || 0
    this.outputTarget.textContent = (price * count).toLocaleString("ja-JP") + "円"
  }
}
