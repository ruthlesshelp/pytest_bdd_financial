Feature: Compute Monthly Payment
  As a financial analyst
  I want to compute the monthly payment for a loan
  So that users can understand their repayment obligations

  Scenario Outline: Valid loan data should return correct monthly payment
    Given a loan principal of <principal>
    And a monthly interest rate of <ratePerPeriod>
    And a loan term of <termInPeriods> months
    When the monthly payment is calculated
    Then the result should be <expectedPaymentAmount>

    Examples:
      | principal | ratePerPeriod | termInPeriods | expectedPaymentAmount |
      | 7499      | 0.001492      | 113           | 72.16                 |
      | 8753      | 0.005442      | 139           | 89.93                 |
      | 61331     | 0.005908      | 359           | 412.07                |
