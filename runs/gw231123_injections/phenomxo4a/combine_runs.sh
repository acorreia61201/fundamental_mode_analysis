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
                '(delta_tc + t_switch)/0.0014714536961435543:$t_{ringdown}~(M_f^{inj})$' \
                'ra:$\alpha$' \
                'dec:$\delta$' \
	--expected-parameters \
	        'ringdown__final_mass:298.74254399923484' \
	        'ringdown__final_spin:0.8296521279240002' \
         	'ra: 4.06388173668426' \
         	'dec: 0.7429735507669323' \
         	'(delta_tc + t_switch)/0.0014714536961435543:10' \
         	'ringdown__inclination:0.48144422133922327' \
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
