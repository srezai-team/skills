# srezai skills

Готовые навыки ([Agent Skills](https://agentskills.io), формат `SKILL.md`) для ИИ-агентов: **веб-поиск, чтение страниц и документов, карта и обход сайта, извлечение полей, проверка фактов, ответы по источникам, субтитры YouTube** — и рецепты задач поверх них.

Навыки учат агента работать с API [srezai.ru](https://srezai.ru) — веб-доступом для ИИ-агентов (MCP, CLI, REST).

## Установка

```bash
npx skills add srezai-team/skills
```

Конкретный навык:

```bash
npx skills add srezai-team/skills --skill srezai-workflow-seo-audit
```

Дальше нужен ключ: `SREZAI_API_KEY` — [кабинет](https://srezai.ru/dashboard) (есть бесплатный пробный режим: `web_search`, `read_url`, `yt_srt` — 25 запросов в сутки на IP без ключа).

## Что внутри

### Сценарии (начинать здесь)

| Навык | Задача |
|---|---|
| [`srezai-workflow`](skills/srezai-workflow/SKILL.md) | навигатор: какой рецепт под какую задачу, бюджет, общие правила |
| [`srezai-workflow-seo-audit`](skills/srezai-workflow-seo-audit/SKILL.md) | технический SEO-аудит: карта, мета-теги, дубли, robots, sitemap |
| [`srezai-workflow-competitors`](skills/srezai-workflow-competitors/SKILL.md) | матрица конкурентов: позиционирование, цены, проверка цифр |
| [`srezai-workflow-lead-gen`](skills/srezai-workflow-lead-gen/SKILL.md) | B2B-лиды: компании и публичные деловые контакты |

### Инструменты

| Навык | Задача |
|---|---|
| [`srezai-search`](skills/srezai-search/SKILL.md) | поиск: ссылки, факты, новости, PDF, операторы `site:`/`filetype:` |
| [`srezai-read`](skills/srezai-read/SKILL.md) | чтение страниц: Markdown, PDF, Office, окна по `offset` |
| [`srezai-site`](skills/srezai-site/SKILL.md) | карта сайта и обход раздела, поиск прайсов и документов |
| [`srezai-transcript`](skills/srezai-transcript/SKILL.md) | субтитры YouTube с таймкодами, конспект, цитаты |
| [`srezai-research`](skills/srezai-research/SKILL.md) | проверка утверждений с цитатами, ответ по источникам, deep research |
| [`srezai-report`](skills/srezai-report/SKILL.md) | прикладные отчёты: матрица, карточка компании, обзор рынка |
| [`srezai-visibility`](skills/srezai-visibility/SKILL.md) | видимость бренда в ответах ChatGPT / Perplexity / Claude / Gemini |
| [`srezai-china-sourcing`](skills/srezai-china-sourcing/SKILL.md) | поставщики и закупки в Китае: 1688, Alibaba, Yiwu |

### Для разработчиков

| Навык | Задача |
|---|---|
| [`srezai-build`](skills/srezai-build/SKILL.md) | интеграция: MCP, CLI, REST, ключ, ошибки 401/402/429 |
| [`srezai-web`](skills/srezai-web/SKILL.md) | канал, тарифы, кредиты, экономия бюджета |
| [`srezai-migrate`](skills/srezai-migrate/SKILL.md) | переезд с Tavily / Firecrawl / Exa / SerpAPI |
| [`srezai-eval`](skills/srezai-eval/SKILL.md) | оценка качества поиска: датасет, метрики, воспроизводимость |

## Как это работает

Навыки используют [progressive disclosure](https://agentskills.io/specification): агент читает только `name` + `description`, а полный `SKILL.md` — когда задача совпала с описанием. Поэтому держать 16 навыков дёшево по контексту.

Внутри — конкретные рецепты: какие MCP-инструменты звать, в каком порядке, сколько это стоит в кредитах и где типичные грабли (антибот-заглушки, SPA без sitemap, видео вместо страниц).

## Версионирование

- `VERSION` — версия каталога (semver).
- `SHA256SUMS` — контрольные суммы всех файлов навыков; проверяются в CI.
- Правка навыков: изменить файлы → `./scripts/update-checksums.sh` → поднять `VERSION`.

## Источник

Каталог собирается из приложения srezai (`skills/` в основном репозитории). Здесь — **дистрибутив для установки**; правки приходят из источника.

## Лицензия

Apache-2.0 — см. [LICENSE](LICENSE).
