# 🥦 Food Waste Logger (MySQL Project)

This is a simple MySQL database project built by a food scientist to track food waste in kitchens, labs or cafeterias. It helps record what was wasted, why, how much, and who logged it.


## 📚 What It Does

- Logs food waste entries with quantity, reason and category  
- Tracks users (e.g., staff, manager)  
- Shows top 5 most wasted items this month  
- Uses only kilograms (kg) for simplicity  


## 🧪 Tables Included

- `Users`: who logs the waste  
- `Categories`: food types (Perishables, Cooked, Raw)  
- `Units`: only 'kg'  
- `FoodItems`: normalized food names  
- `WasteReasons`: why it was wasted  
- `WasteEntries`: the main log table  


## 🌮 Be a food loss and waste champion

> “Cutting food waste is a delicious way of saving money, helping to feed the world and protect the planet.” – Tristram Stuart