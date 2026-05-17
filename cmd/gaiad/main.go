package main

import (
	"log"
	"net/http"
	_ "net/http/pprof"
	"os"

	"github.com/cosmos/cosmos-sdk/server"
	svrcmd "github.com/cosmos/cosmos-sdk/server/cmd"

	app "github.com/cosmos/gaia/v5/app"
	"github.com/cosmos/gaia/v5/cmd/gaiad/cmd"
)

func main() {
	// Start pprof HTTP server before cobra dispatch so /debug/pprof/
	// is available during handshake-replay (cometbft's own pprof
	// listener starts only after replay completes).
	if addr := os.Getenv("AMBROS_PPROF_ADDR"); addr != "" {
		go func() {
			log.Printf("ambros pprof listening on %s", addr)
			if err := http.ListenAndServe(addr, nil); err != nil {
				log.Printf("ambros pprof server: %v", err)
			}
		}()
	}

	rootCmd, _ := cmd.NewRootCmd()

	if err := svrcmd.Execute(rootCmd, app.DefaultNodeHome); err != nil {
		switch e := err.(type) {
		case server.ErrorCode:
			os.Exit(e.Code)

		default:
			os.Exit(1)
		}
	}
}
