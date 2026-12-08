# TradeX — Walkthrough Video Plan (4–6 Minutes)

Target runtime: **5 minutes 15 seconds** on Android / iOS / Desktop build with live simulated quotes running.

## Segment Breakdown

1. **0:00 – 0:35 | Introduction & Market Overview**
   - Launch TradeX cleanly from cold start.
   - Highlight the editorial light theme (`#F7F8F5`), `SIMULATED • 10/s` indicator, market breadth bar (`ADV / DEC / FLAT`), and all 10 fixed NSE instruments (`RELIANCE` through `AXISBANK`).
   - Show live price updates with brief green/red tick flashes, filter via search, and change sort order (`Top Gainers`, `Symbol A–Z`).

2. **0:35 – 1:15 | Configurable Stress Mode & Theme**
   - Open Settings (`tune` icon) -> toggle Dark Mode (`#141815` / `#1C221E` / `#32B889`) and back to Light Mode.
   - Scroll to **Developer / Simulation Settings** and switch tick rate from **Normal (10/s)** to **Stress 5x (50/s)** and **Stress 10x (100/s)**.
   - Return to Market Overview and scroll smoothly while 100 ticks/sec stream live without frame drops.

3. **1:15 – 2:15 | Multi-Watchlist Management & Reordering**
   - Switch to **Watchlist** tab.
   - Create a new watchlist (`Banking & IT`), demonstrate empty state, open **Add Stock** picker showing all 10 supported stocks, search `HDFCBANK`, add `RELIANCE` and `HDFCBANK` (note `ADDED` badge prevents duplicates).
   - Drag-and-drop reorder `HDFCBANK` above `RELIANCE`.
   - Switch between `Core Watchlist` and `Banking & IT` to show `RELIANCE` displaying identical live LTP across both lists.
   - Remove a stock from `Banking & IT`.

4. **2:15 – 3:30 | Buy/Sell Ticket, Live Quote, Validation & Execution**
   - Tap `RELIANCE` directly from the Watchlist to open the prefilled Buy/Sell ticket.
   - Observe live LTP updates updating **Estimated Order Value** in real time.
   - Demonstrate validation errors: enter `0`, `-2`, `1.5`, empty field, and an over-budget quantity (`1000`) — verify inline validation messages and disabled submit button.
   - Enter `10` shares, tap **Place Buy Order • RELIANCE**, and inspect the **Order Confirmation** screen (locked execution price, total value, order reference, timestamp, updated wallet balance).
   - Execute a second Buy on `RELIANCE` (e.g., `5` shares) to demonstrate weighted average cost recalculation.

5. **3:30 – 4:30 | Holdings, Live P&L, Sorting & Sell Flow**
   - Open **Holdings** tab.
   - Show Portfolio Summary (Invested, Current Portfolio Value, Unrealized P&L ₹ & %), individual position rows, and live P&L updates as ticks arrive.
   - Switch sorting (`P&L High–Low`, `P&L Low–High`, `Symbol A–Z`, `Current Value`).
   - Tap `RELIANCE` holding -> switch to **SELL**, demonstrate excess sell rejection (e.g., `50` shares > `15` held), then sell `5` shares (partial sell) and verify remaining `10` shares.

6. **4:30 – 5:15 | Order History & Persistence Across Restart**
   - Open **Orders** tab to show newest-first executed ledger with exact transaction references and timestamps.
   - Fully close/terminate the app and relaunch it.
   - Verify custom watchlists, stock order, wallet balance, holdings, weighted average cost, and order history are all restored from SQLite.
