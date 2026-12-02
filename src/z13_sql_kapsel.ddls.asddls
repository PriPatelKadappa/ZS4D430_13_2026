@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'kapsel'
@Metadata.ignorePropagatedAnnotations: true
define view entity z13_sql_kapsel as select from /dmo/flight
{
    key carrier_id as CarrierId,
    key connection_id as ConnectionId,
    key flight_date as FlightDate,
  seats_max - seats_occupied as seats_free
}
