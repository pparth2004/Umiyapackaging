import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["menu", "toggle"]

  connect() {
    this.onScroll = this.handleScroll.bind(this)
    this.onKeydown = this.handleKeydown.bind(this)
    window.addEventListener("scroll", this.onScroll, { passive: true })
    document.addEventListener("keydown", this.onKeydown)
    this.handleScroll()
  }

  disconnect() {
    window.removeEventListener("scroll", this.onScroll)
    document.removeEventListener("keydown", this.onKeydown)
  }

  toggle() {
    const isOpen = this.menuTarget.classList.toggle("is-open")
    this.toggleTarget.classList.toggle("is-open", isOpen)
    this.toggleTarget.setAttribute("aria-expanded", String(isOpen))
  }

  close() {
    if (!this.hasMenuTarget) return
    this.menuTarget.classList.remove("is-open")
    this.toggleTarget.classList.remove("is-open")
    this.toggleTarget.setAttribute("aria-expanded", "false")
  }

  handleScroll() {
    this.element.classList.toggle("is-scrolled", window.scrollY > 12)
  }

  handleKeydown(event) {
    if (event.key === "Escape") this.close()
  }
}
