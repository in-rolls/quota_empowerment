out <- "findings/f007_bounds/results"
dir.create(out,recursive=TRUE,showWarnings=FALSE)
v <- read.csv("reproduction/published/priebe-vote.csv")
s <- read.csv("reproduction/published/priebe-tests.csv")
x <- rbind(data.frame(service="Vote",female=v$female_raw,male=v$male_raw),s[c("service","female","male")])
counts <- function(p) (0:320)[abs((0:320)/320-p)<=.005+1e-12]
one <- function(i) {
  z <- expand.grid(f=counts(x$female[i]),m=counts(x$male[i]))
  # For t successes, deleting 20 records leaves from max(0,t-20)
  # through min(t,300) successes, including every intervening integer.
  lo <- function(t) pmax(0,t-20)/300
  hi <- function(t) pmin(t,300)/300
  low <- min(lo(z$f)-z$m/320,z$f/320-hi(z$m))
  high <- max(hi(z$f)-z$m/320,z$f/320-lo(z$m))
  gap <- (z$f-z$m)/320
  stopifnot(nrow(z)>0,low<=min(gap),high>=max(gap))
  data.frame(x[i,],gap_min=min(gap),gap_max=max(gap),low,high)
}
ans <- do.call(rbind,lapply(seq_len(nrow(x)),one))
stopifnot(ans$low[1]>0)
write.csv(ans,file.path(out,"bounds.csv"),row.names=FALSE)
