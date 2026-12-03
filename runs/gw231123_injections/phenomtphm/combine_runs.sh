pycbc_inference_marginalize_posteriors \
	--input-file */INFERENCE.hdf \
	--output-file combined.hdf \
	--combine-via-sampling \
	--parameters \
		'ringdown__final_mass' \
		'ringdown__final_spin' \
		'ringdown__amp220_snr' \
		'delta_tc' \
		't_switch' \
		'ra' \
		'dec' \
		'loglikelihood' \
		'logwt'

pycbc_inference_plot_posterior \
        --input-file combined.hdf \
        --output-file combined_common.png \
        --parameters \
                'ringdown__final_mass:$M_f$' \
                'ringdown__final_spin:$\chi_f$' \
                '(delta_tc + t_switch)/0.001710364735396438:$t_{ringdown}~(M_f^{inj})$' \
                'ra:$\alpha$' \
                'dec:$\delta$' \
	--expected-parameters \
	         'ringdown__final_mass:347.24756447182233' \
	         'ringdown__final_spin:0.9113144308887909' \
	         'ra: 3.841611908383925' \
	         'dec: 0.7005246865050287' \
	         '(delta_tc + t_switch)/0.001710364735396438:10' \
	         'ringdown__inclination:1.03613019286938' \
        --plot-scatter \
                --z-arg loglikelihood \
                --plot-maxl \
                --scatter-cmap viridis \
        --plot-marginal \
                --no-marginal-lines \
	--plot-contours \
		--max-kde-samples 200 \
		--contour-percenties 50 90 \
		--contour-linestyles '-' ':' \
