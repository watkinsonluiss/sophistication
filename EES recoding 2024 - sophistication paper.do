cd "C:\Users\willa\OneDrive - Luiss\data_new\sophistication\2024"

rename Weight2 weight_country

drop country
rename countrycode country

replace country=57 if meta_BE_college==1

label define country 40 "Austria" 56 "Belgium - Flanders" 57 "Belgium - Wallonia" 100 "Bulgaria" 191 "Croatia" 196 "Cyprus" 203 "Czechia" 208 "Denmark" 233 "Estonia" 246 "Finland" 250 "France" 276 "Germany" 300 "Greece" 348 "Hungary" 372 "Ireland" 380 "Italy" 428 "Latvia" 440 "Lithuania" 442 "Luxembourg" 470 "Malta" 528 "The Netherlands" 616 "Poland" 620 "Portugal" 642 "Romania" 703 "Slovakia" 705 "Slovenia" 724 "Spain" 752 "Sweden", modify
label values country country

*sociodemographic
recode Edu_rec (98=.), gen(education)
recode d3 (1=0 "Male") (2=1 "Female") (3=.), gen(gender)
rename d4_age age

*interest 
recode q15 (1=4) (2=3) (3=2) (4=1) (98=.), gen(polInterest)

*left-right position
recode q10 (11/max=.), gen(poslr)

*issues
recode q12_2 (11/max=.), gen(posredist)
recode q12_1 (11/max=.), gen(postrade)
recode q12_3 (11/max=.), gen(possamesex)
recode q12_4 (11/max=.) (0=10) (1=9) (2=8) (3=7) (4=6) (5=5) (6=4) (7=3) (8=2) (9=1) (10=0), gen(posimm)
recode q17 (11/max=.) (0=10) (1=9) (2=8) (3=7) (4=6) (5=5) (6=4) (7=3) (8=2) (9=1) (10=0), gen(poseu)
recode q12_5 (11/max=.), gen(posclimate)

*issues - perceptions of each party's position 
forvalues i=1(1)8 {
	recode q11_`i' (11/max=.), gen(perclr`i')
}

reshape long perclr, i(resp_id) j(party_A)

*voting
*Note - there are some special cases (Bulgaria 2, Czechia 2, and Romania 1, where the only the senior party in the two-party coalition has been retained for the analysis)
gen vote_EU = 1 if q6n == party_A
replace vote_EU = 0 if vote_EU != 1

replace vote_EU = 1 if q6n == 99 & party_A == 2 & country == 100 
replace vote_EU = 1 if q6n == 99 & party_A == 2 & country == 203
replace vote_EU = 1 if q6n == 99 & party_A == 1 & country == 642

gen vote_national = 1 if q8n == party_A
replace vote_national = 0 if vote_national != 1

*party identification
gen party_id_match = 1 if q19n == party_A
replace party_id_match = 0 if party_id_match != 1

replace party_id_match = 1 if q19n == 3 & party_A == 2 & country == 100 
replace party_id_match = 1 if q19n == 6 & party_A == 2 & country == 203 
replace party_id_match = 1 if q19n == 2 & party_A == 1 & country == 642 

*party_A -> CHES code
replace party_A = 1302 if party_A == 1 & country == 40
replace party_A = 1301 if party_A == 2 & country == 40
replace party_A = 1306 if party_A == 3 & country == 40
replace party_A = 1304 if party_A == 4 & country == 40
replace party_A = 1303 if party_A == 5 & country == 40

replace party_A = 112 if party_A == 1 & country == 56
replace party_A = 110 if party_A == 2 & country == 56
replace party_A = 103 if party_A == 3 & country == 56
replace party_A = 105 if party_A == 4 & country == 56
replace party_A = 109 if party_A == 5 & country == 56
replace party_A = 119 if party_A == 6 & country == 56
replace party_A = 107 if party_A == 7 & country == 56

