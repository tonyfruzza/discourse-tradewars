import Component from "@glimmer/component";

export default class TwShipStatus extends Component {
  get ship() {
    return this.args.ship;
  }

  <template>
    <div class="tw-panel tw-ship-panel">
      <div class="tw-panel-header">Ship Status</div>
      <div class="tw-panel-body">
        {{#if this.ship}}
          <div class="tw-ship-info">
            <div class="tw-ship-name">{{this.ship.name}}</div>
            <div class="tw-ship-type tw-dim">{{this.ship.ship_type_name}}</div>
          </div>

          <table class="tw-ship-stats">
            <tr>
              <td class="tw-label">Holds:</td>
              <td>{{this.ship.cargo_used}} / {{this.ship.holds}}</td>
            </tr>
            <tr>
              <td class="tw-label">Fighters:</td>
              <td>{{this.ship.fighters}}</td>
            </tr>
            <tr>
              <td class="tw-label">Shields:</td>
              <td>{{this.ship.shields}}</td>
            </tr>
            <tr>
              <td class="tw-label">Hull:</td>
              <td>{{this.ship.hull}}%</td>
            </tr>
          </table>

          {{#if this.ship.cargo.length}}
            <div class="tw-cargo-header">Cargo Manifest:</div>
            <table class="tw-cargo-table">
              {{#each this.ship.cargo as |item|}}
                <tr>
                  <td>{{item.commodity_name}}</td>
                  <td class="tw-cargo-qty">{{item.quantity}}</td>
                </tr>
              {{/each}}
            </table>
          {{else}}
            <div class="tw-dim">Cargo holds empty.</div>
          {{/if}}
        {{else}}
          <div class="tw-dim">No ship assigned. Visit Stardock to purchase one.</div>
        {{/if}}
      </div>
    </div>
  </template>
}
