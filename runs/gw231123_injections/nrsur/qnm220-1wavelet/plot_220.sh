#!/usr/bin/env bash
FILENAME=$1
NAME=${FILENAME%%.*}

pycbc_inference_plot_posterior \
        --input-file $FILENAME \
        --output-file ../wav1_220.png \
        --parameters \
                'ringdown__final_mass:$M_f$' \
                'ringdown__final_spin:$\chi_f$' \
                '(delta_tc + t_switch)/0.0014002993384560259:$t_{ringdown}~(M_f^{inj})$' \
                'ra:$\alpha$' \
                'dec:$\delta$' \
                'ringdown__amp220_snr:$\rho_{220}$' \
                'inspiral__amp1_snr:$\rho_1$' \
                'ringdown__inclination:$\iota$' \
--expected-parameters \
	 'ringdown__final_mass:284.2963987430745' \
	 'ringdown__final_spin:0.6955393967965847' \
	 'ra: 3.199101052733454' \
	 'dec: 0.24415811548182598' \
	 '(delta_tc + t_switch)/0.0014002993384560259:10' \
	 'ringdown__inclination:1.1227292632983898' \
        --plot-scatter \
                --z-arg loglikelihood \
                --plot-maxl \
                --scatter-cmap viridis \
        --plot-marginal \
                --no-marginal-lines
