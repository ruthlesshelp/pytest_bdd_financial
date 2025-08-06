Feature: Handle Zero Interest Rate
  As a financial analyst
  I want to calculate monthly payments for zero interest loans
  So that users can understand their payment obligations for interest-free loans

  Scenario Outline: Zero interest rate should return principal divided by term
    Given a loan principal of <principal>
    And a monthly interest rate of <ratePerPeriod>
    And a loan term of <termInPeriods> months
    When the monthly payment is calculated
    Then the result should be <expectedPaymentAmount>

    Examples:
      | principal | ratePerPeriod | termInPeriods | expectedPaymentAmount |
      | 12000     | 0             | 12            | 1000.00               |
      | 24000     | 0             | 24            | 1000.00               |
      | 36000     | 0             | 36            | 1000.00               |
      | 6000      | 0             | 10            | 600.00                |
