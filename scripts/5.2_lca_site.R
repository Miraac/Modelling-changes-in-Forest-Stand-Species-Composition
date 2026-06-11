# LCAg - site classes
# Variables: gl_k, si_k

# install.packages("poLCA")
# install.packages("sf")
library(poLCA)
library(sf)


# file path
GDB_PATH <- "../data/data.gdb"
LAYER_INPUT  <- "kato_5"
LAYER_OUTPUT <- "kato_5"

# read layer
kato <- st_read(dsn = GDB_PATH, layer = LAYER_INPUT)
names(kato)
str(kato)

# preview variables
kato[, c("gl_k", "si_k")]
str(kato[, c("gl_k", "si_k")])

# convert to factor
kato$gl_k <- as.factor(kato$gl_k)
kato$si_k <- as.factor(kato$si_k)

## Prepare data for LCA
# kato       - main layer
# kato_tab   - layer without geometry
# lca_data   - input data for LCA

kato_tab <- st_drop_geometry(kato)
lca_data <- kato_tab[, c("gl_k", "si_k")]
lca_data <- na.omit(lca_data)
dim(lca_data)

## LCA modelling

f <- cbind(gl_k, si_k) ~ 1

# selecting number of classes based on BIC
set.seed(19)
bic    <- c()
models <- list()

for (k in 2:5) {
  models[[k]] <- poLCA(f,
                       data    = lca_data,
                       nclass  = k,
                       nrep    = 10,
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

lca_site <- models[[best_k]]
lca_site$probs

## Class assignment

lca_data$LC_site <- lca_site$predclass

kato_tab$LC_site <- NA
kato_tab$LC_site[as.integer(rownames(lca_data))] <- lca_data$LC_site

kato$LC_site <- factor(models[[best_k]]$predclass)
levels(kato$LC_site) <- c("LCg1", "LCg2", "LCg3", "LCg4")

## Statistics

table(kato$LC_site)
prop.table(table(kato$LC_site))

table(kato$LC_site, kato$gl_k)
table(kato$LC_site, kato$si_k)

## Export

kato$LC_site <- as.integer(kato$LC_site)
st_write(kato,
         dsn          = GDB_PATH,
         layer        = LAYER_OUTPUT,
         delete_layer = TRUE)

# drop variables

rm(best_k, bic, f, k, lca_data, lca_site, kato_tab, models)
