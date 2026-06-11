# Step 1 - Data Integration from BDL

## Description

This stage consists of importing data from the BDL portal.
To download the data, use the request form available on the BDL website:  
[bdl form](https://www.bdl.lasy.gov.pl/portal/wniosek?v=4)

The analyses were based on data from all forest districts (nadleśnictwa) within the RDLP Katowice for the years 2015, 2017, 2019, 2021, 2023, and 2025.
The downloaded dataset is provided as TXT files and a spatial SHP layer.

## Input data

**f_arod_storey** - stand-storey attributes, including density, mixture and stand-density index. These data describe storey-level structure and do not contain species-level composition.

**f_subarea** - subarea-level attributes used in the analysis, including area type, forest site type, soil moisture variant, soil subtype, stand structure, silvicultural system, rotation age, vegetation cover and damage information.

**f_arod_cue** - records related to forest-management activities. This table is not used in the current preparation pipeline.

**f_storey_species** - species composition by stand storey. The pipeline uses this table to derive dominant species, dominant-species age, coniferous share and selected species-group shares.

## Workflow

The preparation workflow follows these steps:

1. Load the **G_SUBAREA** vector layer with forest-subarea geometry.
2. Load **f_subarea** with site, soil, silvicultural and damage attributes.
3. Load **f_arod_storey** and aggregate storey-level density, mixture and stand-density attributes.
4. Load **f_storey_species** and derive species-composition attributes.
5. Merge all derived attributes with the geometry layer and keep the selected area types.

### 1.1 Area Type Filtering

The filter keeps forest stand areas and selected related area types used in the analysis: `D-STAN`, `POL ŁOW`, `SUKCESJA`, `SZCZ CHR` and `ZRĄB`.

### 1.2 Selectes Species Shares

We group tree species occurring on the area by determining their type (deciduous and coniferous). At this stage, we obtain the share of coniferous and deciduous trees, which is target in further analyses.

### 1.3 Stand-Storey Attributes

This step aggregates storey-level attributes into one row per forest subarea. Main-storey records provide density, mixture and stand-density index, while lower-storey records provide an additional stand-density measure.

### 1.4 Species-Composition Attributes

This step derives dominant species, dominant-species age, coniferous share and selected species-group shares from the `f_storey_species` table.

### 1.5 Category Mapping

Selected categorical BDL codes are mapped to ordered numeric values used in later analyses. At this stage the mapping covers stand density and site class.

### 1.6 Column Renaming

Renaming columns using Polish names (because the project was originally written in Polish).

- rok - year
- rodzaj_pow - area type
- typ_siedl - site type
- uwilg_gl - soil moisture
- typ_gl - soil subtype
- budowa_d - stand structure
- typ_gosp - type of forest management
- wiek_rebn - rotation age
- rodz_pokr - vegetation cover
- usz_d - damage degree
- przycz_usz - causes of damage
- zwarcie_d - tree density
- zmiesz_d - tree mixture

### 1.7 Merge data

“Merge all received data into a single dataset.
