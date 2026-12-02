@AbapCatalog.viewEnhancementCategory: [#NONE]@AccessControl.authorizationCheck: #NOT_REQUIRED@EndUserText.label: 'Dept Query'
@Metadata.ignorePropagatedAnnotations: true
define
view entity Z13_C_DepartmentQuery
with parameters
p_target_curr : /dmo/currency_code,
@EndUserText.label: 'Date of Evaluation'
@Environment.systemField: #SYSTEM_DATE
p_date : abap.dats
  as select from Z13_C_EMPLOYEEQUERYP( p_target_curr: $parameters.p_target_curr , p_date: $parameters.p_date   ) as e
  right outer join Z00_R_DEPARTMENT as d
  on e.DepartmentId = d.Id
  
{
  d.Id,
  d.Description,
  avg( e.CompanyAffiliation as abap.dec( 11, 1 ) ) as AverageAffiliation,
  @Semantics.amount.currencyCode: 'CurrencyCode'
  sum ( e.AnnualSalaryConverted )                  as TotalSalary,
  e.currencyCode
}
group by
  d.Id,
  d.Description,
  e.currencyCode
