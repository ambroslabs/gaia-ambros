module github.com/cosmos/gaia/v4

go 1.15

require (
	github.com/cosmos/cosmos-sdk v0.42.4
	github.com/gorilla/mux v1.8.0
	github.com/pkg/errors v0.9.1
	github.com/rakyll/statik v0.1.7
	github.com/spf13/cast v1.3.1
	github.com/spf13/cobra v1.1.3
	github.com/stretchr/testify v1.7.0
	github.com/tendermint/tendermint v0.34.9
	github.com/tendermint/tm-db v0.6.4
)

replace google.golang.org/grpc => google.golang.org/grpc v1.33.2

replace github.com/gogo/protobuf => github.com/regen-network/protobuf v1.3.3-alpha.regen.1

// Patched cosmos-sdk v0.42.4 with the cachekv interleaved-iter+insertion
// O(n^2) fix backported from PR #10026. Without this, InitGenesis on
// cosmoshub-4's ~300k accounts takes 2-3 hours instead of 5-15 minutes.
// See ambroslabs/cosmos-sdk-ambros#v0.42.4-init-genesis-perf.
replace github.com/cosmos/cosmos-sdk => github.com/ambroslabs/cosmos-sdk-ambros v0.42.5-0.20260516063239-f4f0c3dc5a5d

// Patched tendermint v0.34.9 (sourced from cometbft's preserved history)
// with the Handshake replay-from-genesis fix in consensus/replay.go.
// Without this, a pre-populated blockstore.db (e.g. from a malcom
// block archive) panics on startup with "StoreBlockHeight > StateBlockHeight + 1".
// See ambroslabs/cometbft-ambros#v0.34.9-handshake-replay.
replace github.com/tendermint/tendermint => github.com/ambroslabs/cometbft-ambros v0.34.10-0.20260516071019-331fc512050e
