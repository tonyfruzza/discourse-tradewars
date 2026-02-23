import Component from "@glimmer/component";
import { service } from "@ember/service";
import { action } from "@ember/object";
import { tracked } from "@glimmer/tracking";
import { fn, get } from "@ember/helper";
import { on } from "@ember/modifier";
import { eq } from "truth-helpers";

export default class TwPortPanel extends Component {
  @service tradewars;
  @tracked quantities = {};
  @tracked isTrading = false;
  @tracked tradeResult = null;

  get port() {
    return this.args.port;
  }

  @action
  updateQuantity(commodityId, event) {
    this.quantities = {
      ...this.quantities,
      [commodityId]: parseInt(event.target.value, 10) || 0,
    };
  }

  @action
  async executeTrade(commodityId, tradeAction) {
    const qty = this.quantities[commodityId] || 0;
    if (qty <= 0) {
      return;
    }
    this.isTrading = true;
    this.tradeResult = null;
    try {
      const result = await this.tradewars.trade(commodityId, tradeAction, qty);
      this.tradeResult = result;
      this.quantities = { ...this.quantities, [commodityId]: 0 };
    } catch (e) {
      // error handled by service
    } finally {
      this.isTrading = false;
    }
  }

  <template>
    {{#if this.port}}
      <div class="tw-panel tw-port-panel">
        <div class="tw-panel-header">
          {{this.port.name}}
          <span class="tw-dim">(Class {{this.port.port_type_code}})</span>
        </div>
        <div class="tw-panel-body">
          {{#if this.tradeResult}}
            <div class="tw-trade-result">
              {{this.tradeResult.action}} {{this.tradeResult.quantity}}
              {{this.tradeResult.commodity}} @
              {{this.tradeResult.price_per_unit}}/unit =
              {{this.tradeResult.total}} credits
            </div>
          {{/if}}

          <table class="tw-port-table">
            <thead>
              <tr>
                <th>Commodity</th>
                <th>Mode</th>
                <th>Stock</th>
                <th>Price</th>
                <th>Qty</th>
                <th>Action</th>
              </tr>
            </thead>
            <tbody>
              {{#each this.port.stock as |item|}}
                <tr>
                  <td>{{item.commodity_name}}</td>
                  <td>
                    {{#if (eq item.mode "sell")}}
                      <span class="tw-mode-sell">SELLING</span>
                    {{else}}
                      <span class="tw-mode-buy">BUYING</span>
                    {{/if}}
                  </td>
                  <td>{{item.quantity}}/{{item.max_quantity}}</td>
                  <td class="tw-price">{{item.price}}</td>
                  <td>
                    <input
                      type="number"
                      class="tw-qty-input"
                      min="0"
                      value={{get this.quantities item.commodity_id}}
                      {{on "input" (fn this.updateQuantity item.commodity_id)}}
                    />
                  </td>
                  <td>
                    {{#if (eq item.mode "sell")}}
                      <button
                        class="tw-trade-btn tw-btn-buy"
                        disabled={{this.isTrading}}
                        {{on "click" (fn this.executeTrade item.commodity_id "buy")}}
                        type="button"
                      >
                        BUY
                      </button>
                    {{else}}
                      <button
                        class="tw-trade-btn tw-btn-sell"
                        disabled={{this.isTrading}}
                        {{on "click" (fn this.executeTrade item.commodity_id "sell")}}
                        type="button"
                      >
                        SELL
                      </button>
                    {{/if}}
                  </td>
                </tr>
              {{/each}}
            </tbody>
          </table>
        </div>
      </div>
    {{/if}}
  </template>
}
