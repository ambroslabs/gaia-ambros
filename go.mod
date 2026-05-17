module github.com/cosmos/gaia/v4

go 1.15

require (
	github.com/cosmos/cosmos-sdk v0.42.4
	github.com/gorilla/mux v1.8.0
	github.com/pkg/errors v0.9.1
	github.com/rakyll/statik v0.1.7
	github.com/spf13/cast v1.3.1
	github.com/spf13/cobra v1.5.0
	github.com/stretchr/testify v1.8.4
	github.com/tendermint/tendermint v0.34.9
	github.com/tendermint/tm-db v0.6.4
)

replace google.golang.org/grpc => google.golang.org/grpc v1.33.2

replace github.com/gogo/protobuf => github.com/regen-network/protobuf v1.3.3-alpha.regen.1

// Patched cosmos-sdk v0.42 with the cachekv perf fix + memiavl backport
// (store/memiavl, store/memiavlstore, store/memiavlrootmulti,
// baseapp.SetCommitMultiStore option, Dec serialization opts, x/distribution
// hot-path tweaks).
// See ambroslabs/cosmos-sdk-ambros#v0.42.0-memiavl.
replace github.com/cosmos/cosmos-sdk => github.com/ambroslabs/cosmos-sdk-ambros v0.42.1-0.20260516143239-0b5ad9c27a3d

// Patched tendermint v0.34.9 (sourced from cometbft's preserved history)
// with the Handshake replay-from-genesis + resume fix, per-block ApplyBlock
// archival arm, and AMBROS_SKIP_COMMIT_VERIFY env-gated commit-sig bypass.
// See ambroslabs/cometbft-ambros#v0.34.9-handshake-replay.
replace github.com/tendermint/tendermint => github.com/ambroslabs/cometbft-ambros v0.34.9-0.20260516113713-3d2d5cc01390
