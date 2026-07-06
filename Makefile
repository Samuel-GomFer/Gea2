run: map/02.map.yaml
	love .



map/02.map.yaml: gen_dungeon.lua
	lua $< > $@
