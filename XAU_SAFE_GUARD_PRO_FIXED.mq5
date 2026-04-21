// Expert Advisor: XAU_SAFE_GUARD_PRO_FIXED
// Updated on: 2026-04-21 16:47:39 UTC

input int TakeProfit = 100; // Take profit in points
input int MaxDailyProfit = 200; // Maximum daily profit
input int MaxOrders = 5; // Maximum number of open orders

double CalculateDailyProfit() {
    double totalProfit = 0;
    for (int i = OrdersTotal() - 1; i >= 0; i--) {
        if (OrderSelect(i, SELECT_BY_POS)) {
            if (OrderType() == OP_BUY || OrderType() == OP_SELL) {
                totalProfit += OrderProfit();
            }
        }
    }
    return totalProfit;
}

void OnTick() {
    if (CalculateDailyProfit() >= MaxDailyProfit) {
        // Prevent opening new orders today
        return;
    }

    if (OrdersTotal() >= MaxOrders) {
        // Prevent opening more orders if limit reached
        return;
    }

    // Example strategy: Open buy order if conditions are met
    double price = Ask;
    double sl = price - TakeProfit * Point;
    double tp = price + TakeProfit * Point;

    int ticket = OrderSend(Symbol(), OP_BUY, 0.1, price, 3, sl, tp);
    if (ticket < 0) {
        Print("Error opening order: ", GetLastError());
        return;
    }
    Print("Order opened successfully: ", ticket);
}

void OnDeinit(const int reason) {
    // Cleanup code
}