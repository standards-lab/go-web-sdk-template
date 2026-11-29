package main

import (
	"os"

	"github.com/standards-lab/go-core/process"

	"github.com/standards-lab/go-web-sdk-template/template/internal/app"
	"github.com/standards-lab/go-web-sdk-template/template/internal/config"
)

func main() {
	os.Exit(run())
}

func run() int {
	ctx, stop := process.SignalContext()
	defer stop()

	cfg, err := config.Load()
	if err != nil {
		return process.Fail(os.Stderr, "config load failed", err)
	}

	return app.New(cfg, os.Stdout).Run(ctx, os.Stderr)
}
