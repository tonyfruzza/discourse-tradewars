import Component from "@glimmer/component";
import { tracked } from "@glimmer/tracking";
import { action } from "@ember/object";
import { ajax } from "discourse/lib/ajax";

export default class TwLeaderboard extends Component {
  @tracked rankings = null;
  @tracked isLoading = true;

  constructor() {
    super(...arguments);
    this.loadRankings();
  }

  async loadRankings() {
    try {
      this.rankings = await ajax("/tw/stats/rankings");
    } catch (e) {
      this.rankings = [];
    } finally {
      this.isLoading = false;
    }
  }

  <template>
    <div class="tw-panel tw-leaderboard">
      <div class="tw-panel-header">Galactic Rankings</div>
      <div class="tw-panel-body">
        {{#if this.isLoading}}
          <div class="tw-dim">Loading rankings...</div>
        {{else if this.rankings.length}}
          <table>
            <thead>
              <tr>
                <th>Rank</th>
                <th>Commander</th>
                <th>Credits</th>
                <th>Alignment</th>
                <th>Experience</th>
              </tr>
            </thead>
            <tbody>
              {{#each this.rankings as |entry|}}
                <tr>
                  <td>{{entry.rank}}</td>
                  <td>{{entry.username}}</td>
                  <td>{{entry.credits}}</td>
                  <td>{{entry.alignment}}</td>
                  <td>{{entry.experience}}</td>
                </tr>
              {{/each}}
            </tbody>
          </table>
        {{else}}
          <div class="tw-dim">No players yet. Be the first to join!</div>
        {{/if}}
      </div>
    </div>
  </template>
}
