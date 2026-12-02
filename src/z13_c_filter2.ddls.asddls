@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'filter 2'
@Metadata.ignorePropagatedAnnotations: true
define view entity z13_c_filter2 as select from I_Currency
{
    key Currency,
    Decimals,
    CurrencyISOCode,
//    AlternativeCurrencyKey,
//    IsPrimaryCurrencyForISOCrcy,
//    /* Associations */
//    _Text.CurrencyName as currencyName
    _Text[Language = 'E'].CurrencyName as CurrencyNameEN,
    _Text[Language = 'D'].CurrencyName as CurrencyNameDE
}
