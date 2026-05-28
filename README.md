# Claims-Frequency-Analysis---Life-Insurance-Portfolio
Claims frequency analysis across a simulated life insurance portfolio using MySQL - age, gender, smoker status, and policy type as risk factors
## Overview
This project analyses claims frequency and severity patterns across a simulated life insurance portfolio using MySQL. 
The goal was to identify which policyholder risk factors- age, gender, smoker status, and policy type- drive higher claims incidence, building intuition for risk segmentation in life insurance pricing.
## Database Structure
Three relational tables designed from scratch:
Policyholder - demographic details including age, gender, occupation and smoker status
policies - policy type, sum assured, term, and start year linked to each policyholder
claims -  claim amount, year, and cause linked to each policy

## Analysis Performed
- Claims frequency by gender
- Claims frequency by smoker status
- Claims frequency by age band (Under 35 / 35–49 / 50 and above)
- Average claim amount by policy type
- High risk segment identification — smokers aged 50 and above

  ## Key Findings
- Smokers showed a significantly higher claims rate than non-smokers
- Policyholders aged 50 and above had the highest claims incidence across all age bands
- Whole Life policies had a higher average claim amount compared to Term Assurance policies
- The combination of smoker status and age 50+ consistently appeared in the highest risk claims

- 
