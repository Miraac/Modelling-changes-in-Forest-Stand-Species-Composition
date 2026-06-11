# Step 5 - LCA Method

Some of the variables used in the analysis, such as site type and soil type, were categorical and derived from traditional forest inventory data. To incorporate them properly into the modelling workflow, Latent Class Analysis (LCA) was applied to these inventory-based categories.

The categorical data were divided into two conceptual groups:

- habitat-related classes (`gl_k`, `si_k`)
- stand-structure-related classes (`budowa_d`, `rodz_pokr`, `zmiesz_d`)

For each group, four latent classes were derived and subsequently encoded using one-hot encoding. The resulting LCA class indicators appear in the dataset as `LCs1`–`LCs4` for stand structure and `LCg1`–`LCg4` for site-related classes.
