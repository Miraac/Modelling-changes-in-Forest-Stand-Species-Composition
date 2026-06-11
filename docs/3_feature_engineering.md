# Step 3 - Combining related classes

This step focuses on feature engineering and preparation of variables for subsequent multivariate analyses.
Due to the large number of soil categories (typ_gl) and habitat types (typ_siedl), it was decided to aggregate them into broader, more homogeneous groups prior to conducting the LCA analyses. The grouping process was based on the knowledge presented in “Stan i perspektywy rozwoju typologii leśnej” (Rutkowski, 2012).
Habitats were classified primarily according to their moisture conditions.
Relationships between categorical variables were assessed using the Chi-square test and Cramér's V statistic. Additional interaction variables describing stand structure were created, and selected attributes were transformed into a format suitable for dimensionality reduction using Principal Component Analysis.

## Preparation

Before the actual work began, it was decided to remove fields not used on analysis:

- 'a_i_num',
- 'rodzaj_pow',
- 'sub_area',
- 'wiek_rebn',
- 'typ_gosp',
- 'przycz_usz',
- 'gat_d',
- 'gat_p',
- 'nadlesnict',
- 'Shape_Leng',
- 'Shape_Length',
- 'Shape_Area'

## Describtion

Due to the large number of soil categories (typ_gl) and habitat types (typ_siedl), it was decided to aggregate them into broader, more homogeneous groups prior to conducting the LCA analyses. The grouping process was based on the knowledge presented in “Stan i perspektywy rozwoju typologii leśnej” (Rutkowski, 2012).
Habitats were classified primarily according to their moisture conditions.
As a result, two new fields were created

- 'si_k' - 8 habitat categories  and another,
- 'gl_k' - containing 18 soil categories,
