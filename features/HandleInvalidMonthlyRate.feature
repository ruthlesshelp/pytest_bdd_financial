Feature: Handle Invalid Monthly Interest Rate
  As a financial analyst
  I want to raise an error for invalid monthly interest rates in payment calculations
  So that users are informed of incorrect input

  Scenario Outline: Negative monthly interest rate should raise ValueError
    Given a loan principal of <principal>
    And a monthly interest rate of <ratePerPeriod>
    And a loan term of <termInPeriods> months
    When the monthly payment is calculated
    Then a ValueError should be raised

    Examples:
      | principal | ratePerPeriod | termInPeriods |
      | 5000      | -0.001        | 12            |
      | 10000     | -0.01         | 24            |
      | 25000     | -0.005        | 60            |
