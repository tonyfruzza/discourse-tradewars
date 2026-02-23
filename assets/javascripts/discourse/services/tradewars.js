import Service from "@ember/service";
import { tracked } from "@glimmer/tracking";
import { ajax } from "discourse/lib/ajax";

export default class TradewarsService extends Service {
  @tracked player = null;
  @tracked sector = null;
  @tracked port = null;

  async loadPlayer() {
    try {
      this.player = await ajax("/tw/api/me");
    } catch (e) {
      this.player = null;
      throw e;
    }
  }

  async loadSector(id) {
    const path = id ? `/tw/api/sector/${id}` : "/tw/api/sector";
    try {
      this.sector = await ajax(path);
    } catch (e) {
      this.sector = null;
      throw e;
    }
  }

  async warp(targetSectorId) {
    const result = await ajax("/tw/api/sector/warp", {
      type: "POST",
      data: JSON.stringify({ target_sector_id: targetSectorId }),
      contentType: "application/json",
    });
    await this.loadPlayer();
    await this.loadSector();
    return result;
  }

  async trade(commodityId, action, quantity) {
    const result = await ajax("/tw/api/port/trade", {
      type: "POST",
      data: JSON.stringify({
        commodity_id: commodityId,
        action,
        quantity,
      }),
      contentType: "application/json",
    });
    await this.loadPlayer();
    await this.loadSector();
    return result;
  }

  async pathfind(from, to) {
    return await ajax(`/tw/api/pathfind?from=${from}&to=${to}`);
  }
}
