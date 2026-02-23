import Component from "@glimmer/component";
import { service } from "@ember/service";
import { action } from "@ember/object";
import TwWarpList from "./tw-warp-list";

export default class TwSectorView extends Component {
  @service tradewars;

  get sector() {
    return this.args.sector;
  }

  <template>
    {{#if this.sector}}
      <div class="tw-panel tw-sector-panel">
        <div class="tw-panel-header">
          Sector {{this.sector.id}} — {{this.sector.name}}
          {{#if this.sector.is_fedspace}}
            <span class="tw-badge tw-badge-fed">FedSpace</span>
          {{/if}}
          {{#if this.sector.nebula}}
            <span class="tw-badge tw-badge-nebula">Nebula</span>
          {{/if}}
        </div>
        <div class="tw-panel-body">
          {{#if this.sector.beacon}}
            <div class="tw-beacon">[Beacon] {{this.sector.beacon}}</div>
          {{/if}}

          {{#if this.sector.port}}
            <div class="tw-port-indicator">
              <span class="tw-label">Port:</span>
              <span class="tw-value">{{this.sector.port.name}}</span>
              <span class="tw-dim">({{this.sector.port.port_type_code}})</span>
            </div>
          {{else}}
            <div class="tw-dim">No port in this sector.</div>
          {{/if}}

          {{#if this.sector.players.length}}
            <div class="tw-players-present">
              <span class="tw-label">Players here:</span>
              {{#each this.sector.players as |p|}}
                <span class="tw-player-tag">{{p.username}}</span>
              {{/each}}
            </div>
          {{/if}}

          <TwWarpList @warps={{this.sector.warps}} />
        </div>
      </div>
    {{else}}
      <div class="tw-panel">
        <div class="tw-panel-body tw-dim">Loading sector data...</div>
      </div>
    {{/if}}
  </template>
}
