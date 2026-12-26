#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import X_Contracts_4

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("XContracts4.Webhooks.Replay.Create.route", expected: 2) { Benchmark.consume(XContracts4.Webhooks.Replay.Create.route) }
            Self.record("XContracts4.Webhooks.Get.route", expected: 2) { Benchmark.consume(XContracts4.Webhooks.Get.route) }
            Self.record("XContracts4.Webhooks.Create.route", expected: 2) { Benchmark.consume(XContracts4.Webhooks.Create.route) }
            Self.record("XContracts4.Webhooks.Replace.route", expected: 2) { Benchmark.consume(XContracts4.Webhooks.Replace.route) }
            Self.record("XContracts4.Webhooks.Delete.route", expected: 2) { Benchmark.consume(XContracts4.Webhooks.Delete.route) }
        }
    }
#endif