replace party_A = 102 if party_A == 1 & country == 57
replace party_A = 108 if party_A == 2 & country == 57
replace party_A = 119 if party_A == 3 & country == 57
replace party_A = 104 if party_A == 4 & country == 57
replace party_A = 111 if party_A == 5 & country == 57
replace party_A = 106 if party_A == 6 & country == 57

replace party_A = 2010 if party_A == 1 & country == 100
replace party_A = 2021 if party_A == 2 & country == 100
replace party_A = 2022 if party_A == 4 & country == 100
replace party_A = 2003 if party_A == 5 & country == 100
replace party_A = 2019 if party_A == 6 & country == 100
replace party_A = 2020 if party_A == 7 & country == 100

replace party_A = 3122 if party_A == 1 & country == 191
replace party_A = 3101 if party_A == 2 & country == 191
replace party_A = 3115 if party_A == 3 & country == 191
replace party_A = 3120 if party_A == 4 & country == 191
replace party_A = 3102 if party_A == 5 & country == 191

replace party_A = 4001 if party_A == 1 & country == 196
replace party_A = 4003 if party_A == 2 & country == 196
replace party_A = 4004 if party_A == 3 & country == 196
replace party_A = 4009 if party_A == 4 & country == 196
replace party_A = 4006 if party_A == 5 & country == 196
replace party_A = 4005 if party_A == 6 & country == 196
replace party_A = 4015 if party_A == 7 & country == 196

replace party_A = 2111 if party_A == 1 & country == 203
replace party_A = 2102 if party_A == 2 & country == 203
replace party_A = 2114 if party_A == 3 & country == 203
replace party_A = 2115 if party_A == 4 & country == 203
replace party_A = 2116 if party_A == 5 & country == 203
replace party_A = 2101 if party_A == 7 & country == 203
replace party_A = 2103 if party_A == 8 & country == 203

replace party_A = 201 if party_A == 1 & country == 208
replace party_A = 203 if party_A == 2 & country == 208
replace party_A = 206 if party_A == 3 & country == 208
replace party_A = 218 if party_A == 4 & country == 208
replace party_A = 215 if party_A == 5 & country == 208
replace party_A = 211 if party_A == 6 & country == 208
replace party_A = 222 if party_A == 7 & country == 208
replace party_A = 213 if party_A == 8 & country == 208

replace party_A = 2201 if party_A == 1 & country == 233
replace party_A = 2203 if party_A == 2 & country == 233
replace party_A = 2209 if party_A == 3 & country == 233
replace party_A = 2204 if party_A == 4 & country == 233
replace party_A = 2202 if party_A == 5 & country == 233
replace party_A = 2210 if party_A == 6 & country == 233
replace party_A = 2211 if party_A == 7 & country == 233

replace party_A = 1401 if party_A == 1 & country == 246
replace party_A = 1402 if party_A == 2 & country == 246
replace party_A = 1405 if party_A == 3 & country == 246
replace party_A = 1403 if party_A == 4 & country == 246
replace party_A = 1404 if party_A == 5 & country == 246
replace party_A = 1408 if party_A == 6 & country == 246
replace party_A = 1406 if party_A == 7 & country == 246
replace party_A = 1409 if party_A == 8 & country == 246

replace party_A = 610 if party_A == 1 & country == 250
replace party_A = 626 if party_A == 2 & country == 250
replace party_A = 627 if party_A == 3 & country == 250
replace party_A = 609 if party_A == 4 & country == 250
replace party_A = 605 if party_A == 5 & country == 250
replace party_A = 602 if party_A == 6 & country == 250
replace party_A = 630 if party_A == 7 & country == 250

replace party_A = 301 if party_A == 1 & country == 276
replace party_A = 302 if party_A == 2 & country == 276
replace party_A = 303 if party_A == 3 & country == 276
replace party_A = 304 if party_A == 4 & country == 276
replace party_A = 306 if party_A == 5 & country == 276
replace party_A = 310 if party_A == 6 & country == 276
replace party_A = 313 if party_A == 7 & country == 276

