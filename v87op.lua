-- a_v87_uuid  --  unminified, single file, still runnable (Modified for Full Brainrot Visibility + V3 Merge)
--
-- Modifications apportées :
-- 1. Suppression de la destruction de Workspace.RenderedMovingAnimals (brainrots sur le tapis visibles).
-- 2. Désactivation du masquage des objets/modèles tenus en main (LocalTransparencyModifier = 1 retiré).
-- 3. Suppression du rendu semi-transparent sur les podiums/animaux des bases.
-- 4. Affichage des étiquettes/billboards (SXE_Prio) sur TOUS les podiums de toutes les bases (sans filtre).
-- 5. Maintien de la visibilité des modèles attachés au personnage lors de l'invisibilité (ElsInvis).
-- 6. Fusion V3 : priorité absolue au Grapple Hook sans balai, scan complet des brainrots, focus visuel unique sur la cible sélectionnée, déblocage d'inventaire et configuration unifiée.

local __sxeLoaderOk =(function()
    local a = {
        cache = {
        }
    }
    do
        do
            local function __modImpl()
                return function(b)
                    local c = game:FindFirstChildOfClass(b)
                    while not c
                    do
                        task.wait()
                        c = game:FindFirstChildOfClass(b)
                    end
                    return c
                end
            end
            function a.a()
                local b = a.cache.a
                if not b then
                    b = {
                        c = __modImpl()
                    }
                    a.cache.a = b
                end
                return b.c
            end
        end
        do
            local function __modImpl()
                local b = {
                    AMPVerifiedTelemetryHundredthsPercentage = '0', AdIntegrationEventsThrottlePointsHundredthsPercent = '0', AdIntegrationImpressionEventThrottleEventIngestHundredthsPercent = '0', AdIntegrationViewableTimeEventThrottleEventIngestHundredthsPercent = '0', AdditionalPrePauseStatsHundredthsPercentage = '0', AnalyticsCDNProbeInfluxPermyriad = '0', AnalyticsForXBoxCrash_JoinInfluxHundredthsPercentage = '0', AnalyticsNS1CDNProbeChancePercent = '0', AppConfigurationTelemetryNewEventsThrottleHundredthsPercent = '0', AppConfigurationTelemetryThrottleHundredthsPercent = '0', AssetRequestPointsHundredthsPercent = '0', AssetRequestStatsHundredthsPercent = '0', AssetResolutionWorkflowStatsHundredthsPercent = '0', AssetResolutionWorkflowTelemetryFailureEventThrottleHundredthsPercent = '0', AssetServiceComposeDecalAsyncLoggingHundredthsPercentage = '0', AssetWorkflowTelemetryEventThrottleDeferredAssetsPerMillionth = '0', AssetWorkflowTelemetryEventThrottlePerMillionth = '0', AtlasOverflowReportHundredthsPercent2 = '0', AvatarChatSubsessionStatsEventThrottleHundrethsPercentV2 = '0', AvatarFacechatLODCameraDisableTelemetryThrottleHundrethsPercent = '0', AvatarFacechatPipelinePerformanceTelemetryThrottleHundrethsPercent = '0', AvatarFacechatReplicationOverRCCTelemetryThrottleHundrethsPercent = '0', BadgesApiUsageTelemetryHundredthsPercent = '0', BatchAssetAPIWorkflowStatsHundredthsPercent = '0', BatchLogMessageIngestHundredthsPercent = '0', BgUpdateRedirectsHttpErrInfluxHundredthsPercentage = '0', BrandProjectDecisionTelemetryThrottleHundredths = '0', BrowserTrackerIdTelemetryThrottleHundredthsPercent = '0', CEVLowMemoryWarningIgnoredTelemetryThrottleHundredthsPercent = '0', CEVLowMemoryWarningIgnoredTelemetryThrottleHundredthsPercent = '0', CLI179323ReportHundredthsPercent = '0', CLI193954AddCsgDictionaryServiceTelemetrySessionEventHundredths = '0', CLI202494ReportThrottleHundredthsPercent = '0', CLI46794SendInputTelemetryHundredthsPercentage = '0', CLI52064InfluxHundredthsPercentage = '0', CLI61964InfluxThresholdHundredths = '0', CaaTelemetryThrottleHundredthsPercent = '0', CafTelemetryIntegrationAppLaunchTelemetryThrottleHundredthsPercent = '0', CanvasGroupRenderPath_ReportHundredthsPercent = '0', CapabilityErrorDetailedEventIngestHundredthsPercentage = '0', CapabilityErrorDetailedPointsHundredthsPercentage = '0', CapabilityRegularUseEventIngestHundredthsPercentage = '0', CapabilityRegularUsePointsHundredthsPercentage = '0', CapabilityTelemetryThrottleHundredthsPercent = '0', CapabilityUnassignedUseEventIngestHundredthsPercentage = '0', CapabilityUnassignedUsePointsHundredthsPercentage = '0', CharacterLoadingEventConnectionTelemetryThrottleHundredthsPercent = '0', ClientConnectionAttemptResultPointsThrottleHundredthsPercent = '0', ClientLightingTechnologyChangedTelemetryHundredthsPercent = '0', ClientNetworkInfluxHundredthsPercentage = '0', ClientReplicatorStatsEventsThrottleHP = '0', ClientReportInitExpJobStatsHundredthPercent = '0', ClientReportLuaConnectionSignalsInfluxHundrethsPercentage = '0', ClientSideUserHashingTelemetryThrottleHundredthsPercent = '0', ClientStatsWithFacsBWPerHundPercent = '0', CollectAnalyticsForSystemMenu = 'false', CollectSessionBatteryTelemetry = 'false', CollectionServicePerformanceTelemetryThrottleHP = '0', CollectionsQueryUsageTelemetryEnabled = 'false', ComponentManagerTelemetryThrottleHundredthsPercent = '0', ComponentMapLiveStatsThrottleHundredthsPercent = '0', ConfigModuleRequireAttemptReportHundredthsPercentage = '0', ConnectionClosedPointsThrottleHundredthsPercent = '0', ContentProviderPreloadHangTelemetryHundredthsPercentage = '0', CookieProtocolAnalyticsHundredthsPercentage = '0', CookieProtocolAnalyticsPriorityHundredthsPercentage = '0', CoreGuiRenderOverflowKicksReportHundredthsPercent = '0', CoreScriptTelemetryDownSamplingThousandthsPercent = '0', CoreScriptsAnalyticsHundredthsPercentage = '0', CrashUploadForceFullPercentagePlaceId = '0', CrashUploadToBacktracePercentage = '0', CrashUploadToSentryWindowsPercentage = '0', CsgOperationMetricsHundredthsPercentage = '0', DPJProgressHaltReportThrottleHP = '0', DataModelPatcherErrorInfluxHundredthsPercentage = '0', DataModelPatcherFunnelInfluxHundredthsPercentage = '0', DataPingTracerFpsInfoThrottleHundredthsPercent = '0', DataStoreInfluxReportNonParsableDataPerMyriad = '0', DataStoreInfluxReportNonParsableDataPerMyriadWithKey = '0', DestroyedModuleRequireReportHundredthsPercentage = '0', DetailedBandwidthStatsInfluxHundrethsPercentage = '0', DisconnectReasonDiagThrottlePercent = '0', DownloadBandwidthNetworkIdFailInfluxHundredthsPercentage = '0', DragDetectorDragAnalyticsThrottleHundredthsPercent = '0', DynamicReloaderFailureInfluxHundredthsPercentage = '0', DynamicReloaderFileFailureInfluxHundredthsPercentage = '0', DynamicTextureManagerReportingHundredthsPercent = '0', EditableImageEventStreamReportPercent = '0', EditableImageInitLoggingHundredthsPercentage = '0', EditableMemoryTelemetryHundredthsPercentage = '0', EditableMeshAPIUsageLoggingHundredthsPercentage = '0', EditableMeshInitLoggingHundredthsPercentage = '0', EditableMeshRuntimeErrorLoggingHundredthsPercentage = '0', EditableMeshSessionLoggingHundredthsPercentage = '0', EditableMeshUnpublishLoggingHundredthsPercentage = '0', EditableSessionTelemetryHundredthsPercentage = '0', EmitFSSizeTelemetry = 'false', EmitFSUploadTelemetry = 'false', EmitOpTypeInRCCTelemetry = 'false', EmitSSSnapSizeTelemetry = 'false', EnableAdRewardNotificationTelemetry = 'false', EnableAnimatorApiTelemetryToGrafana = 'false', EnableAudioPlayerTelemetry2 = 'false', EnableAvatarChangeTelemetryJoinDelay = 'false', EnableAvatarFacechatReplOverRCCTelemetry = 'false', EnableCCLAbilityUsageTelemetry = 'false', EnableCCLCustomAbilityPointsSampling = 'false', EnableCCLLibraryLoadTelemetry = 'false', EnableCanvasGroupRenderPathTelemetry2 = 'false', EnableCppSoundTelemetry7 = 'false', EnableCrossExperienceVoiceIgnoreLowMemoryWarningTelemetry = 'false', EnableDLICAdoptionTelemetry = 'false', EnableDeprecatedPerformPurchaseTelemetry = 'false', EnableDesktopWebViewTelemetry = 'false', EnableDesktopWebViewTelemetryUrlField = 'false', EnableForceOTAAnalytics = 'false', EnableInExperienceAvatarChangeTelemetry = 'false', EnableLogCullingTelemetryForControl = 'false', EnableModifiedAudioTelemetry = 'false', EnablePartyVoiceMemoryPhaseTelemetry = 'false', EnablePaymentsProtocolPerformSubscriptionPurchaseTelemetry = 'false', EnablePerfDataGatherTelemetry2 = 'false', EnablePerfStatsAPI = 'false', EnablePlayersGetFriendsAsyncTelemetry = 'false', EnablePreloadingTelemetry = 'false', EnableRobloxSubscriptionPurchaseEngineTelemetry = 'false', EnableUploadTelemetry = 'false', EnableWebGameJoinBtidTelemetry = 'false', EnableWebLoginTokenTelemetry = 'false', EngineStabilityRandomDeferReportingPercentage = '0', EngineStabilityReportThrottleHundredthsPercent = '0', EphemeralStatsInfluxReportingPriorityHundredthsPercent = '0', EphemeralStatsInfluxReportingThrottleHundredthsPercent = '0', EventIngestInstrumentThrottleHundrethsPercent = '0', ExtractPackageDefinition_DehydrationGameRccPointsHundredthsPercent = '0', ExtractPackageDefinition_DehydrationTelemetryHundredthsPercent = '0', ExtractPackageDefinition_HydrationGameRccPointsHundredthsPercent = '0', ExtractPackageDefinition_HydrationTelemetryHundredthsPercent = '0', FrustumPerfTelemetryThrottleHP = '0', GamePassPurchaseAnalyticsThrottleHundredthsPercent = '0', GamePhysicsMetricsReportingHundredthsPercentage = '0', GetDiskUsageSamplingPercent = '0', GpuHDRSupportReportThrottleHundredthsPercent = '0', GraphicsVulkanAnalyticsHundredthPercent = '0', GroupsApiUsageTelemetryHundredthsPercent = '0', GuiClassUsageAnalytics_ReportHundredthsPercent = '0', GuiServiceChromeSignalAPIAnalytics_ReportHundredthsPercent = '0', GuiServiceMenuConnectionTelemetry_ReportHundredthsPercent = '0', GuiServiceSetMenuOpenTelemetry_ReportHundredthsPercent = '0', HSRMismatchTelemetryHundredthsPercentage = '0', Http2StatsHundredthsPercent = '0', HttpBatchApiShutdownInfluxHundrethsPercentage = '0', HttpCacheCleanupMetricsHundredthsPercent = '0', HttpConnTrackPointsHundredthsPercent = '0', HttpConnXferPointsHundredthsPercent = '0', HttpDownloadBandwidthInfluxHundredthsPercentage = '0', HttpDownloadBandwidthInfluxHundredthsPercentageV2 = '0', HttpGAFailureReportPercent = '0', HttpInfluxHundredthsPercentage = '0', HttpInfluxReportsPerMillion = '0', HttpReportCLI111800HundredthsPercent = '0', HttpServiceAggregateBandwidthReportThrottleHundredthsPercentage = '0', HttpServiceBandwidthReportThrottleHundredthsPercentage = '0', HttpServiceEventReportThrottleHundredthPercent = '0', HttpServiceOpenCloudReportUrlHundredthsPercentage = '0', HttpServicePluginRequestReportThrottleHundredthPercent = '0', HttpServiceRequestTimeReportThrottleHundredthsPercentage = '0', HttpServiceTlsProbeInfluxHundrethsPercentage = '0', HttpServiceTransportFailureInfluxHundredthsPercentage = '0', HttpStatsDnsErrorInfluxReportsPerMillion = '0', HttpStatsErrorInfluxReportsPerMillion = '0', HttpWrapperTelemetryHundredthsPercent = '0', HumanoidAssetSwapperOnApplyNewMakeupAssetsLoggingHundredthsPercentage = '0', HumanoidSimWorldReportPercentageHundredths = '0', HumanoidStateChangeEventIngestThrottleHundrethsPercent = '0', IASReportPlaceStatUsageHundrethsPercent = '0', ISRInputPingStatsTelemetryThrottleHundredthsPercent = '0', IdempotentDevProductPurchaseAnalyticsThrottleHundredthsPercent = '0', IkControlTelemetryEventsThrottleHundrethsPercent = '0', ImmersiveAdImpressionEventPointsThrottleHundrethsPercent = '0', ImmersiveAdLoadPointsThrottleHundrethsPercent = '0', ImmersiveAdPerfDataPointsThrottleHundredthsPercent = '0', ImmersiveAdProgressPointsThrottleHundrethsPercent = '0', ImmersiveAdTeleportEventPointsThrottleHundrethsPercent = '0', ImmersiveAdUnloadPointsThrottleHundrethsPercent = '0', ImmersiveAdVideoCompletionEventPointsThrottleHundrethsPercent = '0', ImmersiveAdViewableImpressionPointsThrottleHundrethsPercent = '0', InferredCrashReportToBacktraceThrottleHundredthsPercentage = '0', InfluxReportRCCStatsHundredthsPercentage = '0', InfluxReportingPackageAnalyticsHundrethsPercent = '0', IntegrityCheckedProcessorReportHttpFailureMessageHundredthsPercentage = '0', IntegrityCheckedProcessorReportPlayerIntegrityAnalyticsHundredthsPercent = '0', InvalidNumPropertyAssignReportHundredthsPercentage = '0', InvalidStringAtomReportHundredthsPercentage = '0', InvalidTelemetryInputEventThrottleHundredthsPercentage = '0', JoinAllInfluxHundredthsPercentage = '0', JoinGameFailureInfluxHundredthsPercentage = '0', JoinInfluxHundredthsPercentage = '0', JoinInfoLengthReportHundredthsPercentage = '0', KeyboardLayoutUsage_ReportHundredthsPercent = '0', LDLPGSStatsRatePercent = '0', LargePropertiesAnalyticsHundredthsPercentage = '0', LcDeformerPropertySetEventHundredthsPercentageSentEventIngest = '0', LegacyStyleUsed_ReportPercentHundredths = '0', LegacyTelemetryStatsActionThrottleHundredthsPercent = '0', LibMpTelemetrySamplePermyriad = '0', LinkingProtocolInfluxEventIngestsHundredthsPercentage = '0', LinkingProtocolInfluxHundredthsPercentage = '0', LinkingProtocolInfluxPointsHundredthsPercentage = '0', LinkingProtocolInfluxPriorityHundredthsPercentage = '0', LmsDisableReportingHundredthPercent = '0', LmsInfluxDbHundredthsPercentage = '0', LoadAssetAsyncTelemetryThrottleHundredthsPercent = '0', LoadAssetTelemetryThrottleHundredthsPercent = '0', LoadAssetVersionTelemetryThrottleHundredthsPercent = '0', LoadStreamAnimationFailureTelemetryHundredthsPercentage = '0', LocServicePerformanceAnalyticsHundredthsPercentage = '0', LocalizationAnalyticsSamplesPerMillion = '0', LocalizationTableAnalyticsSenderClientToServerSampleRateHundrethsPercent = '0', LocalizationTableAnalyticsSenderServerToHttpSampleRateHundrethsPercent = '0', LogLineReportingHundredthsPercent = '0', LogReportingStatsHundredthsPercent = '0', LongAvatarAssetTelemetryThrottleHundredthsPercent = '0', LuaGcStatsCycleEphemeralHundrethsPercentage = '0', LuaGcStatsEphemeralHundrethsPercentage = '0', LuaGcStatsInfluxHundrethsPercentage = '0', LuaGcStatsNonDefaultInfluxHundrethsPercentage = '0', LuauCodegenAggregateStatsEventHundredthsPercent = '0', LuauCodegenStatsEventHundredthsPercent = '0', LuauHeapProfilerTelemetryHundredthsPercentage = '0', LuauRefinementTelemetryInfluxPriorityHundredthsPercentage = '0', LuobuDevPublishAnalyticsHundredthsPercentage = '0', MarketplaceApiUsageTelemetryHundredthsPercent = '0', MemoryPageFaultsTelemetryEnabledHundredthPercent = '0', MeshCompressionSampleRateHundredthsPercent = '0', MeshSimplificationLoggingHundredthPercentage = '0', MissingDataPingReportThrottleHundredthsPercent = '0', NavigationServiceInfluxDbPercentStatsReported = '0', NetPermEventReportPerMyriadEventIngest = '0', NetworkDataSenderHaltReportThrottleHP = '0', NetworkEmulationConfigPointsThrottleHundredthsPercent = '0', NetworkFilterReportSizingRemovalCharacterHundrethsPercentage = '0', NetworkObjectsStatsHundredthsPercentage = '0', NetworkPhysicsSenderHaltReportThrottleHP = '0', NetworkReportJDIProcessingKibanaPerHunPercent = '0', NewCSGAPISessionStatsHundredthsPercentage = '0', NewSettingsEndpointExceptionInfluxPermyriad = '0', OpenTelemetrySampleRateHundredthPercent = '0', PPJProgressHaltReportThrottleHP = '0', PackageAnalyticsHundredthsPercentage = '0', PacketErrorInfluxHundredthsPercentage = '0', ParallelLuaStatsEventHundredthsPercent = '0', ParallelLuaStatsInfluxHundrethsPercentage = '0', PathfindingHFBHighMemoryThrottleHundrethsPercentPoints = '0', PathfindingHighComputeImplTimeReportThrottleHundrethsPercentPoints = '0', PathfindingLargeTileThrottleHundrethsPercentPoints = '0', PathfindingPartPositionExceedTileCapacityThrottleHundrethsPercentPoints = '0', PathfindingRaycastLoopCapThrottleHundrethsPercentPoints = '0', PathfindingStatsPerRequestThrottleHundrethsPercentEIPerRequest = '0', PathfindingStatsPerRequestThrottleHundrethsPercentEIPerSession = '0', PathfindingStatsPerRequestThrottleHundrethsPercentPoints = '0', PerPauseStatsInfluxHundredthsPercentage = '0', PercentApiRequestsRecordGoogleAnalytics = '0', PercentReportingLeaveGameAnalytics = '0', PercentileTelemetryHundredPercent = '0', PerfDataAdaptiveTelemetryV2ThrottleHundredthsPercent = '0', PerfDataOnTelemetryV2ThrottleHundredthsPercent = '0', PerformanceControlComputeTelemetryHundredthPercentageSentEventIngest = '0', PerformanceControlComputeTelemetryHundredthPercentageSentPoint = '0', PerformanceControlEventIngestHundredthPercentageSent = '0', PerformanceControlPointsHundredthPercentageSent = '0', PerformanceControlTelemetryHundredthPercentageSentEventIngest = '0', PerformanceControlTelemetryHundredthPercentageSentPoint = '0', PerformanceTelemetryGlobalThrottleHundredthsPercent = '0', PhysicsMemoryTelemetryHundredthsPercentage = '0', PlayerApiUsageTelemetryHundredthsPercent = '0', PlayerHumanoidTypeAnalyticsReportPercent = '0', PlayersApiUsageTelemetryHundredthsPercent = '0', PostJoinSetsStatsHundredths = '0', PredictedSpawnPrewarmStatsThrottleHP = '0', ProductInfoCacheInvalidatedTelemetryHundredthsPercent = '0', PurchasePayloadOutcomeTelemetryThrottleHundredthsPercent = '0', RCCPhysicsSimulationLoadStatsReportingThresholdPercentHundredths = '0', RCCSimulatingInterpolationCorrectionDistanceReportingThresholdPercentHundredths = '0', RCCThumbnailReportHundredthsPercent = '0', RM3T0CadenceExperimentTelemetryHundredthsPercent = '0', RUCalculation_ReportHundredthsPercent = '0', RUDryRunTelemetryHundredthsPercent = '0', RakNetDecryptionFailureReportHundredthsPercent = '0', RakNetMissingPingPongReportThrottleHundredthsPercent = '0', RakNetPingTracePointsEventThrottlePerMillion = '0', RakNetStoppedProductionReportHundredthsPercentage = '0', RaknetBandwidthInfluxHundredthsPercentageV2 = '0', RaknetDownloadBandwidthInfluxHundredthsPercentage = '0', RbxStorageCategoryStatsThrottleHP = '0', RbxStorageRollingStatsHundredthsPercent = '0', RbxTelemetryForTelemetryBindingsEventThrottleHundredthsPercentage = '0', RbxTransportDummyClientPingStatsThrottleHP = '0', RbxmFileManagerOperationalEventLoggingThrottleHundredthsPercent = '0', RccTemporaryAutosaveLoggingPercentage = '0', RealtimeMediaRtcStatsThrottleHundredthsPercent = '0', ReceiptHandlingTelemetryEventHundredthsPercent = '0', RenderReportShadowMapUpdateTimeHundredthPercent = '0', RenderShaderLoadAnalyticsHundredthPercent = '0', ReplicatorDataPingReportHundredthPercentage = '0', ReplicatorJdiReportThrottlePercent = '0', ReplicatorJoinDataItemStatsInfluxHundrethsPercentage = '0', ReplicatorJoinDataItemV2StatsInfluxHundrethsPercentage = '0', ReplicatorJoinSnapInfluxHundrethsPercentage = '0', ReplicatorVariantSpeedReportPerHundredthPercentage = '0', ReportAUMPAnalyticsPercentageHundredths = '0', ReportAnimationReplicationTelemetry = 'false', ReportBadGlyphProviderIdHundredthsPercent = '0', ReportBaseNetworkMetricsStatsHundredths = '0', ReportBasePlayerGuiClassUsageTelemetryHundredthsPercent = '0', ReportBatchedRaycastTelemetry = 'false', ReportCharHashDescriptionLCEventsThrottleHundrethsPercent = '0', ReportClientJoinRxStatsHundrethsPercentage = '0', ReportClientProcessPacketMetricsStatsHundredths = '0', ReportContextActionServiceBindEventsHundrethsPercent2 = '0', ReportControllerManagerPercent = '0', ReportDeadKickCodeUsageDetailedHundredthsPercentage = '0', ReportDeadKickCodeUsageDetailedHundredthsPercentage = '0', ReportDebugCallstackThrottleHundredthPercent = '0', ReportDropPktStatsToInflux_HundredthsPercentage = '0', ReportGamepadUsageEventThrottleHundrethsPercent = '0', ReportHangStatusThrottleHundredthPercent = '0', ReportHumanoidRigPercentageHundredths = '0', ReportInteractivitySelectionModeSummaryEventThrottleHundrethsPercent = '0', ReportJoinDataItemCacheEfficiencyHundrethsPercentage2 = '0', ReportJoinDataItemV2CacheEfficiencyHundrethsPercentage2 = '0', ReportJoinInstaceStatsToEventIngestHundredthsPercent = '0', ReportLatencyStatsHundredthsPercentage = '0', ReportLightTypeTelemetry = 'false', ReportLodDataStatsHundredthsPercentage = '0', ReportManifestParseLoadingErrorHundthsPercentage = '0', ReportMeshLodTelemetry = 'false', ReportMeshManagerUsedUnusedTelemetry = 'false', ReportMeshManagerVersionTelemetry = 'false', ReportMeshStreamingTelemetry3 = 'false', ReportNetworkSyncMemoryUsage2HundredthsPercentage = '0', ReportOutputDeviceInfoEventRateHundredthsPercentage = '0', ReportOutputDeviceInfoRateHundredthsPercentage = '0', ReportParameterContentHundredthsPercent = '0', ReportPath2DAnalyticsEnabled_Perf = 'false', ReportPath2DInstanceAPICallsHundrethsPercent = '0', ReportPath2DRecomputeTimeHundrethsPercent = '0', ReportPhysicsFPSStatsForInfluxHundredthsPercentage = '0', ReportRTLSupportValueThrottleHundrethsPercent = '0', ReportRaknetDeferredTimeMsHundredthsPercentage = '0', ReportRbxTransportTimeDifferenceTelemetry = 'false', ReportRbxTransportTimeInitializationTelemetry = 'false', ReportRecordingDeviceInfoEventRateHundredthsPercentage = '0', ReportRecordingDeviceInfoRateHundredthsPercentage = '0', ReportReplicateDestroySettingInfluxHundredthsPercentage = '0', ReportReplicatorSessionSummaryStatsToInfluxHundredthsPercent = '0', ReportReplicatorStatsToInfluxHundredthsPercent = '0', ReportRigDescriptionCountTelemetry = 'false', ReportSimulationToFBLatencyInfluxHundredthsPercentage = '0', ReportTextScraperHttpFailureMessageHundredthsPercentage = '0', ReportTextureStreamingTelemetry7 = 'false', ReportTimeBetweenTTClientHundredthsPercentage = '0', ReportTimeBetweenTTServerHundredthsPercentage = '0', ReportTopReplicationContainerAndAvatarStatsHundredths = '0', ReportUserInputServiceGestureEventsHundrethsPercent = '0', ReportVREnabledEventThrottleHundrethsPercent3 = '0', ReportVRRefreshRateChangeBelowLowerBoundThrottleHundrethsPercent = '0', ReportVirtualCursorEventThrottleHundrethsPercent3 = '0', ReportollectionServiceEventThrottleHundrethsPercent = '0', RestrictedReadStatsHundredthsPercent = '0', RobloxTelemetryAvatarEditorServiceItemDetailsBatchingAnalyticsThrottleHundredthsPercent = '0', RobloxTelemetryAvatarMetricsTrackSingularAssetRequestThrottleHundredthsPercent = '0', RobloxTelemetryClientDisconnectEventsThrottleHundredthsPercent = '0', RobloxTelemetryClientDisconnectPointsThrottleHundredthsPercent = '0', RobloxTelemetryDeveloperSubscriptionProductInfoAnalyticsThrottleHundredthsPercent = '0', RobloxTelemetryGamePassOwnershipBatchingAnalyticsThrottleHundredthsPercent = '0', RobloxTelemetryGamePassesProductInfoBatchingAnalyticsThrottleHundredthsPercent = '0', RobloxTelemetryGetBundleDetailsBatchingAnalyticsThrottleHundredthsPercent = '0', RobloxTelemetryLoadTestEndThrottleHundredthsPercent = '0', RobloxTelemetryLoadTestEndV2ThrottleHundredthsPercent = '0', RobloxTelemetryLoadTestStartThrottleHundredthsPercent = '0', RobloxTelemetryLogDeleteFailureEventThrottleHundredthsPercent = '0', RobloxTelemetryMarketplaceDeprecatedSubscriptionFuncUseThrottleHundredthsPercent = '0', RobloxTelemetryPacketMissFrameWindowMetricsThrottleHundredthsPercent = '0', RobloxTelemetryProductInfoBatchingAnalyticsThrottleHundredthsPercent = '0', RobloxTelemetryProductInfoBatchingValidationAnalyticsThrottleHundredthsPercent = '0', RobloxTelemetryRankProductsBatchingAnalyticsThrottleHundredthsPercent = '0', RobloxTelemetryRccDisconnectEventsThrottleHundredthsPercent = '0', RobloxTelemetryRccDisconnectPointsThrottleHundredthsPercent = '0', RobloxTelemetryRealtimeConnectionEventsThrottleHundredthsPercent = '0', RobloxTelemetryRealtimeEventsThrottleHundredthsPercent = '0', RobloxTelemetrySharedStringReplicationPointsThrottleHundredthsPercent = '0', RobloxTelemetryStatThresholdHundredthsPercent = '0', RobloxTelemetryTopRecommendedProductsBatchingAnalyticsThrottleHundredthsPercent = '0', RuntimeContentTelemetryHundredthsPercentage = '0', RuntimeInjectorTelemetryThrottleHundredthsPercent = '0', RuppDeserializationErrorReportHundredthsPercent = '0', ScreenGuiSafeAreaPropertiesAnalyticsEventIngest_ReportHundredthsPercent = '0', ScreenGuiTopbarSafeInsetsAnalyticsEventIngest_ReportHundredthsPercent = '0', ScreenTimeStatReporterToInfluxHundredthsPercentage = '0', ScriptContextTelemetryThrottleHundredthsPercent = '0', SendJoinTimeDeltasToDiagLuobu_HundredthsPercentage = '0', SendJoinTimeDeltasToDiag_HundredthsPercentage = '0', SendLegacyChatTelemetry = 'false', SendLowMemoryTelemetry2 = 'false', SendRenderFidelityTelemetry2 = 'false', SendScreenOrientationToEventIngestHundredthsPercentage = '0', ServerReportRakNetBandwidthTelemetryHundredthsPercentage = '0', ServerStatsReportingPerHundPercent = '0', SessionPauseStatsInfluxHundredthsPercentage = '0', SessionReportAppSuccessEventIngestThrottleHundredthsPercent = '0', SessionReportAppSuccessPointsThrottleHundredthsPercent = '0', SessionReportCrashErrorEventIngestThrottleHundredthsPercent = '0', SessionReportCrashErrorPointsThrottleHundredthsPercent = '0', SessionReportSuccessEventIngestThrottleHundredthsPercent = '0', SessionReportSuccessPointsThrottleHundredthsPercent = '0', SessionStreamTotalStatsThrottleHP = '0', SimAeroDedupCollisionTelemetryHundredthsPercentage = '0', SimFluidSaveOrPublishStatsHundredthsPercentage = '0', SimFluidSessionStatsHundredthsPercentage = '0', SimPhysicsSteppingMethodStatsHundredthsPercentage = '0', SimReportAveWorldstepTimeEventIngestPercent = '0', SimReportAveWorldstepTimePercent = '0', SlimControllerACRRequestEventEventIngestThrottleHundredthsPercent = '0', SlimControllerACRRequestEventPointsThrottleHundredthsPercent = '0', StrictStringConvertReportHundredthsPercentage = '0', StyleQueryUsageAnalytics_ReportHundredthsPercent = '0', StylingAnalyticsHundredthsPercentage = '0', StylingAnalyticsPostGameSessionEventHundredthsPercentage = '0', SurfaceControllerErrorTelemetryThrottleHundredthsPercent = '0', TaskLibExclusiveReportHundredthsPercentage = '0', TaskLibReportBadDesynchronizeCallHundrethsPercentage = '0', TaskLibReportBadSynchronizeCallHundrethsPercentage = '0', TcClientReplicatorStatsEventsThrottleHP = '0', TcServerReplicatorStatsEventsThrottleHP = '0', TeamCreateSaveCompressionFailureTelemetryThrottleHundredthsPercent = '0', TelemetryContextInfoMismatchThrottleHundredthPercent = '0', TelemetryProfilerHundredthsPercentage = '0', TelemetryStressTestPerMyriad = '0', TelemetryStressTestPerMyriad2 = '0', TeleportClientNetworkErrorInfluxHundredthsPercentage = '0', TeleportErrorDebugInfluxHundredthsPercentage = '0', TeleportExceptionInfluxHundredthsPercentage = '0', TeleportV2InvocationsAnalyticsInfluxHundredthsPercentage = '0', TeleportV2InvocationsAnalyticsInfluxHundredthsPercentage = '0', TeleportV2TeleportSuccessInfluxHundredthsPercentage = '0', TeleportValidationErrorInfluxHundredthsPercentage = '0', TextChatServiceRoundtripLatencySampleRateHundrethsPercent = '0', TextChatTelemetrySendAsyncFailureThrottlePermyriad = '0', TextSafetyAnalyticsSenderClientToServerSampleRateHundrethsPercent = '0', TextScraperReportMatchedExpiredSourceHundredthsPercent = '0', TextUsageData_ReportHundredthsPercent = '0', TouchQueueMetricsInfluxHundredthsPercentage2 = '0', TraceRouteTelemetryRealThrottleHundredthsPercent = '0', TraceRouteTelemetryThrottleHundredthsPercent = '0', TrackingGcStatsHundredths = '0', UICornerStats_ReportHundredthsPercent = '0', UIDragDetectorDragAnalyticsThrottleHundredthsPercent = '0', UIListLayoutStats_ReportHundredthsPercent2 = '0', UIPerfSplitCoreDev_ReportHundredthsPercent2 = '0', UISYS1483_ReportRatePercentHundredths = '0', UIScrollingTime_ReportHundredthsPercent2 = '0', UIShadowStats_ReportHundredthsPercent = '0', UIStylingUpdateTime_ReportHundredthsPercent = '0', UITimeOnGameLoaded_ReportHundredthsPercent = '0', Vector3CurveTelemetryEventsThrottleHundrethsPercent = '0', VideoFrameErrorMetricsReportHundredthsPercent = '0', VideoMetricsABRReportPlaySessionHundredthsPercent = '0', VideoMetricsClientHundredthsPercent = '0', VideoMetricsClientHundredthsPercentMomentsOverride = '0', VideoMetricsServiceHundredthsPercent = '0', VideoOldEncryptedVideoFormatMetricsReportHundredthsPercent = '0', VideoRCCMetricsReportHundredthsPercent = '0', VideoSamplerCreatedHundredthsPercent = '0', VideoSamplerGetSamplesAtTimesAsyncHundredthsPercent = '0', VideoServiceMetricsEventstreamReportHundredthsPercent = '0', VideoStatsInfluxReportHundredthsPercent = '0', VideoStatsInfluxReportHundredthsPercentMomentsOverride = '0', VideoTTFFMetricsReportHundredthsPercent = '0', VideoTTFFMetricsReportHundredthsPercentMomentsOverride = '0', VideoThumbnailMetricsReportHundredthsPercent = '0', VoiceChatCallEndTelemetryHundredthsPercentage = '0', VoiceChatNoIceCandidatesTelemetryHundredthsPercentage = '0', VoiceChatPeerConnectionFailedTelemetryThrottleHundredthsPercent = '0', VoiceRtcStatsEventIngestThrottleHundredthsPercent = '0', VoiceRtcStatsSplitEventIngestThrottleHundredthsPercent = '0', VoiceVolumeControlsChangePerUserEventIngestThrottleHundredthsPercent = '0', VoiceVolumeControlsJoinEventIngestThrottleHundredthsPercent = '0', VoiceVolumeControlsLeaveEventIngestThrottleHundredthsPercent = '0', VoiceVolumeControlsPointsThrottleHundredthsPercent = '0', WHAM1707UploadFailureTelemetryPercent = '0', WeakExpiredRequireReportHundredthsPercent = '0', WebSocketConnectResultPointsHundredthsPercent = '0', WebSocketDisconnectPointsHundredthsPercent = '0', WebStreamClientEventReportThrottleHundredthPercent = '0', WinLinkingProtocolInfluxHundredthsPercentage = '0', WinLinkingProtocolInfluxPriorityHundredthsPercentage = '0', WindowsNewWebBrowserTelemetryThrottleHundredthsPercent = '0', WindowsWebViewTelemetryThrottleHundredthsPercent = '0', WiringApiEventIngestHundredthsPercent = '0', WiringApiReportingHundredthsPercent = '0', WrapDeformerCreationLoggingHundredthsPercentage = '0', kAssetsUploadApiFlowTelemetryEventLoggingPerMyriad = '0', WrapLayeredDeformerTextureTransferLoggingHundredthsPercentage = '0', WrapTextureTransferOnPerformTransferLoggingHundredthsPercentage = '0'
                }
                return b
            end
            function a.b()
                local b = a.cache.b
                if not b then
                    b = {
                        c = __modImpl()
                    }
                    a.cache.b = b
                end
                return b.c
            end
        end
        do
            local function __modImpl()
                local b = pcall
                local c = error
                local d = rawget
                local e = getfenv
                local f = setfenv
                local g = table.pack
                local h = table.unpack
                local i = task.spawn
                local j = coroutine.running
                local k = coroutine.yield
                local l = debug
                local m = l.getmemorycategory
                local n = l.setmemorycategory
                local o = {
                }
                local p = 'PlotController'
                local q = {
                    'cloneref', 'getrenv', 'getupvalues', 'getnamecallmethod', 'superflow_bytecode'
                }
                local r = {
                    RemoteEvent = true, RemoteFunction = true, UnreliableRemoteEvent = true, Connect = true, ConnectUnreliable = true, Invoke = true
                }
                local s
                local function Inspect()
                    local t, u = b(c, 'bahah')
                    if t or u ~= 'bahah' then
                        return 'error'
                    end
                    local v = m()
                    if v == '' or v == '--' then
                        return 'category'
                    end
                    for w = 1, 64
                    do
                        local x, y = b(e, w)
                        if not x then
                            if y == 'attempt to call a nil value' then
                                return 'nilcall'
                            end
                            break
                        end
                        if y.script and y._G and y.shared and not d(y, '_G') and not d(y, 'shared') then
                            return 'proxy'
                        end
                        for z, A in q
                        do
                            if y[A]then
                                return A
                            end
                        end
                    end
                    return nil
                end
                local function Root(t, u, ...)
                    f(0, o)
                    n(p)
                    local v = Inspect()
                    if v then
                        t.Result = g(false, "unsafe stack: " .. v)
                    else
                        local w = t.Net
                        t.Result = g(b(w[u], w, ...))
                    end
                    t.Done = true
                    if t.Waiting then
                        i(t.Caller)
                    end
                end
                local function Probe(t)
                    f(0, o)
                    n(p)
                    t.Reason = Inspect()
                end
                f(Inspect, o)
                f(Root, o)
                f(Probe, o)
                local function Module()
                    if s then
                        return s
                    end
                    local t = game:GetService 'ReplicatedStorage':FindFirstChild 'Packages'
                    local u = t and t:FindFirstChild 'Net'
                    if not (u and u:IsA "ModuleScript") then
                        return nil, 'no net module'
                    end
                    local v, w = pcall(require, u)
                    if not v or type(w) ~= 'table' then
                        return nil, 'net require failed: ' .. tostring(w)
                    end
                    s = w
                    return w
                end
                local function Call(t, ...)
                    if not r[t]then
                        return false, "unknown net method: " .. t
                    end
                    local u, v = Module()
                    if not u then
                        return false, v
                    end
                    local w = {
                        Net = u, Waiting = false, Done = false, Caller = j()
                    }
                    i(Root, w, t, ...)
                    if not w.Done then
                        w.Waiting = true
                        k()
                    end
                    local x = w.Result
                    return h(x, 1, x.n)
                end
                local function Check()
                    local t = {
                    }
                    i(Probe, t)
                    return t.Reason
                end
                return {
                    Call = Call, Check = Check
                }
            end
            function a.d()
                local b = a.cache.d
                if not b then
                    b = {
                        c = __modImpl()
                    }
                    a.cache.d = b
                end
                return b.c
            end
        end
        do
            local function __modImpl()
                local b = a.d()
                local c = os.clock
                local d = task.wait
                local e = task.spawn
                local f = string.match
                local g = math.min
                local i = {
                    UseItem = 'a8ce5ca6-60fa-4138-95d3-2895950cd7b0',['Tools/Flash/Activate'] = '61a1f29b-bc07-4d3b-b1ff-f40f82e35106',['Tools/Waverider/Boost'] = 'a352d30e-f375-48c6-996e-f5ea8a92ad34',['Tools/SantasSleigh/DropPresent'] = '5454897d-6db1-4649-909e-1d662c232343',['Tools/CupidsWings/Invisibility'] = 'd3d4863c-e9c7-4580-a440-ba4c8d8a54fc',['Tools/FlyingBee/Attack'] = '10327c49-a920-45d9-8478-b7d97c89e63a'
                }
                local k = {
                    ['RE/'] = "RemoteEvent",['RF/'] = 'RemoteFunction'
                }
                local l = false
                local m = false
                local o = {
                }
                local p = {
                }
                local q = {
                }
                local function Folder()
                    local r = game:FindFirstChildOfClass "ReplicatedStorage"
                    local s = r and r:FindFirstChild 'Packages'
                    return s and s:FindFirstChild 'Net'
                end
                local function Fail(u)
                    m = true
                end
                local qc, qt = - 1, 0
                local function Quiet(w)
                    local n = #w:GetChildren()
                    if n ~= qc then
                        qc, qt = n, c()
                    end
                    return n >= 100 and c() - qt >= 0.2
                end
                local function Load(u)
                    if l then
                        return true
                    end
                    local v = c() + u
                    while not m
                    do
                        local w = Folder()
                        if w and (workspace:GetAttribute "EventServiceLTM" or time() > 10 or Quiet(w)) then
                            local x = b.Check()
                            if x then
                                Fail("unsafe stack: " .. x)
                                return false
                            end
                            l = true
                            return true
                        end
                        if c() >= v then
                            return false
                        end
                        d(0.100000000972)
                    end
                    return false
                end
                local function Lookup(u, v, w, x)
                    p[v] = true
                    e(function()
                        local y, z = b.Call(u, w)
                        p[v] = nil
                        if y and typeof(z) == "Instance" then
                            o[v] = z
                            return
                        end
                        q[v] = c() + 5
                        if not y and type(z) == 'string' and f(z, "^unsafe") then
                            Fail(z)
                        end
                    end
                    )
                end
                local function Resolve(u, v, w)
                    local x = u .. v
                    local y = o[x]
                    if y and y.Parent then
                        return y
                    end
                    local z = k[u]
                    if not z or not Load(w or 0) then
                        return nil
                    end
                    local A = q[x]
                    if A and c() < A then
                        return nil
                    end
                    if not p[x]then
                        Lookup(z, x, i[v]or v, v)
                    end
                    local B = c() + g(w or 0, 1)
                    while not o[x]and p[x]and c() < B
                    do
                        d(0.050000000488)
                    end
                    return o[x]
                end
                return {
                    Resolve = Resolve, Load = Load, Call = b.Call, Stale = function()
                        return m
                    end
                    , Event = function(u)
                        return (Resolve('RE/', u))
                    end
                    , Function = function(u)
                        return (Resolve("RF/", u))
                    end
                }
            end
            function a.e()
                local b = a.cache.e
                if not b then
                    b = {
                        c = __modImpl()
                    }
                    a.cache.e = b
                end
                return b.c
            end
        end
        do
            local function __modImpl()
                local b = a.a()
                local c = a.e()
                local d = '^%x+%-%x+%-%x+%-%x+%-%x+$'
                local function ReadPath(e, f)
                    local g = type(e) ~= 'table'
                    local h = if g then
                        string.split(tostring(e), '.')
                    else
                        e
                        local i, j, k = f
                        for l = 1, #h
                        do
                            k = h[l]
                            if g then
                                k = tonumber(k) or k
                            end
                            local m = i[k]
                            if m == nil then
                                return nil, i, k
                            end
                            j, i = i, m
                        end
                        return i, j, k
                    end
                    local function Apply(e, f)
                        local g, h, i = ReadPath(f[1], e)
                        local j, k, l = f[2], f[3], f[4]
                        if 'Changed' == j then
                            if h then
                                h[i] = k
                            end
                        elseif type(g) ~= 'table' then
                            return
                        elseif 'ArrayInsert' == j then
                            table.insert(g, l, k)
                        elseif j == 'ArrayRemoved' then
                            table.remove(g, l)
                        elseif j == 'DictionaryInsert' then
                            g[l] = k
                        elseif j == 'DictionaryRemoved' then
                            g[l] = nil
                        end
                    end
                    return function()
                        local e = {
                        }
                        local f = {
                        }
                        local g = {
                        }
                        local function Notify(h)
                            for i in g
                            do
                                task.spawn(i, h)
                            end
                        end
                        local function Fetch(h, i)
                            for j = 1, 10
                            do
                                local k, l = pcall(h.InvokeServer, h, i)
                                if k and type(l) == "table" then
                                    e[i] = l
                                    Notify(i)
                                    return
                                end
                                task.wait(1)
                            end
                        end
                        local function Route(h, i)
                            h.OnClientEvent:Connect(function(j)
                                local k = e[i]
                                if type(j) ~= 'table' or not k then
                                    return
                                end
                                for l, m in j
                                do
                                    if type(m) == "table" then
                                        pcall(Apply, k, m)
                                    end
                                end
                                Notify(i)
                            end
                            )
                        end
                        task.spawn(function()
                            task.spawn(function()
                                while not c.Function 'Synchronizer/RequestData'
                                do
                                    task.wait()
                                end
                            end
                            )
                            local h = b "Workspace":WaitForChild 'Plots'
                            while true
                            do
                                local pend = false
                                local i = c.Function 'Synchronizer/RequestData'
                                if not i then
                                    if c.Stale() then
                                        return
                                    end
                                    pend = true
                                end
                                for j, k in h:GetChildren()
                                do
                                    local l = k.Name
                                    if not l:match(d) or f[l]then
                                        continue
                                    end
                                    f[l] = true
                                    task.spawn(function()
                                        local m
                                        repeat
                                            m = c.Event('Synchronizer/Channel/Index/' .. l)
                                            if not m then
                                                task.wait()
                                            end
                                        until m
                                        Route(m, l)
                                        local r
                                        repeat
                                            r = c.Function 'Synchronizer/RequestData'
                                            if not r then
                                                task.wait()
                                            end
                                        until r
                                        Fetch(r, l)
                                    end
                                    )
                                end
                                getgenv().__SXE_SyncQueued = true
                                if i then
                                    if not f.__player and (workspace:GetAttribute "EventServiceLTM" or time() > 10) then
                                        local P = b 'Players'
                                        local lp = P.LocalPlayer
                                        if lp then
                                            local m = c.Event('Synchronizer/Channel/Player/' .. lp.UserId)
                                            if m then
                                                f.__player = true
                                                Route(m, 'Player')
                                                task.spawn(function()
                                                    for n = 1, 10
                                                    do
                                                        local ok, v = pcall(i.InvokeServer, i, lp)
                                                        if ok and type(v) == 'table' then
                                                            e.Player = v
                                                            Notify('Player')
                                                            return
                                                        end
                                                        task.wait(1)
                                                    end
                                                end
                                                )
                                            else
                                                pend = true
                                            end
                                        end
                                    end
                                end
                                task.wait(if pend then 0 else 0.100000000681)
                            end
                        end
                        )
                        return e, function(h)
                            g[h] = true
                            return function()
                                g[h] = nil
                            end
                        end
                    end
                end
                function a.f()
                    local b = a.cache.f
                    if not b then
                        b = {
                            c = __modImpl()
                        }
                        a.cache.f = b
                    end
                    return b.c
                end
            end
            do
                local function __modImpl()
                    local b = a.a()
                    local c = {
                        ThirdFloor = 'BlockEndTimeThirdFloor', SecondFloor = 'BlockEndTimeSecondFloor', Main = 'BlockEndTimeFirstFloor'
                    }
                    return function(d)
                        task.spawn(function()
                            local e = b 'Players'
                            local f = b 'Workspace'
                            while not e.LocalPlayer
                            do
                                task.wait()
                            end
                            local g = e.LocalPlayer
                            while true
                            do
                                local h = f:FindFirstChild "Plots"
                                local i = f:GetServerTimeNow()
                                if h then
                                    for j, k in h:GetChildren()
                                    do
                                        local l = k:FindFirstChild 'LaserHitbox'
                                        if l then
                                            local m = d[k.Name]
                                            local n = m and m.Owner
                                            for o, p in l:GetChildren()
                                            do
                                                if p:IsA 'BasePart' then
                                                    local q = m and (m[c[p.Name]or "BlockEndTime"]or m.BlockEndTime)
                                                    local r = n ~= nil and n ~= g and type(q) == 'number' and q > i
                                                    if p.CanCollide ~= r then
                                                        p.CanCollide = r
                                                    end
                                                    if p.CanQuery ~= r then
                                                        p.CanQuery = r
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                                task.wait(0.200000000436)
                            end
                        end
                        )
                    end
                end
                function a.g()
                    local b = a.cache.g
                    if not b then
                        b = {
                            c = __modImpl()
                        }
                        a.cache.g = b
                    end
                    return b.c
                end
            end
            do
                local function __modImpl()
                    local b = a.a()
                    return function()
                        task.spawn(function()
                            local c = b 'Players'
                            local d = b 'UserInputService'
                            local e = b 'RunService'
                            local f = b 'Workspace'
                            while not c.LocalPlayer
                            do
                                task.wait()
                            end
                            local g = c.LocalPlayer
                            local h, i, j, k = 0, math.rad(- 20), 12, 12
                            local l = false
                            local liteActive = false
                            local m = {
                            }
                            d.InputBegan:Connect(function(n, o)
                                if n.UserInputType == Enum.UserInputType.MouseButton2 then
                                    l = true
                                    d.MouseBehavior = Enum.MouseBehavior.LockCurrentPosition
                                elseif not o and n.KeyCode.Value ~= 0 then
                                    m[n.KeyCode] = true
                                end
                            end
                            )
                            d.InputEnded:Connect(function(n)
                                if n.UserInputType == Enum.UserInputType.MouseButton2 then
                                    l = false
                                    d.MouseBehavior = Enum.MouseBehavior.Default
                                else
                                    m[n.KeyCode] = nil
                                end
                            end
                            )
                            d.InputChanged:Connect(function(n, o)
                                if n.UserInputType == Enum.UserInputType.MouseMovement and l then
                                    h -= n.Delta.X * 0.008000000359
                                    i = math.clamp(i - n.Delta.Y * 0.008000000757, - 1.400000000261, 1.400000000773)
                                elseif n.UserInputType == Enum.UserInputType.MouseWheel and not o then
                                    k = math.clamp(k - n.Position.Z * 3, 2, 60)
                                end
                            end
                            )
                            d.WindowFocusReleased:Connect(function()
                                table.clear(m)
                                l = false
                            end
                            )
                            e:BindToRenderStep('LiteCamera', Enum.RenderPriority.Camera.Value, function(n)
                                j +=(k - j) *(1 - math.exp(- 12 * n))
                                local o = f.CurrentCamera
                                local p = g.Character
                                local q = p and (p:FindFirstChild 'HumanoidRootPart')
                                local r = p and p:FindFirstChildOfClass "Humanoid"
                                if not (o and q and r) then
                                    return
                                end
                                if not (l or next(m) ~= nil) then
                                    if liteActive then
                                        liteActive = false
                                        o.CameraType = Enum.CameraType.Custom
                                    end
                                    return
                                end
                                liteActive = true
                                o.CameraType = Enum.CameraType.Scriptable
                                local s = q.Position + Vector3.new(0, 1.500000000664, 0)
                                o.CFrame = CFrame.new(s) * CFrame.Angles(0, h, 0) * CFrame.Angles(i, 0, 0) * CFrame.new(0, 0, j)
                                o.Focus = CFrame.new(s)
                                local t =(if m[Enum.KeyCode.D]then 1 else 0) -(if m[Enum.KeyCode.A]then 1 else 0)
                                local u =(if m[Enum.KeyCode.S]then 1 else 0) -(if m[Enum.KeyCode.W]then 1 else 0)
                                r:Move(CFrame.Angles(0, h, 0):VectorToWorldSpace(Vector3.new(t, 0, u)), false)
                                r.Jump = m[Enum.KeyCode.Space] == true
                            end
                            )
                        end
                        )
                    end
                end
                function a.h()
                    local b = a.cache.h
                    if not b then
                        b = {
                            c = __modImpl()
                        }
                        a.cache.h = b
                    end
                    return b.c
                end
            end
            do
                local function __modImpl()
                    local b = a.a()
                    local c = a.e()
                    local d = '75c9466d-e4c0-4b02-b26a-c3615fcc1e42'
                    local eU = {
                        '1eab9e7a-a3af-4560-b818-e026f78addbc'
                    }
                    local fU = {
                        'f53de252-7030-48f7-bf01-8d515737f473'
                    }
                    local g = 'Tools/Flash/Activate'
                    local h = 40
                    local i = 2
                    local j = Vector3.new(1, 0, 1)
                    local k = 29.430000000194
                    local l = 196.200000000163
                    local m = {
                        ["Flying Carpet"] = 1.500000000659,["Witch's Broom"] = 1.650000000431, ["Skeleton Dragon"] = 1.650000000431, Waverider = 1.650000000453,["Santa's Sleigh"] = 1.650000000218,["Cupid's Wings"] = 1.750000000648,['Flying Bee'] = 1.750000000163
                    }
                    local n = {
                        Waverider = {
                            Frame = 'WaveriderBoost', Remote = "Tools/Waverider/Boost"
                        },["Santa's Sleigh"] = {
                            Frame = 'SantasSleighPresent', Remote = 'Tools/SantasSleigh/DropPresent'
                        },["Cupid's Wings"] = {
                            Frame = 'CupidsWingsInvisibility', Remote = 'Tools/CupidsWings/Invisibility'
                        },['Flying Bee'] = {
                            Frame = 'FlyingBeeAttack', Remote = 'Tools/FlyingBee/Attack'
                        }
                    }
                    local o = {
                        ['Heart Balloon'] = true,["Coil Combo"] = true,['Gravity Coil'] = true,['Polarity Coil'] = true,['Candy Coils'] = true,['Christmas Coils'] = true
                    }
                    return function()
                        task.spawn(function()
                            local p = b 'Players'
                            local q = b 'RunService'
                            local r = b 'Workspace'
                            local s = b 'CollectionService'
                            local t = b 'UserInputService'
                            local u = b 'GuiService'
                            local v = b 'ReplicatedStorage'
                            while not p.LocalPlayer
                            do
                                task.wait()
                            end
                            local w = p.LocalPlayer
                            local function Body()
                                local x = w.Character
                                local y = x and (x:FindFirstChild 'HumanoidRootPart')
                                local z = x and x:FindFirstChildOfClass 'Humanoid'
                                return x, y, z
                            end
                            local function Fire(x, ...)
                                local y = c.Event(x)
                                if y then
                                    y:FireServer(...)
                                end
                            end
                            getgenv().SXE_GrappleRemote = function()
                                return c.Event(d)
                            end
                            getgenv().SXE_CloneTeleport = function()
                                for _, id in ipairs(fU)
                                do
                                    local ev = c.Event(id)
                                    if ev then
                                        ev:FireServer()
                                        return true
                                    end
                                end
                                return false
                            end
                            local x = {
                            }
                            local function Locked(y, z)
                                local A = os.clock()
                                if (x[y]or 0) > A then
                                    return true
                                end
                                x[y] = A + z
                                return false
                            end
                            local function Mouse()
                                local A = r.CurrentCamera
                                local B = t:GetMouseLocation()
                                local C = A:ViewportPointToRay(B.X, B.Y)
                                local D = RaycastParams.new()
                                local E = table.clone(s:GetTagged 'ExcludeFromRaycast')
                                if w.Character then
                                    table.insert(E, w.Character)
                                end
                                D.FilterDescendantsInstances = E
                                D.FilterType = Enum.RaycastFilterType.Exclude
                                local F = C.Direction * 1000
                                local G = r:Raycast(C.Origin, F, D)
                                if G then
                                    return G.Position, G.Instance
                                end
                                return C.Origin + F, nil
                            end
                            local function Nearest(y)
                                local z, A = Body()
                                if not A then
                                    return nil
                                end
                                local B, C = y
                                for D, E in p:GetPlayers()
                                do
                                    local F = E.Character
                                    local G = F and (F:FindFirstChild 'HumanoidRootPart')
                                    if E ~= w and G then
                                        local H =(A.Position - G.Position).Magnitude
                                        if B >= H then
                                            C, B = E, H
                                        end
                                    end
                                end
                                return C
                            end
                            local function Cast(y, z, A, B)
                                local C
                                local function Keep(D)
                                    if D and (not C or D.Distance < C.Distance) then
                                        C = D
                                    end
                                end
                                Keep(r:Blockcast(y, z, A, B))
                                Keep(r:Raycast(y.Position, A, B))
                                if (A * j).Magnitude > 0.001000000357 then
                                    local D = math.max(z.X, z.Y, z.Z)
                                    local E = A.Unit * D
                                    local F = r:Blockcast(y - E, z, A + E, B)
                                    if F then
                                        Keep{
                                            Instance = F.Instance, Position = F.Position, Normal = F.Normal, Distance = math.max(0, F.Distance - D)
                                        }
                                    end
                                end
                                return C
                            end
                            local function FlashParams()
                                local y = RaycastParams.new()
                                y.IgnoreWater = true
                                y.RespectCanCollide = true
                                y.CollisionGroup = 'Player'
                                local z = table.clone(s:GetTagged 'FlashTeleportIgnore')
                                for A, B in p:GetPlayers()
                                do
                                    if B.Character then
                                        table.insert(z, B.Character)
                                    end
                                end
                                y.FilterType = Enum.RaycastFilterType.Exclude
                                y.FilterDescendantsInstances = z
                                return y
                            end
                            local function FlashPlan()
                                local y = w.Character
                                local z = y and y.PrimaryPart
                                local A = y and y:FindFirstChildWhichIsA "Humanoid"
                                if not (z and A) then
                                    return nil, nil
                                end
                                local B = {
                                    RootCFrame = z.CFrame, RootSize = z.Size, HipHeight = A.HipHeight, CameraCFrame = r.CurrentCamera.CFrame, Distance = h
                                }
                                local C = FlashParams()
                                local D, E = B.RootSize, B.HipHeight
                                local F = B.RootCFrame * CFrame.new(0, -(E + D.Y * 0.500000000273), 0)
                                local G = B.CameraCFrame * CFrame.fromOrientation(math.rad(15), 0, 0)
                                local H = CFrame.lookAlong(F.Position, G.LookVector)
                                local I = H * CFrame.new(0, 0, - h)
                                local J = - math.huge
                                local K = math.sqrt(D.X ^ 2 + D.Z ^ 2)
                                local L = Vector3.new(K, E + D.Y, K)
                                local M = CFrame.new(0, L.Y * 0.500000000373, 0)
                                local function Consider(N)
                                    local O =((H.Position - N.Position) * j).Magnitude
                                    if J < O then
                                        J, I = O, N
                                    end
                                end
                                local N = H * CFrame.new(0, 0, - h)
                                local O = N.Position - H.Position
                                local P = Cast(H * M, L, O, C)
                                if P then
                                    Consider(CFrame.new(H.Position + O.Unit * P.Distance) * N.Rotation)
                                    for Q, R in {
                                        L.Y * 0.250000000773, L.Y * 0.500000000434, L.Y, L.Y * 1.250000000112, L.Y * 1.500000000115, L.Y * 2, 0.500000000679, 1, 2.500000000214, 5
                                    }
                                    do
                                        local S = H
                                        for T, U in {
                                            CFrame.new(0, R, 0), CFrame.new(0, 0, - h), CFrame.new(0, - R, 0)
                                        }
                                        do
                                            local V = S * U
                                            local W = V.Position - S.Position
                                            local X = Cast(S * M, L, W, C)
                                            S = if X then
                                                CFrame.new(S.Position + W.Unit * X.Distance) * V.Rotation
                                            else
                                                V
                                            end
                                            Consider(S)
                                        end
                                    else
                                        Consider(N)
                                    end
                                    local Q, R = I:ToOrientation()
                                    return B, {
                                        CFrame = CFrame.new(I.Position) * CFrame.fromOrientation(0, R, 0), Valid = math.max(i, K) <= J
                                    }
                                end
                                local function Cooling(y)
                                    local z = y:GetAttribute 'CooldownUntil'
                                    return type(z) == "number" and r:GetServerTimeNow() < z
                                end
                                local function Flash(y)
                                    local z, A, B = Body()
                                    if not (A and B) or B.Health <= 0 or A.Anchored or w:GetAttribute 'Stealing' or Cooling(y) then
                                        return
                                    end
                                    local C = w:GetAttribute 'RagdollEndTime'
                                    if type(C) == "number" and r:GetServerTimeNow() < C then
                                        return
                                    end
                                    local D, E = FlashPlan()
                                    local F = c.Function(g)
                                    if D and E and E.Valid and F and not Locked('Flash', 0.300000000807) then
                                        task.spawn(function()
                                            F:InvokeServer(D, E)
                                        end
                                        )
                                    end
                                end
                                local function Plain()
                                    Fire 'UseItem'
                                end
                                local function AtMouse()
                                    local y = Mouse()
                                    Fire('UseItem', y)
                                end
                                local function AtTarget()
                                    Fire("UseItem", Mouse())
                                end
                                local function WithHandle(y)
                                    local z = Mouse()
                                    Fire("UseItem", z, y:FindFirstChild 'Handle')
                                end
                                local function Within(y)
                                    return function()
                                        Fire("UseItem", Nearest(y))
                                    end
                                end
                                local function Spaced(y, z)
                                    return function()
                                        if not Locked(y, z) then
                                            Fire 'UseItem'
                                        end
                                    end
                                end
                                local function Ground()
                                    local y = Mouse()
                                    local z = RaycastParams.new()
                                    local A = {
                                    }
                                    for B, C in p:GetPlayers()
                                    do
                                        if C.Character then
                                            table.insert(A, C.Character)
                                        end
                                    end
                                    z.FilterType = Enum.RaycastFilterType.Exclude
                                    z.FilterDescendantsInstances = A
                                    local B = r:Raycast(y + Vector3.new(0, 5, 0), Vector3.new(0, - 50, 0), z)
                                    return if B then
                                        B.Position + Vector3.new(0, 0.020000000754, 0)
                                    else
                                        y
                                    end
                                    local function Blackhole()
                                        local y = r.CurrentCamera
                                        local z = Mouse()
                                        local A = z - y.CFrame.Position
                                        if A.Magnitude < 0.001000000675 then
                                            return
                                        end
                                        local B = y.ViewportSize * 0.500000000757
                                        local C = t:GetMouseLocation() - u:GetGuiInset()
                                        local D = C - B
                                        Fire('UseItem', A.Unit, math.clamp(D.Magnitude / math.min(B.X, B.Y), 0, 1))
                                    end
                                    local function Plunge(y, z)
                                        return function()
                                            if w:GetAttribute 'Stealing' then
                                                return
                                            end
                                            local A, B = Mouse()
                                            local C, D = Body()
                                            if not (B and D) then
                                                return
                                            end
                                            local E = A - D.Position
                                            local F = E.Magnitude
                                            if F < 10 or 50 < F or Locked(z, 15) then
                                                return
                                            end
                                            Fire('UseItem', F / 120, A, B)
                                            local G = B:FindFirstAncestorOfClass "Model"
                                            if not y or (G and p:GetPlayerFromCharacter(G)) then
                                                return
                                            end
                                            local H = Instance.new 'BodyVelocity'
                                            H.Name = 'FlightPower'
                                            H.MaxForce = Vector3.one * math.huge
                                            H.Velocity = E.Unit * 100
                                            H.P = 2000
                                            H.Parent = D
                                            local I
                                            I = w:GetAttributeChangedSignal "Stealing":Connect(function()
                                                if w:GetAttribute 'Stealing' then
                                                    I:Disconnect()
                                                    H:Destroy()
                                                end
                                            end
                                            )
                                            task.delay(F / 120, function()
                                                I:Disconnect()
                                                H:Destroy()
                                            end
                                            )
                                        end
                                    end
                                    local y =(setmetatable({}, {__mode = 'k'}))
                                    local z = {
                                        ["Paintball Gun"] = AtMouse,['Web Slinger'] = AtTarget,['Laser Cape'] = AtTarget,['Lava Blaster'] = AtTarget,["Jelly Gun"] = WithHandle,['Pumpkin Launcher'] = WithHandle,['Bee Launcher'] = Within(30),["Confetti Cannon"] = Within(30), Heatseeker = Within(40),['Body Swap Potion'] = Within(50),['Fire Extinguisher'] = Within(20), Trap = Spaced('Trap', 2),['Lotus Trap'] = Spaced('Trap', 2),['Taser Gun'] = function()
                                            if not Locked('Taser', 5) then
                                                local z, A = Mouse()
                                                Fire("UseItem", A)
                                            end
                                        end
                                        ,['Radioactive Airstrike'] = function()
                                            Fire('UseItem', Ground())
                                        end
                                        ,["Blackhole Bomb"] = Blackhole,['Tripple Plungers'] = Plunge(true, 'Plungers'),['Sabuk Bepak'] = Plunge(false, "Sabuk"),['Ice Staff'] = function()
                                            local z = c.Function 'UseItem'
                                            if z then
                                                task.spawn(pcall, z.InvokeServer, z)
                                            end
                                        end
                                        ,['Flash Teleport'] = Flash, Slingshot = function(z)
                                            if not Locked('Slingshot', 10) then
                                                y[z] = os.clock()
                                            end
                                        end
                                    }
                                    for A, B in {
                                        'Invisibility Cloak', 'Megaphone', 'Microbe Launcher', 'All Seeing Sentry', 'Subspace Mine', 'Remote Mine', 'BeeHive', 'Poisioned Phoenix', 'Phoenix Pet', "Cake Trap", 'Candy Sentry', 'Dart Trap', 'Flashbang', 'Boogie Bomb', 'Skeleton Bomb', 'Zombie Grip Bomb', 'Candy Bomb', 'Donut Teleport', 'Victrola', 'Sound Horeg', 'Decoy Deploy', 'Holo Decoy', 'Magnet', 'Shield Remote', 'Rage Table', "Demon's Head", "Medusa's Head", 'Dark Spellbook Of The Forgotten', 'Agarrini Shovel'
                                    }
                                    do
                                        z[B] = Plain
                                    end
                                    z['Quantum Cloner'] = function()
                                        local ev = nil
                                        for _, id in ipairs(eU)
                                        do
                                            ev = c.Event(id)
                                            if ev then
                                                break
                                            end
                                        end
                                        if ev then
                                            ev:FireServer()
                                            getgenv().__SXE_CloneFiredAt = os.clock()
                                        end
                                    end
                                    for A, B in {
                                        'Candycane Bow', 'Zombie Blaster', 'Christmas Launcher', 'Wormhole Tunneler', 'Summer Soaker', 'Gravity Gun', 'Hunter Crossbow', 'Sandal Jepit', 'Candy Launcher', 'Snowball', 'Freeze Ray', 'Snowball Cannon', 'BlowDryer', "Super-GLS33"
                                    }
                                    do
                                        z[B] = AtMouse
                                    end
                                    local A = {
                                        Slingshot = function(A)
                                            local B = y[A]
                                            if not B then
                                                return
                                            end
                                            y[A] = nil
                                            local C, D = Mouse()
                                            Fire('UseItem', os.clock() -(B), C, D)
                                        end
                                    }
                                    local B
                                    local function Frame(C)
                                        if not (B and B.Parent) then
                                            local D = w:FindFirstChildOfClass "PlayerGui"
                                            B = D and D:FindFirstChild 'ToolsFrames'
                                            local E = v:FindFirstChild 'ReplicatedGui'
                                            local F = E and E:FindFirstChild "ToolsFrames"
                                            if D and not B and F then
                                                local G = F:Clone()
                                                G.Parent = D
                                                B = G
                                            end
                                        end
                                        return if B then
                                            (B:FindFirstChild(C))
                                        else
                                            nil
                                        end
                                        local C
                                        local D = {
                                        }
                                        local function Fly(E, F)
                                            local G, H, I = Body()
                                            if not (H and I) or C then
                                                return
                                            end
                                            local J =(H:FindFirstChild "FlightSpin")
                                            local K =(H:FindFirstChild 'FlightPower')
                                            local L =(H:FindFirstChild 'FlightHold')
                                            if not (J and K and L) then
                                                return
                                            end
                                            C = E
                                            local M = n[E.Name]
                                            local N = if M then
                                                Frame(M.Frame)
                                            else
                                                nil
                                                if N then
                                                    N.Visible = true
                                                end
                                                local O = I.WalkSpeed
                                                I.WalkSpeed = 0
                                                I.PlatformStand = true
                                                I.AutoRotate = false
                                                local P = I:GetPropertyChangedSignal 'Jump':Connect(function()
                                                    I.Jump = false
                                                end
                                                )
                                                H.AssemblyLinearVelocity = Vector3.zero
                                                H.AssemblyAngularVelocity = Vector3.zero
                                                while C == E and E.Parent == w.Character and J.Parent and K.Parent and L.Parent and I.Health > 0
                                                do
                                                    local Q = tonumber(E:GetAttribute 'FlightSpeed') or 60 *(tonumber(E:GetAttribute 'SpeedMultiplier') or F)
                                                    local R = r.CurrentCamera.CFrame
                                                    local S = R:VectorToWorldSpace(Vector3.new(0, 0, - 1))
                                                    local T = R:VectorToWorldSpace(Vector3.new(- 1, 0, 0))
                                                    local U = CFrame.new(Vector3.zero, R.LookVector * j):VectorToObjectSpace(I.MoveDirection)
                                                    local V = S * Q * - U.Z + T * Q *(0.6666666666666666) * - U.X
                                                    J.CFrame = CFrame.new(Vector3.zero, if V.Magnitude > 1 then V.Unit else S)
                                                    if V.Magnitude < 1 then
                                                        L.MaxForce = Vector3.new(L.P, L.P, L.P)
                                                        K.MaxForce = Vector3.zero
                                                        L.Position = H.Position
                                                    else
                                                        L.MaxForce = Vector3.zero
                                                        K.MaxForce = Vector3.new(K.P, K.P, K.P) * 100
                                                    end
                                                    K.Velocity = V
                                                    q.Heartbeat:Wait()
                                                end
                                                P:Disconnect()
                                                if N then
                                                    N.Visible = false
                                                end
                                                if C == E then
                                                    C = nil
                                                end
                                                if I.Health > 0 and H.Parent then
                                                    H.AssemblyLinearVelocity = Vector3.zero
                                                    H.AssemblyAngularVelocity = Vector3.zero
                                                    I.WalkSpeed = O
                                                    I.PlatformStand = false
                                                    I.AutoRotate = true
                                                    I:ChangeState(Enum.HumanoidStateType.Freefall)
                                                end
                                            end
                                            local function Animate(E, F)
                                                local G, H, I = Body()
                                                if not I or type(F) ~= "table" or typeof(F.Animation) ~= 'Instance' then
                                                    return
                                                end
                                                local J = F.Animation
                                                local K = D[J]
                                                if K then
                                                    K:Stop()
                                                    D[J] = nil
                                                end
                                                if 'PlayAnimation' == E then
                                                    local L = I:LoadAnimation(J)
                                                    D[J] = L
                                                    L:Play(F.FadeTime, F.Weight, F.Speed)
                                                end
                                            end
                                            local E
                                            local F
                                            local function Preview(H, I)
                                                if F then
                                                    F:Disconnect()
                                                    F = nil
                                                end
                                                if E then
                                                    E:Destroy()
                                                    E = nil
                                                end
                                                if not H or not I then
                                                    return
                                                end
                                                local J = v:FindFirstChild "Assets"
                                                local K = J and J:FindFirstChild 'Tools'
                                                local L = K and K:FindFirstChild 'Flash Teleport'
                                                local M = L and L:FindFirstChild 'Ghost'
                                                if not (M and M:IsA 'Model') then
                                                    return
                                                end
                                                local N = M:Clone()
                                                E = N
                                                F = q.RenderStepped:Connect(function()
                                                    N.Parent = if Cooling(I) then
                                                        nil
                                                    else
                                                        r
                                                        local O, P = FlashPlan()
                                                        if not P then
                                                            return
                                                        end
                                                        N:PivotTo(P.CFrame)
                                                        local Q = if P.Valid then
                                                            Color3.fromRGB(0, 200, 254)
                                                        else
                                                            Color3.fromRGB(255, 0, 0)
                                                            for R, S in N:GetDescendants()
                                                            do
                                                                if S:IsA 'BasePart' then
                                                                    S.Color = Q
                                                                end
                                                            end
                                                        end
                                                        )
                                                    end
                                                    local function Float(H)
                                                        local I = H:FindFirstChild 'Handle'
                                                        local J = H.Name == 'Heart Balloon' and I ~= nil and I:IsA 'BasePart' and I.Transparency == 1
                                                        r.Gravity = if H.Parent == w.Character and not J then
                                                            k
                                                        else
                                                            l
                                                        end
                                                        local H =(setmetatable({}, {__mode = 'k'}))
                                                        local function Wire(I)
                                                            if not I:IsA 'Tool' or H[I]then
                                                                return
                                                            end
                                                            H[I] = true
                                                            local J = z[I.Name]
                                                            if J then
                                                                I.Activated:Connect(function()
                                                                    J(I)
                                                                end
                                                                )
                                                            end
                                                            local K = A[I.Name]
                                                            if K then
                                                                I.Deactivated:Connect(function()
                                                                    K(I)
                                                                end
                                                                )
                                                            end
                                                            local L = I:FindFirstChild 'ClientControl'
                                                            if L and L:IsA "RemoteFunction" then
                                                                L.OnClientInvoke = function(M, N)
                                                                    if M == 'PlayAnimation' or M == 'StopAnimation' then
                                                                        Animate(M, N)
                                                                    elseif 'PlaySound' == M and typeof(N) == 'Instance' and N:IsA 'Sound' then
                                                                        N:Play()
                                                                    elseif 'StopSound' == M and typeof(N) == 'Instance' and N:IsA 'Sound' then
                                                                        N:Stop()
                                                                    end
                                                                end
                                                            end
                                                            if o[I.Name]then
                                                                local M = I:FindFirstChild 'Handle'
                                                                if M and M:IsA 'BasePart' then
                                                                    M:GetPropertyChangedSignal 'Transparency':Connect(function()
                                                                        if I.Parent == w.Character then
                                                                            Float(I)
                                                                        end
                                                                    end
                                                                    )
                                                                end
                                                            end
                                                            local M = m[I.Name]
                                                            local N
                                                            I.Equipped:Connect(function()
                                                                if I.Name == "Flash Teleport" then
                                                                    Preview(true, I)
                                                                end
                                                                if o[I.Name]then
                                                                    Float(I)
                                                                end
                                                                if M then
                                                                    local O, P = Body()
                                                                    if P then
                                                                        N = P.ChildAdded:Connect(function(Q)
                                                                            if Q.Name == "FlightHold" then
                                                                                task.defer(Fly, I, M)
                                                                            end
                                                                        end
                                                                        )
                                                                        if P:FindFirstChild "FlightHold" then
                                                                            task.defer(Fly, I, M)
                                                                        end
                                                                    end
                                                                end
                                                            end
                                                            )
                                                            I.Unequipped:Connect(function()
                                                                if I.Name == 'Flash Teleport' then
                                                                    Preview(false)
                                                                elseif I.Name == 'Quantum Cloner' then
                                                                    local O = Frame 'QuantumCloner'
                                                                    if O then
                                                                        O.Visible = false
                                                                    end
                                                                elseif I.Name == "Slingshot" then
                                                                    y[I] = nil
                                                                end
                                                                if o[I.Name]then
                                                                    r.Gravity = l
                                                                end
                                                                if N then
                                                                    N:Disconnect()
                                                                    N = nil
                                                                end
                                                                if C == I then
                                                                    C = nil
                                                                end
                                                                for O, P in D
                                                                do
                                                                    P:Stop()
                                                                    D[O] = nil
                                                                end
                                                            end
                                                            )
                                                        end
                                                        local I = {
                                                        }
                                                        local function Hook(J, K)
                                                            if J and J:IsA "GuiButton" and not I[J]then
                                                                I[J] = true
                                                                J.Activated:Connect(K)
                                                            end
                                                        end
                                                        local function Buttons()
                                                            local J = Frame "QuantumCloner"
                                                            Hook(J and J:FindFirstChild 'TeleportToClone', function()
                                                                if not Locked('CloneTeleport', 5) then
                                                                    local ev = nil
                                                                    for _, id in ipairs(fU)
                                                                    do
                                                                        ev = c.Event(id)
                                                                        if ev then
                                                                            break
                                                                        end
                                                                    end
                                                                    if ev then
                                                                        ev:FireServer()
                                                                    end
                                                                end
                                                            end
                                                            )
                                                            for K, L in n
                                                            do
                                                                local M = Frame(L.Frame)
                                                                Hook(M and M:FindFirstChild 'Activate', function()
                                                                    if K == 'Flying Bee' then
                                                                        local N = C
                                                                        local O = Nearest(tonumber(N and N:GetAttribute 'AbilityRange') or 30)
                                                                        if O then
                                                                            Fire(L.Remote, O)
                                                                        end
                                                                    else
                                                                        Fire(L.Remote)
                                                                    end
                                                                end
                                                                )
                                                            end
                                                        end
                                                        for J, K in {
                                                            d
                                                        }
                                                        do
                                                            task.spawn(function()
                                                                while not getgenv().__SXE_SyncQueued
                                                                do
                                                                    task.wait()
                                                                end
                                                                while not c.Event(K)
                                                                do
                                                                    task.wait(0.5)
                                                                end
                                                            end
                                                            )
                                                        end
                                                        task.spawn(function()
                                                            local J = c.Event "Tools/Cooldown"
                                                            while not J
                                                            do
                                                                task.wait(0.500000000308)
                                                                J = c.Event 'Tools/Cooldown'
                                                            end
                                                            local K = {
                                                            }
                                                            local L = J
                                                            L.OnClientEvent:Connect(function(M, N)
                                                                if typeof(M) ~= "Instance" or type(N) ~= 'number' then
                                                                    return
                                                                end
                                                                local O = K[M.Name]
                                                                if O and coroutine.status(O) ~= "dead" then
                                                                    task.cancel(O)
                                                                end
                                                                local P = os.clock()
                                                                K[M.Name] = task.spawn(function()
                                                                    while true
                                                                    do
                                                                        local Q = N -(os.clock() - P)
                                                                        if Q <= 0 then
                                                                            break
                                                                        end
                                                                        M:SetAttribute('CooldownTime', Q)
                                                                        task.wait(0.050000000102)
                                                                    end
                                                                    M:SetAttribute("CooldownTime", nil)
                                                                    K[M.Name] = nil
                                                                end
                                                                )
                                                            end
                                                            )
                                                        end
                                                        )
                                                        while true
                                                        do
                                                            for J, K in {
                                                                w:FindFirstChildOfClass 'Backpack', w.Character
                                                            }
                                                            do
                                                                if K then
                                                                    for L, M in K:GetChildren()
                                                                    do
                                                                        Wire(M)
                                                                    end
                                                                end
                                                            end
                                                            Buttons()
                                                            local J = w.Character and w.Character:FindFirstChildOfClass 'Tool'
                                                            local K = Frame 'QuantumCloner'
                                                            if K and J and J.Name == 'Quantum Cloner' then
                                                                K.Visible = r:FindFirstChild(w.UserId .. '_Clone') ~= nil
                                                            end
                                                            task.wait(0.200000000208)
                                                        end
                                                    end
                                                    )
                                                end
                                                end function a.i()
                                                    local b = a.cache.i
                                                    if not b then
                                                        b = {
                                                            c = __modImpl()
                                                        }
                                                        a.cache.i = b
                                                    end
                                                    return b.c
                                                end
                                                end do local function __modImpl()
                                                    local aa = a.a()
                                                    local ab = a.e()
                                                    local HOLD = {
                                                        {
                                                            {
                                                                '1ed7605d-4b04-480c-9b4e-4a7e53edddee'
                                                            }, {
                                                                {
                                                                    79, '94fa9dee-cfa2-4cc2-ac2a-0659e5169fac'
                                                                }, {
                                                                    79, '173cd914-bfdd-4c77-80bc-86864bd1ecb4'
                                                                }
                                                            }
                                                        }
                                                    }
                                                    local TRIG = {
                                                        {
                                                            {
                                                                'd9ef10cb-f04f-4015-9480-bab7bddf55a3'
                                                            }, {
                                                                {
                                                                    141, '859270da-f6e7-4110-af2e-4c58fa259c75'
                                                                }, {
                                                                    141, 'b231811b-fa22-4265-81fe-424ea71ddb92'
                                                                }
                                                            }
                                                        }
                                                    }
                                                    local function Fire(d, ...)
                                                        local i = d[1]
                                                        local j = nil
                                                        for _, id in ipairs(i[1])
                                                        do
                                                            j = ab.Event(id)
                                                            if j then
                                                                break
                                                            end
                                                        end
                                                        if not j then
                                                            return
                                                        end
                                                        local k = workspace:GetServerTimeNow()
                                                        for l, m in i[2]
                                                        do
                                                            j:FireServer(k + m[1], m[2], ...)
                                                        end
                                                    end
                                                    return function(d, e)
                                                        task.spawn(function()
                                                            local f = aa 'Players'
                                                            local g = aa 'Workspace'
                                                            while not f.LocalPlayer
                                                            do
                                                                task.wait()
                                                            end
                                                            local h = f.LocalPlayer
                                                            local i = {
                                                            }
                                                            local function Prompt(j, k, l)
                                                                local m = i[j]
                                                                if m and m.Parent == j then
                                                                    return m
                                                                end
                                                                local n = j:FindFirstChild 'Steal'
                                                                if n and n:IsA 'ProximityPrompt' then
                                                                    i[j] = n
                                                                    return n
                                                                end
                                                                local o = Instance.new 'ProximityPrompt'
                                                                o.Name = 'Steal'
                                                                o.ActionText = 'Steal'
                                                                o.HoldDuration = 1.6
                                                                o.MaxActivationDistance = 10
                                                                o.RequiresLineOfSight = false
                                                                o.KeyboardKeyCode = Enum.KeyCode.E
                                                                o.PromptButtonHoldBegan:Connect(function()
                                                                    Fire(HOLD)
                                                                end
                                                                )
                                                                o.Triggered:Connect(function()
                                                                    Fire(TRIG, k, l)
                                                                end
                                                                )
                                                                o.Parent = j
                                                                i[j] = o
                                                                return o
                                                            end
                                                            local function Refresh(j)
                                                                local k = d[j.Name]
                                                                local l = k and k.Owner
                                                                local m = k and k.AnimalList
                                                                local n = h:GetAttribute 'IsTrading' == true or h:GetAttribute 'IsDuelSelecting' == true
                                                                local o = nil ~= l and l ~= h and type(m) == 'table'
                                                                local p = j:FindFirstChild 'AnimalPodiums'
                                                                local q = if p then
                                                                    p:GetChildren()
                                                                else
                                                                    {
                                                                    }
                                                                    for r, s in q
                                                                    do
                                                                        local t = tonumber(s.Name)
                                                                        local u = s:FindFirstChild 'Base'
                                                                        local v = u and u:FindFirstChild 'Spawn'
                                                                        local w = v and v:FindFirstChild 'PromptAttachment'
                                                                        if t and w then
                                                                            local x = if o then
                                                                                m[t]
                                                                            else
                                                                                nil
                                                                                local y = type(x) == 'table' and not n and (not x.Steal or x.Steal == "FuseMachine") and not (type(x.Machine) == 'table' and x.Machine.Active)
                                                                                if o or i[w]then
                                                                                    local z = Prompt(w, j.Name, t)
                                                                                    z.Enabled = y
                                                                                    z.ObjectText = if type(x) == "table" then
                                                                                        tostring(x.Index)
                                                                                    else
                                                                                        ''
                                                                                end
                                                                            end
                                                                        end
                                                                        local j = {
                                                                        }
                                                                        local function Queue(k)
                                                                            if j[k]then
                                                                                return
                                                                            end
                                                                            j[k] = true
                                                                            task.defer(function()
                                                                                j[k] = nil
                                                                                Refresh(k)
                                                                            end
                                                                            )
                                                                        end
                                                                        e(function(k)
                                                                            local l = g:FindFirstChild 'Plots'
                                                                            local m = l and l:FindFirstChild(k)
                                                                            if m then
                                                                                Queue(m)
                                                                            end
                                                                        end
                                                                        )
                                                                        g.DescendantAdded:Connect(function(k)
                                                                            if k.Name ~= 'PromptAttachment' then
                                                                                return
                                                                            end
                                                                            local l = k:FindFirstAncestor "AnimalPodiums"
                                                                            local m = l and l.Parent
                                                                            if m and m.Parent and m.Parent.Name == 'Plots' then
                                                                                Queue(m)
                                                                            end
                                                                        end
                                                                        )
                                                                    end
                                                                    )
                                                                end
                                                            end
                                                            function a.m()
                                                                local aa = a.cache.m
                                                                if not aa then
                                                                    aa = {
                                                                        c = __modImpl()
                                                                    }
                                                                    a.cache.m = aa
                                                                end
                                                                return aa.c
                                                            end
                                                        end
                                                        do local function __modImpl()
                                                            local aa = a.a()
                                                            local ab = a.e()
                                                            local DEL = {
                                                                {
                                                                    {
                                                                        '27fbfdfb-0a0b-4a1a-8a13-c28adb3bf143'
                                                                    }, 'ac28d486-82cf-438e-9bc3-566ef66cc4ce'
                                                                }
                                                            }
                                                            local b = Vector3.new(4, 4, 2)
                                                            local c = 0.050000000617
                                                            local d = [[%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x]]
                                                            return function(e)
                                                                task.spawn(function()
                                                                    for r, s in DEL
                                                                    do
                                                                        for _, id in ipairs(s[1])
                                                                        do
                                                                            task.spawn(ab.Event, id)
                                                                        end
                                                                    end
                                                                end
                                                                )
                                                                task.spawn(function()
                                                                    local f = aa 'Players'
                                                                    local g = aa 'CollectionService'
                                                                    local h = aa 'Workspace'
                                                                    local i = aa 'RunService'
                                                                    local j
                                                                    local l = OverlapParams.new()
                                                                    l.FilterType = Enum.RaycastFilterType.Include
                                                                    l.MaxParts = 1
                                                                    local m = 0
                                                                    i.Heartbeat:Connect(function()
                                                                        local n = f.LocalPlayer
                                                                        local o = n and n.Character
                                                                        if not (n and o and n:GetAttribute 'Stealing') or os.clock() - m < c then
                                                                            return
                                                                        end
                                                                        local p
                                                                        local q = h:FindFirstChild 'Plots'
                                                                        for r, s in e
                                                                        do
                                                                            if s.Owner == n then
                                                                                p = q and q:FindFirstChild(r)
                                                                                for t, u in if type(s.AnimalList) == 'table' then
                                                                                    s.AnimalList
                                                                                else
                                                                                    {
                                                                                    }
                                                                                    do
                                                                                        if type(u) == 'table' and u.Steal == n.UserId then
                                                                                            return
                                                                                        end
                                                                                    end
                                                                                end
                                                                            end
                                                                            if not p then
                                                                                return
                                                                            end
                                                                            if p ~= j or#l.FilterDescendantsInstances == 0 then
                                                                                j = p
                                                                                local r = {
                                                                                }
                                                                                for s, t in g:GetTagged 'PlotDeliveryHitbox'
                                                                                do
                                                                                    if t:IsA 'BasePart' and t:IsDescendantOf(p) then
                                                                                        r[#r + 1] = t
                                                                                    end
                                                                                end
                                                                                l.FilterDescendantsInstances = r
                                                                            end
                                                                            if#h:GetPartBoundsInBox(CFrame.new(o:GetPivot().Position), b, l) > 0 then
                                                                                for r, s in DEL
                                                                                do
                                                                                    local t = nil
                                                                                    for _, id in ipairs(s[1])
                                                                                    do
                                                                                        t = ab.Event(id)
                                                                                        if t then
                                                                                            break
                                                                                        end
                                                                                    end
                                                                                    if t then
                                                                                        m = os.clock()
                                                                                        t:FireServer(s[2])
                                                                                        t:FireServer(s[2])
                                                                                        break
                                                                                    end
                                                                                end
                                                                            end
                                                                        end
                                                                        )
                                                                    end
                                                                    )
                                                                end
                                                                end function a.q()
                                                                    local aa = a.cache.q
                                                                    if not aa then
                                                                        aa = {
                                                                            c = __modImpl()
                                                                        }
                                                                        a.cache.q = aa
                                                                    end
                                                                    return aa.c
                                                                end
                                                                end do local function __modImpl()
                                                                    local aa = a.a()
                                                                    local ab = a.e()
                                                                    return function()
                                                                        task.spawn(function()
                                                                            local ac = aa 'Players'
                                                                            while not ac.LocalPlayer
                                                                            do
                                                                                task.wait()
                                                                            end
                                                                            local ad = ac.LocalPlayer
                                                                            local function Report(b)
                                                                                local c = ab.Event 'Tools/Cooldown'
                                                                                for d = 1, 50
                                                                                do
                                                                                    if c then
                                                                                        break
                                                                                    end
                                                                                    task.wait(0.200000000743)
                                                                                    c = ab.Event 'Tools/Cooldown'
                                                                                end
                                                                                if c and b.Parent and b.WalkSpeed > 0 then
                                                                                    c:FireServer(string.pack("<ff", b.WalkSpeed, b.WalkSpeed))
                                                                                end
                                                                            end
                                                                            local function Bind(b)
                                                                                local c = b:WaitForChild('Humanoid', 10)
                                                                                if not (c and c:IsA "Humanoid") then
                                                                                    return
                                                                                end
                                                                                local d = c
                                                                                Report(d)
                                                                                d:GetPropertyChangedSignal 'WalkSpeed':Connect(function()
                                                                                    Report(d)
                                                                                end
                                                                                )
                                                                            end
                                                                            ad.CharacterAdded:Connect(Bind)
                                                                            if ad.Character then
                                                                                task.spawn(Bind, ad.Character)
                                                                            end
                                                                        end
                                                                        )
                                                                    end
                                                                end
                                                                function a.r()
                                                                    local aa = a.cache.r
                                                                    if not aa then
                                                                        aa = {
                                                                            c = __modImpl()
                                                                        }
                                                                        a.cache.r = aa
                                                                    end
                                                                    return aa.c
                                                                end
                                                                end do local function __modImpl()
                                                                    local aa = a.a()
                                                                    return function()
                                                                        task.spawn(function()
                                                                            local ab = aa 'ReplicatedStorage'
                                                                            local ac = ab:WaitForChild "Packages":WaitForChild 'ReplicatorClient'
                                                                            local ad = require(ac)
                                                                            ad.init()
                                                                        end
                                                                        )
                                                                        task.spawn(function()
                                                                            local RS = aa 'ReplicatedStorage'
                                                                            local ok, Ping = pcall(function()
                                                                                return RS:WaitForChild('UserGenerated', 30):WaitForChild('Analytics', 30):WaitForChild('ClientKit', 30):WaitForChild('Ping', 30)
                                                                            end
                                                                            )
                                                                            if not (ok and Ping) then
                                                                                return
                                                                            end
                                                                            local n = 0
                                                                            local acc = 0
                                                                            local ws = aa 'Workspace'
                                                                            local function Send()
                                                                                n += 1
                                                                                pcall(Ping.FireServer, Ping, n, ws:GetServerTimeNow())
                                                                            end
                                                                            Send()
                                                                            aa 'RunService'.Heartbeat:Connect(function(dt)
                                                                                acc += dt
                                                                                if acc < 1 then
                                                                                    return
                                                                                end
                                                                                acc%=1
                                                                                Send()
                                                                            end
                                                                            )
                                                                        end
                                                                        )
                                                                    end
                                                                end
                                                                function a.u()
                                                                    local aa = a.cache.u
                                                                    if not aa then
                                                                        aa = {
                                                                            c = __modImpl()
                                                                        }
                                                                        a.cache.u = aa
                                                                    end
                                                                    return aa.c
                                                                end
                                                                end end local ab = {[109983668079237] = true,[96342491571673] = true,[123923334828954] = true,[120148879522453] = true,[132789240423707] = true}while game.PlaceId == 0 do task.wait() end if not ab[game.PlaceId]then return end local ac = a.a() local ad = a.b() local c = a.f() local d = a.g() local e = a.h() local f = a.i() local i = a.m() local m = a.q() local n = a.r() local q = a.u() local r =(setmetatable({}, {__mode = "k"})) local s = {Synchronizer = true, SynchronizerDead = true}local function Silenced(t)
                                                                    local u = t
                                                                    while u and u.Parent
                                                                    do
                                                                        if s[u.Name]and u.Parent.Name == "Packages" then
                                                                            return true
                                                                        end
                                                                        u = u.Parent
                                                                    end
                                                                    return false
                                                                end
                                                                local t local function Gut(u)
                                                                    r[u] = true
                                                                    local v = u.Name
                                                                    u.Name = v .. 'Dead'
                                                                    local w = Instance.new 'Folder'
                                                                    w.Name = v
                                                                    w.Parent = u.Parent
                                                                    local function Forward(x)
                                                                        task.defer(function()
                                                                            if r[x]then
                                                                                return
                                                                            end
                                                                            if pcall(function()
                                                                                x.Parent = w
                                                                            end
                                                                            ) then
                                                                                t(x)
                                                                            end
                                                                        end
                                                                        )
                                                                    end
                                                                    u.ChildAdded:Connect(Forward)
                                                                    for x, y in u:GetChildren()
                                                                    do
                                                                        Forward(y)
                                                                    end
                                                                    task.defer(function()
                                                                        u.Parent = nil
                                                                    end
                                                                    )
                                                                end
                                                                local u = {EventController = 'Controllers', Sounds = 'ReplicatedStorage', Events = 'Workspace', PlayWaveEvents = 'ReplicatedStorage'}local ws = {AdventCalendar = true, BrosMachine = true, StPatricksPot = true, LosTraders = true, Baolidget = true, FuseMachine = true, RNGMachine = true, Shop = true, RobuxShop = true, Beehive = true, JumpLTMMachine = true, HackerSpinWheel = true, Sounds = true, EventBoard = true, TradePlazaPortal = true}local v = {Script = true, LocalScript = true}local w = {Folder = true, ModuleScript = true}local x = {StarterScript = true}t = function(y)
                                                                    if ws[y.Name]and y.Parent == workspace then
                                                                        y:Destroy()
                                                                        return
                                                                    end
                                                                    local z = y.ClassName
                                                                    if 'CoreScript' == z then
                                                                        if not x[y.Name]then
                                                                            pcall(function()
                                                                                (y).Enabled = false
                                                                            end
                                                                            )
                                                                        end
                                                                        return
                                                                    end
                                                                    if v[z]then
                                                                        if y.Name == 'LocalScript  ' then
                                                                            return
                                                                        end
                                                                        pcall(function()
                                                                            (y).Enabled = false
                                                                        end
                                                                        )
                                                                        return
                                                                    end
                                                                    if not w[z]then
                                                                        return
                                                                    end
                                                                    local A = u[y.Name]
                                                                    local B = A and y.Parent
                                                                    if B and (B.Name == A or B.ClassName == A) then
                                                                        task.defer(y.Destroy, y)
                                                                        return
                                                                    end
                                                                    if 'ModuleScript' == z and not r[y]and Silenced(y) then
                                                                        Gut(y)
                                                                    end
                                                                end
                                                                game.DescendantAdded:Connect(t) local y = {RobloxReplicatedStorage = true, CoreGui = true, CorePackages = true}local z = 0 for A, B in game:GetChildren() do local C, D = pcall(function()
                                                                    return B.ClassName
                                                                end
                                                                ) if C and not y[D]then local E, F = pcall(B.GetDescendants, B) local H = if E then F else {}for I, J in H do t(J) end z += #H end end local A = game:FindFirstChildOfClass 'CoreGui' local C = A and A:FindFirstChild "RobloxGui" local D = if C then C:GetChildren() else {}for E, F in D do if F.ClassName == 'CoreScript' then t(F) end end local E = {ClientPacketHealthyAllocationPercent = '100', ClientPacketMinMicroseconds = '0', MaxProcessPacketsStepsPerCyclic = '50', MaxProcessPacketsJobScaling = '100', MaxProcessPacketsStepsAccumulated = '150', ClientPacketMaxFrameMicroseconds = '200000', ClientPacketHealthyMsPerSecondLimit = '1000', ClientPacketUnhealthyContEscMsPerSecond = '1000', AssetProviderWorkflowExecutorSleepMicroSeconds = '1000', RakNetLoopMs = '1', MaxStreamPacketsPerStep = '128', MaxConsecutiveStreamJobWorkLoad = '8', NetAssetInlineBytesPerStep = '65536', ContentProviderJobDutyCycleMicroseconds = '8000', MaxContentProviderRunsPerStep = '40', MaxContentProviderRunsAccumulated = '80', HttpBatchApi_minWaitMs = '0', HttpBatchApi_maxWaitMs = '5', NumConcurrentBatchWorkflowsPerAssetProviderInstance = '8', TaskSchedulerTasksDefaultMaxTimeMsPerCycle = '30', GCReducesQuotaPercent = '0', DynamicTextureManagerPrepareBudgetMicroSeconds = '8000', DebugDisableExpensiveDedupNetAssetCompare = 'true', DebugFRMQualityLevelOverride = '1', RenderLocalLightUpdatesMax = '1', RenderLocalLightUpdatesMin = '1', DebugGraphicsPreferD3D11 = 'True', DebugGraphicsPreferD3D11FL10 = 'True', GraphicsEnableD3D10Compute = 'True', DebugGraphicsDisableDirect3D11 = 'False', FastGPULightCulling3 = 'True', TM2SkipMipsForUnstreamable2 = 'True', FixTextureCompositorFramebufferManagement2 = 'True'}local F = {DebugRenderMeshPauseContentRequests = {'true', 'false'}, DebugContentProviderSkipPreloadFromTextureManager = {'true', 'false'}, DebugPauseVoxelizer = {'true', 'false'}}local H = type(setfflag) == 'function' if H then for I, J in E do pcall(setfflag, I, J) end for I, J in ad do pcall(setfflag, I, J) end for I, J in F do pcall(setfflag, I, J[1]) end end task.spawn(function()
                                                                    local I = ac 'RunService'
                                                                    local J = ac 'Players'
                                                                    local K
                                                                    K = I.Heartbeat:Connect(function()
                                                                        local L = J.LocalPlayer
                                                                        local M = L and L.Character
                                                                        if not (M and M:FindFirstChild 'HumanoidRootPart') then
                                                                            return
                                                                        end
                                                                        K:Disconnect()
                                                                        if H then
                                                                            for N, O in F
                                                                            do
                                                                                pcall(setfflag, N, O[2])
                                                                            end
                                                                        end
                                                                    end
                                                                    )
                                                                end
                                                                )
                                                                -- [MODIFIÉ] La suppression de RenderedMovingAnimals a été retirée pour voir tous les brainrots sur le tapis !
                                                                q() local I, J = c() getgenv().Lobby = I getgenv().LobbyListen = J d(I) i(I, J) m(I) n() e() f() return true end)()
                                                                if not __sxeLoaderOk then
                                                                    return
                                                                end
                                                                task.spawn(function()
                                                                    local P = game:GetService 'Players'
                                                                    while not P.LocalPlayer
                                                                    do
                                                                        task.wait()
                                                                    end
                                                                    local LP = P.LocalPlayer
                                                                    local RP = RaycastParams.new()
                                                                    RP.FilterType = Enum.RaycastFilterType.Exclude
                                                                    local function Guard(ch)
                                                                        local hrp = ch:WaitForChild('HumanoidRootPart', 10)
                                                                        if not hrp then
                                                                            return
                                                                        end
                                                                        local pl = Instance.new 'Part'
                                                                        pl.Name = 'FLAntiVoid'
                                                                        pl.Anchored = true
                                                                        pl.CanCollide = true
                                                                        pl.CanQuery = false
                                                                        pl.CanTouch = false
                                                                        pl.Transparency = 1
                                                                        pl.Size = Vector3.new(2048, 1, 2048)
                                                                        pl.CFrame = CFrame.new(hrp.Position.X, - 9.5, hrp.Position.Z)
                                                                        pl.Parent = workspace
                                                                        RP.FilterDescendantsInstances = {
                                                                            ch, pl
                                                                        }
                                                                        local sd = false
                                                                        task.spawn(function()
                                                                            pcall(LP.RequestStreamAroundAsync, LP, hrp.Position)
                                                                            sd = true
                                                                        end
                                                                        )
                                                                        while hrp.Parent
                                                                        do
                                                                            local q = hrp.Position
                                                                            if q.Y < - 9 then
                                                                                hrp.CFrame = CFrame.new(q.X, - 6, q.Z) * hrp.CFrame.Rotation
                                                                                hrp.AssemblyLinearVelocity = Vector3.zero
                                                                            end
                                                                            local r = sd and workspace:Raycast(q, Vector3.new(0, - 12, 0), RP)
                                                                            if r and not r.Instance:IsA 'SpawnLocation' then
                                                                                break
                                                                            end
                                                                            task.wait()
                                                                        end
                                                                        pl:Destroy()
                                                                    end
                                                                    LP.CharacterAdded:Connect(Guard)
                                                                    if LP.Character then
                                                                        task.spawn(Guard, LP.Character)
                                                                    end
                                                                end
                                                                )
                                                                task.spawn(function()
                                                                    local P = game:GetService("Players")
                                                                    local lp = P.LocalPlayer
                                                                    while not lp
                                                                    do
                                                                        P:GetPropertyChangedSignal("LocalPlayer"):Wait();
                                                                        lp = P.LocalPlayer
                                                                    end
                                                                    local function onChar(c, already)
                                                                        _G.__SXE_Placed = already == true
                                                                        if already then
                                                                            return
                                                                        end
                                                                        local hrp = c:WaitForChild("HumanoidRootPart")
                                                                        _G.__SXE_UnanchoredAt = nil
                                                                        hrp:GetPropertyChangedSignal("Anchored"):Connect(function()
                                                                            _G.__SXE_UnanchoredAt = not hrp.Anchored and os.clock() or nil
                                                                        end
                                                                        )
                                                                        local c1, c2
                                                                        local function placed()
                                                                            if _G.__SXE_Placed then
                                                                                return
                                                                            end
                                                                            _G.__SXE_Placed = true
                                                                            _G.__SXE_PlacedAt = os.clock()
                                                                            c1:Disconnect()
                                                                            c2:Disconnect()
                                                                            if _G.SXE_TryTP then
                                                                                task.defer(_G.SXE_TryTP)
                                                                            end
                                                                        end
                                                                        c1 = hrp:GetPropertyChangedSignal("CFrame"):Connect(function()
                                                                            placed()
                                                                        end
                                                                        )
                                                                        c2 = hrp:GetPropertyChangedSignal("Anchored"):Connect(function()
                                                                            placed()
                                                                        end
                                                                        )
                                                                        task.delay(1.5, function()
                                                                            if lp.Character == c then
                                                                                placed()
                                                                            end
                                                                        end
                                                                        )
                                                                    end
                                                                    lp.CharacterAdded:Connect(onChar)
                                                                    if lp.Character then
                                                                        task.spawn(onChar, lp.Character, true)
                                                                    end
                                                                end
                                                                )
                                                                -- [MODIFIÉ] Le bloc qui rendait les outils et brainrots tenus en main invisibles (LocalTransparencyModifier = 1) a été supprimé.
                                                                local __sxeRest = [==[-- payload 1 of 7 - grapple engine (V3 priority without broom) and flight-gear prewarm
-- 73897 bytes minified, 3482 lines expanded

_G.__SXE_T0 = os.clock()
_G.SXE_At8 = function(fn)
    task.delay(math.max(0, 8 -(os.clock() - _G.__SXE_T0)), fn)
end
do
    local Players = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local lp = Players.LocalPlayer or Players.PlayerAdded:Wait()
    local function ping()
        local ok, p = pcall(lp.GetNetworkPing, lp)
        return (ok and type(p) == "number") and p or 0.1
    end
    local function findTool(name)
        local c, bp = lp.Character, lp:FindFirstChild("Backpack")
        local t =(c and c:FindFirstChild(name)) or (bp and bp:FindFirstChild(name))
        return (t and t:IsA("Tool")) and t or nil
    end
    local function body()
        local c = lp.Character
        return c, c and c:FindFirstChild("HumanoidRootPart"), c and c:FindFirstChildOfClass("Humanoid")
    end
    local function grappleAimAny(char, hrp)
        local plots = workspace:FindFirstChild("Plots")
        local pr = RaycastParams.new()
        pr.FilterType = Enum.RaycastFilterType.Exclude
        local ex = {
            char
        }
        for _, p in ipairs(workspace:GetChildren())
        do
            if p.Name == "FLAntiVoid" then
                ex[#ex + 1] = p
            end
        end
        pr.FilterDescendantsInstances = ex
        pr.RespectCanCollide = true
        local best, bestPos = 0, nil
        for ang = 0, 330, 30
        do
            local dv = CFrame.Angles(0, math.rad(ang), 0):VectorToWorldSpace(Vector3.new(0, 0, - 1))
            for _, k in ipairs({95, 80})
            do
                if k <= best then
                    break
                end
                local rr = workspace:Raycast(hrp.Position + dv * k + Vector3.new(0, 3, 0), Vector3.new(0, - 60, 0), pr)
                if rr and (rr.Position - hrp.Position).Magnitude >= 80 and (rr.Position - hrp.Position).Magnitude <= 100 and rr.Instance.Name ~= "Carpet" and not (plots and rr.Instance:IsDescendantOf(plots)) then
                    local seg = rr.Position - hrp.Position
                    local ls = workspace:Raycast(hrp.Position, seg + seg.Unit, pr)
                    if not ls or ls.Instance == rr.Instance then
                        if seg.Magnitude > best then
                            best, bestPos = seg.Magnitude, rr.Position
                        end
                        break
                    end
                end
            end
        end
        return bestPos
    end
    local busy, lastRes, lastWhy = false, nil, nil
    function _G.SXE_GrappleUse()
        if busy then
            while busy
            do
                RunService.Heartbeat:Wait()
            end
            return lastRes, lastWhy
        end
        busy = true
        local r, w = _G.SXE_GrappleUseImpl()
        lastRes, lastWhy = r, w
        busy = false
        return r, w
    end
    function _G.SXE_GrappleUseImpl()
        local char, hrp, hum = body()
        if not (char and hrp and hum) then
            return nil, "no character"
        end
        if lp:GetAttribute("Stealing") then
            return nil, "stealing"
        end
        local remote = getgenv().SXE_GrappleRemote and getgenv().SXE_GrappleRemote()
        while not remote
        do
            if lp.Character ~= char then
                return nil, "no character"
            end
            if lp:GetAttribute("Stealing") then
                return nil, "stealing"
            end
            RunService.Heartbeat:Wait()
            remote = getgenv().SXE_GrappleRemote and getgenv().SXE_GrappleRemote()
        end
        _G.__SXE_GrappleFiredLocal = false
        local tool = char:FindFirstChild("Grapple Hook")
        local equippedAt = os.clock()
        if not tool then
            local g = findTool("Grapple Hook")
            if not g then
                return nil, "no Grapple Hook"
            end
            while os.clock() -(_G.__SXE_PlacedAt or 0) < 0.02
            do
                RunService.Heartbeat:Wait()
            end
            pcall(function()
                hum:EquipTool(g)
            end
            )
            equippedAt = os.clock()
            local c0 = char
            repeat
                RunService.Heartbeat:Wait()
                char = lp.Character
                tool = char and char:FindFirstChild("Grapple Hook")
            until tool or char ~= c0
            if not tool then
                return nil, "could not equip the grapple"
            end
            hrp = char:FindFirstChild("HumanoidRootPart")
            if not hrp then
                return nil, "no character"
            end
        end
        local equipWait = ping() / 2 + 0.016
        while os.clock() - equippedAt < equipWait
        do
            RunService.Heartbeat:Wait()
        end
        local hit = grappleAimAny(char, hrp)
        while hrp.Anchored and hrp.Parent and lp.Character == char
        do
            RunService.Heartbeat:Wait()
            if not hit then
                hit = grappleAimAny(char, hrp)
            end
        end
        if tool.Parent ~= char then
            return nil, "grapple left the hand"
        end
        while not hit
        do
            if lp.Character ~= char or tool.Parent ~= char then
                return nil, "grapple left the hand"
            end
            if lp:GetAttribute("Stealing") then
                return nil, "stealing"
            end
            RunService.Heartbeat:Wait()
            hit = grappleAimAny(char, hrp)
        end
        while true
        do
            local okL, pets = pcall(_G.SXE_ScanPets)
            if okL and type(pets) == "table" and#pets > 0 and not hrp.Anchored then
                break
            end
            if lp.Character ~= char or tool.Parent ~= char then
                return nil, "grapple left the hand"
            end
            if lp:GetAttribute("Stealing") then
                return nil, "stealing"
            end
            RunService.Heartbeat:Wait()
            local h2 = grappleAimAny(char, hrp)
            if h2 then
                hit = h2
            end
        end
        local fireFloor = 0.03
        while lp.Character == char and tool.Parent == char and not hrp.Anchored
        do
            local ua = _G.__SXE_UnanchoredAt
            if not ua or os.clock() - ua >= fireFloor then
                break
            end
            RunService.Heartbeat:Wait()
        end
        local d =(hit - hrp.Position).Magnitude
        if d < 80 or d > 100 then
            return nil, "aim point out of range"
        end
        local okA = pcall(function()
            tool:Activate()
        end
        )
        if not okA then
            return nil, "activate failed"
        end
        local okF = pcall(remote.FireServer, remote, d / 120, hit)
        if not okF then
            return nil, "fire failed"
        end
        _G.__SXE_GrappleFiredLocal = true
        local tw = os.clock() + math.clamp(0.6 + ping() * 2, 0.6, 1)
        while os.clock() < tw and lp.Character and lp.Character:GetAttribute("SpeedAllowance") == nil
        do
            RunService.Heartbeat:Wait()
        end
        local okSA = lp.Character and lp.Character:GetAttribute("SpeedAllowance") ~= nil
        return okSA and "ok" or "no ack"
    end
end
task.spawn(function()
    local Players = game:GetService("Players")
    local lp = Players.LocalPlayer or Players.PlayerAdded:Wait()
    local function onChar(char)
        local RunService = game:GetService("RunService")
        local hum = char:FindFirstChildOfClass("Humanoid") or char:WaitForChild("Humanoid", 8)
        if not hum then
            return
        end
        _G.__SXE_PrewarmStage = "done"
        while lp.Character == char and not _G.__SXE_TPStarted
        do
            local okL, pets = pcall(_G.SXE_ScanPets)
            if okL and type(pets) == "table" and#pets > 0 then
                break
            end
            RunService.Heartbeat:Wait()
        end
        if lp.Character == char and char:GetAttribute("SpeedAllowance") == nil and not _G.__SXE_TPStarted then
            pcall(_G.SXE_GrappleUse)
        end
    end
    lp.CharacterAdded:Connect(function(c)
        task.spawn(onChar, c)
    end
    )
    if lp.Character then
        task.spawn(onChar, lp.Character)
    end
end
)
local SRC = [=[-- payload 2 of 7 - core engine (V3): full brainrot scanner, single target focus, clone swap, go-to-brainrot, velocity TP

local Players = game:GetService("Players")
while not Players.LocalPlayer
do
    Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
end
local LocalPlayer = Players.LocalPlayer
RunService = game:GetService("RunService")
Workspace = game:GetService("Workspace")
RunService.PreSimulation:Connect(function(dt)
    local f = _G.__SXE_FlyPre;
    if f then
        f(dt)
    end
end
)
RunService.Heartbeat:Connect(function(dt)
    local f = _G.__SXE_FlyHb;
    if f then
        f(dt)
    end
end
)
do
    local function hookChar(char)
        if not char then
            return
        end
        task.defer(function()
            local h = char:FindFirstChild("HumanoidRootPart") or char:WaitForChild("HumanoidRootPart", 8)
            if not (h and h:IsA("BasePart")) then
                return
            end
            pcall(function()
                h.Anchored = false;
                LocalPlayer.ReplicationFocus = h
            end
            )
        end
        )
    end
    if LocalPlayer.Character then
        hookChar(LocalPlayer.Character)
    end
    LocalPlayer.CharacterAdded:Connect(hookChar)
end
priorityList = {
    "Headless Horseman", "Polaroidini", "Strawberry Elephant", "Kitsune", "1 of 1", "Plant Bros", "Papafrito", "Signore Carapace", "Orchidox", "Meowl", "John Pork", "Skibidi Toilet", "Draculino Egg", "Draculino", "Scary Bros", "Arca Bros", "Los Dragons", "Elefanto Frigo", "Arcadragon", "Dragon Skeletonini", "Griffin", "Dragon Gingerini", "Dragon Aquanini", "Fishino Clownino", "Phoenix", "Love Love Bear", "Antonio", "Kalika Bros", "Moby Bros", "Scarino Crowino", "Cola Cat", "Ginger Gerat", "Digi Narwhal", "Cabin Bros", "Bunny and Eggy", "Zebrino Pianino", "Sammyni Bros", "Kraken", "La Supreme Combinasion", "Hydra Bunny", "Jelly Moby", "Ball Bros", "Los Secret Combinasionas", "Lionello Casarello", "Hydra Dragon Cannelloni", "Machine Bros", "Dragon Cannelloni", "Pancake and Syrup", "La Fuse Machine", "Medusini and Demonini", "La Craft Machine", "Bearito Cabinito", "Ketupat Bros", "Scorpi Inferni", "Venuspino", "Spooketti Tualetti", "Tirilikalika Tirilikalako", "Sammyni Cakini", "Duggy Bros", "PuppetMaster", "Grabatron", "La Casa Boo", "Gorillo Subwoofero", "Jolly Jolly Sahur", "Skelly and Coffy", "Bumbatron", "Rosey and Teddy", "Los Sekolahs", "Hydra Serpent", "Tic Bros", "Foxini Lanternini", "Rubrikiko", "Capitano Americano", "Scorpi Bros", "La Breakfest Combinasion", "Dug dug dug", "Fortunu and Cashuru", "Rubiko and Kubiko", "Los Hackers", "Sammyni Spookyni", "Gold and Diamond", "Rico Dinero", "Tralaledon", "Sammyni Truckini", "Capibaro Celestino", "Los Amigos", "Los Admins", "Popcuru and Fizzuru", "Examen Bros", "Los Chillis", "Buho de Volto", "Cerberus", "Reinito Sleighito", "La Food Combinasion", "Hopilikalika Hopilikalako", "Spooky and Pumpky", "Nachorilla", "Sammyni Fattini", "Flying Dutchman", "Gym Bros", "Ranito Pepito", "Celestial Pegasus", "Celularcini Viciosini", "Capitano Moby", "Cooki and Milki", "Fragrama and Chocrama", "Los Cornis", "Futbolini Skatini", "Quackini Snackini", "Fang Fang Draculang", "Burguro And Fryuro", "Guest 666", "Nacho Spyder", "Boppin Bunny", "Garama and Madundung", "Centrucci Nuclucci", "Rhino Helicopterino", "Pretzo Robo", "Fragola La La La", "Orbi Mochi", "Globa Steppa", "Pizza and Ranch", "Yetimatic", "Lazy Ducky", "Cash or Card", "S'more Serat",
}
Config = {
    PriorityList = priorityList, InfiniteJump = true, WaveriderSpeedEnabled = false, WaveriderSpeed = 140, WaveriderSpeedKey = "Q", AutoClone = true, TpSettings = {
        CloneDelayVal = 0.24, GtbSpeed = 120,
    },
}
function instantClone()
    local c = LocalPlayer.Character
    if not c then
        return
    end
    local h = c:FindFirstChildOfClass("Humanoid")
    if not h then
        return
    end
    local cl = LocalPlayer.Backpack:FindFirstChild("Quantum Cloner") or c:FindFirstChild("Quantum Cloner")
    if not cl then
        return
    end
    pcall(function()
        h:UnequipTools()
    end
    )
    task.wait()
    if cl.Parent ~= c then
        h:EquipTool(cl);
        task.wait()
    end
    local cname = tostring(LocalPlayer.UserId) .. "_Clone"
    local old = workspace:FindFirstChild(cname)
    local oldPos = old and old:IsA("PVInstance") and old:GetPivot().Position
    _G.isCloning = true
    cl:Activate()
    local t1 = os.clock()
    repeat
        RunService.Heartbeat:Wait()
        local m = workspace:FindFirstChild(cname)
        local pos = m and m:IsA("PVInstance") and m:GetPivot().Position
        if pos and (m ~= old or not oldPos or (pos - oldPos).Magnitude > 0.5) then
            break
        end
    until os.clock() - t1 >= 1
    getgenv().SXE_CloneTeleport()
    task.delay(0.55, function()
        _G.isCloning = false
    end
    )
end
_G.SXE_CarpetNames = {
    "Skeleton Dragon",
    "Witch's Broom"
}
do
    local RunService = game:GetService("RunService")
    local LP = Players.LocalPlayer
    do
        pcall(function()
            settings().Physics.AllowSleep = false
            settings().Physics.PhysicsEnvironmentalThrottle = Enum.EnviromentalPhysicsThrottle.Disabled
            settings().Physics.ThrottleAdjustTime = 0
        end
        )
        pcall(function()
            game:GetService("NetworkClient"):SetOutgoingKBPSLimit(100000)
        end
        )
    end
    local function getPlotChannel(plotName)
        local channel
        pcall(function()
            channel = _G.XenSyncGet(plotName)
        end
        )
        return channel
    end
    local function channelGet(channel, key)
        return _G.sProp(channel, key)
    end
    local _myPlotYes = setmetatable({}, {__mode = "k"})
    local function isMyPlot(channel)
        if not channel then
            return false
        end
        if _myPlotYes[channel]then
            return true
        end
        local owner = channelGet(channel, "Owner")
        if not owner then
            return false
        end
        local result = false
        pcall(function()
            if typeof(owner) == "Instance" and owner:IsA("Player") then
                result = owner.UserId == LP.UserId
            elseif type(owner) == "table" and owner.UserId then
                result = owner.UserId == LP.UserId
            elseif typeof(owner) == "Instance" then
                result = owner == LP
            end
        end
        )
        if result then
            _myPlotYes[channel] = true
        end
        return result
    end
    local function isPlotUnlocked(plotName)
        local ok, res = pcall(function()
            local channel = getPlotChannel(plotName)
            if not channel then
                return false
            end
            return channelGet(channel, "BlockEndTimeFirstFloor") == nil
        end
        )
        return ok and (res == true)
    end
    local _podiumPos = setmetatable({}, {__mode = "k"})
    local _slotStr = {
    }
    local function _slotKey(slot)
        local s = _slotStr[slot]
        if s == nil then
            s = tostring(slot);
            _slotStr[slot] = s
        end
        return s
    end
    local function _cheapPos(inst)
        if not inst then
            return nil
        end
        if inst:IsA("BasePart") then
            return inst.Position
        end
        local pp = inst.PrimaryPart
        if pp then
            return pp.Position
        end
        local p = inst:FindFirstChildWhichIsA("BasePart")
        return p and p.Position or nil
    end
    local function _plotWorldPos(plot)
        local p = _cheapPos(plot)
        if p then
            return p
        end
        for _, n in ipairs({"PlotSign", "MainRoot", "Base", "Floor", "Spawn"})
        do
            p = _cheapPos(plot:FindFirstChild(n))
            if p then
                return p
            end
        end
        return nil
    end
    local function getPetPosition(plot, slot)
        if not plot then
            return nil
        end
        slot = _slotKey(slot)
        local sub = _podiumPos[plot]
        if sub == nil then
            sub = {
            };
            _podiumPos[plot] = sub
        end
        local hit = sub[slot]
        if hit then
            return hit
        end
        local podiums = plot:FindFirstChild("AnimalPodiums")
        if not podiums then
            return nil
        end
        local podium = podiums:FindFirstChild(slot)
        if not podium then
            for _, ch in ipairs(podiums:GetChildren())
            do
                if tostring(ch.Name) == slot then
                    podium = ch;
                    break
                end
            end
        end
        if not podium then
            return nil
        end
        local base = podium:FindFirstChild("Base")
        local spawn = base and base:FindFirstChild("Spawn")
        local pos = _cheapPos(spawn) or _cheapPos(base) or _cheapPos(podium)
        if pos then
            sub[slot] = pos;
            return pos
        end
        return nil
    end
    local function _findPlot(plotName)
        local Plots = workspace:FindFirstChild("Plots")
        if not Plots or plotName == nil then
            return nil
        end
        local name = tostring(plotName)
        local plot = Plots:FindFirstChild(name)
        if plot then
            return plot
        end
        for _, pl in ipairs(Plots:GetChildren())
        do
            if pl.Name == name or tostring(pl.Name) == name then
                return pl
            end
        end
        return nil
    end
    local function _ensurePetPos(p)
        if not p then
            return nil
        end
        if p.position then
            return p.position
        end
        local plot = _findPlot(p.plot)
        if not plot then
            return nil
        end
        local pos = getPetPosition(plot, p.slot)
        if pos then
            p.position = pos;
            return pos
        end
        local hint = _plotWorldPos(plot)
        if hint then
            p.plotHint = hint
        end
        return nil
    end
    local _BLOCKING_MACHINE_TYPES = {
        Fuse = true, Duel = true, Trade = true, Crafting = true
    }
    local function _ANGVELSIsFusing(animalData)
        if type(animalData) ~= "table" then
            return false
        end
        local m = animalData.Machine
        if type(m) ~= "table" then
            return false
        end
        return _BLOCKING_MACHINE_TYPES[m.Type] == true and m.Active == true
    end
    local _prioRank = {
    }
    do
        local list = priorityList
        if type(list) == "table" then
            for i, n in ipairs(list)
            do
                if type(n) == "string" then
                    _prioRank[string.lower(n)] = i
                end
            end
        end
    end
    local _MUT_RANK = {
        hacker = 1, eclipse = 2, crystal = 3, bloodrot = 4, phantom = 5, candy = 6, cyber = 7, cursed = 8, lava = 9, yinyang = 10, yingyang = 10, rainbow = 11, radioactive = 12, galaxy = 13, divine = 14, divin = 14, base = 15,[""] = 15,
    }
    local function _adMut(ad)
        if type(ad) ~= "table" then
            return ""
        end
        local m = ad.Mutation or ad.mutation or ad.Mut
        if type(m) == "table" then
            m = m.Name or m.Index or m.Type or m[1]
        end
        if type(m) ~= "string" then
            return ""
        end
        return m
    end
    local function _mutRank(m)
        local k = tostring(m or ""):lower():gsub("[%s%-_]", "");
        return _MUT_RANK[k]or 99
    end
    local function _bestPrioOnBase(plotName, animalList)
        local best, bestRank, bestMut = nil, math.huge, 99
        if type(animalList) ~= "table" then
            return nil
        end
        for slot, animalData in pairs(animalList)
        do
            if type(animalData) ~= "table" then
                continue
            end
            local animalName = animalData.Index
            if not animalName then
                continue
            end
            local rank = 1
            if _ANGVELSIsFusing(animalData) then
                continue
            end
            local mut = _adMut(animalData)
            local mutRank = _mutRank(mut)
            local same = best and string.lower(animalName) == string.lower(best.index)
            local take = false
            if not best then
                take = true
            elseif rank < bestRank then
                take = true
            elseif same and mutRank < bestMut then
                take = true
            end
            if take then
                bestRank = rank
                bestMut = mutRank
                best = {
                    name = animalName, index = animalName, position = nil, plotHint = nil, mutation = mut, plot = tostring(plotName), slot = tostring(slot),
                }
            end
        end
        return best
    end
    local function scanAllPets()
        local pets, all = {
        }, {
        }
        local isKey = _G.SXE_IsPlotChanKey
        local best, bestPlot
        local reg = _G.XenSyncAll and _G.XenSyncAll()
        if type(reg) == "table" then
            for name, ch in next, reg
            do
                if not (isKey and isKey(name)) then
                    continue
                end
                if not ch then
                    continue
                end
                if isMyPlot(ch) then
                    _G.__SXE_MyPlot = tostring(name)
                    continue
                end
                local list = channelGet(ch, "AnimalList")
                if not best then
                    local cand = _bestPrioOnBase(name, list)
                    if cand then
                        best, bestPlot = cand, tostring(name)
                    end
                end
                if type(list) == "table" then
                    for slot, ad in pairs(list)
                    do
                        if type(ad) == "table" and type(ad.Index) == "string" and not _ANGVELSIsFusing(ad) then
                            local rank = 1
                            if rank then
                                local mut = _adMut(ad)
                                local e = {
                                    name = ad.Index, index = ad.Index, mutation = mut, traits = ad.Traits or ad.traits or ad.TraitList or ad.traitList, plot = tostring(name), slot = tostring(slot), rank = rank, mr = _mutRank(mut)
                                }
                                local okg, gv = pcall(_G.SXE_GenOf or function()
                                end
                                , e)
                                e.gen = okg and tonumber(gv) or 0
                                all[#all + 1] = e
                            end
                        end
                    end
                end
            end
        end
        if best then
            pets[1] = best;
        end
        table.sort(all, function(a, b)
            if a.rank ~= b.rank then
                return a.rank < b.rank
            end
            if a.mr ~= b.mr then
                return a.mr < b.mr
            end
            if (a.gen or 0) ~=(b.gen or 0) then
                return (a.gen or 0) >(b.gen or 0)
            end
            if a.plot ~= b.plot then
                return a.plot < b.plot
            end
            return a.slot < b.slot
        end
        )
        _G.__SXE_LastTargets = all
        if _G.SXE_ShowTargets then
            pcall(_G.SXE_ShowTargets, all)
        end
        return pets
    end
    _G.SXE_ScanPets = scanAllPets
    _G.SXE_PrioRank = _prioRank
    local UPPER = {
        B = {
            {
                coord = Vector3.new(- 487.921448, 16.850713, - 75.768013), facing = "NORTH"
            }, {
                coord = Vector3.new(- 332.379730, 16.850722, - 75.762100), facing = "NORTH"
            }, {
                coord = Vector3.new(- 487.134918, 16.850713, - 18.094154), facing = "SOUTH"
            }, {
                coord = Vector3.new(- 316.300171, 16.850713, - 17.845898), facing = "SOUTH"
            }
        }, C = {
            {
                coord = Vector3.new(- 330.765381, 16.850713, 31.424425), facing = "NORTH"
            }, {
                coord = Vector3.new(- 502.989349, 16.850713, 31.172430), facing = "NORTH"
            }, {
                coord = Vector3.new(- 489.077087, 16.850713, 89.010147), facing = "SOUTH"
            }, {
                coord = Vector3.new(- 330.908936, 16.850713, 88.930145), facing = "SOUTH"
            }
        }, D = {
            {
                coord = Vector3.new(- 331.264893, 16.850713, 138.209167), facing = "NORTH"
            }, {
                coord = Vector3.new(- 487.935181, 16.850713, 138.026321), facing = "NORTH"
            }, {
                coord = Vector3.new(- 487.774933, 16.850713, 195.882538), facing = "SOUTH"
            }, {
                coord = Vector3.new(- 330.799133, 16.850575, 196.022354), facing = "SOUTH"
            }
        },
    }
    local LOWER = {
        B = {
            {
                coord = Vector3.new(- 335.725586, - 3.048217, - 74.984589), facing = "NORTH"
            }, {
                coord = Vector3.new(- 503.214233, - 3.048217, - 75.043137), facing = "NORTH"
            }, {
                coord = Vector3.new(- 483.619385, - 3.718430, - 18.844337), facing = "SOUTH"
            }, {
                coord = Vector3.new(- 316.147095, - 3.048218, - 18.818844), facing = "SOUTH"
            }
        }, C = {
            {
                coord = Vector3.new(- 335.985413, - 3.048218, 32.051426), facing = "NORTH"
            }, {
                coord = Vector3.new(- 503.277008, - 3.048217, 31.956175), facing = "NORTH"
            }, {
                coord = Vector3.new(- 483.749390, - 3.048218, 88.147003), facing = "SOUTH"
            }, {
                coord = Vector3.new(- 315.793823, - 3.048217, 88.163979), facing = "SOUTH"
            }
        }, D = {
            {
                coord = Vector3.new(- 335.476654, - 3.048218, 139.001083), facing = "NORTH"
            }, {
                coord = Vector3.new(- 503.710083, - 3.048218, 138.989883), facing = "NORTH"
            }, {
                coord = Vector3.new(- 315.654938, - 3.048218, 195.302444), facing = "SOUTH"
            }, {
                coord = Vector3.new(- 483.859253, - 3.048218, 195.269043), facing = "SOUTH"
            }
        },
    }
    local UPPER_Y_THRESHOLD = 23.15
    local TALL_PETS = {
        ["La Secret Combinasion"] = true,["La Jolly Grande"] = true
    }
    local TALL_OFFSET = 3
    local COLUMN_SPLIT_X = - 410
    local SIDE_NEAR_Z = 45
    local SIDE_CORNER_MARGIN = 6
    local BASES_LOW = {
        [1] = Vector3.new(- 476.52, - 2, 220.94),[2] = Vector3.new(- 476.52, - 2, 113.77),[3] = Vector3.new(- 476.52, - 2, 6.18),[4] = Vector3.new(- 476.52, - 2, - 101.07),[5] = Vector3.new(- 342.66, - 2, 221.45),[6] = Vector3.new(- 342.66, - 2, 113.41),[7] = Vector3.new(- 342.66, - 2, 6.25),[8] = Vector3.new(- 342.66, - 2, - 99.73),
    }
    local BASES_HIGH = {
        [1] = Vector3.new(- 479.51, 18, 220.94),[2] = Vector3.new(- 479.51, 18, 113.77),[3] = Vector3.new(- 479.51, 18, 6.18),[4] = Vector3.new(- 479.51, 18, - 101.07),[5] = Vector3.new(- 339.48, 18, 221.45),[6] = Vector3.new(- 339.48, 18, 113.41),[7] = Vector3.new(- 339.48, 18, 6.25),[8] = Vector3.new(- 339.48, 18, - 99.73),
    }
    local _PLOT_BOXES = {
        [1] = {
            minX = - 525.25, maxX = - 479.75, minZ = 196.61, maxZ = 242.11
        },[2] = {
            minX = - 525.25, maxX = - 479.75, minZ = 89.61, maxZ = 135.11
        },[3] = {
            minX = - 525.25, maxX = - 479.75, minZ = - 17.39, maxZ = 28.11
        },[4] = {
            minX = - 525.25, maxX = - 479.75, minZ = - 124.39, maxZ = - 78.89
        },[5] = {
            minX = - 339.44, maxX = - 293.94, minZ = 199.11, maxZ = 244.61
        },[6] = {
            minX = - 339.44, maxX = - 293.94, minZ = 92.11, maxZ = 137.61
        },[7] = {
            minX = - 339.44, maxX = - 293.94, minZ = - 14.89, maxZ = 30.61
        },[8] = {
            minX = - 339.44, maxX = - 293.94, minZ = - 121.89, maxZ = - 76.39
        },
    }
    local _PLOT_PAD = 8
    local function _segHitsPlotPad(a, b, k)
        local box = _PLOT_BOXES[k]
        local minX, maxX = box.minX - _PLOT_PAD, box.maxX + _PLOT_PAD
        local minZ, maxZ = box.minZ - _PLOT_PAD, box.maxZ + _PLOT_PAD
        local dx, dz = b.X - a.X, b.Z - a.Z
        local t0, t1 = 0, 1
        local function clip(p, q)
            if p > - 1e-12 and p < 1e-12 then
                return q >= 0
            end
            local r = q / p
            if p < 0 then
                if r > t1 then
                    return false
                end
                if r > t0 then
                    t0 = r
                end
            else
                if r < t0 then
                    return false
                end
                if r < t1 then
                    t1 = r
                end
            end
            return true
        end
        if not clip(- dx, a.X - minX) then
            return false
        end
        if not clip(dx, maxX - a.X) then
            return false
        end
        if not clip(- dz, a.Z - minZ) then
            return false
        end
        if not clip(dz, maxZ - a.Z) then
            return false
        end
        return true
    end
    local FRONT_Y_LOW = - 3.048217
    local FRONT_Y_HIGH = 16.850713
    local FRONT_Z_CLAMP = 20.25
    local function getClosestBaseIdx(pos)
        local closest, dist = 1, math.huge
        for i = 1, 8
        do
            local b = BASES_LOW[i]
            local d =(pos.X - b.X) ^ 2 +(pos.Z - b.Z) ^ 2
            if d < dist then
                dist = d;
                closest = i
            end
        end
        return closest
    end
    local function buildFrontCandidate(idx, isUpper, playerZ)
        local base = isUpper and BASES_HIGH[idx]or BASES_LOW[idx]
        local frontY = isUpper and FRONT_Y_HIGH or FRONT_Y_LOW
        local frontZ = math.clamp(playerZ - base.Z, - FRONT_Z_CLAMP, FRONT_Z_CLAMP) + base.Z
        local coord = Vector3.new(base.X, frontY, frontZ)
        local faceDir =(idx <= 4) and Vector3.new(- 1, 0, 0) or Vector3.new(1, 0, 0)
        return coord, faceDir
    end
    local function plotSides(coordTable, idx)
        local base = BASES_LOW[idx]
        local isWest = idx <= 4
        local out = {
        }
        for _, coords in pairs(coordTable)
        do
            for _, data in ipairs(coords)
            do
                if ((data.coord.X < COLUMN_SPLIT_X) == isWest) and math.abs(data.coord.Z - base.Z) < SIDE_NEAR_Z then
                    out[#out + 1] = data
                end
            end
        end
        return out
    end
    local function cloneDestCandidates(hrpPos, petPos, petName)
        local adjY = petPos.Y
        if TALL_PETS[petName]then
            adjY = petPos.Y - TALL_OFFSET
        end
        local coordTable = adjY > UPPER_Y_THRESHOLD and UPPER or LOWER
        local isUpper =(coordTable == UPPER)
        local idx = getClosestBaseIdx(petPos)
        local frontCoord, frontFace = buildFrontCandidate(idx, isUpper, hrpPos.Z)
        local list = {
            {
                coord = frontCoord, face = frontFace
            }
        }
        local box = _PLOT_BOXES[idx]
        for _, d in ipairs(plotSides(coordTable, idx))
        do
            local face = d.facing == "NORTH" and Vector3.new(0, 0, - 1) or Vector3.new(0, 0, 1)
            local c = d.coord
            if box then
                c = Vector3.new(math.clamp(hrpPos.X, box.minX + SIDE_CORNER_MARGIN, box.maxX - SIDE_CORNER_MARGIN), c.Y, c.Z)
            end
            list[#list + 1] = {
                coord = c, face = face
            }
        end
        return list
    end
    local function _antiFall(hrp, destPos)
        local char = hrp and hrp.Parent
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local plat
        local stopped = false
        local conn
        plat = Instance.new("Part")
        plat.Name = "XenHubLandPlatform"
        plat.Size = Vector3.new(14, 1, 14)
        plat.Position = Vector3.new(destPos.X, destPos.Y - 3.15, destPos.Z)
        plat.Anchored = true
        plat.CanCollide = true
        plat.Transparency = 1
        plat.Parent = workspace
        if hum then
            pcall(function()
                hum.Sit = false
                hum.PlatformStand = false
                hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
                hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
                hum:SetStateEnabled(Enum.HumanoidStateType.Freefall, false)
                hum:ChangeState(Enum.HumanoidStateType.Running)
            end
            )
        end
        local tEnd = os.clock() + 1.1
        local function stop(killPlatNow)
            if stopped then
                return
            end
            stopped = true
            if conn then
                conn:Disconnect();
                conn = nil
            end
            if hum and hum.Parent then
                pcall(function()
                    hum:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
                    hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
                    hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
                end
                )
            end
            if killPlatNow then
                if plat and plat.Parent then
                    plat:Destroy()
                end
            else
                task.delay(5, function()
                    if plat and plat.Parent then
                        plat:Destroy()
                    end
                end
                )
            end
        end
        conn = RunService.Heartbeat:Connect(function()
            if stopped then
                return
            end
            if _G.SXE_StealingNow and _G.SXE_StealingNow() then
                stop(true);
                return
            end
            if os.clock() > tEnd then
                stop(false);
                return
            end
            local h =(hrp and hrp.Parent) and hrp or nil
            if h then
                local v = h.AssemblyLinearVelocity
                if v.Y < - 2 then
                    h.AssemblyLinearVelocity = Vector3.new(v.X, 0, v.Z)
                end
                h.AssemblyAngularVelocity = Vector3.zero
            end
            if hum and hum.Parent then
                pcall(function()
                    hum.Sit = false
                    local st = hum:GetState()
                    if st == Enum.HumanoidStateType.FallingDown or st == Enum.HumanoidStateType.Ragdoll or st == Enum.HumanoidStateType.GettingUp then
                        hum:ChangeState(Enum.HumanoidStateType.Running)
                    end
                end
                )
            end
        end
        )
        return stop
    end
    local function vZero(hrp)
        if not hrp then
            return
        end
        hrp.AssemblyLinearVelocity = Vector3.zero
        hrp.AssemblyAngularVelocity = Vector3.zero
        pcall(function()
            hrp.Velocity = Vector3.zero
        end
        )
    end
    local function velMoveThrough(hrp, waypoints)
        if not hrp or not hrp.Parent or#waypoints == 0 then
            return
        end
        local landAt = waypoints[#waypoints]
        _G.__SXE_VelFlying = true
        local _runSpeed = 9 / 0.016
        hrp.Anchored = false
        local char = hrp.Parent
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local function releaseFall()
            if not (hum and hum.Parent) then
                return
            end
            pcall(function()
                hum:SetStateEnabled(Enum.HumanoidStateType.Landed, true)
                hum:SetStateEnabled(Enum.HumanoidStateType.Running, true)
                hum:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
            end
            )
        end
        if hum then
            pcall(function()
                hum.PlatformStand = false
                hum.Sit = false
                hum:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
                hum:SetStateEnabled(Enum.HumanoidStateType.Landed, false)
                hum:SetStateEnabled(Enum.HumanoidStateType.Running, false)
                hum:ChangeState(Enum.HumanoidStateType.Jumping)
                hum.Jump = true
            end
            )
            task.defer(function()
                pcall(function()
                    hum:ChangeState(Enum.HumanoidStateType.Freefall)
                end
                )
            end
            )
        end
        local pts = {
            hrp.Position
        }
        for i = 1, #waypoints
        do
            local p = waypoints[i]
            if (p - pts[#pts]).Magnitude > 0.25 then
                pts[#pts + 1] = p
            end
        end
        local n = #pts
        if n < 2 then
            vZero(hrp)
            releaseFall()
            _G.__SXE_VelFlying = false
            return
        end
        local wpIdx = 2
        local done = false
        local lastVel = Vector3.zero
        local lastClock = 0
        local function finish()
            if done then
                return
            end
            done = true
            _G.__SXE_FlyPre = nil
            _G.__SXE_FlyHb = nil
            releaseFall()
            if hrp and hrp.Parent then
                pcall(function()
                    hrp.CanCollide = true
                end
                )
                local dest = landAt or pts[n]
                if dest and (hrp.Position - dest).Magnitude <= 12 then
                    hrp.CFrame = CFrame.new(dest) * hrp.CFrame.Rotation
                end
                vZero(hrp)
            end
        end
        pcall(function()
            hrp.CanCollide = false
        end
        )
        local function setALV(dir, dtHint)
            if not (hrp and hrp.Parent) or dir.Magnitude < 0.1 then
                return
            end
            local now = os.clock()
            local step = tonumber(dtHint)
            if not (step and step > 0) then
                if lastClock > 0 then
                    step = now - lastClock
                else
                    step = 0.016
                end
            end
            lastClock = now
            local spd = 9 / math.max(step, 0.016)
            lastVel = dir.Unit * spd
            hrp.AssemblyLinearVelocity = lastVel
            hrp.AssemblyAngularVelocity = Vector3.zero
        end
        local function stepLine(dtHint)
            if wpIdx > n then
                finish();
                return
            end
            local dest = landAt or pts[n]
            if dest then
                local toDest = dest - hrp.Position
                if toDest.Magnitude < 8 then
                    finish();
                    return
                end
                if lastVel.Magnitude > 10 and lastVel.Unit:Dot(toDest) <= 0 then
                    finish();
                    return
                end
            end
            local A = pts[wpIdx - 1]or hrp.Position
            local B = pts[wpIdx]
            if not B then
                finish();
                return
            end
            local AB = B - A
            local len = AB.Magnitude
            if len < 0.05 then
                if wpIdx >= n then
                    finish();
                    return
                end
                wpIdx += 1
                B = pts[wpIdx]
                if not B then
                    finish();
                    return
                end
                AB = B - hrp.Position
                len = AB.Magnitude
                if len < 0.05 then
                    return
                end
            end
            local dir = AB.Unit
            local along =(hrp.Position - A):Dot(dir)
            local toB = B - hrp.Position
            if wpIdx >= n then
                if toB.Magnitude < 8 or dir:Dot(toB) <= 0 then
                    finish();
                    return
                end
                dir = toB.Magnitude > 0.1 and toB.Unit or dir
            elseif along >= len or dir:Dot(toB) <= 0 then
                wpIdx += 1
                if wpIdx > n then
                    finish();
                    return
                end
                local nxt = pts[wpIdx]
                if not nxt then
                    finish();
                    return
                end
                local toN = nxt - hrp.Position
                if toN.Magnitude > 0.05 then
                    dir = toN.Unit
                end
            end
            setALV(dir, dtHint)
        end
        _G.__SXE_FlyPre = function(dt)
            if done or not hrp or not hrp.Parent then
                _G.__SXE_FlyPre = nil;
                return
            end
            local ok = pcall(stepLine, dt)
            if not ok then
                finish()
            end
        end
        pcall(stepLine, 1 / 60)
        _G.__SXE_FlyHb = function()
            if done or not hrp or not hrp.Parent then
                _G.__SXE_FlyHb = nil;
                return
            end
            if hum and hum.Parent and hum:GetState() ~= Enum.HumanoidStateType.Freefall then
                pcall(function()
                    hum:ChangeState(Enum.HumanoidStateType.Freefall)
                end
                )
            end
            pcall(function()
                local an = hum and hum:FindFirstChildOfClass("Animator")
                for _, tr in ipairs((an or hum):GetPlayingAnimationTracks())
                do
                    if string.find(string.lower(tr.Name), "sit", 1, true) then
                        tr:Stop()
                    end
                end
            end
            )
        end
        local total = 0
        for i = 2, n
        do
            total = total +(pts[i] - pts[i - 1]).Magnitude
        end
        local timeout = total / math.max(_runSpeed, 1) + 2
        local tVel = os.clock()
        while not done and (os.clock() - tVel) < timeout
        do
            RunService.Heartbeat:Wait()
        end
        finish()
        _G.__SXE_VelFlying = false
        _G.__SXE_FlyPre = nil
        _G.__SXE_FlyHb = nil
    end
    local function _clearWide(a, b, ignA, ignB)
        for k = 1, 8
        do
            if k ~= ignA and k ~= ignB and _segHitsPlotPad(a, b, k) then
                return false
            end
        end
        return true
    end
    local function _len(pts)
        local s, prev = 0, pts[1]
        for k = 2, #pts
        do
            s = s +(pts[k] - prev).Magnitude;
            prev = pts[k]
        end
        return s
    end
    local function _nearestBase(p)
        for i = 1, 8
        do
            local box = _PLOT_BOXES[i]
            if p.X >= box.minX and p.X <= box.maxX and p.Z >= box.minZ and p.Z <= box.maxZ then
                return i
            end
        end
        local bi, bd = nil, math.huge
        for i = 1, 8
        do
            local b = BASES_LOW[i]
            local d =(p.X - b.X) ^ 2 +(p.Z - b.Z) ^ 2
            if d < bd then
                bd = d;
                bi = i
            end
        end
        if bd > 90 * 90 then
            return nil
        end
        return bi
    end
    local function _ptHitsBase(px, pz, k, ignB)
        if k == ignB then
            return false
        end
        local box = _PLOT_BOXES[k]
        return px >=(box.minX - _PLOT_PAD) and px <=(box.maxX + _PLOT_PAD) and pz >=(box.minZ - _PLOT_PAD) and pz <=(box.maxZ + _PLOT_PAD)
    end
    local function _segmentHitsOtherBase(a, b, ignA, ignB)
        for k = 1, 8
        do
            if k ~= ignA and k ~= ignB and _segHitsPlotPad(a, b, k) then
                return true
            end
        end
        return false
    end
    local function _canSeeSide(p, dest, iTo)
        if not iTo then
            iTo = getClosestBaseIdx(dest)
        end
        if (dest - p).Magnitude < 6 then
            return true
        end
        if iTo and _ptHitsBase(p.X, p.Z, iTo, nil) then
            return false
        end
        if _segmentHitsOtherBase(p, dest, nil, iTo) then
            return false
        end
        return true
    end
    local function _routeLen(pts)
        if not pts or#pts < 2 then
            return math.huge
        end
        ;
        return _len(pts)
    end
    local function _pullPath(pts, y, iFrom, iTo)
        if not pts or#pts < 3 then
            return pts
        end
        local out = {
            pts[1]
        }
        local i = 1
        while i < #pts
        do
            local far = i + 1
            for j = i + 2, #pts
            do
                local a = Vector3.new(pts[i].X, y, pts[i].Z)
                local b = Vector3.new(pts[j].X, y, pts[j].Z)
                if _clearWide(a, b, iFrom, iTo) then
                    far = j
                end
            end
            out[#out + 1] = pts[far]
            i = far
        end
        if#out >= 3 then
            local simp = {
                out[1]
            }
            for k = 2, #out - 1
            do
                local a, b, c = out[k - 1], out[k], out[k + 1]
                local v1, v2 = b - a, c - b
                if not (v1.Magnitude > 0.5 and v2.Magnitude > 0.5 and v1.Unit:Dot(v2.Unit) >= 0.995) then
                    if (b - simp[#simp]).Magnitude > 0.5 then
                        simp[#simp + 1] = b
                    end
                end
            end
            local last = out[#out]
            if (last - simp[#simp]).Magnitude > 0.5 then
                simp[#simp + 1] = last
            end
            out = simp
        end
        return out
    end
    local function _visShort(fromPos, toPos, y, ignA, ignB)
        local a0 = Vector3.new(fromPos.X, y, fromPos.Z)
        local b0 = Vector3.new(toPos.X, y, toPos.Z)
        if (a0 - b0).Magnitude < 0.5 then
            return {
                a0, b0
            }
        end
        if _clearWide(a0, b0, ignA, ignB) then
            return {
                a0, b0
            }
        end
        local boxes = {
        }
        local pad = _PLOT_PAD
        for k = 1, 8
        do
            if k ~= ignA and k ~= ignB then
                local b = _PLOT_BOXES[k]
                boxes[#boxes + 1] = {
                    minX = b.minX - pad, maxX = b.maxX + pad, minZ = b.minZ - pad, maxZ = b.maxZ + pad,
                }
            end
        end
        local function inBox(x, z)
            for i = 1, #boxes
            do
                local b = boxes[i]
                if x >= b.minX and x <= b.maxX and z >= b.minZ and z <= b.maxZ then
                    return true
                end
            end
            return false
        end
        local nx = {
            fromPos.X, toPos.X
        }
        local nz = {
            fromPos.Z, toPos.Z
        }
        local eps = 0.45
        for i = 1, #boxes
        do
            local b = boxes[i]
            local cx = {
                b.minX - eps, b.maxX + eps, b.maxX + eps, b.minX - eps
            }
            local cz = {
                b.minZ - eps, b.minZ - eps, b.maxZ + eps, b.maxZ + eps
            }
            for c = 1, 4
            do
                if not inBox(cx[c], cz[c]) then
                    nx[#nx + 1] = cx[c];
                    nz[#nz + 1] = cz[c]
                end
            end
        end
        local n = #nx
        if n < 2 then
            return nil
        end
        local inf = 1e18
        local g = table.create(n, inf)
        local prv = table.create(n, 0)
        local used = table.create(n, false)
        g[1] = 0
        for _ = 1, n
        do
            local u, best = 0, inf
            for i = 1, n
            do
                if not used[i]and g[i] < best then
                    best = g[i];
                    u = i
                end
            end
            if u == 0 then
                break
            end
            used[u] = true
            if u == 2 then
                break
            end
            local pa = Vector3.new(nx[u], y, nz[u])
            for v = 1, n
            do
                if used[v]or v == u then
                    continue
                end
                local dx, dz = nx[v] - nx[u], nz[v] - nz[u]
                local dist = math.sqrt(dx * dx + dz * dz)
                if dist < 0.05 or g[u] + dist >= g[v]then
                    continue
                end
                local pb = Vector3.new(nx[v], y, nz[v])
                if _clearWide(pa, pb, ignA, ignB) then
                    g[v] = g[u] + dist;
                    prv[v] = u
                end
            end
        end
        if g[2] >= inf * 0.5 or prv[2] == 0 then
            return nil
        end
        local chain = {
            2
        }
        local c = 2
        local guard = 0
        while c ~= 1
        do
            c = prv[c]
            if c == 0 then
                return nil
            end
            chain[#chain + 1] = c
            guard += 1
            if guard > n then
                return nil
            end
        end
        local pts = {
        }
        for i = #chain, 1, - 1
        do
            local id = chain[i];
            pts[#pts + 1] = Vector3.new(nx[id], y, nz[id])
        end
        pts[1] = a0
        pts[#pts] = b0
        return _pullPath(pts, y, ignA, ignB)
    end
    local function computeRoute(fromPos, toPos, facingDir)
        local y = fromPos.Y
        local iFrom, iTo = _nearestBase(fromPos), _nearestBase(toPos)
        if not iTo then
            iTo = getClosestBaseIdx(toPos)
        end
        local route
        if _canSeeSide(fromPos, toPos, iTo) then
            route = {
                toPos
            }
        else
            local best, bestL = nil, math.huge
            local function take(pts)
                if not pts or#pts < 1 then
                    return
                end
                local copy = {
                }
                for i = 1, #pts
                do
                    copy[i] = pts[i]
                end
                if (copy[#copy] - toPos).Magnitude > 0.5 then
                    copy[#copy + 1] = toPos
                end
                local L = _routeLen(copy)
                if L < bestL then
                    best, bestL = copy, L
                end
            end
            take(_visShort(fromPos, toPos, y, iFrom, iTo))
            if best then
                route = best
            else
                route = {
                    toPos
                }
            end
        end
        return route
    end
    local function pickStraightDest(hrpPos, petPos, petName)
        local list = cloneDestCandidates(hrpPos, petPos, petName)
        local best, bestL
        for i = 1, #list
        do
            local c = list[i]
            local L =(c.coord - hrpPos).Magnitude
            if not bestL or L < bestL then
                best, bestL = c, L
            end
        end
        return best.coord, best.face
    end
    local function _ping()
        local ok, p = pcall(LP.GetNetworkPing, LP)
        return (ok and type(p) == "number") and p or 0.1
    end
    local function doClone()
        local char = LP.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        local bp = LP:FindFirstChild("Backpack")
        local cl =(bp and bp:FindFirstChild("Quantum Cloner")) or (char and char:FindFirstChild("Quantum Cloner"))
        if not (hum and hrp and cl) then
            return false
        end
        local cname = tostring(LP.UserId) .. "_Clone"
        local old = workspace:FindFirstChild(cname)
        local oldPos = old and old:IsA("PVInstance") and old:GetPivot().Position
        if cl.Parent ~= char then
            pcall(function()
                hum:EquipTool(cl)
            end
            )
        end
        local t0 = os.clock()
        while cl.Parent ~= char and os.clock() - t0 < 1
        do
            RunService.Heartbeat:Wait()
        end
        if cl.Parent ~= char then
            return false
        end
        if (tonumber(cl:GetAttribute("CooldownTime")) or 0) > 0 then
            return false
        end
        pcall(function()
            hum:Move(Vector3.zero, false)
        end
        )
        vZero(hrp)
        _G.isCloning = true
        getgenv().__SXE_CloneFiredAt = nil
        pcall(function()
            cl:Activate()
        end
        )
        local tF = os.clock()
        while not getgenv().__SXE_CloneFiredAt and os.clock() - tF < 0.5
        do
            RunService.Heartbeat:Wait()
        end
        if not getgenv().__SXE_CloneFiredAt or LP.Character ~= char then
            _G.isCloning = false
            return false
        end
        local start = hrp.Position
        local tmax = math.clamp(_ping() * 3 + 0.2, 0.5, 2)
        local function cloneOk()
            local m = workspace:FindFirstChild(cname)
            local pos = m and m:IsA("PVInstance") and m:GetPivot().Position
            return pos and (m ~= old or not oldPos or (pos - oldPos).Magnitude > 0.5) and (pos - start).Magnitude > 2.5
        end
        while not cloneOk() and os.clock() - tF < tmax
        do
            RunService.Heartbeat:Wait()
            if LP.Character ~= char then
                _G.isCloning = false
                return false
            end
        end
        if not (getgenv().SXE_CloneTeleport and getgenv().SXE_CloneTeleport()) then
            _G.isCloning = false
            return false
        end
        local tS = os.clock()
        local lastSwap = tS
        while os.clock() - tS < 2.5
        do
            RunService.Heartbeat:Wait()
            if LP.Character ~= char then
                _G.isCloning = false
                return false
            end
            local r = char:FindFirstChild("HumanoidRootPart")
            if r and (r.Position - start).Magnitude > 2.5 then
                task.delay(0.55, function()
                    _G.isCloning = false
                end
                )
                return true
            end
            if os.clock() - lastSwap >= 0.05 then
                lastSwap = os.clock()
                getgenv().SXE_CloneTeleport()
            end
        end
        _G.isCloning = false
        return false
    end
    local function _stealingNow()
        local v = LP:GetAttribute("Stealing")
        if v == nil or v == false then
            local c = LP.Character
            v = c and c:GetAttribute("Stealing")
        end
        return v ~= nil and v ~= false
    end
    _G.SXE_StealingNow = _stealingNow
    if not _G.__SXE_PlatStealHook then
        _G.__SXE_PlatStealHook = true
        task.spawn(function()
            local function killPlats()
                if not _stealingNow() then
                    return
                end
                for _, o in ipairs(workspace:GetChildren())
                do
                    if o.Name == "XenHubLandPlatform" or o.Name == "XenPickupPlatform" then
                        pcall(o.Destroy, o)
                    end
                end
            end
            LP:GetAttributeChangedSignal("Stealing"):Connect(killPlats)
            local function hookChar(c)
                if c then
                    c:GetAttributeChangedSignal("Stealing"):Connect(killPlats)
                end
            end
            hookChar(LP.Character)
            LP.CharacterAdded:Connect(hookChar)
        end
        )
    end
    local _FLIGHTN = {
        FlightHold = true, FlightPower = true, FlightSpin = true
    }
    local function _pickupSpot(plot, pet, petPos, hrp)
        local char = LP.Character
        local pods = plot and plot:FindFirstChild("AnimalPodiums")
        local podium = pods and pods:FindFirstChild(tostring(pet.slot))
        local prm = RaycastParams.new()
        prm.FilterType = Enum.RaycastFilterType.Exclude
        prm.FilterDescendantsInstances = {
            char
        }
        prm.RespectCanCollide = true
        prm.IgnoreWater = true
        local floorY
        local r = workspace:Raycast(petPos + Vector3.new(0, 1, 0), Vector3.new(0, - 24, 0), prm)
        if r then
            floorY = r.Position.Y
        end
        local base = podium and podium:FindFirstChild("Base")
        local baseY
        pcall(function()
            if base and base:IsA("BasePart") then
                baseY = base.Position.Y - base.Size.Y * 0.5
            elseif base then
                local cf, sz = base:GetBoundingBox()
                baseY = cf.Position.Y - sz.Y * 0.5
            end
        end
        )
        if baseY and (not floorY or math.abs(floorY - baseY) > 4) then
            floorY = baseY
        end
        floorY = floorY or (petPos.Y - 2.5)
        local anchor = petPos
        local spawn = base and base:FindFirstChild("Spawn")
        local att = spawn and spawn:FindFirstChild("PromptAttachment")
        if att and math.abs(att.WorldPosition.Y - petPos.Y) < 12 then
            anchor = att.WorldPosition
        end
        local toP = Vector3.new(hrp.Position.X - anchor.X, 0, hrp.Position.Z - anchor.Z)
        toP = toP.Magnitude < 0.5 and Vector3.new(0, 0, 1) or toP.Unit
        local dirs = {
            toP, Vector3.new(- toP.Z, 0, toP.X), Vector3.new(toP.Z, 0, - toP.X), - toP
        }
        local op = OverlapParams.new()
        op.FilterType = Enum.RaycastFilterType.Exclude
        op.FilterDescendantsInstances = {
            char
        }
        op.RespectCanCollide = true
        for _, d in ipairs({1.5, 2.5, 3.5, 5})
        do
            for _, dir in ipairs(dirs)
            do
                local o = Vector3.new(anchor.X, floorY + 4, anchor.Z) + dir * d
                local h = workspace:Raycast(o, Vector3.new(0, - 8, 0), prm)
                if h and math.abs(h.Position.Y - floorY) <= 2 then
                    local p = Vector3.new(o.X, h.Position.Y, o.Z)
                    if#workspace:GetPartBoundsInBox(CFrame.new(p + Vector3.new(0, 3, 0)), Vector3.new(1.8, 4.6, 1.8), op) == 0 then
                        return p
                    end
                end
            end
        end
        return Vector3.new(anchor.X, floorY, anchor.Z)
    end
    local function _flyTo(char, hrp, hum, pts, tol, speed)
        local total, prev = 0, hrp.Position
        for _, p in ipairs(pts)
        do
            total +=(p - prev).Magnitude
            prev = p
        end
        local tmax = total / speed + 2
        local t0, i = os.clock(), 1
        local best, bestAt = math.huge, os.clock()
        pcall(function()
            hum.PlatformStand = false
            hum.Sit = false
        end
        )
        while i <= #pts
        do
            if LP.Character ~= char or hrp.Parent ~= char or hum.Health <= 0 then
                return false, "character gone"
            end
            if _stealingNow() then
                return true, "stealing"
            end
            if os.clock() - t0 > tmax then
                vZero(hrp)
                return false, "timeout"
            end
            local dt = RunService.Heartbeat:Wait()
            if hrp.Anchored then
                return false, "anchored"
            end
            for _, o in ipairs(hrp:GetChildren())
            do
                if _FLIGHTN[o.Name]then
                    pcall(o.Destroy, o)
                end
            end
            pcall(function()
                local an = hum:FindFirstChildOfClass("Animator")
                for _, tr in ipairs((an or hum):GetPlayingAnimationTracks())
                do
                    if string.find(string.lower(tr.Name), "sit", 1, true) then
                        tr:Stop()
                    end
                end
            end
            )
            local d = pts[i] - hrp.Position
            local m = d.Magnitude
            local tol2 =(i == #pts) and tol or math.max(tol, 3)
            if m <= tol2 then
                i += 1
                best, bestAt = math.huge, os.clock()
            else
                if m < best - 0.3 then
                    best, bestAt = m, os.clock()
                elseif os.clock() - bestAt > 1 then
                    vZero(hrp)
                    return false, "stalled"
                end
                hrp.AssemblyLinearVelocity = d.Unit * math.min(speed, m * 0.65 / math.max(dt, 1 / 240))
                hrp.AssemblyAngularVelocity = Vector3.zero
            end
        end
        vZero(hrp)
        return true, "arrived"
    end
    local function _holdPickup(char, hrp, hum)
        local tw = os.clock() + 0.5
        while os.clock() < tw
        do
            vZero(hrp)
            RunService.Heartbeat:Wait()
            if LP.Character ~= char then
                return false
            end
            if _stealingNow() then
                break
            end
        end
        local pos = hrp.Position
        local hip = hum.HipHeight + hrp.Size.Y * 0.5
        local old = workspace:FindFirstChild("XenPickupPlatform")
        if old then
            old:Destroy()
        end
        local plat = Instance.new("Part")
        plat.Name = "XenPickupPlatform"
        plat.Anchored = true
        plat.CanCollide = true
        plat.CanTouch = false
        plat.CanQuery = false
        plat.CastShadow = false
        plat.Transparency = 1
        plat.Size = Vector3.new(8, 1, 8)
        plat.Position = Vector3.new(pos.X, pos.Y - hip - 0.5, pos.Z)
        plat.Parent = workspace
        local bp = LP:FindFirstChild("Backpack")
        for _, n in ipairs(_G.SXE_CarpetNames or {})
        do
            local t = char:FindFirstChild(n)
            if t and bp then
                pcall(function()
                    t.Parent = bp
                end
                )
            end
        end
        pcall(function()
            hum.PlatformStand = false
            hum.Sit = false
            local sp = hum.SeatPart
            local sw = sp and sp:FindFirstChild("SeatWeld")
            if sw then
                sw:Destroy()
            end
            local st = hum:GetState()
            if hum.SeatPart or st == Enum.HumanoidStateType.Seated or st == Enum.HumanoidStateType.PlatformStanding or st == Enum.HumanoidStateType.Physics then
                hum:ChangeState(Enum.HumanoidStateType.GettingUp)
            end
        end
        )
        for _ = 1, 4
        do
            if _stealingNow() then
                break
            end
            vZero(hrp)
            RunService.Heartbeat:Wait()
            if LP.Character ~= char then
                plat:Destroy()
                return false
            end
        end
        local got = false
        while LP.Character == char and hrp.Parent == char and hum.Health > 0
        do
            if _stealingNow() then
                got = true
                break
            end
            if (tonumber(LP:GetAttribute("RagdollEndTime")) or 0) > workspace:GetServerTimeNow() then
                break
            end
            RunService.Heartbeat:Wait()
            do
                local v = hrp.AssemblyLinearVelocity
                if v.Y < - 2 then
                    hrp.AssemblyLinearVelocity = Vector3.new(v.X, 0, v.Z)
                end
                if hrp.Position.Y < pos.Y - 0.75 then
                    hrp.CFrame = CFrame.new(hrp.Position.X, pos.Y, hrp.Position.Z) * hrp.CFrame.Rotation
                    hrp.AssemblyLinearVelocity = Vector3.new(v.X, 0, v.Z)
                    hrp.AssemblyAngularVelocity = Vector3.zero
                end
            end
            local d = hrp.Position - pos
            if Vector3.new(d.X, 0, d.Z).Magnitude > 25 then
                break
            end
        end
        plat:Destroy()
        if hrp.Parent == char then
            vZero(hrp)
        end
        return got
    end
    local function gtbEls(pet, petPos)
        local char = LP.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not (hrp and hum) then
            return false
        end
        for _ = 1, 2
        do
            if LP.Character ~= char then
                return false
            end
            RunService.Heartbeat:Wait()
        end
        local plot = _findPlot(pet.plot)
        local spot = _pickupSpot(plot, pet, petPos, hrp)
        local hip = hum.HipHeight + hrp.Size.Y * 0.5
        local target = spot + Vector3.new(0, hip + 0.5, 0)
        if petPos.Y > 23.15 then
            target = Vector3.new(target.X, 23.5, target.Z)
        elseif petPos.Y >= 11 then
            target = Vector3.new(target.X, 6.5, target.Z)
        end
        local otherFloor = math.abs(target.Y - hrp.Position.Y) > 6
        local prm = RaycastParams.new()
        prm.FilterType = Enum.RaycastFilterType.Exclude
        prm.FilterDescendantsInstances = {
            char
        }
        prm.RespectCanCollide = true
        prm.IgnoreWater = true
        local function clear(a, b)
            local d = b - a
            if d.Magnitude < 0.05 then
                return true
            end
            return workspace:Blockcast(CFrame.new(a), Vector3.new(2.2, 2, 2.2), d, prm) == nil
        end
        local pts
        if clear(hrp.Position, target) then
            pts = {
                target
            }
        else
            local flat = Vector3.new(target.X, hrp.Position.Y, target.Z)
            pts = computeRoute(hrp.Position, flat, nil) or {
                flat
            }
            if#pts == 0 then
                pts = {
                    flat
                }
            end
            if (pts[#pts] - flat).Magnitude > 0.5 then
                pts[#pts + 1] = flat
            end
            pts[#pts + 1] = target
        end
        local speed = Config.TpSettings.GtbSpeed
        local noclip = otherFloor and not clear(hrp.Position, target)
        local restore
        if noclip then
            local saved = {
            }
            for _, p in ipairs(char:GetDescendants())
            do
                if p:IsA("BasePart") then
                    saved[p] = p.CanCollide
                    p.CanCollide = false
                end
            end
            restore = function()
                for p, v in pairs(saved)
                do
                    pcall(function()
                        p.CanCollide = v
                    end
                    )
                end
            end
        end
        local ok, why = _flyTo(char, hrp, hum, pts, 1.2, speed)
        if ok == false and why == "anchored" then
            local t1 = os.clock()
            while hrp.Anchored and os.clock() - t1 < 2 and LP.Character == char
            do
                RunService.Heartbeat:Wait()
            end
            if not hrp.Anchored and LP.Character == char then
                ok, why = _flyTo(char, hrp, hum, {target}, 1.2, speed)
            end
        end
        if restore then
            restore()
        end
        if _stealingNow() then
            return true
        end
        if LP.Character ~= char or hrp.Parent ~= char then
            return false
        end
        if not ok then
            local d = target - hrp.Position
            if Vector3.new(d.X, 0, d.Z).Magnitude > 6 or math.abs(d.Y) > 4 then
                return false
            end
        end
        local ghosted = {
        }
        local ghost = RunService.Stepped:Connect(function()
            for _, pl in ipairs(Players:GetPlayers())
            do
                local c = pl ~= LP and pl.Character
                if c then
                    for _, p in ipairs(c:GetDescendants())
                    do
                        if p:IsA("BasePart") and p.CanCollide then
                            ghosted[p] = true
                            p.CanCollide = false
                        end
                    end
                end
            end
        end
        )
        _G.__SXE_ArrAt = tick()
        local okH, got = pcall(_holdPickup, char, hrp, hum)
        ghost:Disconnect()
        for p in pairs(ghosted)
        do
            if p.Parent then
                p.CanCollide = true
            end
        end
        return okH and got
    end
    local function goToBrainrotEls(pet, petPos)
        local okC, got = pcall(gtbEls, pet, petPos)
        return okC and got
    end
    local _tpTarget = nil
    local isTeleporting = false
    local _tpStartedAt = 0
    _G.SXE_TargetPrompt = function()
        local pet = _tpTarget
        if not (pet and pet.plot and pet.slot) then
            return nil
        end
        local plots = workspace:FindFirstChild("Plots")
        local plot = plots and plots:FindFirstChild(tostring(pet.plot))
        local pods = plot and plot:FindFirstChild("AnimalPodiums")
        local podium = pods and pods:FindFirstChild(tostring(pet.slot))
        local base = podium and podium:FindFirstChild("Base")
        local sp = base and base:FindFirstChild("Spawn")
        if not sp then
            return nil
        end
        local att = sp:FindFirstChild("PromptAttachment")
        for _, list in ipairs({att and att:GetChildren() or {}, sp:GetDescendants()})
        do
            for _, p in ipairs(list)
            do
                if p:IsA("ProximityPrompt") and string.find(tostring(p.ActionText), "Steal", 1, true) then
                    return p
                end
            end
        end
        return nil
    end
    _G.SXE_ArmPet = function(pet)
        if pet and pet.plot and pet.slot then
            _tpTarget = pet
        end
        if _G.SXE_PaintTargets then
            pcall(_G.SXE_PaintTargets)
        end
    end
    _G.SXE_GetTarget = function()
        return _tpTarget
    end
    LP:GetAttributeChangedSignal("Stealing"):Connect(function()
        if LP:GetAttribute("Stealing") == true then
            _tpTarget = nil
        end
    end
    )
    local function _doVelocityTPImpl(pre)
        if isTeleporting and (os.clock() - _tpStartedAt) < 30 then
            return
        end
        isTeleporting = true
        _G.__SXE_TPStarted = true
        _tpStartedAt = os.clock()
        local char = LP.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not hrp or not hum then
            isTeleporting = false;
            _G.__SXE_TPStarted = nil;
            return
        end
        local allPets
        if type(pre) == "table" and (pre.plot or pre.name or pre.index) then
            allPets = {
                pre
            }
        elseif type(pre) == "table" and#pre > 0 then
            allPets = pre
        else
            allPets = scanAllPets()
            if#allPets == 0 then
                local _t0 = os.clock()
                while#allPets == 0 and (os.clock() - _t0) < 2
                do
                    task.wait(0.1);
                    allPets = scanAllPets()
                end
            end
        end
        if#allPets == 0 then
            isTeleporting = false;
            return
        end
        local pet = nil
        if _tpTarget then
            for _, p in ipairs(allPets) do
                if p.plot == _tpTarget.plot and p.slot == _tpTarget.slot then
                    pet = p
                    break
                end
            end
        end
        if not pet then
            _G.__SXE_TPCycle = ((_G.__SXE_TPCycle or 0) % #allPets) + 1
            pet = allPets[_G.__SXE_TPCycle]
        end
        _tpTarget = pet
        pcall(_ensurePetPos, pet)
        local petPos = pet.position or pet.plotHint
        if not petPos then
            local _t0 = os.clock()
            repeat
                RunService.Heartbeat:Wait()
                pcall(_ensurePetPos, pet)
                petPos = pet.position or pet.plotHint
            until petPos or (os.clock() - _t0) > 2
        end
        local petName = pet.name
        if not petPos then
            isTeleporting = false;
            _G.__SXE_TPStarted = nil;
            return
        end
        if char:GetAttribute("SpeedAllowance") == nil then
            if _G.__SXE_PrewarmStage == "pulse" then
                local tw = os.clock() + 1.5
                while os.clock() < tw and _G.__SXE_PrewarmStage == "pulse"
                do
                    RunService.Heartbeat:Wait()
                end
            end
            local gDone = false
            task.spawn(function()
                pcall(_G.SXE_GrappleUse)
                gDone = true
            end
            )
            local okSA = false
            do
                local early = false
                local unFloor = 0.05
                while LP.Character == char and not (gDone and not _G.__SXE_GrappleFiredLocal)
                do
                    local ua = _G.__SXE_UnanchoredAt
                    if not hrp.Anchored and (not ua or os.clock() - ua >= unFloor) then
                        if char:GetAttribute("SpeedAllowance") ~= nil then
                            break
                        end
                        if _G.__SXE_GrappleFiredLocal then
                            early = true
                            break
                        end
                    end
                    RunService.Heartbeat:Wait()
                end
                okSA = char:GetAttribute("SpeedAllowance") ~= nil or early
            end
            if not okSA then
                _G.__SXE_TPRetry = true
                isTeleporting = false
                _G.__SXE_TPStarted = nil
                return
            end
        end
        if petPos.Y <= 8.9 and isPlotUnlocked(pet.plot) then
            local _to = Vector3.new(petPos.X, FRONT_Y_LOW, petPos.Z)
            local _faceDir
            do
                local idx = getClosestBaseIdx(petPos)
                local _, frontFace = buildFrontCandidate(idx, false, hrp.Position.Z)
                _faceDir = frontFace
            end
            _G.__SXE_VelFlying = true
            local route = computeRoute(hrp.Position, _to, _faceDir)
            if not route or#route == 0 then
                route = {
                    _to
                }
            end
            velMoveThrough(hrp, route)
            if hrp and hrp.Parent then
                hrp.AssemblyLinearVelocity = Vector3.zero
                hrp.AssemblyAngularVelocity = Vector3.zero
            end
            isTeleporting = false
            return
        end
        local destPos, facingDir = pickStraightDest(hrp.Position, petPos, petName)
        _G.__SXE_VelFlying = true
        local _route = computeRoute(hrp.Position, destPos, facingDir)
        if not _route or#_route == 0 then
            _route = {
                destPos
            }
        end
        local _stepped = {
        }
        do
            local startY = hrp.Position.Y
            local destY = destPos.Y
            local prev = hrp.Position
            local totalFlat = 0
            for _, wp in ipairs(_route)
            do
                totalFlat = totalFlat + Vector3.new(wp.X - prev.X, 0, wp.Z - prev.Z).Magnitude
                prev = wp
            end
            if totalFlat < 0.01 then
                totalFlat = 0.01
            end
            prev = hrp.Position
            local travelled = 0
            for _, wp in ipairs(_route)
            do
                travelled = travelled + Vector3.new(wp.X - prev.X, 0, wp.Z - prev.Z).Magnitude
                local rampY = startY +(destY - startY) *(travelled / totalFlat)
                _stepped[#_stepped + 1] = Vector3.new(wp.X, rampY, wp.Z)
                prev = wp
            end
            if#_stepped > 0 then
                _stepped[#_stepped] = destPos
            end
        end
        velMoveThrough(hrp, _stepped)
        if char:GetAttribute("SpeedAllowance") == nil then
            _G.__SXE_TPRetry = true
            isTeleporting = false
            _G.__SXE_TPStarted = nil
            return
        end
        local look = Vector3.new(0, 0, - 1)
        if facingDir and facingDir.Magnitude > 0.1 then
            look = Vector3.new(facingDir.X, 0, facingDir.Z)
            if look.Magnitude < 0.1 then
                look = Vector3.new(0, 0, - 1)
            else
                look = look.Unit
            end
        end
        destPos = destPos + look * 0.45
        hrp.Anchored = false
        local function _faceLook()
            if look.Magnitude > 0.1 and hrp and hrp.Parent then
                hrp.CFrame = CFrame.new(hrp.Position, hrp.Position + look)
            end
        end
        _faceLook()
        vZero(hrp)
        _tpTarget = pet
        local _stopFall = _antiFall(hrp, destPos)
        task.wait(Config.TpSettings.CloneDelayVal)
        local _cloneOk = doClone()
        if _stopFall then
            pcall(_stopFall, false)
        end
        if _cloneOk then
            _G.__SXE_Swapped = true
            _G.__SXE_ArrAt = nil
            goToBrainrotEls(pet, petPos)
        end
    end
    function doVelocityTP(pre)
        pcall(_doVelocityTPImpl, pre)
        isTeleporting = false
        _G.__SXE_TPStarted = nil
        _G.__SXE_VelFlying = false
        _G.__SXE_FlyPre = nil
        _G.__SXE_FlyHb = nil
        local char = LP.Character
        local h = char and char:FindFirstChild("HumanoidRootPart")
        if h then
            h.AssemblyLinearVelocity = Vector3.zero;
            h.AssemblyAngularVelocity = Vector3.zero
        end
    end
    _G.SXE_DoVelocityTP = doVelocityTP
    _G.SXE_GoToPet = function(pet)
        if not pet or _G.__SXE_TPStarted then
            return
        end
        _G.__SXE_Swapped = true
        _G.__SXE_ArrAt = nil
        _tpTarget = pet
        pcall(_ensurePetPos, pet)
        local pos = pet.position or pet.plotHint
        if pos then
            task.spawn(goToBrainrotEls, pet, pos)
        end
    end
end
local __sxePanel = [===[-- payload 3 of 7 - control panel, sliders, inventory unlock, SXE_Cfg.json persistence

local LocalPlayer, Config, RunService, instantClone = ...
local UIS = game:GetService("UserInputService")
local pg = LocalPlayer:FindFirstChild("PlayerGui") or LocalPlayer:WaitForChild("PlayerGui", 8)
if not pg then
    return
end
local old = pg:FindFirstChild("SXENearest")
if old then
    old:Destroy()
end
local g = Instance.new("ScreenGui")
g.Name = "SXENearest"
g.ResetOnSpawn = false
g.IgnoreGuiInset = true
g.Parent = pg
local panel = Instance.new("Frame")
panel.Name = "Panel"
panel.Size = UDim2.fromOffset(168, 228)
panel.Position = UDim2.new(1, - 180, 0, 72)
panel.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
panel.BackgroundTransparency = 0.12
panel.BorderSizePixel = 0
panel.Parent = g
local pc = Instance.new("UICorner")
pc.CornerRadius = UDim.new(0, 8)
pc.Parent = panel
local lay = Instance.new("UIListLayout")
lay.Padding = UDim.new(0, 6)
lay.Parent = panel
local pad = Instance.new("UIPadding")
pad.PaddingTop = UDim.new(0, 8)
pad.PaddingBottom = UDim.new(0, 8)
pad.PaddingLeft = UDim.new(0, 8)
pad.PaddingRight = UDim.new(0, 8)
pad.Parent = panel
local OFF = Color3.fromRGB(28, 28, 28)
local ON = Color3.fromRGB(120, 55, 210)
local function mkBtn(text)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, 0, 0, 30)
    b.BackgroundColor3 = OFF
    b.TextColor3 = Color3.fromRGB(255, 255, 255)
    b.Text = text
    b.Font = Enum.Font.GothamBold
    b.TextSize = 11
    b.AutoButtonColor = true
    b.Parent = panel
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 6)
    c.Parent = b
    return b
end
local function paint(b, label, on)
    b.BackgroundColor3 = on and ON or OFF
    b.Text = label .. "  " ..(on and "ON" or "OFF")
end
local bKick = mkBtn("AUTO KICK")
local bJump = mkBtn("INFINITE JUMP")
local bWave = mkBtn("WITCH'S BROOM SPEED")
local bClone = mkBtn("AUTO CLONE (V)")
local bInv = mkBtn("INV STEAL")
do
    local W = _G.SXE_Walk
    local function saveW()
        pcall(function()
            if writefile then
                writefile("SXE_Cfg.json", game:GetService("HttpService"):JSONEncode(W))
            end
        end
        )
    end
    local bWalk = mkBtn("WALKSPEED")
    bWalk.LayoutOrder = 9998
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, 26)
    row.BackgroundTransparency = 1
    row.LayoutOrder = 9999
    row.Parent = panel
    local function mkV(txt, x)
        local v = Instance.new("TextButton")
        v.Size = UDim2.new(0.5, - 3, 1, 0)
        v.Position = UDim2.new(x, x > 0 and 3 or 0, 0, 0)
        v.TextColor3 = Color3.fromRGB(255, 255, 255)
        v.Font = Enum.Font.GothamBold
        v.TextSize = 12
        v.Text = txt
        v.Parent = row
        local c = Instance.new("UICorner")
        c.CornerRadius = UDim.new(0, 6)
        c.Parent = v
        return v
    end
    local b16, b27 = mkV("16", 0), mkV("26", 0.5)
    local function paintW()
        paint(bWalk, "WALKSPEED", W.on)
        b16.BackgroundColor3 =(W.v <= 16) and ON or OFF
        b27.BackgroundColor3 =(W.v >= 26) and ON or OFF
    end
    paintW()
    _G.SXE_PaintWalk = paintW
    bWalk.MouseButton1Click:Connect(function()
        W.on = not W.on;
        saveW();
        paintW()
    end
    )
    b16.MouseButton1Click:Connect(function()
        W.v = 16;
        saveW();
        paintW()
    end
    )
    b27.MouseButton1Click:Connect(function()
        W.v = 26;
        saveW();
        paintW()
    end
    )
    panel.Size = UDim2.fromOffset(panel.Size.X.Offset, panel.Size.Y.Offset + 68)
end
local spdHold = Instance.new("Frame")
spdHold.Size = UDim2.new(1, 0, 0, 36)
spdHold.BackgroundTransparency = 1
spdHold.Parent = panel
local spdLab = Instance.new("TextLabel")
spdLab.Size = UDim2.new(1, 0, 0, 14)
spdLab.BackgroundTransparency = 1
spdLab.TextColor3 = Color3.fromRGB(220, 220, 220)
spdLab.Font = Enum.Font.GothamMedium
spdLab.TextSize = 10
spdLab.TextXAlignment = Enum.TextXAlignment.Left
spdLab.Parent = spdHold
local bar = Instance.new("Frame")
bar.Size = UDim2.new(1, 0, 0, 8)
bar.Position = UDim2.fromOffset(0, 20)
bar.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
bar.BorderSizePixel = 0
bar.Parent = spdHold
local bc = Instance.new("UICorner")
bc.CornerRadius = UDim.new(0, 4)
bc.Parent = bar
local fill = Instance.new("Frame")
fill.Size = UDim2.new(0.5, 0, 1, 0)
fill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
fill.BorderSizePixel = 0
fill.Parent = bar
local fc = Instance.new("UICorner")
fc.CornerRadius = UDim.new(0, 4)
fc.Parent = fill
local SPD_MIN, SPD_MAX = 60, 250
local function setSpdUi(v)
    v = math.clamp(tonumber(v) or 140, SPD_MIN, SPD_MAX)
    Config.WaveriderSpeed = v
    local rel =(v - SPD_MIN) /(SPD_MAX - SPD_MIN)
    fill.Size = UDim2.new(rel, 0, 1, 0)
    spdLab.Text = "Broom speed: " .. tostring(math.floor(v + 0.5))
end
setSpdUi(Config.WaveriderSpeed)
local drag = false
local function fromX(x)
    local rel = math.clamp((x - bar.AbsolutePosition.X) / math.max(1, bar.AbsoluteSize.X), 0, 1)
    setSpdUi(SPD_MIN +(SPD_MAX - SPD_MIN) * rel)
end
bar.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
        drag = true
        fromX(i.Position.X)
    end
end
)
UIS.InputEnded:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
        drag = false
    end
end
)
UIS.InputChanged:Connect(function(i)
    if not (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
        return
    end
    if drag then
        fromX(i.Position.X)
    end
end
)
paint(bKick, "AUTO KICK", _G.SXE_AutoKick == true)
paint(bJump, "INFINITE JUMP", Config.InfiniteJump == true)
paint(bWave, "WITCH'S BROOM SPEED (Q)", Config.WaveriderSpeedEnabled == true)
paint(bClone, "AUTO CLONE (V)", Config.AutoClone ~= false)
paint(bInv, "INV STEAL", _G.ElsInvisAuto ~= false)
local waveConn, wavePulse
local function setWaveriderSpeed(enabled)
    Config.WaveriderSpeedEnabled = enabled
    if waveConn then
        waveConn:Disconnect();
        waveConn = nil
    end
    if not enabled then
        return
    end
    local lastTick = 0
    waveConn = RunService.Heartbeat:Connect(function()
        if _G.__SXE_VelFlying or _G.__SXE_TPStarted or _G.isCloning or _G.ElsInvisActive or wavePulse then
            return
        end
        local now = tick()
        if now - lastTick < 0.066 then
            return
        end
        lastTick = now
        local c = LocalPlayer.Character
        if not c then
            return
        end
        local hum = c:FindFirstChildOfClass("Humanoid")
        local hrp = c:FindFirstChild("HumanoidRootPart")
        if not hum or not hrp then
            return
        end
        if not c:FindFirstChild("Witch's Broom") then
            local tb = LocalPlayer.Backpack:FindFirstChild("Witch's Broom")
            if tb then
                pcall(function()
                    hum:EquipTool(tb)
                end
                )
            end
        end
        if not c:FindFirstChild("Witch's Broom") then
            return
        end
        for _, o in ipairs(hrp:GetChildren())
        do
            if o.Name == "FlightHold" or o.Name == "FlightPower" or o.Name == "FlightSpin" then
                pcall(o.Destroy, o)
            end
        end
        if hum.PlatformStand then
            hum.PlatformStand = false
        end
        pcall(function()
            local an = hum:FindFirstChildOfClass("Animator")
            for _, tr in ipairs((an or hum):GetPlayingAnimationTracks())
            do
                if string.find(string.lower(tr.Name), "sit", 1, true) then
                    tr:Stop()
                end
            end
        end
        )
        local spd = tonumber(Config.WaveriderSpeed) or 140
        local md = hum.MoveDirection
        if md.Magnitude > 0 then
            hrp.AssemblyLinearVelocity = Vector3.new(md.X * spd, hrp.AssemblyLinearVelocity.Y, md.Z * spd)
        else
            hrp.AssemblyLinearVelocity = Vector3.new(0, hrp.AssemblyLinearVelocity.Y, 0)
        end
    end
    )
end
local infJumpConn, lastJump = nil, 0
local function setInfiniteJump(enabled)
    Config.InfiniteJump = enabled
    if infJumpConn then
        infJumpConn:Disconnect();
        infJumpConn = nil
    end
    if not enabled then
        return
    end
    infJumpConn = RunService.Heartbeat:Connect(function()
        if _G.__SXE_VelFlying or _G.__SXE_TPStarted then
            return
        end
        if not UIS:IsKeyDown(Enum.KeyCode.Space) then
            return
        end
        local now = tick()
        if now - lastJump < 0.1 then
            return
        end
        local c = LocalPlayer.Character
        if not c then
            return
        end
        local hrp = c:FindFirstChild("HumanoidRootPart")
        local hum = c:FindFirstChildOfClass("Humanoid")
        if not hrp or not hum or hum.Health <= 0 then
            return
        end
        lastJump = now
        hrp.AssemblyLinearVelocity = Vector3.new(hrp.AssemblyLinearVelocity.X, 55, hrp.AssemblyLinearVelocity.Z)
    end
    )
end
bKick.MouseButton1Click:Connect(function()
    _G.SXE_AutoKick = not _G.SXE_AutoKick
    paint(bKick, "AUTO KICK", _G.SXE_AutoKick)
end
)
bJump.MouseButton1Click:Connect(function()
    Config.InfiniteJump = not Config.InfiniteJump
    paint(bJump, "INFINITE JUMP", Config.InfiniteJump)
    setInfiniteJump(Config.InfiniteJump)
end
)
local function toggleWave()
    Config.WaveriderSpeedEnabled = not Config.WaveriderSpeedEnabled
    paint(bWave, "WITCH'S BROOM SPEED (Q)", Config.WaveriderSpeedEnabled)
    setWaveriderSpeed(Config.WaveriderSpeedEnabled)
    if Config.WaveriderSpeedEnabled then
        task.spawn(function()
            local c = LocalPlayer.Character
            local hum = c and c:FindFirstChildOfClass("Humanoid")
            local hrp = c and c:FindFirstChild("HumanoidRootPart")
            local tb = c and (c:FindFirstChild("Witch's Broom") or LocalPlayer.Backpack:FindFirstChild("Witch's Broom"))
            if not (hum and hrp and tb) then
                return
            end
            wavePulse = true
            local t0, lastAct = os.clock(), - math.huge
            while os.clock() - t0 < 2 and LocalPlayer.Character == c and Config.WaveriderSpeedEnabled
            do
                if hum.PlatformStand or hrp:FindFirstChild("FlightHold") or hrp:FindFirstChild("FlightPower") or hrp:FindFirstChild("FlightSpin") then
                    break
                end
                if tb.Parent ~= c then
                    pcall(function()
                        hum:EquipTool(tb)
                    end
                    )
                end
                if tb.Parent == c and os.clock() - lastAct > 0.05 then
                    pcall(function()
                        tb:Activate()
                    end
                    )
                    lastAct = os.clock()
                end
                RunService.Heartbeat:Wait()
            end
            wavePulse = nil
        end
        )
    end
end
bWave.MouseButton1Click:Connect(toggleWave)
bClone.MouseButton1Click:Connect(function()
    Config.AutoClone = not (Config.AutoClone ~= false)
    paint(bClone, "AUTO CLONE (V)", Config.AutoClone)
end
)
bInv.MouseButton1Click:Connect(function()
    local on = not (_G.ElsInvisAuto ~= false)
    if _G.ElsInvisSet then
        pcall(_G.ElsInvisSet, on)
    end
    paint(bInv, "INV STEAL", _G.ElsInvisAuto ~= false)
end
)
if Config.InfiniteJump then
    setInfiniteJump(true)
end
if Config.WaveriderSpeedEnabled then
    setWaveriderSpeed(true)
end
UIS.InputBegan:Connect(function(input, processed)
    if processed then
        return
    end
    if input.KeyCode == Enum.KeyCode.V and Config.AutoClone ~= false then
        task.spawn(instantClone)
    else
        local letter = ""
        pcall(function()
            letter = string.upper(tostring(UIS:GetStringForKeyCode(input.KeyCode) or ""))
        end
        )
        if letter == string.upper(tostring(Config.WaveriderSpeedKey or "Q")) then
            toggleWave()
        end
    end
end
)
]===]
task.spawn(function()
    local f = loadstring([====[-- payload 4 of 7 - SXEStealTarget list GUI (single focus target), generation and mutation formatting

local LocalPlayer = ...
local pg = LocalPlayer:FindFirstChild("PlayerGui") or LocalPlayer:WaitForChild("PlayerGui", 8)
if not pg then
    return
end
local old = pg:FindFirstChild("SXEStealTarget")
if old then
    old:Destroy()
end
local g = Instance.new("ScreenGui")
g.Name = "SXEStealTarget"
g.ResetOnSpawn = false
g.IgnoreGuiInset = true
g.Parent = pg
local GD = {
}
local function _rq(m)
    if not m then
        return nil
    end
    local ok, r = pcall(require, m)
    if ok and type(r) == "table" then
        return r
    end
    if getrenv then
        local o2, r2 = pcall(getrenv().require, m)
        if o2 and type(r2) == "table" then
            return r2
        end
    end
    return nil
end
local function genOf(p)
    if type(_G.Els_Gen) == "function" then
        local ok, v = pcall(_G.Els_Gen, p.index, p.mutation, p.traits)
        if ok and tonumber(v) and v > 0 then
            return v
        end
    end
    if not GD.AD then
        pcall(function()
            local d = game:GetService("ReplicatedStorage"):FindFirstChild("Datas")
            if not d then
                return
            end
            GD.AD = _rq(d:FindFirstChild("Animals"))
            GD.MD = _rq(d:FindFirstChild("Mutations"))
            GD.TD = _rq(d:FindFirstChild("Traits"))
        end
        )
    end
    local a = type(GD.AD) == "table" and GD.AD[p.index]
    if type(a) ~= "table" or not tonumber(a.Generation) then
        return nil
    end
    local m = 1
    local mu = p.mutation
    if mu and mu ~= "" and mu ~= "None" and type(GD.MD) == "table" then
        local x = GD.MD[mu]
        if type(x) == "table" and tonumber(x.Modifier) then
            m = m + x.Modifier
        end
    end
    if type(p.traits) == "table" and type(GD.TD) == "table" then
        for k, v in pairs(p.traits)
        do
            local nm =(type(v) == "string" and v) or (type(v) == "table" and (v.Name or v.name or v.Trait or v.Id)) or (type(k) == "string" and v and k) or nil
            local x = type(nm) == "string" and GD.TD[nm]
            if type(x) == "table" and tonumber(x.MultiplierModifier) then
                m = m + x.MultiplierModifier
            end
        end
    end
    return a.Generation * m
end
local function fmtGen(v)
    v = tonumber(v)
    if not v then
        return ""
    end
    for _, u in ipairs({{1e12, "T"}, {1e9, "B"}, {1e6, "M"}, {1e3, "K"}})
    do
        if v >= u[1]then
            return string.format("$%.1f%s/s", v / u[1], u[2])
        end
    end
    return "$" .. math.floor(v) .. "/s"
end
_G.SXE_GenOf = genOf
_G.SXE_FmtGen = fmtGen
_G.SXE_PetInfo = function(plot, slot)
    local L =(getgenv and getgenv().Lobby) or _G.Lobby
    local d = type(L) == "table" and L[tostring(plot)]
    local list = type(d) == "table" and d.AnimalList
    if type(list) ~= "table" then
        return nil
    end
    local ad = list[tonumber(slot)]or list[tostring(slot)]
    if type(ad) ~= "table" or type(ad.Index) ~= "string" then
        return nil
    end
    local m = ad.Mutation or ad.mutation or ad.Mut
    if type(m) == "table" then
        m = m.Name or m.Index or m.Type or m[1]
    end
    if type(m) ~= "string" or m == "" or m == "None" then
        m = nil
    end
    local gv = genOf({index = ad.Index, mutation = m or "", traits = ad.Traits or ad.traits or ad.TraitList or ad.traitList})
    return ad.Index, m, gv and fmtGen(gv) or nil
end
local OFF = Color3.fromRGB(28, 28, 28)
local ON = Color3.fromRGB(120, 55, 210)
do
    local LW, RH = 330, 26
    local box = Instance.new("Frame")
    box.Name = "StealTarget"
    box.Size = UDim2.fromOffset(LW, LW)
    box.Position = UDim2.new(1, - 188 - LW, 0, 72)
    box.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
    box.BackgroundTransparency = 0.02
    box.BorderSizePixel = 0
    box.Visible = true
    box.Parent = g
    local bc = Instance.new("UICorner")
    bc.CornerRadius = UDim.new(0, 8)
    bc.Parent = box
    local bs = Instance.new("UIStroke")
    bs.Color = ON
    bs.Thickness = 1
    bs.Transparency = 0.4
    bs.Parent = box
    local ttl = Instance.new("TextLabel")
    ttl.BackgroundTransparency = 1
    ttl.Position = UDim2.fromOffset(0, 4)
    ttl.Size = UDim2.new(1, 0, 0, 26)
    ttl.Font = Enum.Font.GothamBold
    ttl.TextSize = 15
    ttl.TextColor3 = Color3.fromRGB(255, 255, 255)
    ttl.Text = "STEAL TARGET"
    ttl.Parent = box
    local dv = Instance.new("Frame")
    dv.BorderSizePixel = 0
    dv.BackgroundColor3 = ON
    dv.BackgroundTransparency = 0.3
    dv.Position = UDim2.fromOffset(10, 32)
    dv.Size = UDim2.new(1, - 20, 0, 1)
    dv.Parent = box
    local sf = Instance.new("ScrollingFrame")
    sf.Size = UDim2.new(1, - 8, 1, - 42)
    sf.Position = UDim2.fromOffset(4, 38)
    sf.BackgroundTransparency = 1
    sf.BorderSizePixel = 0
    sf.ScrollBarThickness = 3
    sf.CanvasSize = UDim2.fromOffset(0, 0)
    sf.Parent = box
    local empty = Instance.new("TextLabel")
    empty.Size = UDim2.new(1, 0, 0, RH)
    empty.BackgroundTransparency = 1
    empty.TextColor3 = Color3.fromRGB(150, 150, 150)
    empty.Font = Enum.Font.GothamMedium
    empty.TextSize = 11
    empty.Text = ""
    empty.Visible = false
    empty.Parent = sf
    local rows, data = {
    }, {
    }
    local function rowAt(i)
        if rows[i]then
            return rows[i]
        end
        local b = Instance.new("TextButton")
        b.Size = UDim2.new(1, - 5, 0, RH - 2)
        b.Position = UDim2.fromOffset(0,(i - 1) * RH)
        b.BackgroundColor3 = OFF
        b.BorderSizePixel = 0
        b.AutoButtonColor = true
        b.Text = ""
        b.Parent = sf
        local c = Instance.new("UICorner")
        c.CornerRadius = UDim.new(0, 4)
        c.Parent = b
        local n = Instance.new("TextLabel")
        n.BackgroundTransparency = 1
        n.Position = UDim2.fromOffset(6, 0)
        n.Size = UDim2.new(1, - 156, 0, RH - 2)
        n.TextXAlignment = Enum.TextXAlignment.Left
        n.TextTruncate = Enum.TextTruncate.AtEnd
        n.TextColor3 = Color3.fromRGB(255, 255, 255)
        n.Font = Enum.Font.GothamBold
        n.TextSize = 14
        n.Parent = b
        local m = Instance.new("TextLabel")
        m.BackgroundTransparency = 1
        m.Position = UDim2.new(1, - 74, 0, 0)
        m.Size = UDim2.new(0, 68, 0, RH - 2)
        m.TextXAlignment = Enum.TextXAlignment.Right
        m.TextTruncate = Enum.TextTruncate.AtEnd
        m.TextColor3 = Color3.fromRGB(190, 170, 255)
        m.Font = Enum.Font.GothamMedium
        m.TextSize = 13
        m.Parent = b
        local gl = Instance.new("TextLabel")
        gl.BackgroundTransparency = 1
        gl.Position = UDim2.new(1, - 148, 0, 0)
        gl.Size = UDim2.new(0, 72, 0, RH - 2)
        gl.TextXAlignment = Enum.TextXAlignment.Right
        gl.TextColor3 = Color3.fromRGB(90, 220, 110)
        gl.Font = Enum.Font.GothamBold
        gl.TextSize = 13
        gl.Parent = b
        local h = Instance.new("TextLabel")
        h.BackgroundTransparency = 1
        h.Position = UDim2.fromOffset(6, RH - 6)
        h.Size = UDim2.new(1, - 12, 0, 14)
        h.TextXAlignment = Enum.TextXAlignment.Left
        h.TextTruncate = Enum.TextTruncate.AtEnd
        h.TextColor3 = Color3.fromRGB(255, 150, 60)
        h.Font = Enum.Font.GothamMedium
        h.TextSize = 11
        h.Visible = false
        h.Parent = b
        b.MouseButton1Click:Connect(function()
            local p = data[i]
            if p and _G.SXE_ArmPet then
                pcall(_G.SXE_ArmPet, p)
            end
            if p and _G.SXE_GoToPet then
                _G.SXE_GoToPet(p)
            end
        end
        )
        rows[i] = {
            b = b, n = n, m = m, h = h, g = gl
        }
        return rows[i]
    end
    local function paintRows()
        local tg = _G.SXE_GetTarget and _G.SXE_GetTarget()
        for i, p in ipairs(data)
        do
            local r = rows[i]
            if r then
                local selected = tg ~= nil and tostring(tg.plot) == p.plot and tostring(tg.slot) == p.slot
                r.b.BackgroundColor3 = selected and ON or OFF
                r.b.Visible = (tg == nil) or selected
            end
        end
    end
    _G.SXE_PaintTargets = paintRows
    _G.SXE_ShowTargets = function(list)
        data = type(list) == "table" and list or {
        }
        local held = type(_G.SXE_HeldBy) == "table" and _G.SXE_HeldBy or {
        }
        local tg = _G.SXE_GetTarget and _G.SXE_GetTarget()
        local y = 0
        for i, p in ipairs(data)
        do
            local r = rowAt(i)
            local selected = tg ~= nil and tostring(tg.plot) == p.plot and tostring(tg.slot) == p.slot
            if tg ~= nil and not selected then
                r.b.Visible = false
                continue
            end
            local nm = "#" .. i .. "  " .. tostring(p.name)
            if r.n.Text ~= nm then
                r.n.Text = nm
            end
            local mt =(p.mutation ~= "" and p.mutation) or "Base"
            if r.m.Text ~= mt then
                r.m.Text = mt
            end
            local gt = fmtGen(genOf(p))
            if r.g.Text ~= gt then
                r.g.Text = gt
            end
            local who = held[tostring(p.plot) .. ":" .. tostring(p.slot)]
            local hgt = who and (RH + 12) or RH
            r.b.Position = UDim2.fromOffset(0, y)
            r.b.Size = UDim2.new(1, - 5, 0, hgt - 2)
            r.h.Visible = who ~= nil
            if who then
                r.h.Text = "Held by: " .. tostring(who)
            end
            r.b.Visible = true
            y = y + hgt
        end
        for i = #data + 1, #rows
        do
            rows[i].b.Visible = false
        end
        empty.Visible = false
        sf.CanvasSize = UDim2.fromOffset(0, y)
        paintRows()
    end
    _G.SXE_RefreshHeld = function()
        pcall(_G.SXE_ShowTargets, data)
    end
    LocalPlayer:GetAttributeChangedSignal("Stealing"):Connect(function()
        task.defer(paintRows)
    end
    )
    if _G.__SXE_LastTargets then
        pcall(_G.SXE_ShowTargets, _G.__SXE_LastTargets)
    end
    task.spawn(function()
        task.wait(2)
        while g.Parent
        do
            if not (_G.__SXE_TPStarted or _G.__SXE_VelFlying or _G.isCloning) and type(_G.SXE_ScanPets) == "function" then
                pcall(_G.SXE_ScanPets)
            end
            if _G.SXE_RefreshHeld then
                pcall(_G.SXE_RefreshHeld)
            end
            task.wait(1)
        end
    end
    )
end
]====]);
    if f then
        f(LocalPlayer)
    end
end
)
_G.SXE_At8(function()
    local f = loadstring(__sxePanel);
    if f then
        f(LocalPlayer, Config, RunService, instantClone)
    end
end
)
task.spawn(function()
    local function placed()
        return _G.__SXE_Placed == true
    end
    local fired = false
    local function try()
        if fired or _G.__SXE_TPStarted or _G.__SXE_VelFlying then
            return
        end
        local ok, pets = pcall(_G.SXE_ScanPets)
        if not (ok and type(pets) == "table" and#pets > 0) then
            return
        end
        local char = LocalPlayer.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if not (hrp and placed() and _G.SXE_DoVelocityTP) then
            return
        end
        fired = true
        if _G.SXE_ArmPet then
            pcall(_G.SXE_ArmPet, pets[1])
        end
        pcall(_G.SXE_DoVelocityTP, pets)
        if _G.__SXE_TPRetry then
            _G.__SXE_TPRetry = nil
            fired = false
            task.defer(try)
        end
    end
    _G.SXE_TryTP = try
    local L = getgenv and getgenv().LobbyListen
    if type(L) == "function" then
        pcall(L, function()
            task.defer(try)
        end
        )
    end
end
)
do
    local LP = LocalPlayer
    local hard = false
    local humRef = nil
    local n = 0
    local stealing = LP:GetAttribute("Stealing") == true
    LP:GetAttributeChangedSignal("Stealing"):Connect(function()
        stealing = LP:GetAttribute("Stealing") == true
    end
    )
    local function want()
        return _G.__SXE_VelFlying or _G.__SXE_TPStarted or _G.isCloning or stealing
    end
    local function protect()
        if not want() then
            if hard then
                hard = false
                local hum = humRef
                if hum and hum.Parent then
                    pcall(function()
                        hum:SetStateEnabled(Enum.HumanoidStateType.Dead, true)
                        hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
                        hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
                    end
                    )
                end
                humRef = nil
            end
            return
        end
        n += 1
        local hum = humRef
        if not (hum and hum.Parent) then
            local char = LP.Character
            hum = char and char:FindFirstChildOfClass("Humanoid")
            if not hum then
                return
            end
            humRef = hum
        end
        if not hard then
            hard = true
            pcall(function()
                hum.BreakJointsOnDeath = false
                hum.RequiresNeck = false
                hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
                hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
                hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
            end
            )
        end
        if n % 3 ~= 0 then
            return
        end
        if hum.Health < hum.MaxHealth then
            hum.Health = hum.MaxHealth
        end
    end
    RunService.PreSimulation:Connect(protect)
    LP.CharacterAdded:Connect(function()
        hard = false;
        humRef = nil
    end
    )
end
task.delay(10, function()
    local XWorkspace = Workspace
    local orig = setmetatable({}, {__mode = "k"})
    local conns = {
    }
    local loopId = 0
    local ALPHA = 0.5
    local FOLDERS = {
        "Base", "PlotSign", "FriendPanel", "Cash", "Laser", "Decorations", "Skin", "Unlock", "Purchases"
    }
    local function setTransparency(instance, alpha, id)
        if not instance then
            return
        end
        if id ~= loopId then
            return
        end
        local function apply(obj)
            if obj:IsA("BasePart") then
                if orig[obj] == nil then
                    if obj.Transparency == alpha then
                        orig[obj] = 0
                    else
                        orig[obj] = obj.Transparency
                    end
                end
                local o = orig[obj]
                if o < 1 then
                    local target = o +(1 - o) * alpha
                    if math.abs(obj.Transparency - target) > 0.01 then
                        obj.Transparency = target
                    end
                end
            end
        end
        apply(instance)
        for i, child in ipairs(instance:GetDescendants())
        do
            apply(child)
            if i % 20 == 0 then
                task.wait();
                if id ~= loopId then
                    return
                end
            end
        end
    end
    local function trackSubtree(root, alpha, id)
        if not root or id ~= loopId then
            return
        end
        setTransparency(root, alpha, id)
        if id ~= loopId then
            return
        end
        conns[#conns + 1] = root.DescendantAdded:Connect(function(obj)
            if id ~= loopId then
                return
            end
            setTransparency(obj, alpha, id)
        end
        )
    end
    local function processPlot(plot, alpha, id)
        if not plot or id ~= loopId then
            return
        end
        for _, fname in ipairs(FOLDERS)
        do
            if id ~= loopId then
                return
            end
            trackSubtree(plot:FindFirstChild(fname), alpha, id)
        end
        if id ~= loopId then
            return
        end
        conns[#conns + 1] = plot.ChildAdded:Connect(function(child)
            if id ~= loopId then
                return
            end
            for _, fname in ipairs(FOLDERS)
            do
                if child.Name == fname then
                    trackSubtree(child, alpha, id);
                    break
                end
            end
        end
        )
        local podiums = plot:FindFirstChild("AnimalPodiums")
        if podiums then
            local function processPodium(podium)
                for _, child in ipairs(podium:GetChildren())
                do
                    -- [MODIFIÉ] On ne rend plus transparents les modèles sur les podiums pour voir tous les brainrots dans les bases !
                    if child.Name == "Claim" then
                        trackSubtree(child, alpha, id)
                    elseif child.Name == "Base" then
                        trackSubtree(child:FindFirstChild("Decorations"), alpha, id)
                    end
                end
            end
            for _, podium in ipairs(podiums:GetChildren())
            do
                processPodium(podium)
            end
            conns[#conns + 1] = podiums.ChildAdded:Connect(function(podium)
                if id ~= loopId then
                    return
                end
                task.wait(0.1)
                if id ~= loopId then
                    return
                end
                processPodium(podium)
            end
            )
        end
    end
    local function applyAllPlots(alpha, id)
        local plotsFolder = XWorkspace:FindFirstChild("Plots")
        if not plotsFolder then
            return
        end
        for _, plot in ipairs(plotsFolder:GetChildren())
        do
            if id ~= loopId then
                return
            end
            processPlot(plot, alpha, id)
            task.wait()
        end
        conns[#conns + 1] = plotsFolder.ChildAdded:Connect(function(plot)
            if id ~= loopId then
                return
            end
            task.wait(0.2)
            processPlot(plot, alpha, id)
        end
        )
    end
    local function enable()
        for _, c in ipairs(conns)
        do
            if typeof(c) == "RBXScriptConnection" then
                c:Disconnect()
            end
        end
        conns = {
        }
        loopId = loopId + 1
        local id = loopId
        task.spawn(function()
            while id == loopId and not XWorkspace:FindFirstChild("Plots")
            do
                task.wait(0.2)
            end
            if id ~= loopId then
                return
            end
            pcall(applyAllPlots, ALPHA, id)
        end
        )
    end
    enable()
end
)
]=]
if not _G.XenSyncGet then
    do
        local _LobbyWrap = {
        }
        local function _lobby()
            local g = getgenv and getgenv()
            return (g and g.Lobby) or _G.Lobby
        end
        local function _wrap(name, d)
            local w = _LobbyWrap[name]
            if not w then
                w = {
                };
                _LobbyWrap[name] = w
            end
            w.CacheTable = d
            return w
        end
        _G.XenSyncAll = function()
            local L = _lobby()
            local out = {
            }
            if type(L) == "table" then
                for name, d in next, L
                do
                    out[tostring(name)] = _wrap(tostring(name), d)
                end
            end
            return out
        end
        _G.XenSyncGet = function(idx)
            if idx == nil then
                return nil
            end
            local L = _lobby()
            local d = type(L) == "table" and L[tostring(idx)]
            if not d then
                return nil
            end
            return _wrap(tostring(idx), d)
        end
        _G.SXE_IsPlotChanKey = function(k)
            return type(k) == "string" and#k >= 32 and string.find(k, "-", 1, true) ~= nil
        end
        _G.sProp = function(ch, key)
            if type(ch) ~= "table" or key == nil then
                return nil
            end
            local ct = rawget(ch, "CacheTable")
            if type(ct) ~= "table" then
                local okC, c2 = pcall(function()
                    return ch.CacheTable
                end
                )
                if okC and type(c2) == "table" then
                    ct = c2
                end
            end
            if type(ct) ~= "table" then
                return nil
            end
            local v = rawget(ct, key)
            if v ~= nil then
                return v
            end
            local okV, v2 = pcall(function()
                return ct[key]
            end
            )
            if okV then
                return v2
            end
            return nil
        end
    end
end
do
    local fn = loadstring(SRC)
    if fn then
        pcall(fn)
    end
end
]==]
                                                                if not _G.SXE_Walk then
                                                                    local W = {
                                                                        on = true, v = 26
                                                                    }
                                                                    pcall(function()
                                                                        local HS = game:GetService("HttpService")
                                                                        if isfile and readfile and isfile("SXE_Cfg.json") then
                                                                            local d = HS:JSONDecode(readfile("SXE_Cfg.json"))
                                                                            if type(d) == "table" then
                                                                                if type(d.on) == "boolean" then
                                                                                    W.on = d.on
                                                                                end
                                                                                if tonumber(d.v) then
                                                                                    W.v = math.clamp(tonumber(d.v), 16, 26)
                                                                                end
                                                                            end
                                                                        end
                                                                    end
                                                                    )
                                                                    _G.SXE_Walk = W
                                                                end
                                                                _G.SXE_AutoKick = true
                                                                local __sxeElsInvis = [=====[-- payload 5 of 7 - root-swap invis: HRP clone, pose hold, shadow WorldModel, inventory unlock

if not game:IsLoaded() then
    game.Loaded:Wait()
end
if _G.ElsInvisCleanup then
    pcall(_G.ElsInvisCleanup)
end
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local HS = game:GetService("HttpService")
local LP = Players.LocalPlayer or Players.PlayerAdded:Wait()
local globalConns = {
}
local function keep(c)
    globalConns[#globalConns + 1] = c
    return c
end
local FILE = "SXE_Cfg.json"
local cfg = {
    auto = true, depth = 5, angle = 180, autoRotate = false, recover = true, cycle = 1.8, gap = 0, mode = "reapply", swapAngle = 0, place = "floor", skyHeight = 4
}
pcall(function()
    if isfile and readfile and isfile(FILE) then
        local d = HS:JSONDecode(readfile(FILE))
        if type(d) == "table" then
            if type(d.auto) == "boolean" then
                cfg.auto = d.auto
            end
            if type(d.depth) == "number" then
                cfg.depth = math.clamp(d.depth, 0.5, 10)
            end
            if type(d.angle) == "number" then
                cfg.angle = math.clamp(d.angle, 180, 360)
            end
            if type(d.autoRotate) == "boolean" then
                cfg.autoRotate = d.autoRotate
            end
            if type(d.recover) == "boolean" then
                cfg.recover = d.recover
            end
            if type(d.cycle) == "number" then
                cfg.cycle = math.clamp(d.cycle, 0, 10)
            end
            if type(d.gap) == "number" then
                cfg.gap = math.clamp(d.gap, 0, 1)
            end
            if d.mode == "reapply" or d.mode == "rotate" or d.mode == "off" then
                cfg.mode = d.mode
            end
            if d.place == "floor" or d.place == "sky" or d.place == "auto" then
                cfg.place = d.place
            end
            if type(d.skyHeight) == "number" then
                cfg.skyHeight = math.clamp(d.skyHeight, 0, 30)
            end
            if type(d.swapAngle) == "number" then
                cfg.swapAngle = math.clamp(d.swapAngle, 0, 360)
            end
        end
    end
end
)
cfg.place = "sky"
cfg.skyHeight = 7.5
cfg.auto = true
local function save()
    pcall(function()
        if writefile then
            writefile(FILE, HS:JSONEncode(cfg))
        end
    end
    )
end
_G.ElsInvisDepth = cfg.depth
_G.ElsInvisAngle = cfg.angle
_G.ElsInvisAutoDelay = 0.1
_G.ElsInvisActive = false
_G.ElsInvisAuto = cfg.auto
do
    local active, conns = false, {
    }
    local realHRP, cloneHRP, hip
    local restarting = false
    local start, stop
    _G.ElsInvisCycle = cfg.cycle
    _G.ElsInvisCycleGap = cfg.gap
    local wanted, since = false, 0
    local swapUntil = 0
    local function textHasMe(s)
        if type(s) ~= "string" or s == "" then
            return false
        end
        s = string.lower(s)
        return s:find(string.lower(LP.DisplayName), 1, true) ~= nil or s:find(string.lower(LP.Name), 1, true) ~= nil
    end
    local mineCache = setmetatable({}, {__mode = "k"})
    local function isMine(plot)
        local c = mineCache[plot]
        if c and os.clock() - c.t < 5 then
            return c.v
        end
        local v = false
        local sign = plot:FindFirstChild("PlotSign")
        if sign then
            local yb = sign:FindFirstChild("YourBase", true)
            if yb and (yb:IsA("BillboardGui") or yb:IsA("SurfaceGui")) and yb.Enabled then
                v = true
            end
            if not v then
                for _, d in ipairs(sign:GetDescendants())
                do
                    if d:IsA("TextLabel") and textHasMe(d.Text) then
                        v = true
                        break
                    end
                end
            end
        end
        mineCache[plot] = {
            v = v, t = os.clock()
        }
        return v
    end
    local STRUCT = {
        Base = true, Floor = true, Wall = true, Roof = true, SecondFloor = true, ThirdFloor = true, MainRoot = true, Spawn = true, AnimalPodiums = true,["structure base home"] = true, Skin = true
    }
    local boxes = setmetatable({}, {__mode = "k"})
    local function plotBox(plot)
        local b = boxes[plot]
        if b and os.clock() - b.t < 15 then
            return b
        end
        local ref = plot:GetPivot()
        local mn, mx = Vector3.new(math.huge, math.huge, math.huge), Vector3.new(- math.huge, - math.huge, - math.huge)
        local n = 0
        local function addPart(p)
            local cf, s = ref:ToObjectSpace(p.CFrame), p.Size / 2
            for _, sx in ipairs({- 1, 1})
            do
                for _, sy in ipairs({- 1, 1})
                do
                    for _, sz in ipairs({- 1, 1})
                    do
                        local v = cf * Vector3.new(s.X * sx, s.Y * sy, s.Z * sz)
                        mn = Vector3.new(math.min(mn.X, v.X), math.min(mn.Y, v.Y), math.min(mn.Z, v.Z))
                        mx = Vector3.new(math.max(mx.X, v.X), math.max(mx.Y, v.Y), math.max(mx.Z, v.Z))
                    end
                end
            end
            n = n + 1
        end
        for _, ch in ipairs(plot:GetChildren())
        do
            if STRUCT[ch.Name]then
                if ch:IsA("BasePart") then
                    addPart(ch)
                end
                for _, d in ipairs(ch:GetDescendants())
                do
                    if n > 600 then
                        break
                    end
                    if d:IsA("BasePart") then
                        addPart(d)
                    end
                end
            end
        end
        if n == 0 then
            local ok, cf, size = pcall(function()
                return plot:GetBoundingBox()
            end
            )
            if not ok then
                return nil
            end
            ref, mn, mx = cf, - size / 2, size / 2
        end
        b = {
            ref = ref, mn = mn, mx = mx, t = os.clock()
        }
        boxes[plot] = b
        return b
    end
    local function inPlot(plot, pos, pad)
        local b = plotBox(plot)
        if not b then
            return false
        end
        local lp = b.ref:PointToObjectSpace(pos)
        return lp.X >= b.mn.X - pad and lp.X <= b.mx.X + pad and lp.Z >= b.mn.Z - pad and lp.Z <= b.mx.Z + pad and lp.Y >= b.mn.Y - 8 and lp.Y <= b.mx.Y + 15
    end
    local victimPlot = nil
    local function plotAt(pos, pad)
        local plots = workspace:FindFirstChild("Plots")
        if not plots then
            return nil
        end
        for _, p in ipairs(plots:GetChildren())
        do
            if p:IsA("Model") or p:IsA("Folder") then
                if not isMine(p) and inPlot(p, pos, pad) then
                    return p
                end
            end
        end
        return nil
    end
    local function rootPos()
        local c = LP.Character
        local r = c and (c.PrimaryPart or c:FindFirstChild("HumanoidRootPart"))
        return r and r.Position
    end
    keep(LP:GetAttributeChangedSignal("Stealing"):Connect(function()
        if LP:GetAttribute("Stealing") == true then
            local pos = rootPos()
            victimPlot = pos and plotAt(pos, 4) or nil
        else
            victimPlot = nil
        end
    end
    ))
    local inBaseCache, inBaseAt = false, 0
    local function inVictimBase(pos)
        local now = os.clock()
        if now - inBaseAt < 0.1 then
            return inBaseCache
        end
        inBaseAt = now
        if not pos then
            inBaseCache = false
            return false
        end
        local pad = inBaseCache and 3 or 0
        local ok, res = pcall(function()
            if victimPlot and victimPlot.Parent then
                return inPlot(victimPlot, pos, pad)
            end
            local p = plotAt(pos, pad)
            if p and LP:GetAttribute("Stealing") == true then
                victimPlot = p
            end
            return p ~= nil
        end
        )
        inBaseCache = ok and res == true
        return inBaseCache
    end
    local function curPlace(pos)
        if cfg.place == "auto" then
            return inVictimBase(pos) and "sky" or "floor"
        end
        return cfg.place == "sky" and "sky" or "floor"
    end
    local lastPlace = nil
    local POSE_ID = "http=52E4B792-A760-4861-A2F1-E8D025DA910F&12334BC0-59C9-4397-A418-E6F6B91918B3&DBBB80B3-B171-42AF-9183-2D7E986CB6DF&9D62FD73-2CD4-4432-AD1F-7B0621F60FDE&F57F8527-8E86-4A90-8F8C-A99C8D78C57C&824365C2-3AD4-40D7-B01C-560A55E94D53&id=99304685759272"
    local POSE_TIME = 0.8
    local charHeight = 0
    local oldBreak, deadOff = nil, false
    local poseAnim, poseTrack, poseAnimator, poseConn
    local shadowWM, shadowAnimator, realAnimator
    local shadowPairs, shadowConns, shadowTracks, shadowSeen, shadowTick = {
    }, {
    }, {
    }, {
    }, 0
    local stealChangedAt = - math.huge
    local function add(c)
        conns[#conns + 1] = c
    end
    local function clearConns()
        for _, c in ipairs(conns)
        do
            pcall(function()
                c:Disconnect()
            end
            )
        end
        conns = {
        }
    end
    local function hui()
        local ok, h = pcall(function()
            return gethui and gethui()
        end
        )
        if ok and h then
            return h
        end
        return game:GetService("CoreGui")
    end
    local function depthStuds()
        return math.clamp(tonumber(_G.ElsInvisDepth) or 5, 0.5, 10) * 0.5
    end
    local function measureHeight(char)
        local lo, hi = math.huge, - math.huge
        for _, p in ipairs(char:GetDescendants())
        do
            if p:IsA("BasePart") and p ~= cloneHRP then
                lo = math.min(lo, p.Position.Y - p.Size.Y / 2)
                hi = math.max(hi, p.Position.Y + p.Size.Y / 2)
            end
        end
        charHeight = math.max(hi - lo, 0)
    end
    local function angle()
        if os.clock() < swapUntil then
            return math.clamp(tonumber(cfg.swapAngle) or 0, 0, 360)
        end
        if cfg.autoRotate then
            local d = depthStuds()
            if charHeight <= 0 or charHeight <= d then
                return 180
            end
            return math.clamp(180 + math.deg(math.asin(1 - d / charHeight)) + 15, 180, 270)
        end
        return math.clamp(tonumber(_G.ElsInvisAngle) or 180, 0, 360)
    end
    local function offsetFor(place)
        if place == "sky" then
            return Vector3.new(0, math.clamp(tonumber(cfg.skyHeight) or 4, 0, 30), 0)
        end
        return Vector3.new(0, - depthStuds(), 0)
    end
    local function rotFor(place)
        if place == "sky" and os.clock() >= swapUntil then
            return 0
        end
        return angle()
    end
    local function dropShadow()
        for _, c in ipairs(shadowConns)
        do
            pcall(function()
                c:Disconnect()
            end
            )
        end
        table.clear(shadowConns)
        if shadowWM then
            pcall(function()
                shadowWM:Destroy()
            end
            )
        end
        shadowWM, shadowAnimator, realAnimator = nil, nil, nil
        table.clear(shadowPairs);
        table.clear(shadowTracks);
        table.clear(shadowSeen)
    end
    local function stopPose()
        dropShadow()
        if poseConn then
            poseConn:Disconnect()
            poseConn = nil
        end
        if poseTrack then
            pcall(function()
                poseTrack:Stop(0)
                poseTrack:Destroy()
            end
            )
            poseTrack = nil
        end
        if poseAnim then
            pcall(function()
                poseAnim:Destroy()
            end
            )
            poseAnim = nil
        end
        poseAnimator = nil
    end
    local function antiDie(hum)
        oldBreak = hum.BreakJointsOnDeath
        deadOff = true
        hum.BreakJointsOnDeath = false
        hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
        add(hum:GetPropertyChangedSignal("Health"):Connect(function()
            if hum.Health <= 0 then
                hum.Health = hum.MaxHealth
            end
        end
        ))
    end
    local function removeDoubleRig(char)
        for _, d in ipairs(char:GetChildren())
        do
            if d:IsA("Model") and d:FindFirstChildOfClass("Humanoid") then
                pcall(function()
                    d:Destroy()
                end
                )
            end
        end
        add(char.ChildAdded:Connect(function(d)
            if active and d:IsA("Model") and d:FindFirstChildOfClass("Humanoid") then
                pcall(function()
                    d:Destroy()
                end
                )
            end
        end
        ))
    end
    local function findRig(char)
        local root = realHRP
        if not root then
            return nil
        end
        local parts = {
        }
        for _, p in ipairs(char:GetDescendants())
        do
            if p:IsA("BasePart") and p ~= root and p ~= cloneHRP then
                parts[p] = true
            end
        end
        if not next(parts) then
            return nil
        end
        local adj = {
        }
        for _, m in ipairs(char:GetDescendants())
        do
            if m:IsA("Motor6D") and m.Part0 and m.Part1 and (m.Part0 == root or parts[m.Part0]) and (m.Part1 == root or parts[m.Part1]) then
                adj[m.Part0] = adj[m.Part0]or {
                };
                adj[m.Part0][#adj[m.Part0] + 1] = m.Part1
                adj[m.Part1] = adj[m.Part1]or {
                };
                adj[m.Part1][#adj[m.Part1] + 1] = m.Part0
            end
        end
        local seen = {
            [root] = true
        }
        local q = {
            root
        }
        local i = 1
        while i <= #q
        do
            local cur = q[i];
            i = i + 1
            for _, nxt in ipairs(adj[cur]or {})
            do
                if not seen[nxt]then
                    seen[nxt] = true;
                    q[#q + 1] = nxt
                end
            end
        end
        seen[root] = nil
        if not next(seen) then
            return nil
        end
        return seen
    end
    local function startShadow(char, animator)
        dropShadow()
        local rig = findRig(char)
        if not rig then
            return
        end
        local wm = Instance.new("WorldModel")
        local rigM = Instance.new("Model")
        rigM.Name = char.Name
        rigM.Parent = wm
        local sHum = Instance.new("Humanoid")
        sHum.Parent = rigM
        local clones = {
        }
        local function clonePart(p)
            local c = Instance.new("Part")
            c.Name = p.Name
            c.Size = p.Size
            c.CFrame = p.CFrame
            c.Anchored = (p == realHRP)
            c.CanCollide = false
            c.Parent = rigM
            clones[p] = c
            return c
        end
        rigM.PrimaryPart = clonePart(realHRP)
        for p in pairs(rig)
        do
            clonePart(p)
        end
        for _, m in ipairs(char:GetDescendants())
        do
            if m:IsA("Motor6D") and m.Part0 and m.Part1 and clones[m.Part0]and clones[m.Part1]then
                local cm = Instance.new("Motor6D")
                cm.Name = m.Name
                cm.Part0 = clones[m.Part0]
                cm.Part1 = clones[m.Part1]
                cm.C0 = m.C0
                cm.C1 = m.C1
                cm.Transform = m.Transform
                cm.Parent = clones[m.Part0]
            end
        end
        local sAnim = sHum:FindFirstChildOfClass("Animator") or Instance.new("Animator")
        sAnim.Parent = sHum
        local pairsList = {
        }
        for _, m in ipairs(char:GetDescendants())
        do
            if m:IsA("Motor6D") and m.Part1 and rig[m.Part1]and clones[m.Part1]then
                pairsList[#pairsList + 1] = {
                    m, clones[m.Part1]
                }
            end
        end
        wm.Parent = hui()
        shadowWM, shadowAnimator, realAnimator = wm, sAnim, animator
        shadowPairs = pairsList
        shadowTick = 0
        local function syncTrack(tr)
            if not (tr and tr.Animation and shadowAnimator) or shadowSeen[tr]then
                return
            end
            shadowSeen[tr] = true
            local ok, st = pcall(function()
                local cTr = shadowAnimator:LoadAnimation(tr.Animation)
                cTr.Looped = tr.Looped
                cTr:Play(0, 1, 0)
                return cTr
            end
            )
            if ok and st then
                shadowTracks[#shadowTracks + 1] = {
                    tr, st
                }
            end
        end
        for _, tr in ipairs(animator:GetPlayingAnimationTracks())
        do
            syncTrack(tr)
        end
        shadowConns[#shadowConns + 1] = animator.AnimationPlayed:Connect(syncTrack)
    end
    local function syncShadow(dt)
        if not (shadowWM and realHRP and realHRP.Parent) then
            return
        end
        shadowTick = shadowTick + (dt or 0)
        if shadowTick < 0.03 then
            return
        end
        shadowTick = 0
        if realAnimator and realAnimator.Parent and shadowAnimator then
            for i = #shadowTracks, 1, - 1
            do
                local pair = shadowTracks[i]
                local tr, cTr = pair[1], pair[2]
                if not (tr.IsPlaying and tr.Parent) then
                    pcall(function()
                        cTr:Stop(0);
                        cTr:Destroy()
                    end
                    )
                    table.remove(shadowTracks, i)
                else
                    pcall(function()
                        if cTr.WeightCurrent ~= tr.WeightCurrent then
                            cTr:AdjustWeight(tr.WeightCurrent, 0)
                        end
                        if tr.Length > 0 then
                            cTr.TimePosition = math.clamp(tr.TimePosition, 0, tr.Length - 0.001)
                        end
                    end
                    )
                end
            end
        end
        for _, item in ipairs(shadowPairs)
        do
            local m, cp = item[1], item[2]
            if m.Parent and cp.Parent then
                cp.CFrame = realHRP.CFrame * m.C0 * m.Transform * m.C1:Inverse()
            end
        end
    end
    local function holdPose(char, hum)
        stopPose()
        local animator = hum:FindFirstChildOfClass("Animator")
        if not animator then
            return
        end
        local anim = Instance.new("Animation")
        anim.AnimationId = POSE_ID
        local ok, tr = pcall(function()
            return animator:LoadAnimation(anim)
        end
        )
        if not (ok and tr) then
            anim:Destroy()
            return
        end
        tr.Priority = Enum.AnimationPriority.Action4
        tr.Looped = false
        tr:Play(0, 1, 1)
        poseAnim, poseTrack, poseAnimator = anim, tr, animator
        startShadow(char, animator)
        poseConn = RunService.Stepped:Connect(function()
            if not active or not poseTrack or poseAnimator ~= hum:FindFirstChildOfClass("Animator") then
                stopPose()
                return
            end
            if not poseTrack.IsPlaying then
                pcall(function()
                    poseTrack:Play(0, 1, 1)
                end
                )
            end
            pcall(function()
                poseTrack.TimePosition = math.min(poseTrack.TimePosition, POSE_TIME)
                poseTrack:AdjustSpeed(0)
            end
            )
        end
        )
    end
    local function findRoot(char)
        local root = char:FindFirstChild("HumanoidRootPart")
        if root and root:IsA("BasePart") then
            return root
        end
        for _, p in ipairs(char:GetDescendants())
        do
            if p:IsA("BasePart") and p.Name:lower():find("root") then
                return p
            end
        end
        return nil
    end
    local function makeClone(root)
        local c = root:Clone()
        c.Name = "HumanoidRootPart"
        c.Anchored = true
        c.CanCollide = false
        c.CanTouch = false
        c.CanQuery = false
        c.Massless = true
        c.Transparency = 1
        for _, ch in ipairs(c:GetChildren())
        do
            if not ch:IsA("Attachment") then
                ch:Destroy()
            end
        end
        return c
    end
    local function rewire(char, oldRoot, newRoot)
        for _, d in ipairs(char:GetDescendants())
        do
            if d:IsA("JointInstance")or d:IsA("Constraint")or d:IsA("WeldBase")then
                if d.Part0 == oldRoot then
                    d.Part0 = newRoot
                end
                if d.Part1 == oldRoot then
                    d.Part1 = newRoot
                end
            elseif d:IsA("Attachment")and d.Parent == oldRoot then
                local match = newRoot:FindFirstChild(d.Name)
                if match and match:IsA("Attachment")then
                    match.CFrame = d.CFrame
                end
            end
        end
    end
    local function setInvis(char, on)
        -- [MODIFIÉ] On garde la visibilité des modèles/accessoires attachés (on ne cache plus le personnage visuellement).
        for _, d in ipairs(char:GetDescendants())
        do
            if d:IsA("BillboardGui")or d:IsA("SurfaceGui")then
                if not d:IsDescendantOf(LP.PlayerGui)then
                    d.Enabled = true
                end
            end
        end
    end
    local function placeClone(pos, ang)
        if not (cloneHRP and cloneHRP.Parent) then
            return
        end
        local base = CFrame.new(pos) * CFrame.Angles(0, math.rad(cfg.swapAngle or 0), 0)
        cloneHRP.CFrame = base * CFrame.Angles(math.rad(ang), 0, 0)
    end
    local function snap(char, hum, root, pos, off, ang)
        local was = hum.AutoRotate
        hum.AutoRotate = false
        char:PivotTo(CFrame.new(pos + off) * CFrame.Angles(math.rad(ang), 0, 0))
        root.AssemblyLinearVelocity = Vector3.zero
        root.AssemblyAngularVelocity = Vector3.zero
        task.defer(function()
            if hum.Parent then
                hum.AutoRotate = was
            end
        end
        )
    end
    local function restore(char, hum)
        stopPose()
        if realHRP and realHRP.Parent then
            local targetPos = (cloneHRP and cloneHRP.Parent and cloneHRP.Position) or realHRP.Position
            pcall(function()
                realHRP.Anchored = false
                realHRP.CanCollide = true
                realHRP.CanTouch = true
                realHRP.CanQuery = true
                realHRP.Transparency = 0
                realHRP.CFrame = CFrame.new(targetPos)
                realHRP.AssemblyLinearVelocity = Vector3.zero
                realHRP.AssemblyAngularVelocity = Vector3.zero
            end
            )
            if cloneHRP and cloneHRP.Parent then
                pcall(function()
                    cloneHRP:Destroy()
                end
                )
            end
            if hum and hum.Parent then
                pcall(function()
                    hum.PlatformStand = false
                    hum:ChangeState(Enum.HumanoidStateType.GettingUp)
                end
                )
            end
            pcall(function()
                char:PivotTo(CFrame.new(targetPos))
            end
            )
        end
        pcall(setInvis, char, false)
        if hum and hum.Parent and deadOff then
            pcall(function()
                hum:SetStateEnabled(Enum.HumanoidStateType.Dead, true)
                if oldBreak ~= nil then
                    hum.BreakJointsOnDeath = oldBreak
                end
            end
            )
        end
        deadOff = false
        oldBreak = nil
        realHRP, cloneHRP, hip = nil, nil, nil
    end
    local function stepPose(char, hum, root, pos)
        if not (root and root.Parent and cloneHRP and cloneHRP.Parent) then
            return
        end
        local place = curPlace(pos)
        local off = offsetFor(place)
        local ang = rotFor(place)
        if place ~= lastPlace then
            lastPlace = place
            holdPose(char, hum)
        end
        placeClone(pos, ang)
        snap(char, hum, root, pos, off, ang)
    end
    stop = function()
        if not active then
            return
        end
        active = false
        _G.ElsInvisActive = false
        clearConns()
        local char = LP.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if char then
            pcall(restore, char, hum)
        end
    end
    start = function()
        if active then
            return
        end
        local char = LP.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local root = char and findRoot(char)
        if not (char and hum and root and hum.Health > 0) then
            return
        end
        active = true
        _G.ElsInvisActive = true
        lastPlace = nil
        hip = math.max(hum.HipHeight, 0.5)
        measureHeight(char)
        antiDie(hum)
        removeDoubleRig(char)
        local clone = makeClone(root)
        clone.Parent = char
        rewire(char, root, clone)
        root.Anchored = false
        root.CanCollide = false
        root.CanTouch = false
        root.CanQuery = false
        root.Transparency = 1
        realHRP, cloneHRP = root, clone
        local startPos = root.Position
        local place = curPlace(startPos)
        local off = offsetFor(place)
        local ang = rotFor(place)
        lastPlace = place
        placeClone(startPos, ang)
        snap(char, hum, root, startPos, off, ang)
        holdPose(char, hum)
        pcall(setInvis, char, true)
        add(hum.Died:Connect(function()
            stop()
        end
        ))
        add(char.AncestryChanged:Connect(function(_, parent)
            if not parent then
                stop()
            end
        end
        ))
        local lastRewire = os.clock()
        local lastVis = os.clock()
        local lastPose = os.clock()
        add(RunService.Heartbeat:Connect(function(dt)
            if not active then
                return
            end
            if not (char.Parent and hum.Parent and hum.Health > 0 and realHRP and realHRP.Parent and cloneHRP and cloneHRP.Parent) then
                stop()
                return
            end
            local now = os.clock()
            if now - lastRewire >= 1 then
                lastRewire = now
                pcall(rewire, char, realHRP, cloneHRP)
            end
            if now - lastVis >= 0.4 then
                lastVis = now
                pcall(setInvis, char, true)
            end
            if now - lastPose >= POSE_TIME then
                lastPose = now
                holdPose(char, hum)
            end
            local pos = cloneHRP.Position
            stepPose(char, hum, realHRP, pos)
            syncShadow(dt)
        end
        ))
    end
    local function canRun()
        local c = LP.Character
        local h = c and c:FindFirstChildOfClass("Humanoid")
        return c ~= nil and c.Parent ~= nil and h ~= nil and h.Health > 0
    end
    local function setWanted(v)
        v = v == true
        if wanted == v then
            return
        end
        wanted = v
        since = os.clock()
    end
    local function evalAuto()
        if not cfg.auto then
            setWanted(false)
            return
        end
        if not canRun() then
            setWanted(false)
            return
        end
        if LP:GetAttribute("Stealing") == true then
            setWanted(true)
            return
        end
        local c = LP.Character
        local root = c and (cloneHRP or findRoot(c))
        if root and inVictimBase(root.Position) then
            setWanted(true)
            return
        end
        setWanted(false)
    end
    keep(LP:GetAttributeChangedSignal("Stealing"):Connect(function()
        stealChangedAt = os.clock()
        evalAuto()
    end
    ))
    keep(RunService.Heartbeat:Connect(function()
        if not cfg.auto then
            return
        end
        evalAuto()
        local delay = tonumber(_G.ElsInvisAutoDelay) or 0.1
        if wanted and not active and canRun() and os.clock() - since >= delay then
            start()
        elseif not wanted and active and os.clock() - since >= delay then
            stop()
        end
    end
    ))
    keep(LP.CharacterAdded:Connect(function()
        wanted = false
        victimPlot = nil
        inBaseCache = false
        stop()
    end
    ))
    _G.ElsInvisStart = function()
        cfg.auto = true
        _G.ElsInvisAuto = true
        save()
        evalAuto()
        if wanted and not active then
            start()
        end
    end
    _G.ElsInvisStop = function()
        cfg.auto = false
        _G.ElsInvisAuto = false
        wanted = false
        save()
        stop()
    end
    _G.ElsInvisToggle = function()
        if cfg.auto or active then
            _G.ElsInvisStop()
        else
            _G.ElsInvisStart()
        end
    end
    _G.ElsInvisSet = function(on)
        if on then
            _G.ElsInvisStart()
        else
            _G.ElsInvisStop()
        end
    end
    _G.ElsInvisSetDepth = function(v)
        cfg.depth = math.clamp(tonumber(v) or 5, 0.5, 10)
        _G.ElsInvisDepth = cfg.depth
        save()
    end
    _G.ElsInvisSetAngle = function(v)
        cfg.angle = math.clamp(tonumber(v) or 180, 180, 360)
        _G.ElsInvisAngle = cfg.angle
        save()
    end
    _G.ElsInvisSetAutoRotate = function(v)
        cfg.autoRotate = v == true
        save()
    end
    _G.ElsInvisSetRecover = function(v)
        cfg.recover = v == true
        save()
    end
    _G.ElsInvisSetCycle = function(v)
        cfg.cycle = math.clamp(tonumber(v) or 1.8, 0, 10)
        _G.ElsInvisCycle = cfg.cycle
        save()
    end
    _G.ElsInvisSetCycleGap = function(v)
        cfg.gap = math.clamp(tonumber(v) or 0, 0, 1)
        _G.ElsInvisCycleGap = cfg.gap
        save()
    end
    _G.ElsInvisSetMode = function(m)
        if m == "reapply" or m == "rotate" or m == "off" then
            cfg.mode = m
            save()
        end
    end
    _G.ElsInvisSetPlace = function(p)
        if p == "floor" or p == "sky" or p == "auto" then
            cfg.place = p
            lastPlace = nil
            save()
        end
    end
    _G.ElsInvisSetSkyHeight = function(v)
        cfg.skyHeight = math.clamp(tonumber(v) or 4, 0, 30)
        save()
    end
    _G.ElsInvisSetSwapAngle = function(v)
        cfg.swapAngle = math.clamp(tonumber(v) or 0, 0, 360)
        save()
    end
    _G.ElsInvisGetConfig = function()
        return {
            auto = cfg.auto, depth = cfg.depth, angle = cfg.angle, autoRotate = cfg.autoRotate, recover = cfg.recover, cycle = cfg.cycle, gap = cfg.gap, mode = cfg.mode, place = cfg.place, skyHeight = cfg.skyHeight, swapAngle = cfg.swapAngle, active = active
        }
    end
    _G.ElsInvisCleanup = function()
        restarting = true
        stop()
        for _, c in ipairs(globalConns)
        do
            pcall(function()
                c:Disconnect()
            end
            )
        end
        table.clear(globalConns)
    end
    task.defer(function()
        evalAuto()
        if wanted and not active then
            start()
        end
    end
    )
end
]=====]
                                                                do
                                                                    local fn = loadstring(__sxeElsInvis)
                                                                    if fn then
                                                                        pcall(fn)
                                                                    end
                                                                end
                                                                task.spawn(function()
                                                                    local ok, err = pcall(function()
                                                                        local Players = game:GetService("Players")
                                                                        local RunService = game:GetService("RunService")
                                                                        local LocalPlayer = Players.LocalPlayer or Players.PlayerAdded:Wait()
                                                                        local function getBaseName(plot)
                                                                            local sign = plot:FindFirstChild("PlotSign")
                                                                            if sign then
                                                                                local lbl = sign:FindFirstChildWhichIsA("TextLabel", true)
                                                                                if lbl and lbl.Text ~= "" then
                                                                                    return lbl.Text
                                                                                end
                                                                            end
                                                                            return plot.Name
                                                                        end
                                                                        local function getAnimalInfo(podium)
                                                                            local name, mut, gen = nil, nil, nil
                                                                            for _, d in ipairs(podium:GetDescendants())
                                                                            do
                                                                                if d:IsA("TextLabel") and d.Text ~= "" then
                                                                                    local txt = d.Text
                                                                                    local lower = string.lower(txt)
                                                                                    if string.find(txt, "$", 1, true) and string.find(lower, "/s", 1, true) then
                                                                                        gen = txt
                                                                                    elseif not string.find(lower, "steal", 1, true) and not string.find(lower, "collect", 1, true) and not string.find(lower, "lock", 1, true) and not string.find(lower, "sell", 1, true) and not tonumber(txt) and #txt > 2 then
                                                                                        if not name then
                                                                                            name = txt
                                                                                        elseif not mut and #txt < 22 then
                                                                                            mut = txt
                                                                                        end
                                                                                    end
                                                                                end
                                                                            end
                                                                            return name, mut, gen
                                                                        end
                                                                        local function getPodiumPosition(podium)
                                                                            local base = podium:FindFirstChild("Base")
                                                                            local spawn = base and base:FindFirstChild("Spawn")
                                                                            if spawn and spawn:IsA("BasePart") then
                                                                                return spawn.Position + Vector3.new(0, 4, 0)
                                                                            end
                                                                            if podium.PrimaryPart then
                                                                                return podium.PrimaryPart.Position + Vector3.new(0, 4, 0)
                                                                            end
                                                                            local part = podium:FindFirstChildWhichIsA("BasePart", true)
                                                                            return part and (part.Position + Vector3.new(0, 4, 0))
                                                                        end
                                                                        -- [MODIFIÉ] Affichage des étiquettes/billboards sur TOUS les podiums de toutes les bases (sans filtre).
                                                                        local function ensurePodiumBillboard(podium, baseName)
                                                                            local pos = getPodiumPosition(podium)
                                                                            if not pos then
                                                                                return
                                                                            end
                                                                            local anchor = podium:FindFirstChild("SXE_PrioAnchor")
                                                                            if not anchor then
                                                                                anchor = Instance.new("Part")
                                                                                anchor.Name = "SXE_PrioAnchor"
                                                                                anchor.Size = Vector3.new(0.2, 0.2, 0.2)
                                                                                anchor.Transparency = 1
                                                                                anchor.Anchored = true
                                                                                anchor.CanCollide = false
                                                                                anchor.CanTouch = false
                                                                                anchor.CanQuery = false
                                                                                anchor.Parent = podium
                                                                            end
                                                                            anchor.Position = pos
                                                                            local bb = anchor:FindFirstChild("SXE_Prio")
                                                                            if not bb then
                                                                                bb = Instance.new("BillboardGui")
                                                                                bb.Name = "SXE_Prio"
                                                                                bb.AlwaysOnTop = true
                                                                                bb.Size = UDim2.new(0, 220, 0, 56)
                                                                                bb.StudsOffset = Vector3.new(0, 2, 0)
                                                                                bb.Parent = anchor
                                                                                local bg = Instance.new("Frame")
                                                                                bg.Name = "Bg"
                                                                                bg.Size = UDim2.new(1, 0, 1, 0)
                                                                                bg.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
                                                                                bg.BackgroundTransparency = 0.25
                                                                                bg.BorderSizePixel = 0
                                                                                bg.Parent = bb
                                                                                local corner = Instance.new("UICorner")
                                                                                corner.CornerRadius = UDim.new(0, 6)
                                                                                corner.Parent = bg
                                                                                local lbl = Instance.new("TextLabel")
                                                                                lbl.Name = "Info"
                                                                                lbl.Size = UDim2.new(1, - 8, 1, - 4)
                                                                                lbl.Position = UDim2.new(0, 4, 0, 2)
                                                                                lbl.BackgroundTransparency = 1
                                                                                lbl.TextColor3 = Color3.fromRGB(255, 220, 90)
                                                                                lbl.TextStrokeTransparency = 0.2
                                                                                lbl.Font = Enum.Font.GothamBold
                                                                                lbl.TextScaled = true
                                                                                lbl.Parent = bg
                                                                            end
                                                                            local name, mut, gen = getAnimalInfo(podium)
                                                                            local slotNum = tonumber(podium.Name)
                                                                            local n2, m2, g2
                                                                            if type(_G.SXE_PetInfo) == "function" then
                                                                                local plot = podium:FindFirstAncestorWhichIsA("Model") or podium.Parent and podium.Parent.Parent
                                                                                if plot then
                                                                                    n2, m2, g2 = pcall(_G.SXE_PetInfo, plot.Name, slotNum)
                                                                                    if n2 then
                                                                                        name = m2 or name;
                                                                                        mut = g2 or mut
                                                                                    end
                                                                                end
                                                                            end
                                                                            local lbl = bb:FindFirstChild("Bg") and bb.Bg:FindFirstChild("Info")
                                                                            if lbl then
                                                                                local parts = {
                                                                                    "[" .. tostring(baseName) .. "]"
                                                                                }
                                                                                if name then
                                                                                    table.insert(parts, tostring(name))
                                                                                end
                                                                                if mut then
                                                                                    table.insert(parts, "(" .. tostring(mut) .. ")")
                                                                                end
                                                                                if gen then
                                                                                    table.insert(parts, tostring(gen))
                                                                                end
                                                                                lbl.Text = table.concat(parts, " ")
                                                                            end
                                                                        end
                                                                        local function scanAll()
                                                                            local plotsFolder = workspace:FindFirstChild("Plots")
                                                                            if not plotsFolder then
                                                                                return
                                                                            end
                                                                            for _, plot in ipairs(plotsFolder:GetChildren())
                                                                            do
                                                                                local baseName = getBaseName(plot)
                                                                                local podiums = plot:FindFirstChild("AnimalPodiums")
                                                                                if podiums then
                                                                                    for _, podium in ipairs(podiums:GetChildren())
                                                                                    do
                                                                                        pcall(ensurePodiumBillboard, podium, baseName)
                                                                                    end
                                                                                end
                                                                            end
                                                                        end
                                                                        task.spawn(function()
                                                                            while true
                                                                            do
                                                                                scanAll()
                                                                                task.wait(1.5)
                                                                            end
                                                                        end
                                                                        )
                                                                        task.spawn(function()
                                                                            local playerGui = LocalPlayer:WaitForChild("PlayerGui", 15)
                                                                            if not playerGui then
                                                                                return
                                                                            end
                                                                            local function patchGui(gui)
                                                                                for _, obj in ipairs(gui:GetDescendants())
                                                                                do
                                                                                    if obj:IsA("TextLabel") or obj:IsA("TextButton") then
                                                                                        local t = obj.Text
                                                                                        if string.find(string.lower(t), "priority", 1, true) or string.find(string.lower(t), "brainrot", 1, true) then
                                                                                            obj.Visible = true
                                                                                        end
                                                                                    end
                                                                                end
                                                                            end
                                                                            for _, g in ipairs(playerGui:GetChildren())
                                                                            do
                                                                                if g:IsA("ScreenGui") then
                                                                                    pcall(patchGui, g)
                                                                                end
                                                                            end
                                                                            playerGui.ChildAdded:Connect(function(g)
                                                                                if g:IsA("ScreenGui") then
                                                                                    task.wait(0.2)
                                                                                    pcall(patchGui, g)
                                                                                end
                                                                            end
                                                                            )
                                                                        end
                                                                        )
                                                                    end
                                                                    )
                                                                    if not ok then
                                                                        warn("[SXE Visibility Mod] Error:", err)
                                                                    end
                                                                end
                                                                )
                                                                do
                                                                    local _UIS = game:GetService("UserInputService")
                                                                    local _RS = game:GetService("RunService")
                                                                    local _P = game:GetService("Players")
                                                                    local _LP = _P.LocalPlayer
                                                                    local _W = _G.SXE_Walk
                                                                    if _W then
                                                                        local function _applyW()
                                                                            if not _W.on then
                                                                                return
                                                                            end
                                                                            if _G.__SXE_VelFlying or _G.__SXE_TPStarted or _G.isCloning then
                                                                                return
                                                                            end
                                                                            local c = _LP and _LP.Character
                                                                            local h = c and c:FindFirstChildOfClass("Humanoid")
                                                                            if h and h.Health > 0 and h.WalkSpeed ~= _W.v then
                                                                                h.WalkSpeed = _W.v
                                                                            end
                                                                        end
                                                                        _RS.Heartbeat:Connect(_applyW)
                                                                        local function _hookH(c)
                                                                            local h = c and c:FindFirstChildOfClass("Humanoid")
                                                                            if not h then
                                                                                return
                                                                            end
                                                                            _applyW()
                                                                            h:GetPropertyChangedSignal("WalkSpeed"):Connect(_applyW)
                                                                        end
                                                                        if _LP and _LP.Character then
                                                                            _hookH(_LP.Character)
                                                                        end
                                                                        if _LP then
                                                                            _LP.CharacterAdded:Connect(_hookH)
                                                                        end
                                                                        _UIS.InputBegan:Connect(function(inp, gpe)
                                                                            if gpe then
                                                                                return
                                                                            end
                                                                            if inp.KeyCode == Enum.KeyCode.G then
                                                                                _W.v =(_W.v <= 16) and 26 or 16
                                                                                _W.on = true
                                                                                pcall(function()
                                                                                    if writefile then
                                                                                        writefile("SXE_Cfg.json", game:GetService("HttpService"):JSONEncode(_W))
                                                                                    end
                                                                                end
                                                                                )
                                                                                if _G.SXE_PaintWalk then
                                                                                    _G.SXE_PaintWalk()
                                                                                end
                                                                                _applyW()
                                                                            end
                                                                        end
                                                                        )
                                                                    end
                                                                end
                                                                task.spawn(function()
                                                                    local P = game:GetService("Players")
                                                                    local lp = P.LocalPlayer
                                                                    while not lp
                                                                    do
                                                                        P:GetPropertyChangedSignal("LocalPlayer"):Wait();
                                                                        lp = P.LocalPlayer
                                                                    end
                                                                    local function unlockInv()
                                                                        local ok, StarterGui = pcall(game.GetService, game, "StarterGui")
                                                                        if ok and StarterGui then
                                                                            pcall(function()
                                                                                StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, true)
                                                                            end
                                                                            )
                                                                        end
                                                                        local pg = lp:FindFirstChildOfClass("PlayerGui")
                                                                        if pg then
                                                                            for _, g in ipairs(pg:GetChildren())
                                                                            do
                                                                                if g:IsA("ScreenGui") and g.Name ~= "SXENearest" and g.Name ~= "SXEStealTarget" then
                                                                                    if not g.Enabled then
                                                                                        g.Enabled = true
                                                                                    end
                                                                                    local bp = g:FindFirstChild("Backpack", true)
                                                                                    if bp and bp:IsA("GuiObject") and not bp.Visible then
                                                                                        bp.Visible = true
                                                                                    end
                                                                                end
                                                                            end
                                                                        end
                                                                    end
                                                                    unlockInv()
                                                                    task.spawn(function()
                                                                        while true
                                                                        do
                                                                            task.wait(1)
                                                                            unlockInv()
                                                                        end
                                                                    end
                                                                    )
                                                                end
                                                                )