Feature: Handle Invalid Loan Term
  As a financial analyst
  I want to raise an error for invalid loan terms
  So that users are informed of incorrect input

  Scenario Outline: Invalid loan term should raise ValueError
    Given a loan principal of <principal>
    And a monthly interest rate of <ratePerPeriod>
    And an invalid loan term of <termInPeriods> months
    When the monthly payment is calculated
    Then a ValueError should be raised

    Examples:
      | principal | ratePerPeriod | termInPeriods |
      | 7499      | 0.001492      | 0             |
      | 7499      | 0.001492      | -1            |
      | 7499      | 0.001492      | -2            |
      | 7499      | 0.001492      | -2147483648   |
      | 7499      | 0.001492      | 361           |
      | 7499      | 0.001492      | 362           |
      | 7499      | 0.001492      | 2147483647    |