replace party_A = 402 if party_A == 1 & country == 300
replace party_A = 403 if party_A == 2 & country == 300
replace party_A = 401 if party_A == 3 & country == 300
replace party_A = 416 if party_A == 4 & country == 300
replace party_A = 404 if party_A == 5 & country == 300
replace party_A = 419 if party_A == 7 & country == 300
replace party_A = 420 if party_A == 8 & country == 300

replace party_A = 2302 if party_A == 1 & country == 348
replace party_A = 2318 if party_A == 2 & country == 348
replace party_A = 2311 if party_A == 3 & country == 348
replace party_A = 2314 if party_A == 4 & country == 348
replace party_A = 2316 if party_A == 5 & country == 348
replace party_A = 2308 if party_A == 6 & country == 348
replace party_A = 2315 if party_A == 7 & country == 348
replace party_A = 2309 if party_A == 8 & country == 348

replace party_A = 707 if party_A == 1 & country == 372
replace party_A = 702 if party_A == 2 & country == 372
replace party_A = 701 if party_A == 3 & country == 372
replace party_A = 710 if party_A == 4 & country == 372
replace party_A = 705 if party_A == 5 & country == 372
replace party_A = 713 if party_A == 6 & country == 372
replace party_A = 703 if party_A == 7 & country == 372
replace party_A = 709 if party_A == 8 & country == 372

replace party_A = 844 if party_A == 1 & country == 380
replace party_A = 837 if party_A == 2 & country == 380
replace party_A = 845 if party_A == 3 & country == 380
replace party_A = 815 if party_A == 4 & country == 380
replace party_A = 811 if party_A == 5 & country == 380
replace party_A = 838 if party_A == 6 & country == 380
replace party_A = 849 if party_A == 7 & country == 380
replace party_A = 832 if party_A == 8 & country == 380

replace party_A = 2412 if party_A == 1 & country == 428
replace party_A = 2406 if party_A == 2 & country == 428
replace party_A = 2420 if party_A == 3 & country == 428
replace party_A = 2410 if party_A == 4 & country == 428
replace party_A = 2419 if party_A == 5 & country == 428
replace party_A = 2418 if party_A == 6 & country == 428
replace party_A = 2414 if party_A == 7 & country == 428
replace party_A = 2417 if party_A == 8 & country == 428

replace party_A = 2501 if party_A == 1 & country == 440
replace party_A = 2506 if party_A == 2 & country == 440
replace party_A = 2507 if party_A == 3 & country == 440
replace party_A = 2518 if party_A == 5 & country == 440
replace party_A = 2526 if party_A == 6 & country == 440
replace party_A = 2524 if party_A == 7 & country == 440

replace party_A = 3701 if party_A == 4 & country == 470
replace party_A = 3702 if party_A == 5 & country == 470

replace party_A = 1003 if party_A == 1 & country == 528
replace party_A = 1004 if party_A == 2 & country == 528
replace party_A = 1002 if party_A == 3 & country == 528
replace party_A = 1017 if party_A == 4 & country == 528
replace party_A = 1054 if party_A == 5 & country == 528
replace party_A = 1056 if party_A == 6 & country == 528
replace party_A = 1014 if party_A == 7 & country == 528
replace party_A = 1001 if party_A == 8 & country == 528

replace party_A = 2603 if party_A == 1 & country == 616
replace party_A = 2620 if party_A == 2 & country == 616
replace party_A = 2623 if party_A == 3 & country == 616
replace party_A = 2605 if party_A == 4 & country == 616
replace party_A = 2619 if party_A == 5 & country == 616

replace party_A = 1201 if party_A == 1 & country == 620
replace party_A = 1206 if party_A == 2 & country == 620
replace party_A = 1208 if party_A == 3 & country == 620
replace party_A = 1252 if party_A == 4 & country == 620
replace party_A = 1205 if party_A == 5 & country == 620
replace party_A = 1253 if party_A == 6 & country == 620
replace party_A = 1251 if party_A == 7 & country == 620
replace party_A = 1250 if party_A == 8 & country == 620

