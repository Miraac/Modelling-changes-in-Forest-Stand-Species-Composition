# Step 2 – Forest Stand Matching using ArcGIS Pro

## Objective

The goal of this step was to establish a one-to-one relationship between forest stands from different years. Because forest compartment boundaries changed over time, it was necessary to identify corresponding stands and remove records that could not be matched reliably.

## Matching assumptions

The following assumptions were adopted:

- Forest stands from 2025 were used as the reference dataset.
- Only polygons larger than 0.1 ha were considered.
- A candidate polygon from previous years had to cover at least 50% of its area within the corresponding 2025 polygon.
- The area of the matched polygon from previous years had to be at least 80% of the corresponding 2025 polygon area.
- Stands without a valid match across all analysed years were removed from further analysis.

## Workflow

### 1. Attribute preparation

Additional fields describing polygon areas were created in each layer.

For the 2025 dataset:

- polygon area was calculated,
- a field containing 80% of the polygon area was created,
- a unique identifier (`id_25`) was assigned to each polygon.

### 2. Polygon segmentation

The ArcGIS Pro Intersect tool was used to split polygons from 2015–2023 according to the boundaries of the 2025 layer.

This operation enabled direct comparison of spatial overlap between historical and reference polygons.

### 3. Spatial matching

The ArcGIS Pro Spatial Join tool was applied to transfer:

- the unique identifier (`id_25`),
- area information from the 2025 layer,

to the intersected polygons from previous years.

From this stage onward, `id_25` served as the primary key for linking records between years.

### 4. Filtering candidate matches

- Records without a valid relationship to a 2025 polygon were removed.
- Where multiple polygons shared the same `id_25`, only the polygon with the largest overlapping area was retained.

### 5. Area validation

Matches were removed if:

- the overlap area was below the defined threshold,
- the area criteria based on the 80% rule were not satisfied.

Temporary fields used during matching were removed after validation.

### 6. Geometry standardisation

To facilitate year-to-year comparison and visualisation, geometries of matched polygons from all years were replaced with the corresponding geometry from the 2025 reference layer.

As a result, all temporal observations associated with a given `id_25` shared identical spatial boundaries.

## Output

The output of this step was a set of forest stand datasets from all analysed years linked using a common identifier (`id_25`) and standardised to a consistent spatial geometry. This output was also used to show data from 2025 in the application.
output layer: results_2

```text
2025 stands
   ↓
Create id_25
   ↓
Intersect
   ↓
Spatial Join
   ↓
Area Filters
   ↓
Keep Best Match
   ↓
Standardize Geometry
   ↓
Matched Dataset
   ↓
Merge into one layer
```
