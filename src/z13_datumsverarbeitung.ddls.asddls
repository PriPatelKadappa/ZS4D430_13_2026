@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'datumsverarbeitung'
@Metadata.ignorePropagatedAnnotations: true
define view entity z13_datumsverarbeitung as select from /dmo/travel
{
    key travel_id as TravelId,
    agency_id as AgencyId,
    customer_id as CustomerId,
    begin_date as BeginDate,
    end_date as EndDate,
   dats_is_valid( begin_date ) as valid,
   dats_add_days( begin_date, 6 , 'FAIL' ) as add_6_days
}
