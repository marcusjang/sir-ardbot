{
	mkShell,
	lib,
	nushell,
	ungoogled-chromium,
	nodejs_26,
}:
mkShell {
	strictDeps = true;
	buildInputs = [
		ungoogled-chromium
	];
	nativeBuildInputs = [
		nushell
		nodejs_26 
	];
	shellHook = "exec ${nushell}/bin/nu --interactive";
	env = {
		PUPPETEER_PATH = lib.getExe ungoogled-chromium;
	};
}
