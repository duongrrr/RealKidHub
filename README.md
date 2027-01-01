# RealKidHub

Cấu trúc thư mục rõ ràng tách riêng **V1**, **V2** và các module dùng chung (**shared**):

- `v1/` — Bản **V1** (`tamsieudam_hub.lua`, `UINIU.LUA`, `UINIU_CLASSIC.LUA`)
- `v2/` — Bản **V2** (`hub_v2.lua`, `winter_event.lua`, `menu_hop.lua`)
- `shared/` — Dùng chung cho cả V1 và V2 (`BANANA_UI.LUA`, `auto_bounty.lua`, `farm_fruit.lua`, `avatar.png`)

## Link chạy nhanh

### Bản V1
```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/duongrrr/RealKidHub/refs/heads/main/v1/tamsieudam_hub.lua?v=" .. tick()))()
```

### Bản V2 (No-Key)
```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/duongrrr/RealKidHub/refs/heads/main/v2/hub_v2.lua?v=" .. tick()))()
```
