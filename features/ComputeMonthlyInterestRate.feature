Feature: Compute Monthly Interest Rate
  As a financial analyst
  I want to convert annual percentage rate to monthly rate
  So that it can be used in payment calculations

  Scenario Outline: Valid APR should return correct monthly rate
    Given an annual percentage rate of <annualPercentageRate>
    When the monthly rate is calculated
    Then the result should be <expectedRatePerPeriod>

    Examples:
      | annualPercentageRate | expectedRatePerPeriod |
      | 1.79                 | 0.001492              |
      | 6.53                 | 0.005442              |
      | 7.09                 | 0.005908              |
