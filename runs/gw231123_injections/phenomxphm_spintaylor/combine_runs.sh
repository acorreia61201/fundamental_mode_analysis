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
                '(delta_tc + t_switch)/0.0015429969506280247:$t_{ringdown}~(M_f^{inj})$' \
                'ra:$\alpha$' \
                'dec:$\delta$' \
	--expected-parameters \
	        'ringdown__final_mass:313.2676452013254' \
        	'ringdown__final_spin:0.8399491711479138' \
        	'ra: 3.2837614949665976' \
        	'dec: 0.3611698562838137' \
        	'(delta_tc + t_switch)/0.0015429969506280247:10' \
        	'ringdown__inclination:1.6528864961551135' \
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
