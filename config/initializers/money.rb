# Money Rails configuration
Money.default_currency = Money::Currency.new("USD")
Money.rounding_mode = BigDecimal::ROUND_HALF_UP

# Disable deprecation warnings for localization
Money.locale_backend = :i18n
