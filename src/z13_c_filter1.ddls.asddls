@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'filter'
@Metadata.ignorePropagatedAnnotations: true
define view entity z13_c_filter1 as select from /DMO/I_Connection_R
{
    key AirlineID,
    key ConnectionID,
    min(_Flight.FlightDate) as firstflightdate,
    min(_Flight[OccupiedSeats > MaximumSeats ].FlightDate) as overbookedflight
    
//    DepartureAirport,
//    DestinationAirport,
//    DepartureTime,
//    ArrivalTime,
//    Distance,
//    DistanceUnit,
//    /* Associations */
//    _Airline,
//    _Flight
}

group by AirlineID,
ConnectionID
