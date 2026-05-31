.PHONY: ncu clean

## ncu — bump all dependencies to latest across the monorepo
ncu:
	ncu -u --workspaces --root
	@echo "Done. Run npm install to apply."

## clean — remove build caches and dependencies across the monorepo
clean:
	find . -type d \( \
		-name node_modules -o \
		-name dist -o \
		-name .turbo -o \
		-name .astro \
	\) -prune -exec rm -rf '{}' +
	@echo "Monorepo cleaned."
