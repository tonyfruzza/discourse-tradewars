import Component from "@glimmer/component";
import { tracked } from "@glimmer/tracking";
import { service } from "@ember/service";
import { on } from "@ember/modifier";

export default class TwGameLayout extends Component {
  @service tradewars;

  get player() {
    return this.tradewars.player;
  }

  <template>
    <div class="tw-game-layout">
      <div class="tw-header">
        <h1 class="tw-title">TradeWars</h1>
        {{#if this.player}}
          <div class="tw-status-bar">
            <span class="tw-status-item">
              <span class="tw-label">Credits:</span>
              <span class="tw-value">{{this.player.credits}}</span>
            </span>
            <span class="tw-status-item">
              <span class="tw-label">Sector:</span>
              <span class="tw-value">{{this.player.sector_id}}</span>
            </span>
            <span class="tw-status-item">
              <span class="tw-label">Turns:</span>
              <span class="tw-value">{{this.player.turns_remaining}}</span>
            </span>
          </div>
        {{/if}}
      </div>

      <div class="tw-main">
        {{#if this.player}}
          <div class="tw-panel">
            <div class="tw-panel-header">Welcome, {{this.player.username}}</div>
            <div class="tw-panel-body">
              <p>You are in sector {{this.player.sector_id}}.</p>
              <p>Credits: {{this.player.credits}} | Turns remaining: {{this.player.turns_remaining}}</p>
              <p class="tw-dim">Full sector view coming in Phase 3...</p>
            </div>
          </div>
        {{else}}
          <div class="tw-panel">
            <div class="tw-panel-body">
              <p>Contacting Stardock...</p>
            </div>
          </div>
        {{/if}}
      </div>
    </div>
  </template>
}