replace party_A = 2701 if party_A == 1 & country == 642
replace party_A = 2715 if party_A == 3 & country == 642
replace party_A = 2713 if party_A == 4 & country == 642
replace party_A = 2706 if party_A == 5 & country == 642
replace party_A = 2716 if party_A == 6 & country == 642

replace party_A = 2819 if party_A == 1 & country == 703
replace party_A = 2812 if party_A == 3 & country == 703
replace party_A = 2809 if party_A == 4 & country == 703
replace party_A = 2803 if party_A == 5 & country == 703
replace party_A = 2823 if party_A == 6 & country == 703
replace party_A = 2805 if party_A == 7 & country == 703
replace party_A = 2824 if party_A == 8 & country == 703

replace party_A = 2902 if party_A == 1 & country == 705
replace party_A = 2916 if party_A == 2 & country == 705
replace party_A = 2912 if party_A == 3 & country == 705
replace party_A = 2905 if party_A == 4 & country == 705
replace party_A = 2903 if party_A == 5 & country == 705
replace party_A = 2918 if party_A == 6 & country == 705
replace party_A = 2917 if party_A == 8 & country == 705

replace party_A = 501 if party_A == 1 & country == 724
replace party_A = 502 if party_A == 2 & country == 724
replace party_A = 527 if party_A == 3 & country == 724
replace party_A = 551 if party_A == 4 & country == 724
replace party_A = 525 if party_A == 8 & country == 724

replace party_A = 1605 if party_A == 1 & country == 752
replace party_A = 1603 if party_A == 2 & country == 752
replace party_A = 1602 if party_A == 3 & country == 752
replace party_A = 1601 if party_A == 4 & country == 752
replace party_A = 1607 if party_A == 5 & country == 752
replace party_A = 1610 if party_A == 6 & country == 752
replace party_A = 1604 if party_A == 7 & country == 752
replace party_A = 1606 if party_A == 8 & country == 752

order country resp_id party_A perclr vote_EU vote_national party_id_match age education gender polInterest poslr posredist postrade possamesex posimm poseu posclimate

keep country resp_id party_A perclr vote_EU vote_national party_id_match age education gender polInterest poslr posredist postrade possamesex posimm poseu posclimate

*drop parties not in the CHES / otherwise unused 
drop if party_A < 9

*party identifier 
egen party_identifier = total(party_id), by(resp_id)

*party position knowledge (fraction correct measure, e.g. Fortunato et al, 2016)
merge m:m resp_id using EES_ppk
drop _merge

*party position knowledge (perception gap measure, e.g. Gordan & Segura, 1997)
*append w/ CHES data
merge m:m party_A using CHES_2024
drop if _merge == 1
drop _merge

sort resp_id party_A party_A_name
order resp_id party_A party_A_name

*perception gap
gen lr_perception_gap = (10-abs(perclr-lr_expert))

*accuracy - perception gap (e.g. Gordan & Segura, 1997) - impute "don't knows" based on the standard deviation 
egen lr_sd = sd(perclr), by(party_A)
egen lr_mean = mean(perclr), by(party_A)
replace lr_perception_gap = (10-abs(lr_mean-lr_expert))-lr_sd if lr_perception_gap == .
replace lr_perception_gap = lr_perception_gap/10

drop lr_sd

sort resp_id party_A
by resp_id party_A: gen unique_voter_party = (_n == 1)

egen lr_pgap_mean = mean(lr_perception_gap) if unique_voter_party == 1, by(resp_id)

*ideological consistency 
merge m:1 country using pca.dta

