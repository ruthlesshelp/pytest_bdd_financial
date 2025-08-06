Feature: Handle Invalid Principal Amount
  As a financial analyst
  I want to raise an error for invalid principal amounts
  So that users are informed of incorrect input

  Scenario Outline: Invalid principal should raise ValueError
    Given a loan principal of <principal>
    And a monthly interest rate of <ratePerPeriod>
    And a loan term of 360 months
    When the monthly payment is calculated
    Then a ValueError should be raised

    Examples:
      | principal | ratePerPeriod |
      | 0         | 0.001492      |
      | 999.99    | 0.001492      |
      | 1000000   | 0.001492      |
      | 4999999   | 0.001492      |
