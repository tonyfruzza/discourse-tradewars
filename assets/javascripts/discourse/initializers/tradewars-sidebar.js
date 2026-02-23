import { withPluginApi } from "discourse/lib/plugin-api";

export default {
  name: "tradewars-sidebar",
  initialize() {
    withPluginApi("1.34.0", (api) => {
      if (!api.container.lookup("site-settings:main").tradewars_enabled) {
        return;
      }

      api.addSidebarSection(
        (BaseCustomSidebarSection, BaseCustomSidebarSectionLink) => {
          const TradewarsLink = class extends BaseCustomSidebarSectionLink {
            get name() {
              return "tradewars-play";
            }

            get route() {
              return "tradewars.play";
            }

            get title() {
              return "TradeWars";
            }

            get text() {
              return "TradeWars";
            }

            get prefixType() {
              return "icon";
            }

            get prefixValue() {
              return "rocket";
            }
          };

          const TradewarsSection = class extends BaseCustomSidebarSection {
            get name() {
              return "tradewars";
            }

            get title() {
              return "TradeWars";
            }

            get text() {
              return "TradeWars";
            }

            get links() {
              return [new TradewarsLink()];
            }

            get displaySection() {
              return true;
            }
          };

          return TradewarsSection;
        },
      );
    });
  },
};
