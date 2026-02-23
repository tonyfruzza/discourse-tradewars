import Component from "@glimmer/component";

export default class TwGuide extends Component {
  <template>
    <div class="tw-game-layout">
      <div class="tw-panel">
        <div class="tw-panel-header">How to Play TradeWars</div>
        <div class="tw-panel-body tw-guide-content">
          <h3>Welcome, Commander</h3>
          <p>TradeWars is a space trading game set in a shared galaxy. All players compete and cooperate in the same universe. Your goal: accumulate wealth, build your reputation, and dominate the galaxy through shrewd trading.</p>

          <h3>The Universe</h3>
          <p>The galaxy consists of hundreds of sectors connected by warp links. Sectors 1-10 are <strong>Federation Space (FedSpace)</strong> — safe zones where combat is prohibited. Beyond FedSpace lies the frontier, where ports, profits, and danger await.</p>

          <h3>Turns</h3>
          <p>Every action costs turns. You receive a daily allotment (default: 300 turns) that refreshes at midnight UTC. Warping to an adjacent sector costs 1 turn. Re-entering FedSpace from outside costs 3 turns. Trading at a port costs 1 turn. Spend your turns wisely.</p>

          <h3>Trading</h3>
          <p>Ports buy and sell three commodities:</p>
          <ul>
            <li><strong>Fuel Ore</strong> — Essential for ship operations</li>
            <li><strong>Organics</strong> — Food and biological materials</li>
            <li><strong>Equipment</strong> — Technology and manufactured goods</li>
          </ul>
          <p>Each port has a class code (e.g., SBB, BSS) that tells you what it sells (S) and buys (B) in the order: Ore/Organics/Equipment. Prices vary based on supply — buy low where stock is high, sell high where stock is low. The classic trade routes exploit these differences.</p>

          <h3>Port Classes</h3>
          <table>
            <thead><tr><th>Class</th><th>Code</th><th>Ore</th><th>Org</th><th>Equ</th></tr></thead>
            <tbody>
              <tr><td>1</td><td>SBB</td><td>Sell</td><td>Buy</td><td>Buy</td></tr>
              <tr><td>2</td><td>SSB</td><td>Sell</td><td>Sell</td><td>Buy</td></tr>
              <tr><td>3</td><td>BSS</td><td>Buy</td><td>Sell</td><td>Sell</td></tr>
              <tr><td>4</td><td>BSB</td><td>Buy</td><td>Sell</td><td>Buy</td></tr>
              <tr><td>5</td><td>BBS</td><td>Buy</td><td>Buy</td><td>Sell</td></tr>
              <tr><td>6</td><td>SBS</td><td>Sell</td><td>Buy</td><td>Sell</td></tr>
              <tr><td>7</td><td>BBB</td><td>Buy</td><td>Buy</td><td>Buy</td></tr>
              <tr><td>8</td><td>SSS</td><td>Sell</td><td>Sell</td><td>Sell</td></tr>
            </tbody>
          </table>

          <h3>Ships</h3>
          <p>Three ship types are available:</p>
          <table>
            <thead><tr><th>Ship</th><th>Holds</th><th>Cost</th><th>Style</th></tr></thead>
            <tbody>
              <tr><td>Scout Marauder</td><td>25</td><td>15,950</td><td>Fast, light</td></tr>
              <tr><td>Merchant Cruiser</td><td>75</td><td>41,300</td><td>Balanced</td></tr>
              <tr><td>Colonial Transport</td><td>250</td><td>63,600</td><td>Maximum cargo</td></tr>
            </tbody>
          </table>
          <p>More holds means more cargo per trip. New players start with a Merchant Cruiser.</p>

          <h3>Navigation</h3>
          <p>Click on warp links to move between sectors. Use the pathfinder to find the shortest route to a distant sector. Each warp costs 1 turn (3 to re-enter FedSpace).</p>

          <h3>Strategy Tips</h3>
          <ul>
            <li>Find pairs of adjacent ports where one sells what the other buys</li>
            <li>Trade in high quantities to maximize profit per turn</li>
            <li>Upgrade to a larger ship when you can afford it</li>
            <li>Watch port stock levels — prices change based on supply</li>
          </ul>

          <h3>Email Digest</h3>
          <p>Opt in to receive a daily email summary with turn refreshes, ranking changes, and galaxy news. Toggle this from the game interface.</p>
        </div>
      </div>
    </div>
  </template>
}
