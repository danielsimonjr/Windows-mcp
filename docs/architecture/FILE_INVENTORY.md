<!-- repo-map:no-verification -->
<!-- GENERATED FILE -- do not edit by hand.
     Regenerate with `repo-tools map`. -->

# Complete File Inventory

This report lists each source file that the map census finds, with a disposition. The census reads the files that git tracks. Outside a git work tree, it walks the folder. The census skips tool state, dependency folders and build output (for example `.git/`, `node_modules/`, `dist/` and `target/`), and `obj/` and `bin/` for C#.

**Language**: csharp

**Total files**: 190

## Disposition counts

| Disposition | Count | Meaning |
| --- | --: | --- |
| `reachable` | 100 | A `src`-area file that an entry root reaches. |
| `build-entry` | 1 | A `src`-area file that is an entry root. |
| `test-only` | 19 | A `src`-area file that only a test reaches. |
| `orphan` | 0 | A `src`-area file that nothing reaches. Delete it, or wire it to a root. |
| `test` | 70 | A file in a `test/` or `tests/` folder, or a `*.test.ts` or `*.spec.ts` file. |
| `tool` | 0 | A file in a `tools/` or `scripts/` folder outside `src/`. |
| `config` | 0 | A `*.config.*` file of TypeScript or JavaScript. |
| `example` | 0 | A file in `examples/` or `docs/`. |
| `bench` | 0 | A file in `bench/` or `benchmarks/`, or a `*.bench.*` file. |
| **Total** | **190** | |

## Per-area counts

| Area | Files |
| --- | --: |
| `src` | 120 |
| `tests` | 70 |

## Per-package counts

| Package | Files |
| --- | --: |
| `WindowsMcp` | 64 |
| `WindowsMcp.Abstractions` | 56 |
| `WindowsMcp.Tests` | 70 |

## All files

