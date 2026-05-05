go run ./tools/benchmark mvcc put --cpuprofile ./mvcc-put-cpu.prof --memprofile ./mvcc-put-mem.prof --total 1000000

go run ./tools/benchmark put --total 1000000

go run ./tools/benchmark lease-keepalive
go run ./tools/benchmark range
go run ./tools/benchmark stm
go run ./tools/benchmark txn-mixed
go run ./tools/benchmark txn-put
go run ./tools/benchmark watch
go run ./tools/benchmark watch-get
go run ./tools/benchmark watch-latency
