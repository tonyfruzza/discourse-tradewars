import Service from "@ember/service";
import { tracked } from "@glimmer/tracking";
import { ajax } from "discourse/lib/ajax";

export default class TradewarsService extends Service {
  @tracked player = null;
  @tracked sector = null;
  @tracked port = null;
  @tracked ship = null;
  @tracked error = null;

  async loadPlayer() {
    try {
      this.player = await ajax("/tw/api/me");
      this.error = null;
    } catch (e) {
      this.player = null;
      this.error = e?.jqXHR?.responseJSON?.detail || "Failed to load player";
      throw e;
    }
  }

  async loadSector(id) {
    const path = id ? `/tw/api/sector/${id}` : "/tw/api/sector";
    try {
      this.sector = await ajax(path);
      this.error = null;
    } catch (e) {
      this.sector = null;
      this.error = e?.jqXHR?.responseJSON?.detail || "Failed to load sector";
      throw e;
    }
  }

  async loadPort() {
    try {
      this.port = await ajax("/tw/api/port");
      this.error = null;
    } catch (e) {
      this.port = null;
      // 404 = no port in sector, not an error
      if (e?.jqXHR?.status !== 404) {
        this.error = e?.jqXHR?.responseJSON?.detail || "Failed to load port";
      }
    }
  }

  async loadShip() {
    try {
      this.ship = await ajax("/tw/api/ship");
      this.error = null;
    } catch (e) {
      this.ship = null;
    }
  }

  async warp(targetSectorId) {
    try {
      const result = await ajax("/tw/api/sector/warp", {
        type: "POST",
        data: JSON.stringify({ target_sector_id: targetSectorId }),
        contentType: "application/json",
      });
      await this.loadPlayer();
      await this.loadSector();
      await this.loadPort();
      await this.loadShip();
      this.error = null;
      return result;
    } catch (e) {
      this.error = e?.jqXHR?.responseJSON?.detail || "Warp failed";
      throw e;
    }
  }

  async trade(commodityId, action, quantity) {
    try {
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
      await this.loadPort();
      await this.loadShip();
      this.error = null;
      return result;
    } catch (e) {
      this.error = e?.jqXHR?.responseJSON?.detail || "Trade failed";
      throw e;
    }
  }

  async pathfind(from, to) {
    return await ajax(`/tw/api/pathfind?src=${from}&to=${to}`);
  }

  async loadAll() {
    await this.loadPlayer();
    await this.loadSector();
    await this.loadPort();
    await this.loadShip();
  }
}
