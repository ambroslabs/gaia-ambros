module github.com/cosmos/gaia/v5

go 1.16

require (
	github.com/cosmos/cosmos-sdk v0.42.6
	github.com/gorilla/mux v1.8.0
	github.com/gravity-devs/liquidity v1.2.9
	github.com/pkg/errors v0.9.1
	github.com/rakyll/statik v0.1.7
	github.com/spf13/cast v1.3.1
	github.com/spf13/cobra v1.5.0
	github.com/stretchr/testify v1.8.4
	github.com/tendermint/tendermint v0.34.11
	github.com/tendermint/tm-db v0.6.4
)

replace google.golang.org/grpc => google.golang.org/grpc v1.33.2

replace github.com/gogo/protobuf => github.com/regen-network/protobuf v1.3.3-alpha.regen.1

// Patched cosmos-sdk v0.42 with memiavl backport + cachekv perf fix +
// Dec serialization opts + baseapp.SetCommitMultiStore + 100k snapshot
// defaults. Base is v0.42.0; gaia v5.0.0 expects v0.42.6. If we hit an
// AppHash mismatch at the Delta boundary we'll rebase patches onto a
// v0.42.6 base. See ambroslabs/cosmos-sdk-ambros#v0.42.0-memiavl.
replace github.com/cosmos/cosmos-sdk => github.com/ambroslabs/cosmos-sdk-ambros v0.42.1-0.20260516143239-0b5ad9c27a3d

// Patched tendermint v0.34.9 with Handshake replay-from-genesis + resume +
// per-block ApplyBlock + AMBROS_SKIP_COMMIT_VERIFY. gaia v5.0.0 expects
// v0.34.11; same risk-acknowledgement as the cosmos-sdk pinning above.
// See ambroslabs/cometbft-ambros#v0.34.9-handshake-replay.
replace github.com/tendermint/tendermint => github.com/ambroslabs/cometbft-ambros v0.34.9-0.20260516113713-3d2d5cc01390
