import Component from "@glimmer/component";

export default class TwPlayerStatus extends Component {
  get player() {
    return this.args.player;
  }

  <template>
    <div class="tw-status-bar">
      <span class="tw-status-item">
        <span class="tw-label">Commander:</span>
        <span class="tw-value tw-username">{{this.player.username}}</span>
      </span>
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
      <span class="tw-status-item">
        <span class="tw-label">Alignment:</span>
        <span class="tw-value">{{this.player.alignment}}</span>
      </span>
    </div>
  </template>
}
