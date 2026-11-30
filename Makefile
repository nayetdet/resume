.PHONY: up

up:
	mkdir -p generated
	for basename in resume_pt_BR resume_en_US; do \
		uv run python -m softworker \
			--language "$${basename#resume_}" \
			data/"$${basename}.json" \
			generated/"$${basename}.pdf"; \
	done
