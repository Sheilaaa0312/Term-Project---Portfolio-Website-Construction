# Data codebook

This describes the small aggregate CSVs used in my portfolio reports. The Buhi data are classroom simulation results, and GA4 data are Google's historical ecommerce sample (individual SQL exercise and Group 6 team aggregates). No personal website or patient data are included.

## buhi-round10-overall.csv

One row for my Round 10 leaderboard result.

- round: final simulation round
- rank: revenue leaderboard position
- participants: number of displayed participants
- impressions, clicks, conversions: simulator counts
- spend, revenue: simulated USD
- reported_profit: simulated revenue minus ad spend (not net business profit)

## buhi-round10-channels.csv

One row per advertising channel (Search, Display, Shopping).

- channel: channel name
- budget: allocated simulated USD
- spend: actual simulated ad cost, USD
- revenue: reported simulated USD

## buhi-round10-ads.csv

One row per observed search or display ad; not complete Shopping detail.

- channel, ad: reported channel and short ad label
- impressions, clicks, conversions: reported counts
- revenue: reported simulated USD
- spend: actual simulated USD; missing for search ads

## ga4-sample-overview.csv

One row for Nov 1, 2020–Jan 31, 2021.

- days: covered calendar days
- events: exported event rows
- observed_ids: distinct observed pseudonymous IDs
- sessions: distinct valid pairs of user_pseudo_id and integer ga_session_id
- page_views: page_view events
- purchase_events: purchase events
- purchasing_sessions: sessions with at least one purchase

## ga4-sample-segments.csv

One row per overlapping time, device or first-user-medium segment.

- segment: group label (organic refers to first-user medium)
- sessions: valid observed sessions in group
- purchasing_sessions: sessions with a purchase

## ga4-sample-funnel.csv

One row per ordered user-ID stage; progression may span sessions.

- stage: product view, cart, checkout or purchase
- observed_ids: IDs reaching this stage after prior stages

## ga4-event-types.csv

One row per selected event type, Nov 1–7, 2020; top five of 16 event types.

- event_name: GA4 event name
- event_count: event rows
- user_count: distinct observed user_pseudo_id for event type

## ao3-audit-template.csv

Header-only template for future authorized capstone research.

- practice, page_title, page_url, page_type, access_date, accessibility_status: page inventory
- topic, applicable: topic and relevance
- coverage_score: 0 absent, 1 brief, 2 explained; blank if inapplicable/inaccessible
- clarity_notes, supporting_excerpt, coding_notes: qualitative coding record

## Derived metrics

| Metric | Definition |
|---|---|
| ROAS | Revenue / actual spend |
| Budget utilization | Actual spend / budget |
| CTR | Clicks / impressions |
| CVR | Conversions / clicks |
| CPA | Spend / conversions |
| CPC | Spend / clicks |
| Session purchase rate | Purchasing sessions / observed sessions |
| Funnel completion | IDs at final ordered stage / IDs at first stage |
| Stage drop-off | 1 − current stage count / previous stage count |

Undefined ratios are missing, not zero. Counts may refer to different grains; segments can overlap.

Sources: my Stukent Round 10 screenshots and leaderboard (December 9, 2026); [Google public GA4 sample](https://developers.google.com/analytics/bigquery/web-ecommerce-demo-dataset); Group 6 CEP11 Data Preparation and my [individual SQL pack](https://github.com/Sheilaaa0312/GA4-4_SQL_Pack); Group 6 fall 2026 capstone proposal (audit template only).
