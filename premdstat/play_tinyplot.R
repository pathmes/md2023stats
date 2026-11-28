library(tinytable)
library(tinyplot)
source(here::here("sim_sample_V1.0.R"))

popm <- round(mean(a),1)
popsd <- round(sd(a),1)  
plt(a, 
    type = type_hist(breaks = 10), 
    xlab = "",
    sub = paste0("Mean = ", round(mean(a),1),
                 "; SD = ", round(sd(a),1),
                 "; Min = ", min(a),
                 "; Max = ", max(a)),
    theme = list("basic",
                 cex.sub = 1.5, cex.lab = 1.2
     )) 
