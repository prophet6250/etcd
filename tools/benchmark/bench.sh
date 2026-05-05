if [ -z "$(lsof -i :2379)" ]; then
    echo "etcd is not running, starting..."
    etcd_pid=$(etcd --listen-client-urls=http://127.0.0.1:2379 --advertise-client-urls=http://127.0.0.1:2379 &)
fi

go run ./tools/benchmark mvcc put --cpuprofile ./mvcc-put-cpu.prof --total 1000000 > mvcc-put.bench 2>&1
go run ./tools/benchmark put --total 100000 --cpuprofile ./put-cpu.prof > put.bench 2>&1
go run ./tools/benchmark lease-keepalive --total 100000 --cpuprofile lease-cpu.prof > lease.bench 2>&1
go run ./tools/benchmark range           --cpuprofile range-cpu.prof > range.bench 2>&1
go run ./tools/benchmark stm             --cpuprofile stm-cpu.prof > stm.bench 2>&1
go run ./tools/benchmark txn-mixed       --cpuprofile txn-mixed-cpu.prof > txn-mixed.bench 2>&1
go run ./tools/benchmark txn-put         --cpuprofile txn-put-cpu.prof > txn-put.bench 2>&1
go run ./tools/benchmark watch           --cpuprofile watch-cpu.prof > watch.bench 2>&1
go run ./tools/benchmark watch-get       --cpuprofile watch-get-cpu.prof > watch-get.bench 2>&1
go run ./tools/benchmark watch-latency   --cpuprofile watch-latency-cpu.prof > watch-latency.bench 2>&1
