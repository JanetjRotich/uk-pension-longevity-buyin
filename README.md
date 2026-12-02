# uk-pension-longevity-buyin

## Question

If members of a UK defined benefit pension scheme live longer than currently expected, how much do the scheme liabilities change?

## Approach

I will use UK mortality data from the ONS and the CMI, which shows how likely people of each age are to die each year. I will use R to project how mortality might improve in future and to value the pensions of a small, made-up scheme, and Excel to check the valuation. I will then compare scenarios where people live longer

## Assumptions

- The pension scheme is invented and has 100 members.
- Members are aged 60 to 80. Pension amounts are chosen by me and are illustrative.
- Pensions are paid in the future, so they are worth less today. The discount rate converts future payments into today's value. I will choose a discount rate and test higher and lower values.
- I will test different improvement rates to see the effect of longer life on the scheme's liabilities.
- The mortality data covers the whole country, not a particular scheme, so a real scheme's members might live longer or shorter.
