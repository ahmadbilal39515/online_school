import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [ "donut" ]

  donutClick(event) {
    const location = this.getLocation(event)
    const zone = this.getReflectionZone(location)
    const challengeId = this.getChallengeId()
    const data = new FormData();

    data.append("donut_point[position_x]", location.x);
    data.append("donut_point[position_y]", location.y);
    data.append("donut_point[zone]", zone);
    data.append("donut_point[challenge_id]", challengeId);

    Rails.ajax({ url: this.postUrl(), type: "POST", data });
  }

  // Private

  getLocation(e) {
    const PNG_DIMS = { width: 433, height: 483 }
    const rects = e.target.getClientRects()
    const { left, top } = rects[0]
    const location = {
      x: e.clientX - left - PNG_DIMS.width / 2,
      y: e.clientY - top - PNG_DIMS.height / 2,
    }
    return location
  }

  getReflectionZone(location) {
    const COMFORT_ZONE_RADIUS = 52
    const CHALLENGE_ZONE_RADIUS = 170
    const center = { x: 0, y: 0 }
    const radialDistance = this.locationDistanceFrom(location, center)

    if (radialDistance <= COMFORT_ZONE_RADIUS) {
      return 'comfort'
    } else if (radialDistance <= CHALLENGE_ZONE_RADIUS) {
      return 'challenge'
    }
    return 'panic'
  }

  getChallengeId() {
    return this.data.get("challenge-id")
  }

  locationDistanceFrom(location, center) {
    return Math.sqrt(Math.pow(location.x - center.x, 2) + Math.pow(location.y - center.y, 2))
  }

  postUrl() {
    return this.donutTarget.dataset.url
  }
};
