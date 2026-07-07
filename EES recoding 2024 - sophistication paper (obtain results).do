cd "C:\Users\willa\OneDrive - Luiss\data_new\sophistication\2024"

*OBTAIN RESULTS
drop if country == 470

*labelling 
label variable fraction_correct "Party position knowledge"
label variable consistency "Ideological consistency"
label variable polInterest "Political interest"
label variable education "Education"
label variable age "Age"
label variable gender "Female"
label variable poslr "Left-right self-id"
label variable party_id_match "Party identification"
label variable lr_pgap_mean "Perception gap"

*xtile
xtile fraction_correct_xtile_national = fraction_correct if unique_nomissingval_national == 1, n(4)
xtile consistency_xtile_national = consistency if unique_nomissingval_national == 1, n(4)
xtile sophistication_xtile_national = sophistication if unique_nomissingval_national == 1, n(4)

xtile fraction_correct_xtile_EU = fraction_correct if unique_nomissingval_national == 1, n(4)
xtile consistency_xtile_EU = consistency if unique_nomissingval_national == 1, n(4)
xtile sophistication_xtile_EU = sophistication if unique_nomissingval_national == 1, n(4)

*Main text 
*Descriptive statistics
**histograms
hist fraction_correct if unique_nomissingval_EU==1, width(0.15)
hist consistency if unique_nomissingval_EU==1, width(0.15)

hist congruence_EU if unique_nomissingval_EU==1, width(0.15)
hist congruence_national if unique_nomissingval_national==1, width(0.15)

**bivariate correlations 
corr fraction_correct lr_pgap_mean consistency education polInterest if unique_nomissingval_EU ==1

*Regression models 
*EU election voting 
mixed congruence_EU fraction_correct consistency education polInterest age gender poslr party_id_match || country: || party_A:
outreg2 using main_text.doc, alpha(0.001, 0.01, 0.05) append dec(3) label symbol(***, **, *)
melogit proximity_vote_EU fraction_correct consistency education polInterest age gender poslr party_id_match i.country || party_A:
outreg2 using main_text.doc, alpha(0.001, 0.01, 0.05) append dec(3) label symbol(***, **, *)

*National election voting 
mixed congruence_national fraction_correct consistency education polInterest age gender poslr party_id_match || country: || party_A:
outreg2 using main_text.doc, alpha(0.001, 0.01, 0.05) append dec(3) label symbol(***, **, *)
melogit proximity_vote_national fraction_correct consistency education polInterest age gender poslr party_id_match i.country || party_A:
outreg2 using main_text.doc, alpha(0.001, 0.01, 0.05) append dec(3) label symbol(***, **, *)

*How do the main effects vary by country?
mixed congruence_EU c.fraction_correct##i.country consistency education polInterest age gender poslr party_id_match || party_A: if unique_vote_EU == 1
margins country, dydx(fraction_correct)

mixed congruence_EU fraction_correct c.consistency##i.country education polInterest age gender poslr party_id_match || party_A: if unique_vote_EU == 1
margins country, dydx(consistency)

*Supplemental Material
**B) Descriptive statistics of "final sample"
***sensitivity to missing values 
foreach var in fraction_correct education polInterest age gender poslr party_identifier {
	sum `var' if unique_vote_national==1
	sum `var' if missing_issues==0 & unique_vote_national==1
	sum `var' if missing_issues==0 & unique_nomissingval_national==1
}

**D) Description by quartile
tabstat proximity_vote_national if unique_nomissingval_national==1, by(fraction_correct_xtile_national)
tabstat proximity_vote_national if unique_nomissingval_national==1, by(consistency_xtile_national)
tabstat proximity_vote_national if unique_nomissingval_national==1, by(sophistication_xtile_national)

tabstat proximity_vote_EU if unique_nomissingval_EU==1, by(fraction_correct_xtile_EU)
tabstat proximity_vote_EU if unique_nomissingval_EU==1, by(consistency_xtile_EU)
tabstat proximity_vote_EU if unique_nomissingval_EU==1, by(sophistication_xtile_EU)

**G) Issue congruence
foreach i in redist trade samesex imm eu climate {
	mixed congruence_pos`i'_EU fraction_correct consistency education polInterest age gender poslr party_id_match pos`i' i.country || party_A:
	outreg2 using appendixF.doc, alpha(0.001, 0.01, 0.05) append dec(3) drop(i.party_n*) label symbol(***, **, *)
}

