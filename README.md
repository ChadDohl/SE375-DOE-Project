# SE375 Design of Experiments: Statapult Project

## 1. Project Overview

This project uses Design of Experiments (DOE) to investigate which Statapult setup factors influence projectile launch distance. Our group conducted a screening experiment using 32 observations to identify important factors and determine whether interactions exist between them.

The results will help us develop a reliable Statapult configuration capable of launching a projectile toward an assigned target distance.

## 2. Problem Definition and Objective

The objective of this experiment is to determine which adjustable Statapult factors have the greatest influence on projectile launch distance.

Our goals are to:

-   Identify statistically significant factors affecting launch distance.

-   Determine whether interactions exist between experimental factors.

-   Develop a statistical model to explain and predict launch distance.

-   Use the experimental results to select settings for our targeting experiment.

-   Evaluate the consistency and uncertainty of projectile launches.

## 3. Experimental Design

Our **full-factorial** experiment consisted of 32 trials using a controlled set of Statapult configurations.

The measurable recorded variables included:

-   Tension pin - How stretched was the rubber band because of the pin

-   Stop angle - Where the arm would stop after launch

-   Projectile type - The different type of projectile

The fixed variables were:

-   Hook Position - What position was the hook in

-   Arm Angle - Where the launcher was released from

The response variable for our analysis is **launch distance (inches)**.

The experimental design was selected to evaluate the effects of multiple factors while accounting for the limited number of observations.

[INSERT DESCRIPTION OF YOUR APPROVED DESIGN, FACTOR LEVELS, REPLICATES, AND FIXED SETTINGS.]

## 4. Data Collection

Our group collected 32 observations of projectile launch distance while each trial was randomized so the settings were different on every single back-to-back launch.

![](images/IMG_9503.jpeg){width="360" height="256"}

The statapult consistently remained aligned with the measuring tape throughout all trials

![](images/IMG_9500.jpeg){width="658"}

Some problems that occurred during data collection was mainly caused by human error. For example, The release angle was fixed at 160 degrees which could be faulty. Since the re-leaser cannot always guarantee they are releasing it at the angle. Also in the figure above, the grip of the re-leaser remained constant with two fingers, but the timing that the two fingers released may have fluctuated with each trial.

## 5. Exploratory Data Analysis

We first examined the dataset using descriptive statistics to understand the distribution of launch distances.

Our experiment produced the following preliminary results:

-   Number of observations: 32

-   Mean launch distance: 46.97 inches

-   Median launch distance: 40.50 inches

-   Minimum launch distance: 25 inches

-   Maximum launch distance: 77 inches

### Factor Comparison Graphs

The following boxplots compare launch distance across different factor settings.

**Tension Level vs. Launch Distance**

![](output/tension_vs_distance.png)

**Stop Angle vs. Launch Distance**

![](output/stopangle_vs_distance.png)

**Projectile Type vs. Launch Distance**

![](output/projectile_vs_distance.png)

## 6. ANOVA and Regression Results

### ANOVA

![](images/Screenshot 2026-12-03 110007.png)

An Analysis of Variance (ANOVA) was conducted to evaluate the interaction effects between the three experimental factors: tension (A), stop angle (B), and projectile type (C).

The results showed that none of the three two-factor interactions were statistically significant at the 0.05 significance level.

-   **Tension × Stop Angle (A:B):** F = 0.9055, p = 0.3504. This interaction was not statistically significant.

-   **Tension × Projectile Type (A:C):** F = 0.0511, p = 0.8230. This interaction was not statistically significant.

-   **Stop Angle × Projectile Type (B:C):** F = 3.0693, p = 0.0920. This interaction had the smallest p-value but was still not statistically significant.

Since all three p-values were greater than 0.05, there was insufficient statistical evidence to conclude that the effect of one factor on launch distance depended on the setting of another factor.

### Linear Regression

![](images/Screenshot 2026-12-03 105838.png)

A linear regression model was developed using 32 experimental observations and three factors: tension (A), stop angle (B), and projectile type (C). The model included all three main effects and their two-factor interactions.

The overall regression model was statistically significant (F = 14.76, p = 3.763 × 10⁻⁷) and explained approximately 77.99% of the variation in projectile launch distance (R² = 0.7799). The adjusted R² was 0.7271.

Tension (A) had a positive and statistically significant effect on launch distance (β = 10.031, p = 0.0000552). Increasing tension from its low setting to its high setting increased the model's predicted launch distance by approximately 20.06 inches.

Projectile type (C) had a negative and statistically significant effect (β = -8.125, p = 0.00114). Changing from the dimpled projectile to the solid projectile decreased predicted launch distance by approximately 16.25 inches.

Stop angle (B) had a positive estimated effect (β = 3.344), but it was not statistically significant (p = 0.11862).

None of the two-factor interactions were statistically significant at the 0.05 significance level. Overall, tension and projectile type showed the strongest evidence of influencing launch distance in this experiment.

## 7. Model Diagnostics

![](images/Screenshot 2026-12-03 113309.png)

**Normal Q-Q Plot:** The Normal Q-Q plot was used to evaluate whether the regression residuals were approximately normally distributed. The points generally followed the reference line, suggesting that the normality assumption was reasonably satisfied.

## 8. Targeting Experiment

During Lesson 29, our group conducted a targeting experiment using the results of our initial screening experiment.

Our objective was to select Statapult settings that would produce an average launch distance as close as possible to our assigned target distance.

-   Assigned target distance: 70 in

-   Selected Statapult settings: Tension Pin maxed at level 1, stop angle varying between 90 degrees and 105 degrees, and projectile type varying between dimpled and solid

-   First launch distance: 75 in

-   Second launch distance: 71 in

-   Third launch distance: 62 in

-   Average launch distance: 69.3 in

Our group came relatively close to our target distance but not as accurate as we would have liked. Although our average was 69.3 in, we had a very close 71 in launch but two farther launches that could not find the middle-ground.

## 9. Conclusions and Recommendations

The screening experiment helped our group evaluate how different Statapult settings influence projectile launch distance.

Based on our statistical analysis:

1.  Most influential factor: Tension Pin

2.  Statistically significant factors: Tension Pin and Projectile Type

3.  Important interaction effects: All interactions are not significant, however, stop angle and projectile type's interaction is the lowest p value of 0.09204, even though it is greater then 0.05.

4.  Recommended Statapult settings: The recommended Statapult settings are high tension pin, low stop angle, and dimpled projectile. This gave us the closest distance to 70 in.

## 10. Project Presentation

[INSERT LINK TO GROUP PRESENTATION VIDEO HERE.]

## 12. Acknowledgment of AI Assistance

Generative AI assistance was used to help understand R programming, troubleshoot code, develop visualizations, and interpret statistical analysis.

Specific prompts, explanations of what was learned, and descriptions of how the assistance was used to modify the project are documented separately in the required assistance documentation.

All AI assistance is acknowledged in accordance with the course documentation requirements.
