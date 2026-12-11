#data1.csv: dataset used in analyses of predictors of hybridisation

eBird_Combined: string combining the species names for the pair
Sp1_eBird: latin name for species 1 (eBird taxonomy)
Sp2_eBird: latin name for species 2 (eBird taxonomy)
Passerine: =0 if nonpasserine, =1 if passerine
Hyb: =1 if species pair hybridises (in full analysis)
Hyb_ong: =1 if species pair hybridises frequently
log.Morpho.dist: morphometric dissimilarity
log.Colour_mahal.dist: plumage colour dissimilarity
log.Pattern_Euclid: plumage pattern dissimilarity
log.Song_avg_Euclid: vocalisation dissimilarity
Patristic.dist: patristic distance (= 2*tMRCA)
asin.sqrt.foraging.niche.overlap: foraging niche overlap
asin.sqrt.ebird.mean.syntopy: syntopy
asin.sqrt.ebird.mean.sympatry: sympatry
Either.Mig.L.dist: =1 if either species is a long-distance migrant, =0 if neither species is a long-distance migrant
Either.L.Term.Social.Bond: =1 if either species has long-term social bonds, =0 if neither species has long-term social bonds
Continent: whether pair in North America or Europe (as a random effect)
animal: random effect linking species pair to phylogeny
species1_ordered: random effect with species 1 ID
species2_ordered: random effect with species 2 ID

#data2: species-level data for reproducing plots in Figure 1 panels c, e, f

species: latin name for species (eBird taxonomy)
Mean_L: CIELAB colour coordinates for L* (lightness)
Mean_a: CIELAB colour coordinates for a* (green-red axis)
Mean_b: CIELAB colour coordinates for b* (yellow-blue axis)
Continent: indicates whether species is found in North America, Europe, or both
PC1.morpho: scores of 1st PC axis for morphometric PCA
PC2.morpho: scores of 2nd PC axis for morphometric PCA
PC1.plumage.pattern: scores of 1st PC axis for plumage pattern PCA
PC2.plumage.pattern: scores of 2nd PC axis for plumage pattern PCA
PassNonpass: indicates whether species is a passerine or a non-passerine

#data3: song data for reproducing plots in Fig 1 panel d (note multiple rows per species reflect multiple exemplars per species)

species: latin name for species (eBird taxonomy)
PC1.vocalisation: scores of 1st PC axis for vocalisation PCA
PC2. vocalisation: scores of 2nd PC axis for plumage pattern PCA
Continent: indicates whether species is found in North America, Europe, or both
PassNonpass: indicates whether species is a passerine or a non-passerine

#Hybphylo_NAM_EUR_Comb.RData: phylogeny object for use in MCMCglmm (see script1)

#PHC_M1_interaction8.1.RData: contains MCMCglmm object with a representative fit (i.e., the first chain) for the best fitting interaction model fit to all species pairs (see script2)#PHC_M2_interaction8.1.RData: contains MCMCglmm object with a representative fit (i.e., the first chain) for the best fitting interaction model fit to passerine species pairs (see script2)#PHC_M3_interaction5.1.RData: contains MCMCglmm object with a representative fit (i.e., the first chain) for the best fitting interaction model fit to non-passerine species pairs (see script2)

#script1.R: example model fitting script showing pipeline for fitting and collecting results from MCMCglmm fits
#script2.R: script for producing interaction plots presented in S1-S4 Figures