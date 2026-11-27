# Issue Type Classifier

A small R Shiny questionnaire that helps decide what level a piece of work belongs at (Enterprise Epic, Epic, Capability, Feature, Enabler, Improvement, Automation, Support/Maintenance).

## How it works
You answer eight questions: scope, duration, complexity, business impact, risk, stakeholder alignment, coordination, and business value. Answers map to numeric values, scope is double-weighted, and the weighted sum is normalized to a 0-100% score.

## Why it exists
Teams often argue about whether something is a Feature or an Epic. A consistent set of questions makes the conversation about criteria instead of opinion.

## Run it
```r
install.packages("shiny")
shiny::runApp()
```

## Notes
The weights are a starting point and are meant to be tuned to your organization's definitions.

## How AI was used
Built iteratively with Claude: I described what I wanted, reviewed the results, and refined it over many rounds. I write R myself, so I also edited and extended the code by hand along the way.
