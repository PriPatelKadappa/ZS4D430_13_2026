@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'use parameters'
@Metadata.ignorePropagatedAnnotations: true
define view entity z13_parameters_use
with parameters
Democurrency : /dmo/currency_code,
FreeOccupied : abap.char(1),
Language : spras,
FirstFlightDate : /dmo/flight_date

 as select from /DMO/I_Flight
{
    key AirlineID,
    key ConnectionID,
    key FlightDate,
  
    MaximumSeats,
    OccupiedSeats,
    
 
    $parameters.Democurrency as Targetcurrency,
    $parameters.Language as language_1,
    $parameters.FirstFlightDate as firstflightdate_1, 
    
    case $parameters.FreeOccupied
    when 'X'
    then MaximumSeats - OccupiedSeats
    end as FreeSeats
    
}
