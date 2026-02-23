import Component from "@glimmer/component";
import { service } from "@ember/service";
import TwPlayerStatus from "./tw-player-status";
import TwSectorView from "./tw-sector-view";
import TwShipStatus from "./tw-ship-status";
import TwPortPanel from "./tw-port-panel";

export default class TwGameLayout extends Component {
  @service tradewars;

  get player() {
    return this.tradewars.player;
  }

  get sector() {
    return this.tradewars.sector;
  }

  get port() {
    return this.tradewars.port;
  }

  get ship() {
    return this.tradewars.ship;
  }

  get error() {
    return this.tradewars.error;
  }

  <template>
    <div class="tw-game-layout">
      {{#if this.error}}
        <div class="tw-error-banner">{{this.error}}</div>
      {{/if}}

      {{#if this.player}}
        <TwPlayerStatus @player={{this.player}} />

        <div class="tw-main">
          <div class="tw-content">
            <TwSectorView @sector={{this.sector}} />
            {{#if this.port}}
              <TwPortPanel @port={{this.port}} />
            {{/if}}
          </div>

          <div class="tw-sidebar">
            <TwShipStatus @ship={{this.ship}} />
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
  </template>
}
