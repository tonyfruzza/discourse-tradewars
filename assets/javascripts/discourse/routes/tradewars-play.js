import DiscourseRoute from "discourse/routes/discourse";
import { service } from "@ember/service";

export default class TradewarsPlayRoute extends DiscourseRoute {
  @service tradewars;

  async model() {
    await this.tradewars.loadPlayer();
    return { player: this.tradewars.player };
  }
}