foreach i in redist trade samesex imm eu climate {
	mixed congruence_pos`i'_national fraction_correct consistency education polInterest age gender poslr party_id_match pos`i' i.country || party_A:
	outreg2 using appendixF.doc, alpha(0.001, 0.01, 0.05) append dec(3) drop(i.party_n*) label symbol(***, **, *)
}

**H) Robustness checks - 1) Perception gap instead of fraction_correct, 2) Exclude "don't know" responses from fraction_correct, 3) "Issue inclusive" measure of consistency, 4) Only non-identifiers
mixed congruence_EU lr_pgap_mean consistency education polInterest age gender poslr party_id_match || country: || party_A:
outreg2 using appendixG.doc, alpha(0.001, 0.01, 0.05) append dec(3) label symbol(***, **, *)
mixed congruence_EU fraction_correctwdk consistency education polInterest age gender poslr party_id_match || country: || party_A:
outreg2 using appendixG.doc, alpha(0.001, 0.01, 0.05) append dec(3) label symbol(***, **, *)
mixed congruence_EU fraction_correct consistencyALL education polInterest age gender poslr party_id_match || country: || party_A:
outreg2 using appendixG.doc, alpha(0.001, 0.01, 0.05) append dec(3) label symbol(***, **, *)
mixed congruence_EU fraction_correct consistency education polInterest age gender poslr || country: || party_A: if party_identifier==0
outreg2 using appendixG.doc, alpha(0.001, 0.01, 0.05) append dec(3) label symbol(***, **, *)

melogit proximity_vote_EU lr_pgap_mean consistency education polInterest age gender poslr party_id_match i.country || party_A:
outreg2 using appendixG.doc, alpha(0.001, 0.01, 0.05) append dec(3) label symbol(***, **, *)
melogit proximity_vote_EU fraction_correctwdk consistency education polInterest age gender poslr party_id_match i.country || party_A:
outreg2 using appendixG.doc, alpha(0.001, 0.01, 0.05) append dec(3) label symbol(***, **, *)
melogit proximity_vote_EU fraction_correct consistencyALL education polInterest age gender poslr party_id_match i.country || party_A:
outreg2 using appendixG.doc, alpha(0.001, 0.01, 0.05) append dec(3) label symbol(***, **, *)
melogit proximity_vote_EU fraction_correct consistency education polInterest age gender poslr i.country if party_identifier==0 || party_A: 
outreg2 using appendixG.doc, alpha(0.001, 0.01, 0.05) append dec(3) label symbol(***, **, *)

mixed congruence_national lr_pgap_mean consistency education polInterest age gender poslr party_id_match || country: || party_A:
outreg2 using appendixG.doc, alpha(0.001, 0.01, 0.05) append dec(3) label symbol(***, **, *)
mixed congruence_national fraction_correctwdk consistency education polInterest age gender poslr party_id_match || country: || party_A:
outreg2 using appendixG.doc, alpha(0.001, 0.01, 0.05) append dec(3) label symbol(***, **, *)
mixed congruence_national fraction_correct consistencyALL education polInterest age gender poslr party_id_match || country: || party_A:
outreg2 using appendixG.doc, alpha(0.001, 0.01, 0.05) append dec(3) label symbol(***, **, *)
mixed congruence_national fraction_correct consistency education polInterest age gender poslr || country: || party_A: if party_identifier==0
outreg2 using appendixG.doc, alpha(0.001, 0.01, 0.05) append dec(3) label symbol(***, **, *)

melogit proximity_vote_national lr_pgap_mean consistency education polInterest age gender poslr party_id_match i.country || party_A:
outreg2 using appendixG.doc, alpha(0.001, 0.01, 0.05) append dec(3) label symbol(***, **, *)
melogit proximity_vote_national fraction_correctwdk consistency education polInterest age gender poslr party_id_match i.country || party_A:
outreg2 using appendixG.doc, alpha(0.001, 0.01, 0.05) append dec(3) label symbol(***, **, *)
melogit proximity_vote_national fraction_correct consistencyALL education polInterest age gender poslr party_id_match i.country || party_A:
outreg2 using appendixG.doc, alpha(0.001, 0.01, 0.05) append dec(3) label symbol(***, **, *)
melogit proximity_vote_national fraction_correct consistency education polInterest age gender poslr i.country if party_identifier==0 || party_A: 
outreg2 using appendixG.doc, alpha(0.001, 0.01, 0.05) append dec(3) label symbol(***, **, *)