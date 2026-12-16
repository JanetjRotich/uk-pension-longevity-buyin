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

## Findings so far

- On the chart we can see that at age 70, the male mortality rate is higher than the female rate. 
- The male mortality rate is 0.019 which means that about 1.9 in every 100 men aged 70 die within the year against about 1.2 in 100 women (0.0124). 
- The mortality rate for both male and female stay very low and rise slowly until about age 70, and then curves upward much faster.
  
  ![UK mortality rates by age, 2023-2025](output/UKMORTALITYRATESBYAGE.png)