| File | Package | Area | Disposition | Lines |
| --- | --- | --- | --- | --: |
| `src/WindowsMcp.Abstractions/IAudioService.cs` | WindowsMcp.Abstractions | src | reachable | 17 |
| `src/WindowsMcp.Abstractions/IAuthenticodeInspector.cs` | WindowsMcp.Abstractions | src | reachable | 18 |
| `src/WindowsMcp.Abstractions/ICertStoreService.cs` | WindowsMcp.Abstractions | src | reachable | 12 |
| `src/WindowsMcp.Abstractions/IClipboardService.cs` | WindowsMcp.Abstractions | src | reachable | 7 |
| `src/WindowsMcp.Abstractions/IDiskService.cs` | WindowsMcp.Abstractions | src | reachable | 18 |
| `src/WindowsMcp.Abstractions/IDriverService.cs` | WindowsMcp.Abstractions | src | reachable | 9 |
| `src/WindowsMcp.Abstractions/IEnvService.cs` | WindowsMcp.Abstractions | src | reachable | 8 |
| `src/WindowsMcp.Abstractions/IEventLogService.cs` | WindowsMcp.Abstractions | src | reachable | 8 |
| `src/WindowsMcp.Abstractions/IFileStreamService.cs` | WindowsMcp.Abstractions | src | reachable | 9 |
| `src/WindowsMcp.Abstractions/IFileSystemService.cs` | WindowsMcp.Abstractions | src | reachable | 20 |
| `src/WindowsMcp.Abstractions/IFirewallService.cs` | WindowsMcp.Abstractions | src | reachable | 15 |
| `src/WindowsMcp.Abstractions/IInputService.cs` | WindowsMcp.Abstractions | src | reachable | 14 |
| `src/WindowsMcp.Abstractions/IIntegrityService.cs` | WindowsMcp.Abstractions | src | reachable | 23 |
| `src/WindowsMcp.Abstractions/ILspEnumerator.cs` | WindowsMcp.Abstractions | src | reachable | 12 |
| `src/WindowsMcp.Abstractions/INetworkService.cs` | WindowsMcp.Abstractions | src | reachable | 12 |
| `src/WindowsMcp.Abstractions/INotificationService.cs` | WindowsMcp.Abstractions | src | reachable | 6 |
| `src/WindowsMcp.Abstractions/IOcrService.cs` | WindowsMcp.Abstractions | src | reachable | 8 |
| `src/WindowsMcp.Abstractions/IPowerService.cs` | WindowsMcp.Abstractions | src | reachable | 6 |
| `src/WindowsMcp.Abstractions/IPowerShellService.cs` | WindowsMcp.Abstractions | src | reachable | 8 |
| `src/WindowsMcp.Abstractions/IProcessService.cs` | WindowsMcp.Abstractions | src | reachable | 26 |
| `src/WindowsMcp.Abstractions/IRegistryService.cs` | WindowsMcp.Abstractions | src | reachable | 22 |
| `src/WindowsMcp.Abstractions/IReliabilityService.cs` | WindowsMcp.Abstractions | src | reachable | 9 |
| `src/WindowsMcp.Abstractions/IScreenshotService.cs` | WindowsMcp.Abstractions | src | reachable | 7 |
| `src/WindowsMcp.Abstractions/ISecurityService.cs` | WindowsMcp.Abstractions | src | reachable | 15 |
| `src/WindowsMcp.Abstractions/IServiceControlService.cs` | WindowsMcp.Abstractions | src | reachable | 12 |
| `src/WindowsMcp.Abstractions/IShortcutResolver.cs` | WindowsMcp.Abstractions | src | reachable | 10 |
| `src/WindowsMcp.Abstractions/IStartupReportService.cs` | WindowsMcp.Abstractions | src | reachable | 16 |
| `src/WindowsMcp.Abstractions/IStorageService.cs` | WindowsMcp.Abstractions | src | reachable | 18 |
| `src/WindowsMcp.Abstractions/ITaskSchedulerService.cs` | WindowsMcp.Abstractions | src | reachable | 20 |
| `src/WindowsMcp.Abstractions/IUIAutomationService.cs` | WindowsMcp.Abstractions | src | reachable | 16 |
| `src/WindowsMcp.Abstractions/IUsnService.cs` | WindowsMcp.Abstractions | src | reachable | 18 |
| `src/WindowsMcp.Abstractions/IWatchService.cs` | WindowsMcp.Abstractions | src | reachable | 24 |
| `src/WindowsMcp.Abstractions/IWebService.cs` | WindowsMcp.Abstractions | src | reachable | 9 |
| `src/WindowsMcp.Abstractions/IWindowService.cs` | WindowsMcp.Abstractions | src | reachable | 11 |
| `src/WindowsMcp.Abstractions/IWmiService.cs` | WindowsMcp.Abstractions | src | reachable | 6 |
| `src/WindowsMcp.Abstractions/Models/DiskDtos.cs` | WindowsMcp.Abstractions | src | reachable | 9 |
| `src/WindowsMcp.Abstractions/Models/DriverDtos.cs` | WindowsMcp.Abstractions | src | reachable | 13 |
| `src/WindowsMcp.Abstractions/Models/FileSystemDtos.cs` | WindowsMcp.Abstractions | src | reachable | 42 |
| `src/WindowsMcp.Abstractions/Models/FirewallDtos.cs` | WindowsMcp.Abstractions | src | reachable | 4 |
| `src/WindowsMcp.Abstractions/Models/InputDtos.cs` | WindowsMcp.Abstractions | src | reachable | 7 |
| `src/WindowsMcp.Abstractions/Models/IntegrityDtos.cs` | WindowsMcp.Abstractions | src | reachable | 15 |
| `src/WindowsMcp.Abstractions/Models/NetworkDtos.cs` | WindowsMcp.Abstractions | src | reachable | 6 |
| `src/WindowsMcp.Abstractions/Models/PowerShellDtos.cs` | WindowsMcp.Abstractions | src | reachable | 8 |
| `src/WindowsMcp.Abstractions/Models/ProcessDtos.cs` | WindowsMcp.Abstractions | src | reachable | 34 |
| `src/WindowsMcp.Abstractions/Models/ReliabilityDtos.cs` | WindowsMcp.Abstractions | src | reachable | 13 |
| `src/WindowsMcp.Abstractions/Models/ScreenDtos.cs` | WindowsMcp.Abstractions | src | reachable | 5 |
| `src/WindowsMcp.Abstractions/Models/SecurityDtos.cs` | WindowsMcp.Abstractions | src | reachable | 57 |
| `src/WindowsMcp.Abstractions/Models/StartupReportDtos.cs` | WindowsMcp.Abstractions | src | reachable | 87 |
| `src/WindowsMcp.Abstractions/Models/StorageDtos.cs` | WindowsMcp.Abstractions | src | reachable | 60 |
| `src/WindowsMcp.Abstractions/Models/SystemDtos.cs` | WindowsMcp.Abstractions | src | reachable | 3 |
| `src/WindowsMcp.Abstractions/Models/UIAutomationDtos.cs` | WindowsMcp.Abstractions | src | reachable | 22 |
| `src/WindowsMcp.Abstractions/Models/UsnDtos.cs` | WindowsMcp.Abstractions | src | reachable | 10 |
| `src/WindowsMcp.Abstractions/Models/WatchDtos.cs` | WindowsMcp.Abstractions | src | reachable | 7 |
| `src/WindowsMcp.Abstractions/Models/WebDtos.cs` | WindowsMcp.Abstractions | src | reachable | 3 |
| `src/WindowsMcp.Abstractions/Models/WindowDtos.cs` | WindowsMcp.Abstractions | src | reachable | 4 |
| `src/WindowsMcp.Abstractions/Models/WindowFocusResult.cs` | WindowsMcp.Abstractions | src | reachable | 18 |
| `src/WindowsMcp/Program.cs` | WindowsMcp | src | build-entry | 153 |
| `src/WindowsMcp/Services/AudioService.cs` | WindowsMcp | src | reachable | 125 |
| `src/WindowsMcp/Services/AuthenticodeInspector.cs` | WindowsMcp | src | reachable | 268 |
| `src/WindowsMcp/Services/CertStoreService.cs` | WindowsMcp | src | reachable | 40 |
| `src/WindowsMcp/Services/ClipboardService.cs` | WindowsMcp | src | reachable | 18 |
| `src/WindowsMcp/Services/ComHandlerResolver.cs` | WindowsMcp | src | reachable | 19 |
| `src/WindowsMcp/Services/DiskService.cs` | WindowsMcp | src | reachable | 106 |
| `src/WindowsMcp/Services/DriverService.cs` | WindowsMcp | src | reachable | 31 |
| `src/WindowsMcp/Services/EnvService.cs` | WindowsMcp | src | reachable | 32 |
| `src/WindowsMcp/Services/EventLogService.cs` | WindowsMcp | src | reachable | 29 |
| `src/WindowsMcp/Services/EventRingBuffer.cs` | WindowsMcp | src | reachable | 49 |
| `src/WindowsMcp/Services/FileStreamService.cs` | WindowsMcp | src | reachable | 54 |
| `src/WindowsMcp/Services/FileSystemService.cs` | WindowsMcp | src | reachable | 231 |
| `src/WindowsMcp/Services/FirewallService.cs` | WindowsMcp | src | reachable | 66 |
| `src/WindowsMcp/Services/InputService.cs` | WindowsMcp | src | reachable | 160 |
| `src/WindowsMcp/Services/IntegrityService.cs` | WindowsMcp | src | reachable | 155 |
| `src/WindowsMcp/Services/LspEnumerator.cs` | WindowsMcp | src | reachable | 99 |
| `src/WindowsMcp/Services/NetworkService.cs` | WindowsMcp | src | reachable | 133 |
| `src/WindowsMcp/Services/NotificationService.cs` | WindowsMcp | src | reachable | 37 |
| `src/WindowsMcp/Services/OcrService.cs` | WindowsMcp | src | reachable | 33 |
| `src/WindowsMcp/Services/PathPolicy.cs` | WindowsMcp | src | reachable | 24 |
| `src/WindowsMcp/Services/PowerService.cs` | WindowsMcp | src | reachable | 91 |
| `src/WindowsMcp/Services/PowerShellService.cs` | WindowsMcp | src | reachable | 289 |
| `src/WindowsMcp/Services/ProcessLineage.cs` | WindowsMcp | src | reachable | 134 |
| `src/WindowsMcp/Services/ProcessService.cs` | WindowsMcp | src | reachable | 250 |
| `src/WindowsMcp/Services/RegistryPolicy.cs` | WindowsMcp | src | reachable | 32 |
| `src/WindowsMcp/Services/RegistryService.cs` | WindowsMcp | src | reachable | 89 |
| `src/WindowsMcp/Services/ReliabilityService.cs` | WindowsMcp | src | reachable | 53 |
| `src/WindowsMcp/Services/ScreenshotService.cs` | WindowsMcp | src | reachable | 55 |
| `src/WindowsMcp/Services/SecurityService.cs` | WindowsMcp | src | reachable | 82 |
| `src/WindowsMcp/Services/ServiceControlService.cs` | WindowsMcp | src | reachable | 51 |
| `src/WindowsMcp/Services/ShortcutResolver.cs` | WindowsMcp | src | reachable | 56 |
| `src/WindowsMcp/Services/StartupReportService.cs` | WindowsMcp | src | reachable | 606 |
| `src/WindowsMcp/Services/StorageService.cs` | WindowsMcp | src | reachable | 233 |
| `src/WindowsMcp/Services/TaskSchedulerService.cs` | WindowsMcp | src | reachable | 121 |
| `src/WindowsMcp/Services/UIAutomationService.cs` | WindowsMcp | src | reachable | 384 |
| `src/WindowsMcp/Services/UsnService.cs` | WindowsMcp | src | reachable | 156 |
| `src/WindowsMcp/Services/WatchService.cs` | WindowsMcp | src | reachable | 112 |
| `src/WindowsMcp/Services/WebService.cs` | WindowsMcp | src | reachable | 260 |
| `src/WindowsMcp/Services/WindowMatcher.cs` | WindowsMcp | src | reachable | 80 |
| `src/WindowsMcp/Services/WindowService.cs` | WindowsMcp | src | reachable | 289 |
| `src/WindowsMcp/Services/WmiService.cs` | WindowsMcp | src | reachable | 73 |
| `src/WindowsMcp/Startup/CommandTarget.cs` | WindowsMcp | src | reachable | 81 |
| `src/WindowsMcp/Startup/StartupApproval.cs` | WindowsMcp | src | reachable | 12 |
| `src/WindowsMcp/Startup/StartupReportRenderer.cs` | WindowsMcp | src | reachable | 203 |
| `src/WindowsMcp/ToolErrors.cs` | WindowsMcp | src | test-only | 35 |
| `src/WindowsMcp/Tools/DiskTools.cs` | WindowsMcp | src | test-only | 33 |
| `src/WindowsMcp/Tools/FileTools.cs` | WindowsMcp | src | test-only | 167 |
| `src/WindowsMcp/Tools/InputTools.cs` | WindowsMcp | src | test-only | 93 |
| `src/WindowsMcp/Tools/IntegrityTools.cs` | WindowsMcp | src | test-only | 39 |
| `src/WindowsMcp/Tools/NetworkTools.cs` | WindowsMcp | src | test-only | 96 |
| `src/WindowsMcp/Tools/ProcessTools.cs` | WindowsMcp | src | test-only | 259 |
| `src/WindowsMcp/Tools/RegistryTools.cs` | WindowsMcp | src | test-only | 42 |
| `src/WindowsMcp/Tools/ScreenTools.cs` | WindowsMcp | src | test-only | 79 |
| `src/WindowsMcp/Tools/SecurityTools.cs` | WindowsMcp | src | test-only | 58 |
| `src/WindowsMcp/Tools/ShellTools.cs` | WindowsMcp | src | test-only | 32 |
| `src/WindowsMcp/Tools/StartupTools.cs` | WindowsMcp | src | test-only | 42 |
| `src/WindowsMcp/Tools/StorageTools.cs` | WindowsMcp | src | test-only | 39 |
| `src/WindowsMcp/Tools/SystemTools.cs` | WindowsMcp | src | test-only | 225 |
| `src/WindowsMcp/Tools/UIAutomationTools.cs` | WindowsMcp | src | test-only | 95 |
| `src/WindowsMcp/Tools/UsnTools.cs` | WindowsMcp | src | test-only | 36 |
| `src/WindowsMcp/Tools/WatchTools.cs` | WindowsMcp | src | test-only | 50 |
| `src/WindowsMcp/Tools/WebTools.cs` | WindowsMcp | src | test-only | 45 |
| `src/WindowsMcp/Tools/WindowTools.cs` | WindowsMcp | src | test-only | 70 |
| `tests/WindowsMcp.Tests/Fixtures/LocalHttpServerFixture.cs` | WindowsMcp.Tests | tests | test | 50 |
| `tests/WindowsMcp.Tests/Fixtures/Mcp20Protocol.cs` | WindowsMcp.Tests | tests | test | 15 |
| `tests/WindowsMcp.Tests/Fixtures/McpServerClientSession.cs` | WindowsMcp.Tests | tests | test | 73 |
| `tests/WindowsMcp.Tests/Fixtures/NotepadFixture.cs` | WindowsMcp.Tests | tests | test | 46 |
| `tests/WindowsMcp.Tests/Fixtures/RawMcpServerProcess.cs` | WindowsMcp.Tests | tests | test | 139 |
| `tests/WindowsMcp.Tests/Fixtures/TestRepo.cs` | WindowsMcp.Tests | tests | test | 40 |
| `tests/WindowsMcp.Tests/Protocol/Mcp20ProtocolTests.cs` | WindowsMcp.Tests | tests | test | 184 |
| `tests/WindowsMcp.Tests/Services/AudioServiceTests.cs` | WindowsMcp.Tests | tests | test | 33 |
| `tests/WindowsMcp.Tests/Services/AuthenticodeInspectorTests.cs` | WindowsMcp.Tests | tests | test | 60 |
| `tests/WindowsMcp.Tests/Services/CertStoreServiceTests.cs` | WindowsMcp.Tests | tests | test | 34 |
| `tests/WindowsMcp.Tests/Services/ClipboardServiceTests.cs` | WindowsMcp.Tests | tests | test | 30 |
| `tests/WindowsMcp.Tests/Services/DiskServiceReclaimableIntegrationTests.cs` | WindowsMcp.Tests | tests | test | 61 |
| `tests/WindowsMcp.Tests/Services/DiskServiceTests.cs` | WindowsMcp.Tests | tests | test | 119 |
| `tests/WindowsMcp.Tests/Services/DriverServiceTests.cs` | WindowsMcp.Tests | tests | test | 57 |
| `tests/WindowsMcp.Tests/Services/EnvServiceTests.cs` | WindowsMcp.Tests | tests | test | 28 |
| `tests/WindowsMcp.Tests/Services/EventLogServiceTests.cs` | WindowsMcp.Tests | tests | test | 28 |
| `tests/WindowsMcp.Tests/Services/EventRingBufferTests.cs` | WindowsMcp.Tests | tests | test | 44 |
| `tests/WindowsMcp.Tests/Services/FileStreamServiceTests.cs` | WindowsMcp.Tests | tests | test | 52 |
| `tests/WindowsMcp.Tests/Services/FileSystemServiceTests.cs` | WindowsMcp.Tests | tests | test | 224 |
| `tests/WindowsMcp.Tests/Services/FirewallServiceTests.cs` | WindowsMcp.Tests | tests | test | 66 |
| `tests/WindowsMcp.Tests/Services/InputServiceTests.cs` | WindowsMcp.Tests | tests | test | 49 |
| `tests/WindowsMcp.Tests/Services/IntegrityServiceTests.cs` | WindowsMcp.Tests | tests | test | 103 |
| `tests/WindowsMcp.Tests/Services/LoggingTests.cs` | WindowsMcp.Tests | tests | test | 86 |
| `tests/WindowsMcp.Tests/Services/LspEnumeratorTests.cs` | WindowsMcp.Tests | tests | test | 22 |
| `tests/WindowsMcp.Tests/Services/NetworkServiceTests.cs` | WindowsMcp.Tests | tests | test | 129 |
| `tests/WindowsMcp.Tests/Services/NotificationServiceTests.cs` | WindowsMcp.Tests | tests | test | 34 |
| `tests/WindowsMcp.Tests/Services/PathPolicyTests.cs` | WindowsMcp.Tests | tests | test | 36 |
| `tests/WindowsMcp.Tests/Services/PowerServiceTests.cs` | WindowsMcp.Tests | tests | test | 17 |
| `tests/WindowsMcp.Tests/Services/PowerShellServiceTests.cs` | WindowsMcp.Tests | tests | test | 226 |
| `tests/WindowsMcp.Tests/Services/ProcessLineageTests.cs` | WindowsMcp.Tests | tests | test | 202 |
| `tests/WindowsMcp.Tests/Services/ProcessServiceTests.cs` | WindowsMcp.Tests | tests | test | 148 |
| `tests/WindowsMcp.Tests/Services/RegistryPolicyTests.cs` | WindowsMcp.Tests | tests | test | 28 |
| `tests/WindowsMcp.Tests/Services/RegistryServiceTests.cs` | WindowsMcp.Tests | tests | test | 120 |
| `tests/WindowsMcp.Tests/Services/ReliabilityServiceTests.cs` | WindowsMcp.Tests | tests | test | 65 |
| `tests/WindowsMcp.Tests/Services/ScreenshotServiceTests.cs` | WindowsMcp.Tests | tests | test | 30 |
| `tests/WindowsMcp.Tests/Services/SecurityServiceTests.cs` | WindowsMcp.Tests | tests | test | 103 |
| `tests/WindowsMcp.Tests/Services/ServerInfoTests.cs` | WindowsMcp.Tests | tests | test | 49 |
| `tests/WindowsMcp.Tests/Services/ServiceControlServiceTests.cs` | WindowsMcp.Tests | tests | test | 25 |
| `tests/WindowsMcp.Tests/Services/ShortcutResolverTests.cs` | WindowsMcp.Tests | tests | test | 36 |
| `tests/WindowsMcp.Tests/Services/StartupReportServiceTests.cs` | WindowsMcp.Tests | tests | test | 192 |
| `tests/WindowsMcp.Tests/Services/StorageServiceTests.cs` | WindowsMcp.Tests | tests | test | 88 |
| `tests/WindowsMcp.Tests/Services/TaskSchedulerServiceTests.cs` | WindowsMcp.Tests | tests | test | 65 |
| `tests/WindowsMcp.Tests/Services/ToolErrorsTests.cs` | WindowsMcp.Tests | tests | test | 54 |
| `tests/WindowsMcp.Tests/Services/UIAutomationServiceTests.cs` | WindowsMcp.Tests | tests | test | 57 |
| `tests/WindowsMcp.Tests/Services/UsnServiceTests.cs` | WindowsMcp.Tests | tests | test | 105 |
| `tests/WindowsMcp.Tests/Services/WatchServiceTests.cs` | WindowsMcp.Tests | tests | test | 77 |
| `tests/WindowsMcp.Tests/Services/WebServiceTests.cs` | WindowsMcp.Tests | tests | test | 67 |
| `tests/WindowsMcp.Tests/Services/WmiServiceTests.cs` | WindowsMcp.Tests | tests | test | 46 |
| `tests/WindowsMcp.Tests/Startup/ReportFixtures.cs` | WindowsMcp.Tests | tests | test | 35 |
| `tests/WindowsMcp.Tests/Startup/StartupHelpersTests.cs` | WindowsMcp.Tests | tests | test | 158 |
| `tests/WindowsMcp.Tests/Tools/DiskToolsTests.cs` | WindowsMcp.Tests | tests | test | 78 |
| `tests/WindowsMcp.Tests/Tools/FileToolsTests.cs` | WindowsMcp.Tests | tests | test | 204 |
| `tests/WindowsMcp.Tests/Tools/InputToolsTests.cs` | WindowsMcp.Tests | tests | test | 135 |
| `tests/WindowsMcp.Tests/Tools/IntegrityToolsTests.cs` | WindowsMcp.Tests | tests | test | 62 |
| `tests/WindowsMcp.Tests/Tools/NetworkToolsTests.cs` | WindowsMcp.Tests | tests | test | 128 |
| `tests/WindowsMcp.Tests/Tools/ProcessToolsTests.cs` | WindowsMcp.Tests | tests | test | 290 |
| `tests/WindowsMcp.Tests/Tools/RegistryToolsTests.cs` | WindowsMcp.Tests | tests | test | 42 |
| `tests/WindowsMcp.Tests/Tools/ScreenToolsTests.cs` | WindowsMcp.Tests | tests | test | 58 |
| `tests/WindowsMcp.Tests/Tools/SecurityToolsTests.cs` | WindowsMcp.Tests | tests | test | 69 |
| `tests/WindowsMcp.Tests/Tools/ShellToolsTests.cs` | WindowsMcp.Tests | tests | test | 38 |
| `tests/WindowsMcp.Tests/Tools/StartupToolsTests.cs` | WindowsMcp.Tests | tests | test | 78 |
| `tests/WindowsMcp.Tests/Tools/StorageToolsTests.cs` | WindowsMcp.Tests | tests | test | 54 |
| `tests/WindowsMcp.Tests/Tools/SystemToolsTests.cs` | WindowsMcp.Tests | tests | test | 247 |
| `tests/WindowsMcp.Tests/Tools/UIAutomationToolsTests.cs` | WindowsMcp.Tests | tests | test | 135 |
| `tests/WindowsMcp.Tests/Tools/UsnToolsTests.cs` | WindowsMcp.Tests | tests | test | 48 |
| `tests/WindowsMcp.Tests/Tools/WatchToolsTests.cs` | WindowsMcp.Tests | tests | test | 82 |
| `tests/WindowsMcp.Tests/Tools/WebToolsTests.cs` | WindowsMcp.Tests | tests | test | 66 |
| `tests/WindowsMcp.Tests/Tools/WindowToolsTests.cs` | WindowsMcp.Tests | tests | test | 134 |
| `tests/WindowsMcp.Tests/UnitTest1.cs` | WindowsMcp.Tests | tests | test | 10 |
| `tests/WindowsMcp.Tests/WindowMatcherTests.cs` | WindowsMcp.Tests | tests | test | 117 |

## Skipped links

Links (symbolic links and junctions) that the census did not follow. A link can point to another repository, so no file behind a link is in this inventory or in the graph.

_None._

## Warnings

_None._
