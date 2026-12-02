.PHONY: checkin

# make checkin PERIOD=<period id from your Rise In task>
checkin:
	@bash scripts/checkin.sh "$(PERIOD)"
