rename party_id party_A

replace cname = "Belgium - Flanders" if party_A==103
replace cname = "Belgium - Flanders" if party_A==105
replace cname = "Belgium - Flanders" if party_A==107
replace cname = "Belgium - Flanders" if party_A==109
replace cname = "Belgium - Flanders" if party_A==110
replace cname = "Belgium - Flanders" if party_A==112
replace cname = "Belgium - Flanders" if party_A==119

replace cname = "Belgium - Wallonia" if party_A==102
replace cname = "Belgium - Wallonia" if party_A==104
replace cname = "Belgium - Wallonia" if party_A==106
replace cname = "Belgium - Wallonia" if party_A==108
replace cname = "Belgium - Wallonia" if party_A==111

**ambiguity
egen lr_sd = sd(lrgen), by(party_A)
egen lr_sd_mean = mean(lr_sd),  by(party_A)
drop lr_sd
rename lr_sd_mean lr_sd

egen lr_sd_country = mean(lr_sd), by(cname)

keep cname party_A lr_sd lr_sd_country