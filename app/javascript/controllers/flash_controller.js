import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static values = {
    delay: { type: Number, default: 5000 },
    autoDismiss: { type: Boolean, default: true }
  }

  connect() {
    if (!this.autoDismissValue) return

    this.dismissTimer = setTimeout(() => {
      this.dismiss()
    }, this.delayValue)
  }

  disconnect() {
    clearTimeout(this.dismissTimer)
    clearTimeout(this.removeTimer)
  }

  dismiss() {
    if (this.dismissing) return
    this.dismissing = true
    clearTimeout(this.dismissTimer)

    this.element.classList.add("is-hiding")
    this.removeTimer = setTimeout(() => {
      const stack = this.element.closest(".flash-stack")
      this.element.remove()
      if (stack && stack.children.length === 0) {
        stack.remove()
      }
    }, 300)
  }
}
