# Отчёт о синхронизации

## Сводка

| Тема | Итог |
| --- | --- |
| Capability | 7 (готово: 7, открыто: 0, осталось: 0) |
| Синхронизация | Полная |
| Файлы | код: 44, прочие: 29 |
| Вызовы модели | 45 на всех шагах (42 на specs, 1 на распределение файлов, 2 на описания и остальное); время по шагам (ожидание человека не считается): 13 минут 53 секунды |
| Запуск командой | `chakchak` |
| Источник | Specs описывают папку в её прежнем виде; git-коммита нет. |

- Предложения не на своём месте: 8; подробности в trace.jsonl: [auth](../../chakchak/sync/bindings/auth/trace.jsonl), [favorite](../../chakchak/sync/bindings/favorite/trace.jsonl), [cart](../../chakchak/sync/bindings/cart/trace.jsonl)
- Подсказки карты кода: файлов, на которые никто не ссылается, — 3; устаревших объявлений — 0; подробности в [chakchak/sync/map](../../chakchak/sync/map)
- Общий код: файлов, которые используют сразу несколько capability, — 19; подробности в [chakchak/sync/map](../../chakchak/sync/map)

## Capability
<!-- chakchak:capabilities -->

1. **[app-shell](../../openspec/specs/app-shell/spec.md)** — готова · 21 объявление · связано: 21 · вне scope: 0 · [spec.md](../../openspec/specs/app-shell/spec.md) · [trace.jsonl](../../chakchak/sync/bindings/app-shell/trace.jsonl) · [verify.jsonl](../../chakchak/sync/bindings/app-shell/verify.jsonl)
   - Привязанные объявления проверены или явно разрешены человеком. Непривязанный текст спецификации не проверялся.
2. **[auth](../../openspec/specs/auth/spec.md)** — готова · 63 объявления · связано: 63 · вне scope: 0 · [spec.md](../../openspec/specs/auth/spec.md) · [trace.jsonl](../../chakchak/sync/bindings/auth/trace.jsonl) · [verify.jsonl](../../chakchak/sync/bindings/auth/verify.jsonl)
   - Привязанные объявления проверены или явно разрешены человеком. Непривязанный текст спецификации не проверялся.
3. **[menu](../../openspec/specs/menu/spec.md)** — готова · 66 объявлений · связано: 66 · вне scope: 0 · [spec.md](../../openspec/specs/menu/spec.md) · [trace.jsonl](../../chakchak/sync/bindings/menu/trace.jsonl) · [verify.jsonl](../../chakchak/sync/bindings/menu/verify.jsonl)
   - D59 ChakChakNoris.swiftpm/Sources/Services/MenuStore.swift: restart-spec · решение в истории · кпукп
   - Привязанные объявления проверены или явно разрешены человеком. Непривязанный текст спецификации не проверялся.
4. **[favorite](../../openspec/specs/favorite/spec.md)** — готова · 36 объявлений · связано: 36 · вне scope: 0 · [spec.md](../../openspec/specs/favorite/spec.md) · [trace.jsonl](../../chakchak/sync/bindings/favorite/trace.jsonl) · [verify.jsonl](../../chakchak/sync/bindings/favorite/verify.jsonl)
   - Привязанные объявления проверены или явно разрешены человеком. Непривязанный текст спецификации не проверялся.
5. **[cart](../../openspec/specs/cart/spec.md)** — готова · 64 объявления · связано: 64 · вне scope: 0 · [spec.md](../../openspec/specs/cart/spec.md) · [trace.jsonl](../../chakchak/sync/bindings/cart/trace.jsonl) · [verify.jsonl](../../chakchak/sync/bindings/cart/verify.jsonl)
   - Привязанные объявления проверены или явно разрешены человеком. Непривязанный текст спецификации не проверялся.
6. **[profile](../../openspec/specs/profile/spec.md)** — готова · 3 объявления · связано: 3 · вне scope: 0 · [spec.md](../../openspec/specs/profile/spec.md) · [trace.jsonl](../../chakchak/sync/bindings/profile/trace.jsonl) · [verify.jsonl](../../chakchak/sync/bindings/profile/verify.jsonl)
   - Привязанные объявления проверены или явно разрешены человеком. Непривязанный текст спецификации не проверялся.
7. **[UI](../../openspec/specs/UI/spec.md)** — готова · 169 объявлений · связано: 169 · вне scope: 0 · [spec.md](../../openspec/specs/UI/spec.md) · [trace.jsonl](../../chakchak/sync/bindings/UI/trace.jsonl) · [verify.jsonl](../../chakchak/sync/bindings/UI/verify.jsonl)
   - Привязанные объявления проверены или явно разрешены человеком. Непривязанный текст спецификации не проверялся.
<!-- chakchak:stats {"Total":7,"Written":7,"Open":0,"Left":0,"CodeFiles":44,"OtherFiles":29,"Calls":45,"Duration":832643070000,"Stopped":false,"Ended":false,"Complete":true,"Launch":"chakchak","Stamp":{"Commit":"","Dirty":false},"StampMixed":false,"Shared":19,"Contradictions":0,"ResolvedContradictions":0,"Unresolved":0,"Misplaced":8,"KeptWhole":0,"CutDefects":0,"LeftTheCut":null} -->
