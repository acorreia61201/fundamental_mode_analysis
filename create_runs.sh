events=(
	gw190521
	gw231123
)

# events with real-data runs; each needs configs/data-{event}_real.ini, and
# its frame files in data/{event}/
real_events=(
	gw190521
)

gw190521_injs=(
	nrsur_q1_nonspin_snr20
	nrsur_q4_nonspin_snr20
	nrsur_q4_nonspin_snr30
	seobnr_q8_nonspin_snr20
	sxs_q1_prec_snr20
)

gw231123_injs=(
	nrsur
	phenomxphm_spintaylor
	phenomxo4a
	phenomtphm
	seobnr
)

modes=(
	"220"
	"220_330"
	"220_210"
	"220_440"
	"220_221"
	"220_330_210"
	"220_210_320"
	"220_330_221"
	"220_210_221"
	"220_330_440"
	"220_330_210_221"
	"220_330_210_440"
	"d220"
	"d220_330"
        "d220_210"
        "d220_440"
        "d220_221"
        "d220_330_210"
        "d220_210_320"
	"d220_330_221"
	"d220_210_221"
	"d220_330_440"
	"d220_330_210_221"
	"d220_330_210_440"
)

for i in "${modes[@]}"; do
	for j in "${gw190521_injs[@]}"; do
		python make_runs.py --event gw190521 --injection $j --modes $i --nwavelets 1 2 3 4
	done
	for j in "${gw231123_injs[@]}"; do
                python make_runs.py --event gw231123 --injection $j --modes $i --nwavelets 1 2 3 --data data-gw231123_common.ini
        done
	# the real data (data-{event}_real.ini, with gate_fixed_edge_invpsd)
	for e in "${real_events[@]}"; do
		python make_runs.py --event $e --real --modes $i --nwavelets 1 2 3 4
	done
done
