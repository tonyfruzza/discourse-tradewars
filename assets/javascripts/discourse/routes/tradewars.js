import DiscourseRoute from "discourse/routes/discourse";

export default class TradewarsRoute extends DiscourseRoute {
  beforeModel(transition) {
    if (!this.currentUser) {
      if (
        transition.to.name !== "tradewars.stats" &&
        transition.to.name !== "tradewars.guide"
      ) {
        this.transitionTo("login");
      }
    }
  }
}