**recode pos items where pc < 0 (issue fits the ideological dimension 'in reverse')
foreach i in redist trade samesex imm eu climate {
	recode pos`i' (0=10) (1=9) (2=8) (3=7) (4=6) (5=5) (6=4) (7=3) (8=2) (9=1) (10=0) if pos`i'_pc_raw <0
	replace `i'_expert = 10-`i'_expert if pos`i'_pc_raw <0
}

**recode pos items so they are binary + kick out items where abs(pc) < 0.2
foreach i in redist trade samesex imm eu climate {
	recode pos`i' (0/4=0) (5=1) (6/10=2), gen(pos`i'_z)
	replace pos`i'_z = pos`i'_z/2
	replace pos`i'_z = . if pos`i'_pc_raw > -0.2 & pos`i'_pc_raw < 0.2 
}

**missing issue preferences
egen missing_issues = rownonmiss(posredist postrade possamesex posimm poseu posclimate)
recode missing_issues (0/5=1) (6=0)

**calculate consistency
egen issues_n = rownonmiss(posredist_z postrade_z possamesex_z posimm_z poseu_z posclimate_z)
egen consistency = rowtotal(posredist_z postrade_z possamesex_z posimm_z poseu_z posclimate_z) if missing_issues == 0
replace consistency = consistency / issues_n
replace consistency = abs(0.5-consistency)/0.5

*ideologically correct voting
**distance
foreach i in redist trade samesex imm eu climate {
	gen pos`i'_distance = abs(pos`i'-`i'_expert)
}

gen distance = (posredist_distance + postrade_distance + possamesex_distance + posimm_distance + poseu_distance + posclimate_distance)/6

egen distance_min = min(distance), by(resp_id)

**congruence / spatial voting (actual congruence - highest potential congruence)
sort resp_id vote_national
by resp_id vote_national: gen unique_vote_national = (_n == 1) if vote_national == 1

sort resp_id vote_EU
by resp_id vote_EU: gen unique_vote_EU = (_n == 1) if vote_EU == 1

gen distance_national = distance if vote_national == 1
gen congruence_national = 10-distance_national

gen closest_party = 1 if distance == distance_min & distance != .
replace closest_party = 0 if closest_party != 1 & distance != .
gen proximity_vote_national = closest_party if vote_national == 1

gen distance_EU = distance if vote_EU == 1 & distance != .
gen congruence_EU = 10-distance_EU

gen proximity_vote_EU = closest_party if vote_EU == 1

*issue congruence
foreach i in redist trade samesex imm eu climate {
	gen congruence_pos`i' = 10-pos`i'_distance
	gen congruence_pos`i'_national = congruence_pos`i' if vote_national == 1
	gen congruence_pos`i'_EU = congruence_pos`i' if vote_EU == 1
}

gen unique_nomissingval_national = 1 if unique_vote_national == 1 & congruence_national != . & fraction_correct != . & consistency != . & education != .  & polInterest != . & age != . & gender != . & poslr != . & party_id_match != .
gen unique_nomissingval_EU = 1 if unique_vote_EU == 1 & congruence_EU != . & fraction_correct != . & consistency != . & education != .  & polInterest != . & age != . & gender != . & poslr != . & party_id_match != .

*"sophistication"
gen sophistication = (fraction_correct + consistency)/2

*Appendix 
**consistency - "inclusive model" - low pca score issues included
foreach i in redist trade samesex imm eu climate {
	recode pos`i' (0/4=0) (5=1) (6/10=2), gen(pos`i'_zALL)
	replace pos`i'_zALL = pos`i'_zALL/2
}

egen issues_nALL = rownonmiss(posredist_zALL postrade_zALL possamesex_zALL posimm_zALL poseu_zALL posclimate_zALL)
egen consistencyALL = rowtotal(posredist_zALL postrade_zALL possamesex_zALL posimm_zALL poseu_zALL posclimate_zALL) if issues_nALL > 2
replace consistencyALL = consistencyALL/issues_nALL
replace consistencyALL = abs(0.5-consistencyALL)/0.5

