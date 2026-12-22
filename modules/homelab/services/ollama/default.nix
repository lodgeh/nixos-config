{
config, lib, ...
}:
let cfg = config.homelab.services.ollama;
in 
{

options.homelab.services.ollama = {
	enable = lib.mkEnableOption {
	description = "Enable Ollama";
	};
};

config = lib.mkIf cfg.enable {
	services.ollama.enable;
	services.ollama.loadModels = ["qwen3-4b"];
	services.open-webui.enable = true;
};









}
