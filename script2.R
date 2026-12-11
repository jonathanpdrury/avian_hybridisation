library(ggplot2)
library(MCMCglmm)

data1<-read.csv("data1.csv")


#non-passerine analyses

data1_nonpass<-subset(data1,Passerine==0)

##load best non-passerine interaction model

load('PHC_M3_interaction5.1.RData')
post <- as.matrix(PHC_M3_interaction5.1$Sol)


#generate model predictions for patristic distance*song similarity interaction

new_data<-expand.grid(seq(from=min(scale(data1_nonpass$Patristic.dist)),to=max(scale(data1_nonpass$Patristic.dist)),length.out=50),seq(from=min(scale(data1_nonpass$log.Song_avg_Euclid)),to=max(scale(data1_nonpass$log.Song_avg_Euclid)),length.out=50))
colnames(new_data)<-c("Patristic.dist","log.Song_avg_Euclid")

eta <- sapply(1:nrow(new_data), function(i) {

  post[, "(Intercept)"] +
    post[, "scale(Patristic.dist)"] * new_data$Patristic.dist[i] +
    post[, "scale(log.Song_avg_Euclid)"]            * new_data$log.Song_avg_Euclid[i] +
    post[, "scale(Patristic.dist):scale(log.Song_avg_Euclid)"]            * (new_data$Patristic.dist[i] * new_data$log.Song_avg_Euclid[i])
})


prob <- colMeans(plogis(eta))

new_data$probability  <- prob

#plot model predictions for patristic distance*song similarity interaction

figS1<-ggplot(new_data, aes(y=log.Song_avg_Euclid, x=Patristic.dist, fill=probability)) + 
  geom_tile() +
  scale_fill_gradient2(low="blue", mid="white", high="red", 
                       midpoint=0.5) +theme_classic()+xlab("Patristic distance")+ylab("Vocalisation dissimilarity")


#generate model predictions for syntopy*foraging niche overlap interaction

new_data<-expand.grid(seq(from=min(scale(data1_nonpass$asin.sqrt.foraging.niche.overlap)),to=max(scale(data1_nonpass$asin.sqrt.foraging.niche.overlap)),length.out=50),seq(from=min(scale(data1_nonpass$asin.sqrt.ebird.mean.syntopy)),to=max(scale(data1_nonpass$asin.sqrt.ebird.mean.syntopy)),length.out=50))
colnames(new_data)<-c("asin.sqrt.foraging.niche.overlap","asin.sqrt.ebird.mean.syntopy")

eta <- sapply(1:nrow(new_data), function(i) {

  post[, "(Intercept)"] +
    post[, "scale(asin.sqrt.foraging.niche.overlap)"] * new_data$asin.sqrt.foraging.niche.overlap[i] +
    post[, "scale(asin.sqrt.ebird.mean.syntopy)"]            * new_data$asin.sqrt.ebird.mean.syntopy[i] +
    post[, "scale(asin.sqrt.foraging.niche.overlap):scale(asin.sqrt.ebird.mean.syntopy)"]            * (new_data$asin.sqrt.ebird.mean.syntopy[i] * new_data$asin.sqrt.foraging.niche.overlap[i])
})


prob <- colMeans(plogis(eta))

new_data$probability  <- prob

#plot model predictions for syntopy*foraging niche overlap interaction

figS2<-ggplot(new_data, aes(y=asin.sqrt.ebird.mean.syntopy, x=asin.sqrt.foraging.niche.overlap, fill=probability)) + 
  geom_tile() +
  scale_fill_gradient2(low="blue", mid="white", high="red", 
                       midpoint=0.5) +theme_classic()+xlab("Foraging niche overlap")+ylab("Syntopy")



##passerine analyses

data1_pass<-subset(data1,Passerine==1)

##load best non-passerine interaction model

load('PHC_M2_interaction8.1.RData')
post <- as.matrix(PHC_M2_interaction8.1$Sol) 

#generate model predictions for patristic distance*syntopy interaction

new_data<-expand.grid(seq(from=min(scale(data1_pass$Patristic.dist)),to=max(scale(data1_pass$Patristic.dist)),length.out=50),seq(from=min(scale(data1_pass$asin.sqrt.ebird.mean.syntopy)),to=max(scale(data1_pass$asin.sqrt.ebird.mean.syntopy)),length.out=50))
colnames(new_data)<-c("Patristic.dist","asin.sqrt.ebird.mean.syntopy")


eta <- sapply(1:nrow(new_data), function(i) {

  post[, "(Intercept)"] +
    post[, "scale(Patristic.dist)"] * new_data$Patristic.dist[i] +
    post[, "scale(asin.sqrt.ebird.mean.syntopy)"]            * new_data$asin.sqrt.ebird.mean.syntopy[i] +
    post[, "scale(asin.sqrt.ebird.mean.syntopy):scale(Patristic.dist)"]            * (new_data$Patristic.dist[i] * new_data$asin.sqrt.ebird.mean.syntopy[i])
})


prob <- colMeans(plogis(eta))

new_data$probability  <- prob

#plot model predictions for patristic distance*syntopy interaction

figS4<-ggplot(new_data, aes(y=asin.sqrt.ebird.mean.syntopy, x=Patristic.dist, fill=probability)) + 
  geom_tile() +
  scale_fill_gradient2(low="blue", mid="white", high="red", 
                       midpoint=0.5) +theme_classic()+xlab("Patristic distance")+ylab("Syntopy")


##global analyses

load('PHC_M1_interaction8.1.RData')
post <- as.matrix(PHC_M1_interaction8.1$Sol) 


#generate model predictions for patristic distance*sympatry interaction

new_data<-expand.grid(seq(from=min(scale(data1$Patristic.dist)),to=max(scale(data1$Patristic.dist)),length.out=50),seq(from=min(scale(data1$asin.sqrt.ebird.mean.sympatry)),to=max(scale(data1$asin.sqrt.ebird.mean.sympatry)),length.out=50))
colnames(new_data)<-c("Patristic.dist","asin.sqrt.ebird.mean.sympatry")

eta <- sapply(1:nrow(new_data), function(i) {

  post[, "(Intercept)"] +
    post[, "scale(Patristic.dist)"] * new_data$Patristic.dist[i] +
    post[, "scale(asin.sqrt.ebird.mean.sympatry)"]            * new_data$asin.sqrt.ebird.mean.sympatry[i] +
    post[, "scale(asin.sqrt.ebird.mean.sympatry):scale(Patristic.dist)"]            * (new_data$Patristic.dist[i] * new_data$asin.sqrt.ebird.mean.sympatry[i])
})


prob <- colMeans(plogis(eta))

new_data$probability  <- prob

#plot model predictions for patristic distance*sympatry interaction


figS3<-ggplot(new_data, aes(y=asin.sqrt.ebird.mean.sympatry, x=Patristic.dist, fill=probability)) + 
  geom_tile() +
  scale_fill_gradient2(low="blue", mid="white", high="red", 
                       midpoint=0.5) +theme_classic()+xlab("Patristic distance")+ylab("Sympatry")


