# LCAs - Stand Structure
# variables: budowa_d, rodz_pokr, zmiesz_d

# install.packages("poLCA")
# install.packages("sf")
library(poLCA)
library(sf)


# file path
GDB_PATH <- "../data/data.gdb"
LAYER_INPUT  <- "kato_4"
LAYER_OUTPUT <- "kato_5"

# read layer
kato <- st_read(dsn = GDB_PATH, layer = LAYER_INPUT)
names(kato)
str(kato)

# preview variables
kato[, c("budowa_d", "rodz_pokr", "zmiesz_d")]
str(kato[, c("budowa_d", "rodz_pokr", "zmiesz_d")])

# convert to factor
kato$budowa_d  <- as.factor(kato$budowa_d)
kato$rodz_pokr <- as.factor(kato$rodz_pokr)
kato$zmiesz_d  <- as.factor(kato$zmiesz_d)


## Data preparation for LCA
# kato       - main layer
# kato_tab   - layer without geometry for analysis
# lca_data   - input data for LCA


kato_tab <- st_drop_geometry(kato)
lca_data <- kato_tab[, c("budowa_d", "rodz_pokr", "zmiesz_d")]
lca_data <- na.omit(lca_data)
dim(lca_data)

## LCA modelling

f <- cbind(budowa_d, rodz_pokr, zmiesz_d) ~ 1

# selecting number of classes based on BIC
set.seed(19)
bic    <- c()
models <- list()

for (k in 2:5) {
  models[[k]] <- poLCA(f,
                       data   = lca_data,
                       nclass = k,
                       nrep   = 10,
                       verbose = FALSE)
  bic[k] <- models[[k]]$bic
}

bic
diff(bic)

# comparing probability
models[[3]]$probs
models[[4]]$probs

best_k <- 4

# Model interpretation

lca_struct <- models[[best_k]]
lca_struct$probs

## Class assignment

lca_data$LC_struct <- lca_struct$predclass

kato_tab$LC_struct <- NA
kato_tab$LC_struct[as.integer(rownames(lca_data))] <- lca_data$LC_struct

kato$LC_struct <- factor(models[[best_k]]$predclass)
levels(kato$LC_struct) <- c("LCs1", "LCs2", "LCs3", "LCs4")


## Statistics

table(kato$LC_struct)
prop.table(table(kato$LC_struct))

table(kato$LC_struct, kato$budowa_d)
table(kato$LC_struct, kato$rodz_pokr)
table(kato$LC_struct, kato$zmiesz_d)

## Export

kato$LC_struct <- as.integer(kato$LC_struct)
st_write(kato,
         dsn          = GDB_PATH,
         layer        = LAYER_OUTPUT,
         delete_layer = TRUE)

# drop variables
rm(best_k, bic, f, k, lca_data, lca_struct, kato_tab, models)
