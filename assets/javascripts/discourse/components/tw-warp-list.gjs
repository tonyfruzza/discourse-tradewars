import Component from "@glimmer/component";
import { service } from "@ember/service";
import { action } from "@ember/object";
import { tracked } from "@glimmer/tracking";
import { fn } from "@ember/helper";
import { on } from "@ember/modifier";

export default class TwWarpList extends Component {
  @service tradewars;
  @tracked isWarping = false;

  get warps() {
    return this.args.warps || [];
  }

  @action
  async warpTo(sectorId) {
    if (this.isWarping) {
      return;
    }
    this.isWarping = true;
    try {
      await this.tradewars.warp(sectorId);
    } catch (e) {
      // error handled by service
    } finally {
      this.isWarping = false;
    }
  }

  <template>
    <div class="tw-warp-list">
      <div class="tw-warp-header">Warps to:</div>
      {{#if this.warps.length}}
        <ul class="tw-warp-links">
          {{#each this.warps as |sectorId|}}
            <li>
              <button
                class="tw-warp-link"
                disabled={{this.isWarping}}
                {{on "click" (fn this.warpTo sectorId)}}
                type="button"
              >
                Sector {{sectorId}}
              </button>
            </li>
          {{/each}}
        </ul>
      {{else}}
        <div class="tw-dim">No warps available (dead end).</div>
      {{/if}}
    </div>
  </template>
}
