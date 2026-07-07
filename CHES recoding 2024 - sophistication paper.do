rename party_id party_A
rename party party_A_name

*remove countries not in the EES
drop if country == 11 | country == 34 | country == 35 | country == 36 | country == 45

*remove parties not in the EES + drop some regional parties (e.g. in Spain)
drop if inlist(party_A, 2002,2004,2023,2024,3106,3110,3121,2104,2117,2118,202,219,220,221,2212,1410,1414,601,613,631,308,314,421,2301,827,850,2402,2405,2511,2525,2527,2528,1005,1006,1016,1018,1050,1051,1052,2601,2606,1202,2717,2814,2822,2919,504,506,511,513,517,524,550,552,553)

*Flanders = 56, Wallonia = 57 - note Workers party (party_A = 119) in both regions 
replace country = 56 if party_A==103
replace country = 56 if party_A==105
replace country = 56 if party_A==107
replace country = 56 if party_A==109
replace country = 56 if party_A==110
replace country = 56 if party_A==112
replace country = 56 if party_A==119

replace country = 57 if party_A==102
replace country = 57 if party_A==104
replace country = 57 if party_A==106
replace country = 57 if party_A==108
replace country = 57 if party_A==111

expand 2 if party_A==119, gen(copy)
replace country = 57 if party_A==119 & copy==1

replace country = 100 if country==20
replace country = 191 if country==31
replace country = 196 if country==40
replace country = 203 if country==21
replace country = 208 if country==2
replace country = 233 if country==22
replace country = 246 if country==14
replace country = 250 if country==6
replace country = 276 if country==3
replace country = 300 if country==4
replace country = 348 if country==23
replace country = 372 if country==7
replace country = 380 if country==8
replace country = 428 if country==24
replace country = 440 if country==25
replace country = 442 if country==38
replace country = 470 if country==37
replace country = 528 if country==10
replace country = 616 if country==26
replace country = 620 if country==12
replace country = 642 if country==27
replace country = 703 if country==28
replace country = 705 if country==29
replace country = 724 if country==5
replace country = 752 if country==16
replace country = 40 if country==13

label define country 40 "Austria" 56 "Belgium - Flanders" 57 "Belgium - Wallonia" 100 "Bulgaria" 191 "Croatia" 196 "Cyprus" 203 "Czechia" 208 "Denmark" 233 "Estonia" 246 "Finland" 250 "France" 276 "Germany" 300 "Greece" 348 "Hungary" 372 "Ireland" 380 "Italy" 428 "Latvia" 440 "Lithuania" 442 "Luxembourg" 470 "Malta" 528 "The Netherlands" 616 "Poland" 620 "Portugal" 642 "Romania" 703 "Slovakia" 705 "Slovenia" 724 "Spain" 752 "Sweden", modify
label values country country

replace eu_position = ((7-eu_position)*10/6)

rename lrgen lr_expert
rename redistribution redist_expert
rename protectionism trade_expert 
rename samesex_marriage samesex_expert
rename immigrate_policy imm_expert
rename eu_position eu_expert 
rename climate_change climate_expert 

*delete v minor / fringe parties
drop if epvote == .
drop if epvote < 2

keep country party_A party_A_name family epvote lr_expert redist_expert trade_expert samesex_expert imm_expert eu_expert climate_expert
order country party_A party_A_name family epvote lr_expert redist_expert trade_expert samesex_expert imm_expert eu_expert climate_expert

///

*get pc loadings / horizontal constraint 
foreach i in 40 56 57 100 191 196 203 208 233 246 250 276 300 348 372 380 428 440 528 616 620 642 703 705 724 752 {
    pca redist_expert trade_expert samesex_expert imm_expert eu_expert climate_expert if country == `i', covariance
}

*get pc loadings / vertical constraint 
foreach i in 40 56 57 100 191 196 203 208 233 246 250 276 300 348 372 380 428 440 528 616 620 642 703 705 724 752 {
    pca lr_expert redist_expert trade_expert samesex_expert imm_expert eu_expert climate_expert if country == `i', covariance
}
