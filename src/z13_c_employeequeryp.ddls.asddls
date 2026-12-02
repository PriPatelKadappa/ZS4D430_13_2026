@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Employee Query'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z13_C_EMPLOYEEQUERYP
with parameters 
p_target_curr : /dmo/currency_code,
@EndUserText.label: 'Date of Evaluation'
@Environment.systemField: #SYSTEM_DATE
p_date : abap.dats
  as select from /LRN/R_Employee_Rel as Employee
//as select from z13employee  as Employee
{
  key EmployeeId,
      FirstName,
      LastName,
      DepartmentId,
   

      _Department.Description                                                                  as DepartmentDescription,
      //      _Department._Assistant.LastName as AssistantName,

      concat_with_space(  _Department._Assistant.FirstName,_Department._Assistant.LastName, 1) as AssistantName,

      _Department,

      division( dats_days_between(EntryDate, $parameters.p_date ),365, 1 ) as CompanyAffiliation,

      //      cast ( CompanyAffiliation / 365 )

      @EndUserText.label: 'Employee Role'
      case EmployeeId
      when _Department.HeadId then 'H'
      when _Department.AssistantId then 'A'
      else ' '
      end as EmployeeRole,


//      cast( 'USD' as /dmo/currency_code )  as currencyCodeUSD,
       $parameters.p_target_curr as currencyCode,

      @EndUserText.label: 'Annual Salary'
      @Semantics.amount.currencyCode: 'currencyCode'
      
      currency_conversion( amount => AnnualSalary,
      source_currency => CurrencyCode,
      target_currency => $projection.currencyCode,
      exchange_rate_date => $parameters.p_date, error_handling => 'SET_TO_NULL' ) as AnnualSalaryConverted,
      @EndUserText.label: 'Monthly Salary'
      @Semantics.amount.currencyCode: 'currencyCode'

//      cast($projection.AnnualSalaryConverted as abap.fltp)/ 12.0 as MonthlySalaryConverted

cast( (cast( $projection.AnnualSalaryConverted as abap.fltp)/ 12.0 ) as abap.curr(10,2) ) as MonthlySalaryConverted

      //      CurrencyCode as Currency_Code
}
