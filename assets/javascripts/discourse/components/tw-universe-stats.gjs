import Component from "@glimmer/component";
import { tracked } from "@glimmer/tracking";
import { ajax } from "discourse/lib/ajax";

export default class TwUniverseStats extends Component {
  @tracked stats = null;
  @tracked isLoading = true;

  constructor() {
    super(...arguments);
    this.loadStats();
  }

  async loadStats() {
    try {
      this.stats = await ajax("/tw/stats/universe");
    } catch (e) {
      this.stats = null;
    } finally {
      this.isLoading = false;
    }
  }

  <template>
    <div class="tw-panel tw-universe-stats">
      <div class="tw-panel-header">Universe Statistics</div>
      <div class="tw-panel-body">
        {{#if this.isLoading}}
          <div class="tw-dim">Loading universe data...</div>
        {{else if this.stats}}
          <table class="tw-stats-table">
            <tr>
              <td class="tw-label">Total Sectors:</td>
              <td>{{this.stats.total_sectors}}</td>
            </tr>
            <tr>
              <td class="tw-label">Trading Ports:</td>
              <td>{{this.stats.total_ports}}</td>
            </tr>
            <tr>
              <td class="tw-label">Active Players:</td>
              <td>{{this.stats.total_players}}</td>
            </tr>
            <tr>
              <td class="tw-label">Warp Connections:</td>
              <td>{{this.stats.total_warps}}</td>
            </tr>
          </table>
        {{else}}
          <div class="tw-dim">Universe not yet generated.</div>
        {{/if}}
      </div>
    </div>
  </template>
}
