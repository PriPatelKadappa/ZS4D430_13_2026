@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'currency cds'
@Metadata.ignorePropagatedAnnotations: true
define view entity z13_currency_cds as select from /dmo/travel
{
    key travel_id as TravelId,
    agency_id as AgencyId,
    customer_id as CustomerId,
    begin_date as BeginDate,
    end_date as EndDate,

 cast('USD' as /dmo/currency_code ) as currencycodeUSD,
 @Semantics.amount.currencyCode: 'currencyCode'   
 currency_conversion(
 amount => total_price,
 source_currency => currency_code,
 target_currency => $projection.currencycodeUSD,
 exchange_rate_date => $session.system_date, error_handling => 'SET_TO_NULL') as total_price_eur,
 
 currency_code as currencyCode
 
}
