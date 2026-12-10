import os

from cube import TemplateContext


template = TemplateContext()


@template.function("favorites_adds_table")
def favorites_adds_table():
    table = os.environ.get("FAVORITES_ADDS_TABLE", "").strip()
    if not table:
        raise ValueError("Set FAVORITES_ADDS_TABLE to the qualified source table name")
    return table


@template.function("contacts_clicks_table")
def contacts_clicks_table():
    return os.environ.get("CONTACTS_CLICKS_TABLE", "").strip()


@template.function("bulletins_log_table")
def bulletins_log_table():
    return os.environ.get("BULLETINS_LOG_TABLE", "").strip()


@template.function("car_sale_conditions")
def car_sale_conditions():
    return """logs.pay_status > 0
        AND logs.is_damaged = false
        AND logs.has_no_documents = false
        AND (
          (logs.is_deleted = false AND logs.bulletin_status = 1)
          OR (logs.source_id = 3 AND logs.is_deleted = true)
        )
        AND logs.operation_id IN (4, 5)"""


@template.function("sale_lifetime_days")
def sale_lifetime_days():
    if os.environ.get("CUBEJS_DB_TYPE") == "postgres":
        return "trunc(extract(epoch from (enterdate - firstdate)) / 86400)"
    return "date_diff('day', firstdate, enterdate)"


@template.function("listing_geography_tables")
def listing_geography_tables():
    return {
        "snapshots": os.environ.get("BULLETIN_SNAPSHOTS_TABLE", "").strip(),
        "cities": os.environ.get("CITIES_TABLE", "").strip(),
        "regions": os.environ.get("REGIONS_TABLE", "").strip(),
    }


@template.function("listing_count_is_exact")
def listing_count_is_exact():
    return os.environ.get("CUBEJS_DB_TYPE") == "postgres"


@template.function("source_table")
def source_table(variable):
    return os.environ.get(variable, "").strip()


@template.function("distinct_count")
def distinct_count(expression):
    if listing_count_is_exact():
        return f"count(DISTINCT {expression})"
    return f"approx_distinct({expression})"


@template.function("percentile")
def percentile(expression, fraction):
    if listing_count_is_exact():
        return f"percentile_disc({fraction}) WITHIN GROUP (ORDER BY {expression})"
    return f"approx_percentile({expression}, {fraction})"


@template.function("active_listing_conditions")
def active_listing_conditions():
    return """b.is_actual = true AND b.pay_status > 0
        AND b.is_damaged = false AND b.has_no_documents = false AND b.is_deleted = false"""


@template.function("latest_photo_count")
def latest_photo_count():
    if listing_count_is_exact():
        return "(array_agg(number_of_photos ORDER BY inserted_time DESC) FILTER (WHERE inserted_time IS NOT NULL))[1]"
    return "max_by(number_of_photos, inserted_time)"


@template.function("contact_conditions")
def contact_conditions():
    return """phone_shown = 1 AND phones_mangled = 0 AND bot_weight = 0
        AND user_id != 25486660 AND user_agent != 'drom_production_test'
        AND ip_numeric != 2130706433"""


@template.function("search_parameters_join")
def search_parameters_join():
    if listing_count_is_exact():
        return "CROSS JOIN LATERAL jsonb_each_text(e.extra) AS t(param, val)"
    return "CROSS JOIN UNNEST(e.extra) AS t(param, val)"


@template.function("first_purchase_window")
def first_purchase_window():
    if listing_count_is_exact():
        return "f.enterdate - s.inserttime < INTERVAL '169 hours'"
    return "date_diff('hour', s.inserttime, f.enterdate) <= 168"


@template.function("vin_week_conditions")
def vin_week_conditions():
    if listing_count_is_exact():
        return "enterdate BETWEEN now() - INTERVAL '1 week' AND now() AND 'VIN' = ANY(bulletin_diff_fields)"
    return "enterdate BETWEEN date_add('week', -1, now()) AND now() AND contains(bulletin_diff_fields, 'VIN')"
