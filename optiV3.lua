do local __pok,__perr=pcall(function()
_G.__SXE_T0=_G.__SXE_T0 or os.clock()
if _G.__SXE_Prelude then return end
_G.__SXE_Prelude=true
pcall(function() local UGS=UserSettings():GetService("UserGameSettings") UGS.SavedQualityLevel=Enum.SavedQualitySetting.QualityLevel1 end)
pcall(function() settings().Rendering.QualityLevel=Enum.QualityLevel.Level01 end)
if type(setfflag)=="function" then
local F={DebugRenderMeshPauseContentRequests="true",DebugContentProviderSkipPreloadFromTextureManager="true",DebugPauseVoxelizer="true",DebugFRMQualityLevelOverride="1",RenderLocalLightUpdatesMax="1",RenderLocalLightUpdatesMin="1",FastGPULightCulling3="True",DebugDisableExpensiveDedupNetAssetCompare="true",TM2SkipMipsForUnstreamable2="True",FixTextureCompositorFramebufferManagement2="True"}
for k,v in pairs(F) do pcall(setfflag,k,v) end
end
local NAMES={RobloxLoadingGUI=true,DevGUIBlackoutCurtain=true}
local function Hide(o) if o:IsA("LayerCollector") then pcall(function() o.Enabled=false end) end end
local function Lift(o) if not NAMES[o.Name] then return end Hide(o) for _,d in ipairs(o:GetDescendants()) do Hide(d) end o.DescendantAdded:Connect(Hide) end
local cg=game:FindFirstChildOfClass("CoreGui")
if cg then cg.ChildAdded:Connect(Lift) for _,c in ipairs(cg:GetChildren()) do Lift(c) end end
task.spawn(function() local RF=game:GetService("ReplicatedFirst") pcall(RF.RemoveDefaultLoadingScreen,RF) end)
end)
if not __pok then warn("[SXE] prelude: "..tostring(__perr)) end
end

local __sxeLoaderOk=(function()
local a={cache={}}
do
  do local function __modImpl()
    local sc={}
    return function(b)
      local c=sc[b]
      if c then return c end
      local ok,s=pcall(game.GetService,game,b)
      if ok and typeof(s)=="Instance" then sc[b]=s return s end
      c=game:FindFirstChildOfClass(b)
      while not c do task.wait() c=game:FindFirstChildOfClass(b) end
      sc[b]=c
      return c
    end
  end
  function a.a() local b=a.cache.a if not b then b={c=__modImpl()} a.cache.a=b end return b.c end end

  do local function __modImpl()
    local b={AMPVerifiedTelemetryHundredthsPercentage='0',AdIntegrationEventsThrottlePointsHundredthsPercent='0',AdIntegrationImpressionEventThrottleEventIngestHundredthsPercent='0',AdIntegrationViewableTimeEventThrottleEventIngestHundredthsPercent='0',AdditionalPrePauseStatsHundredthsPercentage='0',AnalyticsCDNProbeInfluxPermyriad='0',AnalyticsForXBoxCrash_JoinInfluxHundredthsPercentage='0',AnalyticsNS1CDNProbeChancePercent='0',AppConfigurationTelemetryNewEventsThrottleHundredthsPercent='0',AppConfigurationTelemetryThrottleHundredthsPercent='0',AssetRequestPointsHundredthsPercent='0',AssetRequestStatsHundredthsPercent='0',AssetResolutionWorkflowStatsHundredthsPercent='0',AssetResolutionWorkflowTelemetryFailureEventThrottleHundredthsPercent='0',AssetServiceComposeDecalAsyncLoggingHundredthsPercentage='0',AssetWorkflowTelemetryEventThrottleDeferredAssetsPerMillionth='0',AssetWorkflowTelemetryEventThrottlePerMillionth='0',AtlasOverflowReportHundredthsPercent2='0',AvatarChatSubsessionStatsEventThrottleHundrethsPercentV2='0',AvatarFacechatLODCameraDisableTelemetryThrottleHundrethsPercent='0',AvatarFacechatPipelinePerformanceTelemetryThrottleHundrethsPercent='0',AvatarFacechatReplicationOverRCCTelemetryThrottleHundrethsPercent='0',BadgesApiUsageTelemetryHundredthsPercent='0',BatchAssetAPIWorkflowStatsHundredthsPercent='0',BatchLogMessageIngestHundredthsPercent='0',BgUpdateRedirectsHttpErrInfluxHundredthsPercentage='0',BrandProjectDecisionTelemetryThrottleHundredths='0',BrowserTrackerIdTelemetryThrottleHundredthsPercent='0',CEVLowMemoryWarningIgnoredTelemetryThrottleHundredthsPercent='0',CEVLowMemoryWarningTelemetryThrottleHundredthsPercent='0',CLI179323ReportHundredthsPercent='0',CLI193954AddCsgDictionaryServiceTelemetrySessionEventHundredths='0',CLI202494ReportThrottleHundredthsPercent='0',CLI46794SendInputTelemetryHundredthsPercentage='0',CLI52064InfluxHundredthsPercentage='0',CLI61964InfluxThresholdHundredths='0',CaaTelemetryThrottleHundredthsPercent='0',CafTelemetryIntegrationAppLaunchTelemetryThrottleHundredthsPercent='0',CanvasGroupRenderPath_ReportHundredthsPercent='0',CapabilityErrorDetailedEventIngestHundredthsPercentage='0',CapabilityErrorDetailedPointsHundredthsPercentage='0',CapabilityRegularUseEventIngestHundredthsPercentage='0',CapabilityRegularUsePointsHundredthsPercentage='0',CapabilityTelemetryThrottleHundredthsPercent='0',CapabilityUnassignedUseEventIngestHundredthsPercentage='0',CapabilityUnassignedUsePointsHundredthsPercent='0',CharacterLoadingEventConnectionTelemetryThrottleHundredthsPercent='0',ClientConnectionAttemptResultPointsThrottleHundredthsPercent='0',ClientLightingTechnologyChangedTelemetryThrottleHundredthsPercent='0',ClientNetworkInfluxHundredthsPercentage='0',ClientReplicatorStatsEventsThrottleHP='0',ClientReportInitExpJobStatsHundredthPercent='0',ClientReportLuaConnectionSignalsInfluxHundrethsPercentage='0',ClientSideUserHashingTelemetryThrottleHundredthsPercent='0',ClientStatsWithFacsBWPerHundPercent='0',CollectAnalyticsForSystemMenu='false',CollectSessionBatteryTelemetry='false',CollectionServicePerformanceTelemetryThrottleHP='0',CollectionsQueryUsageTelemetryEnabled='false',ComponentManagerTelemetryThrottleHundrethsPercent='0',ComponentMapLiveStatsThrottleHundredthsPercent='0',ConfigModuleRequireAttemptReportHundredthsPercentage='0',ConnectionClosedPointsThrottleHundredthsPercent='0',ContentProviderPreloadHangTelemetryHundredthsPercentage='0',CookieProtocolAnalyticsHundredthsPercentage='0',CookieProtocolAnalyticsPriorityHundredthsPercentage='0',CoreGuiRenderOverflowKicksReportHundredthsPercent='0',CoreScriptTelemetryDownSamplingThousandthsPercent='0',CoreScriptsAnalyticsHundredthsPercentage='0',CrashUploadForceFullPercentagePlaceId='0',CrashUploadToBacktracePercentage='0',CrashUploadToSentryWindowsPercentage='0',CsgOperationMetricsHundredthsPercentage='0',DPJProgressHaltReportThrottleHP='0',DataModelPatcherErrorInfluxHundredthsPercentage='0',DataModelPatcherFunnelInfluxHundredthsPercentage='0',DataPingTracerFpsInfoThrottleHundredthsPercent='0',DataStoreInfluxReportNonParsableDataPerMyriad='0',DataStoreInfluxReportNonParsableDataPerMyriadWithKey='0',DestroyedModuleRequireReportHundredthsPercentage='0',DetailedBandwidthStatsInfluxHundrethsPercentage='0',DisconnectReasonDiagThrottlePercent='0',DownloadBandwidthNetworkIdFailInfluxHundredthsPercentage='0',DragDetectorDragAnalyticsThrottleHundredthsPercent='0',DynamicReloaderFailureInfluxHundrethsPercentage='0',DynamicReloaderFileFailureInfluxHundredthsPercentage='0',DynamicTextureManagerReportingHundredthsPercent='0',EditableImageEventStreamReportPercent='0',EditableImageInitLoggingHundredthsPercentage='0',EditableMemoryTelemetryHundredthsPercentage='0',EditableMeshAPIUsageLoggingHundredthsPercentage='0',EditableMeshInitLoggingHundredthsPercentage='0',EditableMeshRuntimeErrorLoggingHundredthsPercentage='0',EditableMeshSessionLoggingHundredthsPercentage='0',EditableMeshUnpublishLoggingHundredthsPercentage='0',EditableSessionTelemetryHundredthsPercentage='0',EmitFSSizeTelemetry='false',EmitFSUploadTelemetry='false',EmitOpTypeInRCCTelemetry='false',EmitSSSnapSizeTelemetry='false',EnableAdRewardNotificationTelemetry='false',EnableAnimatorApiTelemetryToGrafana='false',EnableAudioPlayerTelemetry2='false',EnableAvatarChangeTelemetryJoinDelay='false',EnableAvatarFacechatReplOverRCCTelemetry='false',EnableCCLAbilityUsageTelemetry='false',EnableCCLCustomAbilityPointsSampling='false',EnableCCLLibraryLoadTelemetry='false',EnableCanvasGroupRenderPathTelemetry2='false',EnableCppSoundTelemetry7='false',EnableCrossExperienceVoiceIgnoreLowMemoryWarningTelemetry='false',EnableDLICAdoptionTelemetry='false',EnableDeprecatedPerformPurchaseTelemetry='false',EnableDesktopWebViewTelemetry='false',EnableDesktopWebViewTelemetryUrlField='false',EnableForceOTAAnalytics='false',EnableInExperienceAvatarChangeTelemetry='false',EnableLogCullingTelemetryForControl='false',EnableModifiedAudioTelemetry='false',EnablePartyVoiceMemoryPhaseTelemetry='false',EnablePaymentsProtocolPerformSubscriptionPurchaseTelemetry='false',EnablePerfDataGatherTelemetry2='false',EnablePerfStatsAPI='false',EnablePlayersGetFriendsAsyncTelemetry='false',EnablePreloadingTelemetry='false',EnableRobloxSubscriptionPurchaseEngineTelemetry='false',EnableUploadTelemetry='false',EnableWebGameJoinBtidTelemetry='false',EnableWebLoginTokenTelemetry='false',EngineStabilityRandomDeferReportingPercentage='0',EngineStabilityReportThrottleHundredthsPercent='0',EphemeralStatsInfluxReportingPriorityHundredthsPercent='0',EphemeralStatsInfluxReportingThrottleHundredthsPercent='0',EventIngestInstrumentThrottleHundrethsPercent='0',ExtractPackageDefinition_DehydrationGameRccPointsHundredthsPercent='0',ExtractPackageDefinition_DehydrationTelemetryHundredthsPercent='0',ExtractPackageDefinition_HydrationGameRccPointsHundredthsPercent='0',ExtractPackageDefinition_HydrationTelemetryHundredthsPercent='0',FrustumPerfTelemetryThrottleHP='0',GamePassPurchaseAnalyticsThrottleHundredthsPercent='0',GamePhysicsMetricsReportingHundredthsPercentage='0',GetDiskUsageSamplingPercent='0',GpuHDRSupportReportThrottleHundredthsPercent='0',GraphicsVulkanAnalyticsHundredthPercent='0',GroupsApiUsageTelemetryHundredthsPercent='0',GuiClassUsageAnalytics_ReportHundredthsPercent='0',GuiServiceChromeSignalAPIAnalytics_ReportHundredthsPercent='0',GuiServiceMenuConnectionTelemetry_ReportHundredthsPercent='0',GuiServiceSetMenuOpenTelemetry_ReportHundredthsPercent='0',HSRMismatchTelemetryHundredthsPercentage='0',Http2StatsHundredthsPercent='0',HttpBatchApiShutdownInfluxHundrethsPercentage='0',HttpCacheCleanupMetricsHundredthsPercent='0',HttpConnTrackPointsHundredthsPercent='0',HttpConnXferPointsHundredthsPercent='0',HttpDownloadBandwidthInfluxHundredthsPercentage='0',HttpDownloadBandwidthInfluxHundredthsPercentageV2='0',HttpGAFailureReportPercent='0',HttpInfluxHundredthsPercentage='0',HttpInfluxReportsPerMillion='0',HttpReportCLI111800HundredthsPercent='0',HttpServiceAggregateBandwidthReportThrottleHundredthsPercentage='0',HttpServiceBandwidthReportThrottleHundredthsPercentage='0',HttpServiceEventReportThrottleHundredthPercent='0',HttpServiceOpenCloudReportUrlHundredthsPercentage='0',HttpServicePluginRequestReportThrottleHundredthPercent='0',HttpServiceRequestTimeReportThrottleHundredthsPercentage='0',HttpServiceTlsProbeInfluxHundredthsPercentage='0',HttpServiceTransportFailureInfluxHundredthsPercentage='0',HttpStatsDnsErrorInfluxReportsPerMillion='0',HttpStatsErrorInfluxReportsPerMillion='0',HttpWrapperTelemetryHundredthsPercent='0',HumanoidAssetSwapperOnApplyNewMakeupAssetsLoggingHundredthsPercentage='0',HumanoidSimWorldReportPercentageHundredths='0',HumanoidStateChangeEventIngestThrottleHundrethsPercent='0',IASReportPlaceStatUsageHundrethsPercent='0',ISRInputPingStatsTelemetryThrottleHundredthsPercent='0',IdempotentDevProductPurchaseAnalyticsThrottleHundredthsPercent='0',IkControlTelemetryEventsThrottleHundrethsPercent='0',ImmersiveAdImpressionEventPointsThrottleHundrethsPercent='0',ImmersiveAdLoadPointsThrottleHundrethsPercent='0',ImmersiveAdPerfDataPointsThrottleHundrethsPercent='0',ImmersiveAdProgressPointsThrottleHundrethsPercent='0',ImmersiveAdTeleportEventPointsThrottleHundrethsPercent='0',ImmersiveAdUnloadPointsThrottleHundrethsPercent='0',ImmersiveAdVideoCompletionEventPointsThrottleHundrethsPercent='0',ImmersiveAdViewableImpressionPointsThrottleHundrethsPercent='0',InferredCrashReportToBacktraceThrottleHundredthsPercentage='0',InfluxReportRCCStatsHundredthsPercentage='0',InfluxReportingPackageAnalyticsHundrethsPercent='0',IntegrityCheckedProcessorReportHttpFailureMessageHundredthsPercentage='0',IntegrityCheckedProcessorReportPlayerIntegrityAnalyticsHundredthsPercent='0',InvalidNumPropertyAssignReportHundredthsPercentage='0',InvalidStringAtomReportHundredthsPercentage='0',InvalidTelemetryInputEventThrottleHundredthsPercentage='0',JoinAllInfluxHundredthsPercentage='0',JoinGameFailureInfluxHundredthsPercentage='0',JoinInfluxHundredthsPercentage='0',JoinInfoLengthReportHundredthsPercentage='0',KeyboardLayoutUsage_ReportHundredthsPercent='0',LDLPGSStatsRatePercent='0',LargePropertiesAnalyticsHundredthsPercentage='0',LcDeformerPropertySetEventHundredthsPercentageSentEventIngest='0',LegacyStyleUsed_ReportPercentHundredths='0',LegacyTelemetryStatsActionThrottleHundredthsPercent='0',LibMpTelemetrySamplePermyriad='0',LinkingProtocolInfluxEventIngestsHundredthsPercentage='0',LinkingProtocolInfluxHundredthsPercentage='0',LinkingProtocolInfluxPointsHundredthsPercentage='0',LinkingProtocolInfluxPriorityHundredthsPercentage='0',LmsDisableReportingHundredthPercent='0',LmsInfluxDbHundredthsPercentage='0',LoadAssetAsyncTelemetryThrottleHundredthsPercent='0',LoadAssetTelemetryThrottleHundredthsPercent='0',LoadAssetVersionTelemetryThrottleHundredthsPercent='0',LoadStreamAnimationFailureTelemetryHundredthsPercentage='0',LocServicePerformanceAnalyticsHundredthsPercentage='0',LocalizationAnalyticsSamplesPerMillion='0',LocalizationTableAnalyticsSenderClientToServerSampleRateHundrethsPercent='0',LocalizationTableAnalyticsSenderServerToHttpSampleRateHundrethsPercent='0',LogLineReportingHundredthsPercent='0',LogReportingStatsHundredthsPercent='0',LongAvatarAssetTelemetryThrottleHundredthsPercent='0',LuaGcStatsCycleEphemeralHundrethsPercentage='0',LuaGcStatsEphemeralHundrethsPercentage='0',LuaGcStatsInfluxHundrethsPercentage='0',LuaGcStatsNonDefaultInfluxHundrethsPercentage='0',LuauCodegenAggregateStatsEventHundredthsPercent='0',LuauCodegenStatsEventHundredthsPercent='0',LuauHeapProfilerTelemetryHundredthsPercentage='0',LuauRefinementTelemetryInfluxPriorityHundredthsPercentage='0',LuobuDevPublishAnalyticsHundredthsPercentage='0',MarketplaceApiUsageTelemetryHundredthsPercent='0',MemoryPageFaultsTelemetryEnabledHundredthPercent='0',MeshCompressionSampleRateHundredthsPercent='0',MeshSimplificationLoggingHundredthPercentage='0',MissingDataPingReportThrottleHundredthsPercent='0',NavigationServiceInfluxDbPercentStatsReported='0',NetPermEventReportPerMyriadEventIngest='0',NetworkDataSenderHaltReportThrottleHP='0',NetworkEmulationConfigPointsThrottleHundredthsPercent='0',NetworkFilterReportSizingRemovalCharacterHundrethsPercentage='0',NetworkObjectsStatsHundredthsPercentage='0',NetworkPhysicsSenderHaltReportThrottleHP='0',NetworkReportJDIProcessingKibanaPerHunPercent='0',NewCSGAPISessionStatsHundredthsPercentage='0',NewSettingsEndpointExceptionInfluxPermyriad='0',OpenTelemetrySampleRateHundredthPercent='0',PPJProgressHaltReportThrottleHP='0',PackageAnalyticsHundredthsPercentage='0',PacketErrorInfluxHundredthsPercentage='0',ParallelLuaStatsEventHundredthsPercent='0',ParallelLuaStatsInfluxHundrethsPercentage='0',PathfindingHFBHighMemoryThrottleHundrethsPercentPoints='0',PathfindingHighComputeImplTimeReportThrottleHundrethsPercentPoints='0',PathfindingLargeTileThrottleHundrethsPercentPoints='0',PathfindingPartPositionExceedTileCapacityThrottleHundrethsPercentPoints='0',PathfindingRaycastLoopCapThrottleHundrethsPercentPoints='0',PathfindingStatsPerRequestThrottleHundrethsPercentEIPerRequest='0',PathfindingStatsPerRequestThrottleHundrethsPercentEIPerSession='0',PathfindingStatsPerRequestThrottleHundrethsPercentPoints='0',PerPauseStatsInfluxHundredthsPercentage='0',PercentApiRequestsRecordGoogleAnalytics='0',PercentReportingLeaveGameAnalytics='0',PercentileTelemetryHundredPercent='0',PerfDataAdaptiveTelemetryV2ThrottleHundredthsPercent='0',PerfDataOnTelemetryV2ThrottleHundredthsPercent='0',PerformanceControlComputeTelemetryHundredthPercentageSentEventIngest='0',PerformanceControlComputeTelemetryHundredthPercentageSentPoint='0',PerformanceControlEventIngestHundredthPercentageSent='0',PerformanceControlPointsHundredthPercentageSent='0',PerformanceControlTelemetryHundredthPercentageSentEventIngest='0',PerformanceControlTelemetryHundredthPercentageSentPoint='0',PerformanceTelemetryGlobalThrottleHundredthsPercent='0',PhysicsMemoryTelemetryHundredthsPercentage='0',PlayerApiUsageTelemetryHundredthsPercent='0',PlayerHumanoidTypeAnalyticsReportPercent='0',PlayersApiUsageTelemetryHundredthsPercent='0',PostJoinSetsStatsHundredths='0',PredictedSpawnPrewarmStatsThrottleHP='0',ProductInfoCacheInvalidatedTelemetryHundredthsPercent='0',PurchasePayloadOutcomeTelemetryThrottleHundredthsPercent='0',RCCPhysicsSimulationLoadStatsReportingThresholdPercentHundredths='0',RCCSimulatingInterpolationCorrectionDistanceReportingThresholdPercentHundredths='0',RCCThumbnailReportHundredthsPercent='0',RM3T0CadenceExperimentTelemetryHundredthsPercent='0',RUCalculation_ReportHundredthsPercent='0',RUDryRunTelemetryHundredthsPercent='0',RakNetDecryptionFailureReportHundredthsPercent='0',RakNetMissingPingPongReportThrottleHundredthsPercent='0',RakNetPingTracePointsEventThrottlePerMillion='0',RakNetStoppedProductionReportHundredthsPercentage='0',RaknetBandwidthInfluxHundredthsPercentageV2='0',RaknetDownloadBandwidthInfluxHundredthsPercentage='0',RbxStorageCategoryStatsThrottleHP='0',RbxStorageRollingStatsHundredthsPercent='0',RbxTelemetryForTelemetryBindingsEventThrottleHundredthsPercentage='0',RbxTransportDummyClientPingStatsThrottleHP='0',RbxmFileManagerOperationalEventLoggingThrottleHundredthsPercent='0',RccTemporaryAutosaveLoggingPercentage='0',RealtimeMediaRtcStatsThrottleHundredthsPercent='0',ReceiptHandlingTelemetryEventHundredthsPercent='0',RenderReportShadowMapUpdateTimeHundredthPercent='0',RenderShaderLoadAnalyticsHundredthPercent='0',ReplicatorDataPingReportHundredthPercentage='0',ReplicatorJdiReportThrottlePercent='0',ReplicatorJoinDataItemStatsInfluxHundrethsPercentage='0',ReplicatorJoinDataItemV2StatsInfluxHundrethsPercentage='0',ReplicatorJoinSnapInfluxHundrethsPercentage='0',ReplicatorVariantSpeedReportPerHundredthPercentage='0',ReportAUMPAnalyticsPercentageHundredths='0',ReportAnimationReplicationTelemetry='false',ReportBadGlyphProviderIdHundredthsPercent='0',ReportBaseNetworkMetricsStatsHundredths='0',ReportBasePlayerGuiClassUsageTelemetryHundredthsPercent='0',ReportBatchedRaycastTelemetry='false',ReportCharHashDescriptionLCEventsThrottleHundrethsPercent='0',ReportClientJoinRxStatsHundrethsPercentage='0',ReportClientProcessPacketMetricsStatsHundredths='0',ReportContextActionServiceBindEventsHundrethsPercent2='0',ReportControllerManagerPercent='0',ReportDeadKickCodeUsageDetailedHundredthsPercentage='0',ReportDeadKickCodeUsageHundredthsPercentage='0',ReportDebugCallstackThrottleHundredthPercent='0',ReportDropPktStatsToInflux_HundredthsPercentage='0',ReportGamepadUsageEventThrottleHundrethsPercent='0',ReportHangStatusThrottleHundredthPercent='0',ReportHumanoidRigPercentageHundredths='0',ReportInteractivitySelectionModeSummaryEventThrottleHundrethsPercent='0',ReportJoinDataItemCacheEfficiencyHundrethsPercentage2='0',ReportJoinDataItemV2CacheEfficiencyHundrethsPercentage2='0',ReportJoinInstaceStatsToEventIngestHundredthsPercent='0',ReportLatencyStatsHundredthsPercentage='0',ReportLightTypeTelemetry='false',ReportLodDataStatsHundredthsPercentage='0',ReportManifestParseLoadingErrorHundrethsPercentage='0',ReportMeshLodTelemetry='false',ReportMeshManagerUsedUnusedTelemetry='false',ReportMeshManagerVersionTelemetry='false',ReportMeshStreamingTelemetry3='false',ReportNetworkSyncMemoryUsage2HundredthsPercentage='0',ReportOutputDeviceInfoEventRateHundredthsPercentage='0',ReportOutputDeviceInfoRateHundredthsPercentage='0',ReportParameterContentHundredthsPercent='0',ReportPath2DAnalyticsEnabled_Perf='false',ReportPath2DInstanceAPICallsHundrethsPercent='0',ReportPath2DRecomputeTimeHundrethsPercent='0',ReportPhysicsFPSStatsForInfluxHundredthsPercentage='0',ReportRTLSupportValueThrottleHundrethsPercent='0',ReportRaknetDeferredTimeMsHundredthsPercentage='0',ReportRbxTransportTimeDifferenceTelemetry='false',ReportRbxTransportTimeInitializationTelemetry='false',ReportRecordingDeviceInfoEventRateHundredthsPercentage='0',ReportRecordingDeviceInfoRateHundredthsPercentage='0',ReportReplicateDestroySettingInfluxHundredthsPercentage='0',ReportReplicatorSessionSummaryStatsToInfluxHundredthsPercent='0',ReportReplicatorStatsToInfluxHundredthsPercent='0',ReportRigDescriptionCountTelemetry='false',ReportSimulationToFBLatencyInfluxHundredthsPercentage='0',ReportTextScraperHttpFailureMessageHundredthsPercentage='0',ReportTextureStreamingTelemetry7='false',ReportTimeBetweenTTClientHundredthsPercentage='0',ReportTimeBetweenTTServerHundredthsPercentage='0',ReportTopReplicationContainerAndAvatarStatsHundredths='0',ReportUserInputServiceGestureEventsHundrethsPercent='0',ReportVREnabledEventThrottleHundrethsPercent3='0',ReportVRRefreshRateChangeBelowLowerBoundThrottleHundrethsPercent='0',ReportVirtualCursorEventThrottleHundrethsPercent3='0',ReportollectionServiceEventThrottleHundrethsPercent='0',RestrictedReadStatsHundredthsPercent='0',RobloxTelemetryAvatarEditorServiceItemDetailsBatchingAnalyticsThrottleHundredthsPercent='0',RobloxTelemetryAvatarMetricsTrackSingularAssetRequestThrottleHundredthsPercent='0',RobloxTelemetryClientDisconnectEventsThrottleHundredthsPercent='0',RobloxTelemetryClientDisconnectPointsThrottleHundredthsPercent='0',RobloxTelemetryDeveloperSubscriptionProductInfoAnalyticsThrottleHundredthsPercent='0',RobloxTelemetryGamePassOwnershipBatchingAnalyticsThrottleHundredthsPercent='0',RobloxTelemetryGamePassesProductInfoBatchingAnalyticsThrottleHundredthsPercent='0',RobloxTelemetryGetBundleDetailsBatchingAnalyticsThrottleHundredthsPercent='0',RobloxTelemetryLoadTestEndThrottleHundredthsPercent='0',RobloxTelemetryLoadTestEndV2ThrottleHundredthsPercent='0',RobloxTelemetryLoadTestStartThrottleHundredthsPercent='0',RobloxTelemetryLogDeleteFailureEventThrottleHundredthsPercent='0',RobloxTelemetryMarketplaceDeprecatedSubscriptionFuncUseThrottleHundredthsPercent='0',RobloxTelemetryPacketMissFrameWindowMetricsThrottleHundredthsPercent='0',RobloxTelemetryProductInfoBatchingAnalyticsThrottleHundredthsPercent='0',RobloxTelemetryProductInfoBatchingValidationAnalyticsThrottleHundredthsPercent='0',RobloxTelemetryRankProductsBatchingAnalyticsThrottleHundredthsPercent='0',RobloxTelemetryRccDisconnectEventsThrottleHundredthsPercent='0',RobloxTelemetryRccDisconnectPointsThrottleHundredthsPercent='0',RobloxTelemetryRealtimeConnectionEventsThrottleHundredthsPercent='0',RobloxTelemetryRealtimeEventsThrottleHundredthsPercent='0',RobloxTelemetrySharedStringReplicationPointsThrottleHundredthsPercent='0',RobloxTelemetryStatThresholdHundredthsPercent='0',RobloxTelemetryTopRecommendedProductsBatchingAnalyticsThrottleHundredthsPercent='0',RuntimeContentTelemetryHundredthsPercentage='0',RuntimeInjectorTelemetryThrottleHundredthsPercent='0',RuppDeserializationErrorReportHundredthsPercent='0',ScreenGuiSafeAreaPropertiesAnalyticsEventIngest_ReportHundredthsPercent='0',ScreenGuiTopbarSafeInsetsAnalyticsEventIngest_ReportHundredthsPercent='0',ScreenTimeStatReporterToInfluxHundredthsPercentage='0',ScriptContextTelemetryThrottleHundredthsPercent='0',SendJoinTimeDeltasToDiagLuobu_HundredthsPercentage='0',SendJoinTimeDeltasToDiag_HundredthsPercentage='0',SendLegacyChatTelemetry='false',SendLowMemoryTelemetry2='false',SendRenderFidelityTelemetry2='false',SendScreenOrientationToEventIngestHundredthsPercentage='0',ServerReportRakNetBandwidthTelemetryHundredthsPercentage='0',ServerStatsReportingPerHundPercent='0',SessionPauseStatsInfluxHundredthsPercentage='0',SessionReportAppSuccessEventIngestThrottleHundredthsPercent='0',SessionReportAppSuccessPointsThrottleHundredthsPercent='0',SessionReportCrashErrorEventIngestThrottleHundredthsPercent='0',SessionReportCrashErrorPointsThrottleHundredthsPercent='0',SessionReportSuccessEventIngestThrottleHundredthsPercent='0',SessionReportSuccessPointsThrottleHundredthsPercent='0',SessionStreamTotalStatsThrottleHP='0',SimAeroDedupCollisionTelemetryHundredthsPercentage='0',SimFluidSaveOrPublishStatsHundredthsPercentage='0',SimFluidSessionStatsHundredthsPercentage='0',SimPhysicsSteppingMethodStatsHundredthsPercentage='0',SimReportAveWorldstepTimeEventIngestPercent='0',SimReportAveWorldstepTimePercent='0',SlimControllerACRRequestEventEventIngestThrottleHundredthsPercent='0',SlimControllerACRRequestEventPointsThrottleHundredthsPercent='0',StrictStringConvertReportHundredthsPercentage='0',StyleQueryUsageAnalytics_ReportHundredthsPercent='0',StylingAnalyticsHundredthsPercentage='0',StylingAnalyticsPostGameSessionEventHundredthsPercentage='0',SurfaceControllerErrorTelemetryThrottleHundredthsPercent='0',TaskLibExclusiveReportHundredthsPercentage='0',TaskLibReportBadDesynchronizeCallHundrethsPercentage='0',TaskLibReportBadSynchronizeCallHundrethsPercentage='0',TcClientReplicatorStatsEventsThrottleHP='0',TcServerReplicatorStatsEventsThrottleHP='0',TeamCreateSaveCompressionFailureTelemetryThrottleHundredthsPercent='0',TelemetryContextInfoMismatchThrottleHundredthPercent='0',TelemetryProfilerHundredthsPercentage='0',TelemetryStressTestPerMyriad='0',TelemetryStressTestPerMyriad2='0',TeleportClientNetworkErrorInfluxHundredthsPercentage='0',TeleportErrorDebugInfluxHundredthsPercentage='0',TeleportExceptionInfluxHundredthsPercentage='0',TeleportV2InvocationsAnalyticsInfluxHundredthsPercentage='0',TeleportV2InvocationsInfluxHundredthsPercentage='0',TeleportV2TeleportSuccessInfluxHundredthsPercentage='0',TeleportValidationErrorInfluxHundredthsPercentage='0',TextChatServiceRoundtripLatencySampleRateHundrethsPercent='0',TextChatTelemetrySendAsyncFailureThrottlePermyriad='0',TextSafetyAnalyticsSenderClientToServerSampleRateHundrethsPercent='0',TextScraperReportMatchedExpiredSourceHundredthsPercent='0',TextUsageData_ReportHundredthsPercent='0',TouchQueueMetricsInfluxHundredthsPercentage2='0',TraceRouteTelemetryRealThrottleHundredthsPercent='0',TraceRouteTelemetryThrottleHundredthsPercent='0',TrackingGcStatsHundredths='0',UICornerStats_ReportHundredthsPercent='0',UIDragDetectorDragAnalyticsThrottleHundredthsPercent='0',UIListLayoutStats_ReportHundredthsPercent2='0',UIPerfSplitCoreDev_ReportHundredthsPercent2='0',UISYS1483_ReportRatePercentHundredths='0',UIScrollingTime_ReportHundredthsPercent2='0',UIShadowStats_ReportHundredthsPercent='0',UIStylingUpdateTime_ReportHundredthsPercent='0',UITimeOnGameLoaded_ReportHundredthsPercent='0',Vector3CurveTelemetryEventsThrottleHundrethsPercent='0',VideoFrameErrorMetricsReportHundredthsPercent='0',VideoMetricsABRReportPlaySessionHundredthsPercent='0',VideoMetricsClientHundredthsPercent='0',VideoMetricsClientHundredthsPercentMomentsOverride='0',VideoMetricsServiceHundredthsPercent='0',VideoOldEncryptedVideoFormatMetricsReportHundredthsPercent='0',VideoRCCMetricsReportHundredthsPercent='0',VideoSamplerCreatedHundredthsPercent='0',VideoSamplerGetSamplesAtTimesAsyncHundredthsPercent='0',VideoServiceMetricsEventstreamReportHundredthsPercent='0',VideoStatsInfluxReportHundredthsPercent='0',VideoStatsInfluxReportHundredthsPercentMomentsOverride='0',VideoTTFFMetricsReportHundredthsPercent='0',VideoTTFFMetricsReportHundredthsPercentMomentsOverride='0',VideoThumbnailMetricsReportHundredthsPercent='0',VoiceChatCallEndTelemetryHundredthsPercentage='0',VoiceChatNoIceCandidatesTelemetryHundredthsPercentage='0',VoiceChatPeerConnectionFailedTelemetryThrottleHundredthsPercent='0',VoiceRtcStatsEventIngestThrottleHundredthsPercent='0',VoiceRtcStatsSplitEventIngestThrottleHundredthsPercent='0',VoiceVolumeControlsChangePerUserEventIngestThrottleHundredthsPercent='0',VoiceVolumeControlsJoinEventIngestThrottleHundredthsPercent='0',VoiceVolumeControlsLeaveEventIngestThrottleHundredthsPercent='0',VoiceVolumeControlsPointsThrottleHundredthsPercent='0',WHAM1707UploadFailureTelemetryPercent='0',WeakExpiredRequireReportHundredthsPercent='0',WebSocketConnectResultPointsHundredthsPercent='0',WebSocketDisconnectPointsHundredthsPercent='0',WebStreamClientEventReportThrottleHundredthPercent='0',WinLinkingProtocolInfluxHundredthsPercentage='0',WinLinkingProtocolInfluxPriorityHundredthsPercentage='0',WindowsNewWebBrowserTelemetryThrottleHundredthsPercent='0',WindowsWebViewTelemetryThrottleHundredthsPercent='0',WiringApiEventIngestHundredthsPercent='0',WiringApiReportingHundredthsPercent='0',WrapDeformerCreationLoggingHundredthsPercentage='0',kAssetsUploadApiFlowTelemetryEventLoggingPerMyriad='0',WrapLayeredDeformerTextureTransferLoggingHundredthsPercentage='0',WrapTextureTransferOnPerformTransferLoggingHundredthsPercentage='0'}
    return b
  end
  function a.b() local b=a.cache.b if not b then b={c=__modImpl()} a.cache.b=b end return b.c end end
end

local ac=a.a()
local ad=a.b()

-- Roue de l'événement conservée (HackerSpinWheel et EventBoard exclus)
local u={Sounds='ReplicatedStorage',PlayWaveEvents='ReplicatedStorage'}
local ws={AdventCalendar=true,BrosMachine=true,StPatricksPot=true,LosTraders=true,Baolidget=true,FuseMachine=true,RNGMachine=true,Shop=true,RobuxShop=true,Beehive=true,JumpLTMMachine=true,Sounds=true,TradePlazaPortal=true}
local w={Folder=true,ModuleScript=true}
local x={StarterScript=true}

-- Nettoyage des taches floues (BillboardGui des podiums/animaux, particules, halos, lumières)
local function CleanVisualTaches(obj)
  if obj:IsA("ParticleEmitter") or obj:IsA("Beam") or obj:IsA("Trail") or obj:IsA("Light") or obj:IsA("Sparkles") or obj:IsA("Fire") or obj:IsA("Smoke") then
    if not obj:FindFirstAncestorOfClass("Tool") then
      pcall(function() obj.Enabled=false end)
    end
  elseif obj:IsA("BillboardGui") then
    -- Les taches rouges/bleues/jaunes/vertes sont les BillboardGui des Brainrots sur les podiums ou le tapis
    if obj:FindFirstAncestor("AnimalPodiums") or obj:FindFirstAncestor("RenderedMovingAnimals") or obj:FindFirstAncestor("Plots") then
      if obj.Name ~= "Hint" then
        pcall(function() obj.Enabled=false end)
      end
    end
  elseif obj:IsA("SurfaceGui") then
    if obj:FindFirstAncestor("AnimalPodiums") or obj:FindFirstAncestor("RenderedMovingAnimals") then
      pcall(function() obj.Enabled=false end)
    end
  end
end

local function t(y)
  CleanVisualTaches(y)
  if ws[y.Name] and y.Parent==workspace then y:Destroy() return end
  local z=y.ClassName
  if 'CoreScript'==z then
    if not x[y.Name] then pcall(function() y.Enabled=false end) end
    return
  end
  -- Note : On ne désactive plus les LocalScript/Script/Synchronizer du jeu afin que le vol manuel (touche E),
  -- le port des Brainrots et les outils (Quantum Cloner, etc.) fonctionnent normalement.
  if not w[z] then return end
  local A=u[y.Name]
  local B=A and y.Parent
  if B and (B.Name==A or B.ClassName==A) then
    task.defer(y.Destroy,y)
    return
  end
end

game.DescendantAdded:Connect(t)
local y={RobloxReplicatedStorage=true,CoreGui=true,CorePackages=true}
for A,B in game:GetChildren() do
  local C,D=pcall(function() return B.ClassName end)
  if C and not y[D] then
    local E,F=pcall(B.GetDescendants,B)
    local H=if E then F else {}
    for I,J in H do t(J) end
  end
end

local A=game:FindFirstChildOfClass'CoreGui'
local C=A and A:FindFirstChild"RobloxGui"
local D=if C then C:GetChildren() else {}
for E,F in D do
  if F.ClassName=='CoreScript' then t(F) end
end

local E={
  ClientPacketHealthyAllocationPercent='100',
  ClientPacketMinMicroseconds='0',
  MaxProcessPacketsStepsPerCyclic='50',
  MaxProcessPacketsJobScaling='100',
  MaxProcessPacketsStepsAccumulated='150',
  ClientPacketMaxFrameMicroseconds='200000',
  ClientPacketHealthyMsPerSecondLimit='1000',
  ClientPacketUnhealthyContEscMsPerSecond='1000',
  AssetProviderWorkflowExecutorSleepMicroSeconds='1000',
  RakNetLoopMs='1',
  MaxStreamPacketsPerStep='128',
  MaxConsecutiveStreamJobWorkLoad='8',
  NetAssetInlineBytesPerStep='65536',
  ContentProviderJobDutyCycleMicroseconds='8000',
  MaxContentProviderRunsPerStep='40',
  MaxContentProviderRunsAccumulated='80',
  HttpBatchApi_minWaitMs='0',
  HttpBatchApi_maxWaitMs='5',
  NumConcurrentBatchWorkflowsPerAssetProviderInstance='8',
  TaskSchedulerTasksDefaultMaxTimeMsPerCycle='30',
  GCReducesQuotaPercent='0',
  DynamicTextureManagerPrepareBudgetMicroSeconds='8000',
  DebugDisableExpensiveDedupNetAssetCompare='true',
  DebugFRMQualityLevelOverride='1',
  RenderLocalLightUpdatesMax='1',
  RenderLocalLightUpdatesMin='1',
  DebugGraphicsPreferD3D11='True',
  DebugGraphicsPreferD3D11FL10='True',
  GraphicsEnableD3D10Compute='True',
  DebugGraphicsDisableDirect3D11='False',
  FastGPULightCulling3='True',
  TM2SkipMipsForUnstreamable2='True',
  FixTextureCompositorFramebufferManagement2='True'
}
local F={
  DebugRenderMeshPauseContentRequests={'true','false'},
  DebugContentProviderSkipPreloadFromTextureManager={'true','false'},
  DebugPauseVoxelizer={'true','false'}
}
local H=type(setfflag)=='function'
if H then
  for I,J in F do pcall(setfflag,I,J[1]) end
  for I,J in E do pcall(setfflag,I,J) end
  task.spawn(function() for I,J in ad do pcall(setfflag,I,J) end end)
end

task.spawn(function()
  local I=ac'RunService'
  local J=ac'Players'
  local K
  K=I.Heartbeat:Connect(function()
    local L=J.LocalPlayer
    local M=L and L.Character
    if not (M and M:FindFirstChild'HumanoidRootPart') then return end
    K:Disconnect()
    if H then
      for N,O in F do pcall(setfflag,N,O[2]) end
    end
  end)
end)

task.spawn(function()
  local I=ac'Workspace':WaitForChild'RenderedMovingAnimals'
  local function Unrender(J) task.defer(J.Destroy,J) end
  I.ChildAdded:Connect(Unrender)
  for J,K in I:GetChildren() do Unrender(K) end
end)

return true
end)()

-- Optimisations physiques et réseau
do
  pcall(function()
    settings().Physics.AllowSleep=false
    settings().Physics.PhysicsEnvironmentalThrottle=Enum.EnviromentalPhysicsThrottle.Disabled
    settings().Physics.ThrottleAdjustTime=0
  end)
  pcall(function()
    game:GetService("NetworkClient"):SetOutgoingKBPSLimit(100000)
  end)
end

-- Semi-transparence des plots + suppression continue des taches floues (BillboardGui/particules)
task.delay(5,function()
  local XWorkspace=game:GetService("Workspace")
  local orig=setmetatable({},{__mode="k"})
  local conns={}
  local loopId=0
  local ALPHA=0.5
  local FOLDERS={"Base","PlotSign","FriendPanel","Cash","Laser","Decorations","Skin","Unlock","Purchases"}

  local function scrubObj(obj)
    if obj:IsA("ParticleEmitter") or obj:IsA("Beam") or obj:IsA("Trail") or obj:IsA("Light") then
      pcall(function() obj.Enabled=false end)
    elseif obj:IsA("BillboardGui") then
      if obj.Name ~= "Hint" then
        pcall(function() obj.Enabled=false end)
      end
    end
  end

  local function setTransparency(instance,alpha,id)
    if not instance or id~=loopId then return end
    local function apply(obj)
      scrubObj(obj)
      if obj:IsA("BasePart") then
        if orig[obj]==nil then
          orig[obj]=(obj.Transparency==alpha) and 0 or obj.Transparency
        end
        local o=orig[obj]
        if o<1 then
          local target=o+(1-o)*alpha
          if math.abs(obj.Transparency-target)>0.01 then obj.Transparency=target end
        end
      end
    end
    apply(instance)
    for i,child in ipairs(instance:GetDescendants()) do
      apply(child)
      if i%20==0 then task.wait() if id~=loopId then return end end
    end
  end

  local function trackSubtree(root,alpha,id)
    if not root or id~=loopId then return end
    setTransparency(root,alpha,id)
    if id~=loopId then return end
    conns[#conns+1]=root.DescendantAdded:Connect(function(obj)
      if id~=loopId then return end
      setTransparency(obj,alpha,id)
    end)
  end

  local function processPlot(plot,alpha,id)
    if not plot or id~=loopId then return end
    for _,fname in ipairs(FOLDERS) do
      if id~=loopId then return end
      trackSubtree(plot:FindFirstChild(fname),alpha,id)
    end
    if id~=loopId then return end
    conns[#conns+1]=plot.ChildAdded:Connect(function(child)
      if id~=loopId then return end
      for _,fname in ipairs(FOLDERS) do
        if child.Name==fname then trackSubtree(child,alpha,id) break end
      end
    end)
    local podiums=plot:FindFirstChild("AnimalPodiums")
    if podiums then
      local function processPodium(podium)
        for _,child in ipairs(podium:GetChildren()) do
          if child.Name=="Claim" then trackSubtree(child,alpha,id)
          elseif child.Name=="Base" then trackSubtree(child:FindFirstChild("Decorations"),alpha,id)
          elseif child:IsA("Model") and child.Name~="Decorations" then trackSubtree(child,alpha,id) end
        end
        for _,d in ipairs(podium:GetDescendants()) do
          scrubObj(d)
        end
      end
      for _,podium in ipairs(podiums:GetChildren()) do processPodium(podium) end
      conns[#conns+1]=podiums.ChildAdded:Connect(function(podium)
        if id~=loopId then return end
        task.wait(0.1)
        if id~=loopId then return end
        processPodium(podium)
      end)
      conns[#conns+1]=podiums.DescendantAdded:Connect(function(d)
        if id~=loopId then return end
        scrubObj(d)
      end)
    end
  end

  local function applyAllPlots(alpha,id)
    local plotsFolder=XWorkspace:FindFirstChild("Plots")
    if not plotsFolder then return end
    for _,plot in ipairs(plotsFolder:GetChildren()) do
      if id~=loopId then return end
      processPlot(plot,alpha,id)
      task.wait()
    end
    conns[#conns+1]=plotsFolder.ChildAdded:Connect(function(plot)
      if id~=loopId then return end
      task.wait(0.2)
      processPlot(plot,alpha,id)
    end)
  end

  for _,c in ipairs(conns) do if typeof(c)=="RBXScriptConnection" then c:Disconnect() end end
  conns={}
  loopId=loopId+1
  local id=loopId
  task.spawn(function()
    while id==loopId and not XWorkspace:FindFirstChild("Plots") do task.wait(0.2) end
    if id~=loopId then return end
    pcall(applyAllPlots,ALPHA,id)
  end)
end)

-- Suppression automatique des erreurs UI/Téléportation
task.spawn(function()
  local Players=game:GetService("Players")
  local LP=Players.LocalPlayer or Players.PlayerAdded:Wait()
  local TeleportService=game:GetService("TeleportService")
  if _G.SXE_ClearErrStop then pcall(_G.SXE_ClearErrStop) end
  if _G.MeerkoCleanErrStop then pcall(_G.MeerkoCleanErrStop) end
  local _ref=cloneref or function(x) return x end
  local GS=_ref(game:GetService("GuiService"))
  local running,conns=true,{}
  task.spawn(function()
    while running do
      if _G.SXE_ClearErr~=false and _G.MeerkoClearErr~=false then
        pcall(function() GS:ClearError() end)
      end
      task.wait(tonumber(_G.SXE_ClearErrGap) or 0.35)
    end
  end)
  conns[#conns+1]=TeleportService.TeleportInitFailed:Connect(function(plr,result,message,placeId)
    if plr~=LP then return end
    local name="Unknown"
    pcall(function() name=result and result.Name or tostring(result) end)
    _G.SXE_ClearErrLast={result=name,message=tostring(message or ""),placeId=placeId,at=os.clock()}
  end)
  _G.SXE_ClearErrStop=function()
    running=false
    for _,c in ipairs(conns) do pcall(function() c:Disconnect() end) end
    conns={}
    _G.SXE_ClearErrStop=nil
  end
end)

-- HUD FPS et Ping
task.spawn(function()
  local Players=game:GetService("Players")
  local RunService=game:GetService("RunService")
  local LP=Players.LocalPlayer or Players.PlayerAdded:Wait()
  if _G.SXE_HudStop then pcall(_G.SXE_HudStop) end
  local parent=nil
  if type(gethui)=="function" then
    local ok,h=pcall(gethui)
    if ok then parent=h end
  end
  if not parent then parent=LP:FindFirstChildOfClass("PlayerGui") or LP:WaitForChild("PlayerGui",10) end
  if not parent then return end
  local old=parent:FindFirstChild("SXEHud")
  if old then old:Destroy() end
  local gui=Instance.new("ScreenGui")
  gui.Name="SXEHud"
  gui.ResetOnSpawn=false
  gui.IgnoreGuiInset=true
  gui.DisplayOrder=9999
  gui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
  gui.Parent=parent
  local box=Instance.new("Frame")
  box.AnchorPoint=Vector2.new(0.5,0)
  box.Position=UDim2.new(0.5,0,0,6)
  box.Size=UDim2.fromOffset(152,24)
  box.BackgroundColor3=Color3.fromRGB(18,18,22)
  box.BackgroundTransparency=0.25
  box.BorderSizePixel=0
  box.Parent=gui
  local lbl=Instance.new("TextLabel")
  lbl.BackgroundTransparency=1
  lbl.Size=UDim2.fromScale(1,1)
  lbl.Font=Enum.Font.GothamBold
  lbl.TextSize=13
  lbl.TextColor3=Color3.fromRGB(235,235,240)
  lbl.Text="-- FPS   -- ms"
  lbl.Parent=box
  local frames,acc=0,0
  local conn=RunService.RenderStepped:Connect(function(dt)
    frames=frames+1
    acc=acc+dt
    if acc<0.5 then return end
    local fps=math.floor(frames/acc+0.5)
    local ok,p=pcall(LP.GetNetworkPing,LP)
    local ms=0
    if ok and type(p)=="number" then ms=math.floor(p*1000+0.5) end
    lbl.Text=string.format("%d FPS   %d ms",fps,ms)
    if fps>=50 then
      lbl.TextColor3=Color3.fromRGB(120,230,140)
    elseif fps>=30 then
      lbl.TextColor3=Color3.fromRGB(240,210,120)
    else
      lbl.TextColor3=Color3.fromRGB(240,120,120)
    end
    frames=0
    acc=0
  end)
  _G.SXE_HudStop=function()
    if conn then conn:Disconnect() conn=nil end
    if gui then gui:Destroy() end
    _G.SXE_HudStop=nil
  end
end)

-- FastBoot (Qualité minimale & masquage écrans de chargement)
task.spawn(function()
  local okFB,errFB=pcall(function()
    _G.SXE_FastBoot=true
    pcall(function()
      local UGS=UserSettings():GetService("UserGameSettings")
      UGS.SavedQualityLevel=Enum.SavedQualitySetting.QualityLevel1
    end)
    pcall(function()
      settings().Rendering.QualityLevel=Enum.QualityLevel.Level01
    end)
    if type(setfflag)=="function" then
      local F={
        DebugFRMQualityLevelOverride="1",
        RenderLocalLightUpdatesMax="1",
        RenderLocalLightUpdatesMin="1",
        FastGPULightCulling3="True",
        DebugDisableExpensiveDedupNetAssetCompare="true",
        TM2SkipMipsForUnstreamable2="True",
        FixTextureCompositorFramebufferManagement2="True",
      }
      for k,v in pairs(F) do pcall(setfflag,k,v) end
    end
    local cg=game:FindFirstChildOfClass("CoreGui")
    local NAMES={RobloxLoadingGUI=true,DevGUIBlackoutCurtain=true}
    local function Hide(o)
      if o:IsA("LayerCollector") then pcall(function() o.Enabled=false end) end
    end
    local function Lift(o)
      if not NAMES[o.Name] then return end
      Hide(o)
      for _,d in ipairs(o:GetDescendants()) do Hide(d) end
      o.DescendantAdded:Connect(Hide)
    end
    if cg then
      cg.ChildAdded:Connect(Lift)
      for _,c in ipairs(cg:GetChildren()) do Lift(c) end
    end
    task.spawn(function()
      local RF=game:GetService("ReplicatedFirst")
      pcall(RF.RemoveDefaultLoadingScreen,RF)
    end)
  end)
  if not okFB then warn("[SXE] FastBoot: "..tostring(errFB)) end
end)

-- NoTextures (Suppression des textures/accessoires du skin uniquement, animations conservées)
task.spawn(function()
  local okNT,errNT=pcall(function()
    if _G.SXE_NoTextures==nil then _G.SXE_NoTextures=true end
    local Players=game:GetService("Players")
    local LPnt=Players.LocalPlayer
    while not LPnt do Players:GetPropertyChangedSignal("LocalPlayer"):Wait() LPnt=Players.LocalPlayer end
    local KILL={Accessory=true,Hat=true,Shirt=true,Pants=true,ShirtGraphic=true,CharacterMesh=true,Decal=true,Texture=true}
    local function bare(o)
      if _G.SXE_NoTextures~=true then return end
      if o:FindFirstAncestorOfClass("Tool") then return end
      for cls in pairs(KILL) do
        if o:IsA(cls) then pcall(function() o:Destroy() end) return end
      end
      if o:IsA("MeshPart") then
        pcall(function() o.TextureID="" end)
      elseif o:IsA("SpecialMesh") then
        pcall(function() o.TextureId="" end)
      end
    end
    local function strip(char)
      if not char then return end
      local anim=char:FindFirstChild("Animate")
      if anim and anim:IsA("LocalScript") then anim.Enabled=true end
      for _,d in ipairs(char:GetDescendants()) do bare(d) end
      char.DescendantAdded:Connect(bare)
    end
    LPnt.CharacterAdded:Connect(strip)
    if LPnt.Character then strip(LPnt.Character) end
    _G.SXE_StripNow=function() strip(LPnt.Character) end
  end)
  if not okNT then warn("[SXE] NoTextures: "..tostring(errNT)) end
end)
-- Optimiseur Ultra FPS 4 — Remplacé par l'optimiseur d'ELS Hub Modified (Tous les brainrots visibles, y compris en main)
if not game:IsLoaded() then
	game.Loaded:Wait()
end

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer or Players.PlayerAdded:Wait()

-- Utilisation d'une table locale isolée au lieu de polluer _G pour permettre l'exécution d'autres scripts
local State = {
	KillQ = {},
	OptiOn = true,
	OptiSrc = false,
	StripDone = false,
	VelFlying = false,
	TPStarted = false,
	MyPlot = nil,
	KeepPlot = nil,
	StrippedPlots = {},
	PrioHooks = {},
}

local a = {
	PriorityList = {
		"Headless Horseman", "Strawberry Elephant", "Hydra Bunny Egg", "Polaroidini", "Signore Carapace",
		"Meowl", "Orchidox", "Plant Bros", "John Pork", "Skibidi Toilet", "Los Dragons", "Arcadragon",
		"Elefanto Frigo", "Phoenix", "Griffin", "Dragon Skeletonini", "Love Love Bear", "Antonio",
		"Dragon Gingerini", "Dragon Aquanini", "Kalika Bros", "La Supreme Combinasion", "Digi Narwhal",
		"Kraken", "Fishino Clownino", "Tirilikalika Tirilikalako", "Ginger Gerat", "Moby Bros", "Hydra Bunny",
		"Jelly Moby", "Hydra Dragon Cannelloni", "Pancake and Syrup", "Grabatron", "Draculino", "Bunny and Eggy",
		"Cola Cat", "Dragon Cannelloni", "Hydra Serpent", "Venuspino", "Ketupat Bros", "Popcuru and Fizzuru",
		"La Casa Boo", "Sammyni Cakini", "Foxini Lanternini", "Pizza and Ranch", "Rico Dinero", "Globa Steppa",
		"Bumbatron", "Guest 666", "Rubiko and Kubiko", "Rubrikiko", "Cooki and Milki", "Fragrama and Chocrama",
		"Spooky and Pumpky", "Lazy Ducky", "Capitano Moby", "Burguro and Fryuro", "Reinito Sleighito",
		"Examen Bros", "Gym Bros", "Los Tictacs", "Garama and Madundung", "La Secret Combinasion",
		"Cash or Card", "Celestial Pegasus", "Fragola La La La",
	},
}

local function b(a)
	local b, c = {}, {}
	if type(a) ~= "table" then return b end
	for _, item in ipairs(a) do
		if type(item) == "string" and item ~= "" and not c[item] then
			c[item] = true
			b[#b + 1] = item
		end
	end
	return b
end

do
	local c = b(rawget(_G, "SHARED_PRIORITY_ITEMS"))
	if #c > 0 then
		a.PriorityList = c
	else
		pcall(function()
			if type(readfile) == "function" and (type(isfile) ~= "function" or isfile("zhub_priority.json")) then
				local c = game:GetService("HttpService"):JSONDecode(readfile("zhub_priority.json"))
				local b = type(c) == "table" and b(c.brainrot) or {}
				if #b > 0 then a.PriorityList = b end
			end
		end)
	end
end

local function PrioNorm(val)
	return (tostring(val):lower():gsub("[%s%-_'%.]", ""))
end

local PrioSet = {}
for _, item in ipairs(a.PriorityList) do
	PrioSet[PrioNorm(item)] = true
end

-- Vérifie si une instance appartient à un Brainrot ou un objet tenu par un joueur (Tool / Model / Accessory)
local function isProtectedHeldOrBrainrot(inst)
	local cur = inst
	while cur and cur ~= workspace do
		local cls = cur.ClassName
		if cls == "Tool" or cls == "Accessory" then
			return true
		end
		if cls == "Model" then
			-- C'est un modèle de Brainrot
			if cur:FindFirstChild("FakeRootPart") ~= nil or cur:FindFirstChild("RootPart") ~= nil then
				return true
			end
			-- C'est un modèle attaché à un personnage joueur (ex: brainrot porté en main ou sur le dos)
			local parent = cur.Parent
			if parent and parent:IsA("Model") and parent:FindFirstChildOfClass("Humanoid") then
				return true
			end
		end
		cur = cur.Parent
	end
	return false
end

local function d(inst)
	if isProtectedHeldOrBrainrot(inst) then return true end
	local cur = inst
	while cur and cur ~= workspace do
		local name = cur.Name
		local parent = cur.Parent
		if name == "Sounds" or string.sub(name, 1, 14) == "DO_NOT_REMOVE_" then return true end
		if parent == workspace and (name == "MainHighlight" or cur.ClassName == "Highlight") then return true end
		if name == "GenerationBoard" and parent and parent.Name == "Map" and parent.Parent == workspace then return true end
		cur = parent
	end
	return false
end

-- [RÉPARATION 1] Définition de State.Kill et State.FlushKills avant le lancement de e()
local function isVelFlying() return State.VelFlying == true end

function State.Kill(inst)
	if not inst or d(inst) then return end
	-- Ne jamais détruire un objet attaché au personnage du joueur local
	local char = LocalPlayer and LocalPlayer.Character
	if char and inst:IsDescendantOf(char) then return end

	if isVelFlying() then
		local q = State.KillQ
		q[#q + 1] = inst
		return
	end
	pcall(function() inst:Destroy() end)
end

function State.FlushKills()
	local q = State.KillQ
	State.KillQ = {}
	local char = LocalPlayer and LocalPlayer.Character
	for i = 1, #q do
		local inst = q[i]
		if inst and inst.Parent and not d(inst) and not (char and inst:IsDescendantOf(char)) then
			pcall(function() inst:Destroy() end)
		end
	end
end

local function e()
	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local RunService = game:GetService("RunService")
	local LocalPlr = game:GetService("Players").LocalPlayer

	local XenSyncAll, XenSyncGet, SXE_IsPlotChanKey, sProp
	do
		local channels
		local syncMod, syncReq
		local function getSyncMod()
			if syncMod and syncMod.Parent then return syncMod end
			local pkg = ReplicatedStorage:FindFirstChild("Packages")
			syncMod = pkg and pkg:FindFirstChild("Synchronizer")
			return syncMod
		end
		local function initSync()
			if channels then return true end
			local mod = getSyncMod()
			if not mod then return false end
			if type(syncReq) ~= "table" then
				local req = (getrenv and getrenv().require) or require
				local ok, res = pcall(req, mod)
				if ok and type(res) == "table" then syncReq = res end
			end
			local getFn = type(syncReq) == "table" and rawget(syncReq, "Get")
			local fenvFn = getfenv or (debug and debug.getfenv)
			if type(getFn) ~= "function" or type(fenvFn) ~= "function" then return false end
			local ok, env = pcall(fenvFn, getFn)
			if not ok or type(env) ~= "table" then return false end
			local ch = rawget(env, "Channels")
			if type(ch) ~= "table" then return false end
			channels = ch
			return true
		end
		local function getChannels()
			if channels then return channels end
			initSync()
			return channels
		end
		XenSyncAll = function() return getChannels() end
		XenSyncGet = function(key)
			local ch = getChannels()
			if not ch or key == nil then return nil end
			local ok, val = pcall(rawget, ch, key)
			if ok and type(val) == "table" then return val end
			local ok2, val2 = pcall(function() return ch[key] end)
			if ok2 and type(val2) == "table" then return val2 end
			return nil
		end
		SXE_IsPlotChanKey = function(key)
			return type(key) == "string" and #key >= 32 and string.find(key, "-", 1, true) ~= nil
		end
		sProp = function(tbl, prop)
			if type(tbl) ~= "table" or prop == nil then return nil end
			local cache = rawget(tbl, "CacheTable")
			if type(cache) ~= "table" then
				local ok, res = pcall(function() return tbl.CacheTable end)
				if ok and type(res) == "table" then cache = res end
			end
			if type(cache) ~= "table" then return nil end
			local val = rawget(cache, prop)
			if val ~= nil then return val end
			local ok, res = pcall(function() return cache[prop] end)
			if ok then return res end
			return nil
		end
	end

	local myPlotCache = setmetatable({}, { __mode = "k" })
	local function IsMyPlot(plotData)
		if not plotData then return false end
		if myPlotCache[plotData] then return true end
		local owner = sProp(plotData, "Owner")
		if not owner then return false end
		local isMine = false
		pcall(function()
			if typeof(owner) == "Instance" and owner:IsA("Player") then
				isMine = owner.UserId == LocalPlr.UserId
			elseif type(owner) == "table" and owner.UserId then
				isMine = owner.UserId == LocalPlr.UserId
			elseif typeof(owner) == "Instance" then
				isMine = owner == LocalPlr
			end
		end)
		if isMine then myPlotCache[plotData] = true end
		return isMine
	end
	State.IsMyPlot = IsMyPlot

	local machineTypes = { Fuse = true, Duel = true, Trade = true, Crafting = true }
	local function isInMachine(item)
		if type(item) ~= "table" then return false end
		local m = item.Machine
		if type(m) ~= "table" then return false end
		return machineTypes[m.Type] == true and m.Active == true
	end

	local prioMap = {}
	do
		local list = a.PriorityList
		if type(list) == "table" then
			for idx, name in ipairs(list) do
				if type(name) == "string" then prioMap[string.lower(name)] = idx end
			end
		end
	end

	local mutMap = {
		bloodrot = 1, crystal = 2, phantom = 3, candy = 4, lava = 5,
		yinyang = 6, yingyang = 6, radioactive = 7, galaxy = 9, divine = 10,
		divin = 10, rainbow = 11,
	}
	local function getMutation(item)
		if type(item) ~= "table" then return "" end
		local m = item.Mutation or item.mutation or item.Mut
		if type(m) == "table" then m = m.Name or m.Index or m.Type or m[1] end
		if type(m) ~= "string" then return "" end
		return m
	end
	local function getMutRank(mut)
		local norm = tostring(mut or ""):lower():gsub("[%s%-_]", "")
		return mutMap[norm] or 99
	end

	local function findBestInPlot(plotId, animalList)
		local best, bestPrio, bestMut = nil, math.huge, 99
		if type(animalList) ~= "table" then return nil end
		for slot, item in pairs(animalList) do
			if type(item) ~= "table" then continue end
			local idx = item.Index
			if not idx then continue end
			if isInMachine(item) then continue end
			local pRank = prioMap[string.lower(idx)] or math.huge
			local mut = getMutation(item)
			local mRank = getMutRank(mut)
			local sameName = best and string.lower(idx) == string.lower(best.index)
			local better = false
			if not best then better = true elseif pRank < bestPrio then better = true elseif sameName and mRank < bestMut then better = true end
			if better then
				bestPrio = pRank
				bestMut = mRank
				best = { name = idx, index = idx, position = nil, plotHint = nil, mutation = mut, plot = tostring(plotId), slot = tostring(slot) }
			end
		end
		return best
	end

	local lastSync, staleCount = {}, {}

	local function nukePlotPodiums(plotInst)
		return
	end

	local function stripNonPrioPodiums(plotInst)
		if not (plotInst and plotInst.Parent) then return end
		if State.MyPlot and plotInst.Name == State.MyPlot then nukePlotPodiums(plotInst) return end
		local syncData
		pcall(function() syncData = XenSyncGet(plotInst.Name) end)
		if syncData and IsMyPlot(syncData) then State.MyPlot = plotInst.Name nukePlotPodiums(plotInst) return end
	end

	State.NukePlotPodiums = nukePlotPodiums
	State.StripNonPrioPodiums = stripNonPrioPodiums

	local function prunePlots()
		local plotsFolder = workspace:FindFirstChild("Plots")
		if not plotsFolder then return end
		for _, plotInst in ipairs(plotsFolder:GetChildren()) do
			if plotInst.Name == State.MyPlot then pcall(nukePlotPodiums, plotInst) continue end
			local syncData
			pcall(function() syncData = XenSyncGet(plotInst.Name) end)
			if syncData and IsMyPlot(syncData) then State.MyPlot = plotInst.Name pcall(nukePlotPodiums, plotInst) continue end
			local name = plotInst.Name
			if syncData == (lastSync[name] or -1) then staleCount[name] = (staleCount[name] or 0) + 1 else lastSync[name] = syncData staleCount[name] = 0 end
		end
	end

	local function scanPets()
		local res = {}
		local bestItem, bestPlot
		local allCh = XenSyncAll and XenSyncAll()
		if type(allCh) == "table" then
			for k, v in next, allCh do
				if not (SXE_IsPlotChanKey and SXE_IsPlotChanKey(k)) then continue end
				if not v then continue end
				if IsMyPlot(v) then
					State.MyPlot = tostring(k)
					local pf = workspace:FindFirstChild("Plots")
					local myP = pf and pf:FindFirstChild(tostring(k))
					if myP then pcall(nukePlotPodiums, myP) end
					continue
				end
				local found = findBestInPlot(k, sProp(v, "AnimalList"))
				if found then bestItem, bestPlot = found, tostring(k) break end
			end
		end
		if State.StripDone and not State.VelFlying then pcall(prunePlots) end
		if bestItem then
			res[1] = bestItem
			if State.LockPrioPlot then pcall(State.LockPrioPlot, bestPlot) end
		end
		return res
	end

	task.spawn(function()
		local start = os.clock()
		while os.clock() - start < 20 do
			local pf = workspace:FindFirstChild("Plots")
			if pf then
				for _, plotInst in ipairs(pf:GetChildren()) do
					local syncData
					pcall(function() syncData = XenSyncGet(plotInst.Name) end)
					if syncData and IsMyPlot(syncData) then
						State.MyPlot = plotInst.Name
						pcall(nukePlotPodiums, plotInst)
						if State.KeepPlot and State.LockPrioPlot then pcall(State.LockPrioPlot, State.KeepPlot) end
						return
					end
				end
			end
			task.wait()
		end
	end)

	task.spawn(function()
		local start = os.clock()
		while os.clock() - start < 12 do
			if State.TPStarted or State.VelFlying then return end
			local ok, list = pcall(scanPets)
			if ok and type(list) == "table" and #list > 0 then return end
			RunService.Heartbeat:Wait()
		end
	end)

	RunService.Heartbeat:Connect(function()
		if not (State.VelFlying or State.TPStarted) and #State.KillQ > 0 then
			pcall(State.FlushKills)
		end
	end)
end

(function()
	local function runOptimizer()
		local PlayersSvc = game:GetService("Players")
		local Lighting = game:GetService("Lighting")
		local lp = PlayersSvc.LocalPlayer
		local function kill(inst) State.Kill(inst) end

		pcall(function() workspace.Terrain.Decoration = false end)

		local mapTargets = {
			FriendPanel = true, Cash = true, Unlock = true, Purchases = true, PlotSign = true,
			CashPad = true, InvisibleWalls = true, Multiplier = true, Slope = true, IncubatorMachine = true,
			FuseMachine = true, RobuxShop = true, AdminBoard = true, SoccerScoreBoard = true,
			CrystalSpinWheel = true, Beehive = true, CraftingMachine = true, Shop = true, Road = true,
			EventBoard = true, TradePlazaPortal = true, LosTraders = true, RNGMachine = true,
			Present = true, StPatricksPot = true, ShopNPCRobuxIdle = true, RoadPanel = true, Honey = true,
			Trap = true, Events = true, Sounds = true, rods = true, Dev = true, ToolsAdds = true,
			__PROJECTILES = true, CrystalMap = true, SpawnLocation = true, UFO = true, Interacts = true,
		}
		local keepPlotItems = {
			Skin = true, Laser = true, AnimalPodiums = true, DeliveryHitbox = true, StealHitbox = true,
			AnimalTarget = true, MainRoot = true, Floor = true, Spawn = true, Door = true, Hitbox = true,
			Base = true, Wall = true, Roof = true, SecondFloor = true, ThirdFloor = true,
			["structure base home"] = true, Unlock = true,
		}
		local removePlotItems = {
			FriendPanel = true, Cash = true, Purchases = true, PlotSign = true, CashPad = true,
			InvisibleWalls = true, Multiplier = true, Events = true, Sounds = true, Slope = true,
		}
		local bodyParts = {
			HumanoidRootPart = true, Head = true, Torso = true, UpperTorso = true, LowerTorso = true,
			LeftUpperArm = true, LeftLowerArm = true, LeftHand = true, RightUpperArm = true,
			RightLowerArm = true, RightHand = true, LeftUpperLeg = true, LeftLowerLeg = true,
			LeftFoot = true, RightUpperLeg = true, RightLowerLeg = true, RightFoot = true,
			["Left Arm"] = true, ["Right Arm"] = true, ["Left Leg"] = true, ["Right Leg"] = true,
		}
		local rigJoints = {
			Humanoid = true, Animator = true, Attachment = true, Motor6D = true,
			AnimationConstraint = true, BallSocketConstraint = true, Weld = true, WeldConstraint = true,
		}
		local groundNames = { Ground = true, Ground_Left = true, Ground_Right = true }
		local partClasses = {
			Part = true, MeshPart = true, UnionOperation = true, WedgePart = true,
			CornerWedgePart = true, TrussPart = true, SpawnLocation = true, Seat = true, VehicleSeat = true,
		}

		local function isUnlockDescendant(inst)
			local cur = inst
			for _ = 1, 12 do
				if not cur then return false end
				if cur.Name == "Unlock" then return true end
				if cur == workspace then return false end
				cur = cur.Parent
			end
			return false
		end

		local function isLocalChar(inst)
			if not (lp and inst) then return false end
			if inst == lp.Character or inst.Name == lp.Name then return true end
			return false
		end

		local function isVfxOrGui(inst)
			local cls = inst.ClassName
			return cls == "Beam" or cls == "Trail" or cls == "ParticleEmitter" or cls == "PointLight"
				or cls == "SpotLight" or cls == "SurfaceLight" or cls == "Fire" or cls == "Smoke"
				or cls == "Sparkles" or cls == "BillboardGui" or cls == "SurfaceGui" or cls == "Highlight"
				or cls == "Decal" or cls == "Texture"
		end

		local function isSkinJunk(inst)
			if not inst then return false end
			if isVfxOrGui(inst) then return true end
			return partClasses[inst.ClassName] == true and not inst.CanCollide
		end

		local function isBrainrotModel(inst)
			if not inst or inst.ClassName ~= "Model" then return false end
			return inst:FindFirstChild("FakeRootPart") ~= nil or inst:FindFirstChild("RootPart") ~= nil
		end

		local function cleanSkin(inst)
			if not (inst and inst.Parent) then return end
			local desc = inst:GetDescendants()
			local toKill = {}
			for i = 1, #desc do
				if isSkinJunk(desc[i]) then toKill[#toKill + 1] = desc[i] end
			end
			for i = 1, #toKill do kill(toKill[i]) end
		end

		local function isKeepPlot(inst)
			local kp = State.KeepPlot
			if not kp then return true end
			return inst and tostring(inst.Name) == tostring(kp)
		end

		local function getPlotAncestor(inst)
			local cur = inst
			for _ = 1, 16 do
				if not cur then return nil end
				local p = cur.Parent
				if p and p.Name == "Plots" then return cur end
				cur = p
			end
			return nil
		end

		local function isRemainingTimeGui(inst)
			if not inst then return false end
			local cur = inst
			for _ = 1, 16 do
				if not cur then break end
				if cur.Name == "RemainingTime" then return true end
				cur = cur.Parent
			end
			local cls = inst.ClassName
			if cls == "BillboardGui" or cls == "SurfaceGui" then
				local found
				pcall(function() found = inst:FindFirstChild("RemainingTime", true) end)
				if found then return true end
			end
			return false
		end

		local function cleanPurchases(inst)
			if not (inst and inst.Parent) then return end
			local children = inst:GetChildren()
			for i = 1, #children do
				local child = children[i]
				if child.Name ~= "PlotBlock" then
					kill(child)
				else
					local desc = child:GetDescendants()
					for j = 1, #desc do
						local dInst = desc[j]
						local cls = dInst.ClassName
						if (cls == "BillboardGui" or cls == "SurfaceGui") and not isRemainingTimeGui(dInst) then
							kill(dInst)
						end
					end
				end
			end
		end

		-- Retire uniquement les particules/lumières mais conserve 100% du modèle, de ses pièces et de son positionnement/weld dans la main
		local function stripPetVfxOnly(model)
			if not model then return end
			local desc = model:GetDescendants()
			for i = 1, #desc do
				local item = desc[i]
				local name = item.Name
				local cls = item.ClassName
				if name == "VfxInstance" or name == "_VfxInstance"
					or cls == "ParticleEmitter" or cls == "Beam" or cls == "Trail" or cls == "Fire"
					or cls == "Smoke" or cls == "Sparkles" then
					pcall(function() item:Destroy() end)
				end
			end
		end
		State.StripPetVfx = stripPetVfxOnly

		-- Surveille les objets tenus dans la main (joueur local ou autres joueurs) : on retire uniquement les particules sans toucher aux pièces ni aux soudures
		local function setupHandWatcher(char)
			if not char then return end
			local function handleHeldItem(child)
				if not child then return end
				if child:IsA("Tool") or child:IsA("Model") or child:IsA("Accessory") then
					task.defer(function()
						if child and child.Parent then
							stripPetVfxOnly(child)
						end
					end)
					child.DescendantAdded:Connect(function(desc)
						local cls = desc.ClassName
						if cls == "ParticleEmitter" or cls == "Beam" or cls == "Trail" or cls == "Fire" or cls == "Smoke" or cls == "Sparkles" then
							pcall(function() desc:Destroy() end)
						end
					end)
				end
			end
			for _, child in ipairs(char:GetChildren()) do
				handleHeldItem(child)
			end
			char.ChildAdded:Connect(handleHeldItem)
		end

		if lp.Character then setupHandWatcher(lp.Character) end
		lp.CharacterAdded:Connect(setupHandWatcher)

		local function isOtherCharJunk(inst, char)
			if not inst then return false end
			-- Ne JAMAIS supprimer un objet tenu en main (Tool, Model d'un brainrot, Accessory, etc.) ni ses pièces/soudures !
			if isProtectedHeldOrBrainrot(inst) then return false end
			local cls = inst.ClassName
			if cls == "Tool" or cls == "Model" or cls == "Accessory" then return false end
			if cls == "PathfindingModifier" then return false end
			if cls == "WrapTarget" or cls == "WrapLayer" then return true end
			if cls == "Shirt" or cls == "ShirtGraphic" then return true end
			if cls == "NoCollisionConstraint" then return true end
			local name = inst.Name
			if name == "__HITBOX" or name == "OriginalPosition" or name == "OriginalSize" then return true end
			if rigJoints[cls] then return false end
			if bodyParts[name] then return false end
			return true
		end

		local function isGuidName(str)
			return type(str) == "string" and #str == 36
				and string.match(str, "^%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x$") ~= nil
		end

		local function isOtherPlayerModel(inst)
			if not (inst and inst.ClassName == "Model") then return false end
			if isLocalChar(inst) then return false end
			if isBrainrotModel(inst) then return false end
			local name = inst.Name
			if type(name) == "string" and string.sub(name, -6) == "_Clone" then return false end
			if PlayersSvc:GetPlayerFromCharacter(inst) then return true end
			if PlayersSvc:FindFirstChild(name) then return true end
			return inst:FindFirstChildOfClass("Humanoid") ~= nil
		end

		local cleanedChars = {}
		local function cleanOtherPlayer(char)
			if State.VelFlying then return end
			if not (char and char.Parent) or isLocalChar(char) or not isOtherPlayerModel(char) then return end
			setupHandWatcher(char)
			local function sweep()
				local desc = char:GetDescendants()
				local toKill = {}
				for i = 1, #desc do
					if isOtherCharJunk(desc[i], char) then toKill[#toKill + 1] = desc[i] end
				end
				for i = 1, #toKill do kill(toKill[i]) end
			end
			sweep()
			if cleanedChars[char] then return end
			cleanedChars[char] = true
			char.DescendantAdded:Connect(function(desc)
				if State.VelFlying then return end
				if desc and desc.Parent and not isLocalChar(char) and isOtherCharJunk(desc, char) then kill(desc) end
			end)
		end

		local function approx(a, b) return math.abs(a - b) < 0.2 end

		local function isDecoTile(inst)
			if not inst or partClasses[inst.ClassName] ~= true then return false end
			if inst.Name == "structure base home" or inst.Name == "Spawn" then return false end
			local sz = inst.Size
			if approx(sz.X, 4) and approx(sz.Y, 1) and approx(sz.Z, 4) then return true end
			if approx(sz.X, 2) and approx(sz.Y, 0.5) and approx(sz.Z, 2) then return true end
			return false
		end

		local function isPodiumTile(inst)
			if not inst or partClasses[inst.ClassName] ~= true then return false end
			if inst.Name == "Spawn" then return false end
			local sz = inst.Size
			if approx(sz.X, 6) and approx(sz.Y, 0.2) and approx(sz.Z, 6) then return true end
			if approx(sz.X, 4) and approx(sz.Y, 0.2) and approx(sz.Z, 4) then return true end
			return false
		end

		local function cleanDecorations(decoFolder)
			if not (decoFolder and decoFolder.Parent) then return end
			local toKill = {}
			local function walk(parent)
				local children = parent:GetChildren()
				for i = 1, #children do
					local child = children[i]
					local cls = child.ClassName
					local name = child.Name
					if name == "Spawn" or name == "PromptAttachment" or cls == "ProximityPrompt" then
					elseif cls == "Model" and isBrainrotModel(child) then
					elseif cls == "Beam" or cls == "PointLight" then toKill[#toKill + 1] = child
					elseif isDecoTile(child) then toKill[#toKill + 1] = child
					else walk(child) end
				end
			end
			walk(decoFolder)
			for i = 1, #toKill do kill(toKill[i]) end
		end

		local function cleanPodiumDecos(podiumsFolder)
			if not (podiumsFolder and podiumsFolder.Parent) then return end
			local toKill = {}
			local function walk(folder)
				if not folder then return end
				local desc = folder:GetDescendants()
				for i = 1, #desc do
					local item = desc[i]
					if item.Name ~= "Spawn" and item.Name ~= "PromptAttachment" and item.ClassName ~= "ProximityPrompt" and isPodiumTile(item) then
						toKill[#toKill + 1] = item
					end
				end
			end
			local children = podiumsFolder:GetChildren()
			for i = 1, #children do
				local child = children[i]
				local base = child:FindFirstChild("Base")
				if base then walk(base:FindFirstChild("Decorations")) end
				walk(child:FindFirstChild("Decorations"))
			end
			for i = 1, #toKill do kill(toKill[i]) end
		end

		local function onPlotChildAdded(plotInst, child)
			if not (child and child.Parent) then return end
			local name = child.Name
			if name == "Skin" then cleanSkin(child); return end
			if name == "Laser" then return end
			if name == "AnimalPodiums" then cleanPodiumDecos(child); return end
			if name == "Decorations" then cleanDecorations(child); return end
			if name == "Purchases" then if isKeepPlot(plotInst) then cleanPurchases(child) else kill(child) end return end
			if keepPlotItems[name] then return end
			if removePlotItems[name] then kill(child); return end
			if isBrainrotModel(child) then stripPetVfxOnly(child); return end
		end

		-- [RÉPARATION 2] Suppression du 'return' qui interrompait la boucle dès le premier élément supprimé
		local function cleanPlotInitial(plotInst)
			if not (plotInst and plotInst.Parent) then return end
			if State.MyPlot and plotInst.Name == State.MyPlot then return end
			State.StrippedPlots[plotInst.Name] = true
			local children = plotInst:GetChildren()
			for i = 1, #children do
				local child = children[i]
				if child and child.Parent then
					local name = child.Name
					if name == "Skin" or name == "Laser" or name == "AnimalPodiums" or name == "Decorations" then
					elseif name == "Purchases" and isKeepPlot(plotInst) then cleanPurchases(child)
					elseif keepPlotItems[name] then
					elseif removePlotItems[name] then kill(child) end
					if child and child.Parent and isBrainrotModel(child) then stripPetVfxOnly(child) end
				end
			end
		end

		local function cleanPlotDetails(plotInst)
			if not (plotInst and plotInst.Parent) then return end
			if State.MyPlot and plotInst.Name == State.MyPlot then return end
			local skin = plotInst:FindFirstChild("Skin")
			if skin then cleanSkin(skin) end
			local podiums = plotInst:FindFirstChild("AnimalPodiums")
			if podiums then cleanPodiumDecos(podiums) end
			local decos = plotInst:FindFirstChild("Decorations")
			if decos then cleanDecorations(decos) end
			local children = plotInst:GetChildren()
			for i = 1, #children do
				local child = children[i]
				if isBrainrotModel(child) then stripPetVfxOnly(child) end
			end
		end

		local function processPlot(plotInst) cleanPlotInitial(plotInst); cleanPlotDetails(plotInst) end

		local function watchPlot(plotInst)
			if not (plotInst and plotInst.Parent) then return end
			plotInst.ChildAdded:Connect(function(child)
				if State.VelFlying then return end
				onPlotChildAdded(plotInst, child)
			end)
			plotInst.DescendantAdded:Connect(function(desc)
				if State.VelFlying then return end
				if not desc then return end
				if isUnlockDescendant(desc) then return end
				local cls = desc.ClassName
				if cls == "BillboardGui" or cls == "SurfaceGui" then
					if isKeepPlot(plotInst) and isRemainingTimeGui(desc) then return end
					kill(desc)
					return
				end
				if desc.Name == "Spawn" or desc.Name == "PromptAttachment" or cls == "ProximityPrompt" then return end
				if desc.Name == "Decorations" and desc.Parent == plotInst then cleanDecorations(desc); return end
				local parent = desc.Parent
				if not parent then return end
				if partClasses[desc.ClassName] then
					if isDecoTile(desc) then
						local cur = parent
						local inDeco, protected = false, false
						while cur and cur ~= plotInst do
							if isBrainrotModel(cur) or cur.Name == "Spawn" or cur.Name == "AnimalPodiums" then protected = true; break end
							if cur.Name == "Decorations" and cur.Parent == plotInst then inDeco = true end
							cur = cur.Parent
						end
						if inDeco and not protected then kill(desc); return end
					elseif isPodiumTile(desc) then
						local cur = parent
						local inDeco, isSpawn = false, false
						while cur and cur ~= plotInst do
							if cur.Name == "Spawn" then isSpawn = true; break end
							if cur.Name == "Decorations" then inDeco = true end
							if cur.Name == "AnimalPodiums" then
								if inDeco and not isSpawn then kill(desc) end
								return
							end
							cur = cur.Parent
						end
					end
				end
				local cur = parent
				while cur and cur ~= plotInst do
					if cur.Name == "Skin" then
						if isSkinJunk(desc) then kill(desc) end
						return
					end
					cur = cur.Parent
				end
			end)
		end

		local function isOwnedPlot(plotInst)
			if not plotInst then return false end
			if State.MyPlot and plotInst.Name == State.MyPlot then return true end
			return false
		end

		local plotsWatched
		local function handlePlot(plotInst)
			if isOwnedPlot(plotInst) then return end
			processPlot(plotInst)
			watchPlot(plotInst)
		end

		local function watchPlotsFolder(folder)
			if not folder or plotsWatched == folder then return end
			plotsWatched = folder
			local children = folder:GetChildren()
			for i = 1, #children do
				if not isOwnedPlot(children[i]) then processPlot(children[i]); watchPlot(children[i]) end
			end
			folder.ChildAdded:Connect(function(child) handlePlot(child) end)
		end

		State.LockPrioPlot = function(plotId)
			if not plotId then return end
			State.KeepPlot = tostring(plotId)
			local pf = workspace:FindFirstChild("Plots")
			if not pf then return end
			local myP = State.MyPlot and pf:FindFirstChild(State.MyPlot)
			if myP and State.NukePlotPodiums then pcall(State.NukePlotPodiums, myP) end
			local keepP = State.KeepPlot and pf:FindFirstChild(State.KeepPlot)
			if keepP and State.StripNonPrioPodiums then pcall(State.StripNonPrioPodiums, keepP) end
		end

		local function cleanMap(mapFolder)
			local function handleMapChild(child)
				if State.VelFlying then return end
				if child and not groundNames[child.Name] then kill(child) end
			end
			local children = mapFolder:GetChildren()
			for i = 1, #children do handleMapChild(children[i]) end
			mapFolder.ChildAdded:Connect(handleMapChild)
		end

		local movingWatched
		local function watchMovingAnimals(folder)
			if not folder or movingWatched == folder then return end
			movingWatched = folder
			for _, child in ipairs(folder:GetChildren()) do stripPetVfxOnly(child) end
			folder.ChildAdded:Connect(function(child) stripPetVfxOnly(child) end)
		end

		local function onWorkspaceChild(child)
			if not child then return end
			if State.VelFlying then return end
			local name = child.Name
			if child.ClassName == "Camera" or child.ClassName == "Terrain" then return end
			if name == "Plots" then watchPlotsFolder(child); return end
			if name == "RenderedMovingAnimals" then watchMovingAnimals(child); return end
			if name == "Map" then cleanMap(child); return end
			if isLocalChar(child) then return end
			-- Ne jamais toucher aux brainrots ou outils qui apparaissent temporairement dans le workspace avant d'être attachés à la main
			if isBrainrotModel(child) or child:IsA("Tool") then stripPetVfxOnly(child); return end
			if isGuidName(name) then return end
			if isOtherPlayerModel(child) then cleanOtherPlayer(child); return end
			if child.ClassName == "Model" then
				child.ChildAdded:Connect(function() if isOtherPlayerModel(child) then cleanOtherPlayer(child) end end)
			end
			if string.sub(name, 1, 7) == "BeeHive" or string.sub(name, 1, 7) == "Sentry_" then kill(child); return end
			if mapTargets[name] or child.ClassName == "Highlight" then kill(child); return end
			if child.ClassName == "Model" and string.find(name, "'s Rainbow", 1, true) then kill(child) end
		end

		local wsChildren = workspace:GetChildren()
		local plotsObj, mapObj, movingObj
		local others = {}
		for i = 1, #wsChildren do
			local child = wsChildren[i]
			local name = child.Name
			if name == "Plots" then plotsObj = child
			elseif name == "Map" then mapObj = child
			elseif name == "RenderedMovingAnimals" then movingObj = child
			else others[#others + 1] = child end
		end
		if mapObj then cleanMap(mapObj) end
		if movingObj then watchMovingAnimals(movingObj) end
		for i = 1, #others do onWorkspaceChild(others[i]) end
		if plotsObj then watchPlotsFolder(plotsObj) end
		workspace.ChildAdded:Connect(onWorkspaceChild)

		local function watchPlayer(plr)
			if not plr or plr == lp then return end
			if plr.Character then cleanOtherPlayer(plr.Character) end
			plr.CharacterAdded:Connect(cleanOtherPlayer)
		end
		local allPlrs = PlayersSvc:GetPlayers()
		for i = 1, #allPlrs do watchPlayer(allPlrs[i]) end
		PlayersSvc.PlayerAdded:Connect(watchPlayer)

		local function cleanLightingItem(item)
			if State.VelFlying then return end
			if not item then return end
			local cls = item.ClassName
			if cls == "Sky" or cls == "Atmosphere" or cls == "Clouds" or cls == "SunRaysEffect" or cls == "ColorCorrectionEffect" then
				kill(item)
			end
		end
		local lightChildren = Lighting:GetChildren()
		for i = 1, #lightChildren do cleanLightingItem(lightChildren[i]) end
		Lighting.ChildAdded:Connect(cleanLightingItem)

		local function cleanCamEffect(item)
			if not item then return end
			local cls = item.ClassName
			if cls == "ColorCorrectionEffect" or cls == "BlurEffect" then kill(item) end
		end
		local watchedCam
		local function watchCamera(cam)
			if not cam or watchedCam == cam then return end
			watchedCam = cam
			local children = cam:GetChildren()
			for i = 1, #children do cleanCamEffect(children[i]) end
			cam.ChildAdded:Connect(cleanCamEffect)
		end
		watchCamera(workspace.CurrentCamera)
		workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function() watchCamera(workspace.CurrentCamera) end)

		workspace.DescendantAdded:Connect(function(desc)
			if not desc then return end
			if State.VelFlying then return end
			-- Ne pas toucher aux objets attachés aux personnages ni aux brainrots
			if isProtectedHeldOrBrainrot(desc) then return end
			if lp.Character and desc:IsDescendantOf(lp.Character) then return end

			local cls = desc.ClassName
			if cls == "BillboardGui" or cls == "SurfaceGui" or cls == "Decal" or cls == "Texture" then
				if isUnlockDescendant(desc) then return end
				do local p = getPlotAncestor(desc); if p and isOwnedPlot(p) then return end end
				if (cls == "BillboardGui" or cls == "SurfaceGui") and isKeepPlot(getPlotAncestor(desc)) and isRemainingTimeGui(desc) then return end
				kill(desc)
			end
		end)

		if mapObj and mapObj.Parent then
			local desc = mapObj:GetDescendants()
			for i = 1, #desc do
				local cls = desc[i].ClassName
				if cls == "Decal" or cls == "Texture" then kill(desc[i]) end
			end
		end

		do
			local terrain = workspace.Terrain
			pcall(function() terrain.Decoration = false end)
			pcall(function() terrain:Clear() end)
			local children = terrain:GetChildren()
			for i = 1, #children do kill(children[i]) end
			terrain.ChildAdded:Connect(function(c) if State.VelFlying then return end kill(c) end)
			terrain.DescendantAdded:Connect(function(c) if State.VelFlying then return end if c then kill(c) end end)
		end

		State.StripDone = true
	end

	task.spawn(function()
		if not game:IsLoaded() then game.Loaded:Wait() end
		do
			local plr = Players.LocalPlayer or Players.PlayerAdded:Wait()
			if not plr.Character then plr.CharacterAdded:Wait() end
			if not workspace:FindFirstChild("Plots") then workspace:WaitForChild("Plots", 10) end
		end
		task.spawn(function()
			local ok, err = pcall(e)
			if not ok then warn("[SXE Optimizer] Plot support: " .. tostring(err)) end
			-- [RÉPARATION 3] Affichage de l'erreur si runOptimizer échoue
			local ok2, err2 = pcall(runOptimizer)
			if not ok2 then warn("[SXE Optimizer] Run error: " .. tostring(err2)) end
		end)
	end)
end)();

(function()
	if not State.OptiOn or State.OptiSrc then return end
	State.OptiSrc = true
	task.spawn(function()
		local start = os.clock()
		while not State.StripDone and os.clock() - start < 60 do task.wait(0.05) end
		task.defer(function()
			local pf = workspace:FindFirstChild("Plots")
			if not pf then return end
			for _, plotInst in ipairs(pf:GetChildren()) do
				if State.MyPlot and plotInst.Name == State.MyPlot then continue end
				for _, child in ipairs(plotInst:GetChildren()) do
					if not child:IsA("Model") then continue end
					if not (child:FindFirstChild("RootPart") or child:FindFirstChild("FakeRootPart") or child:FindFirstChildWhichIsA("AnimationController", true)) then
						continue
					end
					pcall(State.StripPetVfx, child)
				end
			end
		end)
	end)
end)();

do
	local fpsCap = (type(setfpscap) == "function" and setfpscap) or (type(set_fps_cap) == "function" and set_fps_cap) or nil
	if fpsCap then pcall(fpsCap, 9999) end
end
-- Standalone client-side loader. Keeps an ENTIRE plot only when a brainrot
-- in that plot generates more than $20M/s; removes all other plot models.
local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer or Players.PlayerAdded:Wait()
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Lighting = game:GetService("Lighting")
local SoundService = game:GetService("SoundService")
local CollectionService = game:GetService("CollectionService")
local THRESHOLD = 10_000_000
local SCAN_TIMEOUT = 90
if _G.Rose20MLoaderStop then _G.Rose20MLoaderStop() end

local running, connections = true, {}
local retained = {}
local floorNames = {
    Ground = true, Ground_Left = true, Ground_Right = true,
    Carpet = true, Floor = true, Baseplate = true,
}

-- grapple and clone flow even when their surrounding map is removed.
local gameplayRoots = {
    Interacts = true, ToolsAdds = true, __PROJECTILES = true,
    Events = true, Debris = true,
}

local protectedKeywords = {
    "turret", "tourelle", "sentry",
    "mine", "landmine",
}

local function matchesProtectedKeyword(name)
    if type(name) ~= "string" then return false end
    local lower = name:lower()
    for _, keyword in ipairs(protectedKeywords) do
        if lower:find(keyword, 1, true) then
            return true
        end
    end
    return false
end

local function isProtectedObject(object)
    if not object then return false end
    local current = object
    while current and current ~= Workspace do
        if matchesProtectedKeyword(current.Name) then
            return true
        end
        for _, tag in ipairs(CollectionService:GetTags(current)) do
            if matchesProtectedKeyword(tag) then
                return true
            end
        end
        current = current.Parent
    end
    return false
end

local function isBrainrotVisual(object)
    return CollectionService:HasTag(object, "ClientRenderBrainrot")
        or CollectionService:HasTag(object, "RenderedMovingAnimal")
        or CollectionService:HasTag(object, "Animal")
end

local function delete(object)
    if not (object and object.Parent) then return end
    if isBrainrotVisual(object) or isProtectedObject(object) then return end
    -- Sounds often live under map parts. Move them before removing the part
    -- so the optimizer cannot silence game audio along with the visuals.
    if object:IsA("Sound") then
        pcall(function() object.Parent = SoundService end)
        return
    end
    for _, descendant in ipairs(object:GetDescendants()) do
        if isBrainrotVisual(descendant) and not object:IsDescendantOf(Workspace:FindFirstChild("Plots") or object) then
            pcall(function() descendant.Parent = Workspace end)
        elseif isProtectedObject(descendant) then
            pcall(function() descendant.Parent = Workspace end)
        elseif descendant:IsA("Sound") then
            pcall(function() descendant.Parent = SoundService end)
        end
    end
    if isProtectedObject(object) then return end
    pcall(function() object:Destroy() end)
end

local function cleanMapChild(child)
    if floorNames[child.Name] or gameplayRoots[child.Name]
        or child.Name == "RenderedMovingAnimals"
        or child:IsA("Sound") or isBrainrotVisual(child) or isProtectedObject(child) then return end
    if child:IsA("Model") and
        (child.Name:match("_Clone$") or child:FindFirstChildOfClass("Humanoid")) then return end
    delete(child)
end

local function lightenVisualEffect(object)
    if isProtectedObject(object) then return end
    pcall(function()
        if object:IsA("ParticleEmitter") or object:IsA("Trail") or object:IsA("Beam")
            or object:IsA("Fire") or object:IsA("Smoke") or object:IsA("Sparkles") then
            object.Enabled = false
        elseif object:IsA("PointLight") or object:IsA("SpotLight") or object:IsA("SurfaceLight") then
            object.Enabled = false
        elseif object:IsA("BasePart") then
            object.CastShadow = false
            if object:IsA("MeshPart") then
                object.RenderFidelity = Enum.RenderFidelity.Performance
            end
        end
    end)
end

local function smoothVisiblePart(object)
    if not object:IsA("BasePart") or isProtectedObject(object) then return end
    pcall(function()
        object.TopSurface = Enum.SurfaceType.Smooth
        object.BottomSurface = Enum.SurfaceType.Smooth
        object.LeftSurface = Enum.SurfaceType.Smooth
        object.RightSurface = Enum.SurfaceType.Smooth
        object.FrontSurface = Enum.SurfaceType.Smooth
        object.BackSurface = Enum.SurfaceType.Smooth
        object.Material = Enum.Material.SmoothPlastic
        object.MaterialVariant = ""
        object.CastShadow = false
    end)
end

local function smoothFloorQuick(root)
    if isProtectedObject(root) then return end
    smoothVisiblePart(root)
    lightenVisualEffect(root)
    for _, object in ipairs(root:GetDescendants()) do
        if not isProtectedObject(object) then
            smoothVisiblePart(object)
            lightenVisualEffect(object)
        end
    end
end

local watchedMaps = setmetatable({}, {__mode = "k"})
local function watchMap(map)
    if watchedMaps[map] then return end
    watchedMaps[map] = true
    for _, child in ipairs(map:GetChildren()) do
        if floorNames[child.Name] then task.defer(smoothFloorQuick, child)
        else cleanMapChild(child) end
    end
    connections[#connections + 1] = map.ChildAdded:Connect(function(child)
        if running then
            if floorNames[child.Name] then task.defer(smoothFloorQuick, child)
            else cleanMapChild(child) end
        end
    end)
end

local function keepRoot(object)
    if object.Name == "Plots" or object.Name == "Map" or gameplayRoots[object.Name]
        or object:IsA("Camera")
        or object.Name == "RenderedMovingAnimals"
        or object:IsA("Terrain") or object:IsA("Sound")
        or isBrainrotVisual(object)
        or isProtectedObject(object)
        or floorNames[object.Name] then return true end
    for _, player in ipairs(Players:GetPlayers()) do
        if player.Character == object then return true end
    end
    -- Quantum Cloner creates e.g. Workspace["123456_Clone"]. Its model is
    -- separate from Player.Character and must survive the cleanup.
    if object:IsA("Model") and
        (object.Name:match("_Clone$") or object:FindFirstChildOfClass("Humanoid")) then
        return true
    end
    return false
end

-- Immediate cleanup; the scanner runs afterward without blocking this pass.
for _, object in ipairs(Workspace:GetChildren()) do
    if object.Name == "Map" then watchMap(object)
    elseif floorNames[object.Name] then task.defer(smoothFloorQuick, object)
    elseif not keepRoot(object) then delete(object) end
end
connections[#connections + 1] = Workspace.ChildAdded:Connect(function(object)
    if not running then return end
    task.defer(function()
        if not running or not object.Parent then return end
        if object.Name == "Map" then watchMap(object)
        elseif floorNames[object.Name] then task.defer(smoothFloorQuick, object)
        elseif not keepRoot(object) then delete(object) end
    end)
end)

local plots = Workspace:WaitForChild("Plots", 90)
if not plots then warn("[20M Loader] No aparecieron Plots."); return end
task.defer(function()
    for _, plot in ipairs(plots:GetChildren()) do
        local podiums = plot:FindFirstChild("AnimalPodiums")
        for i, part in ipairs(plot:GetDescendants()) do
            if not isProtectedObject(part) then
                if not (podiums and part:IsDescendantOf(podiums)) then
                    smoothVisiblePart(part)
                end
                lightenVisualEffect(part)
            end
            if i % 300 == 0 then task.wait() end
        end
    end
end)

local datas = ReplicatedStorage:WaitForChild("Datas", 90)
assert(datas, "[20M Loader] No se encontraron los datos de brainrots.")
local okAnimals, animalsData = pcall(require, datas:WaitForChild("Animals", 90))
local okMutations, mutations = pcall(require, datas:WaitForChild("Mutations", 90))
local okTraits, traitsData = pcall(require, datas:WaitForChild("Traits", 90))
local okGame, gameData = pcall(require, datas:WaitForChild("Game", 90))
assert(okAnimals and type(animalsData) == "table" and okMutations and okTraits and okGame,
    "[20M Loader] No se pudieron cargar los datos de generación.")

local function generation(index, mutation, traits)
    local animal = animalsData[index]
    if not animal then return nil end
    local base = animal.Generation
    if not base then
        local modifier = gameData.Game and gameData.Game.AnimalGanerationModifier
        if type(modifier) ~= "number" then return nil end
        base = (animal.Price or 0) * modifier
    end
    local mult = 1
    local mutationData = mutation and mutations[mutation]
    if mutationData then mult = mult + (mutationData.Modifier or 0) end
    local sleepy = false
    for _, trait in pairs(traits or {}) do
        if trait == "Sleepy" then sleepy = true
        else
            local traitData = traitsData[trait]
            if traitData then mult = mult + (traitData.MultiplierModifier or 0) end
        end
    end
    local result = base * mult
    if sleepy then result = result * 0.5 end
    return math.round(result)
end

local packages = ReplicatedStorage:WaitForChild("Packages", 90)
local syncFolder = packages and packages:WaitForChild("Synchronizer", 90)
local requestData = syncFolder and syncFolder:WaitForChild("RequestData", 90)
assert(requestData and requestData:IsA("RemoteFunction"),
    "[20M Loader] No se encontró RequestData del synchronizer.")

-- Same PlotSign check Rose uses for Line To Base, plus its YourBase marker.
-- This only identifies the plot; this loader never creates a Beam or a line.
local function findMyPlot()
    for _, plot in ipairs(plots:GetChildren()) do
        local sign = plot:FindFirstChild("PlotSign")
        if sign then
            local marker = sign:FindFirstChild("YourBase")
            if marker and marker:IsA("BillboardGui") and marker.Enabled then
                return plot
            end
            local surfaceGui = sign:FindFirstChildWhichIsA("SurfaceGui", true)
            local label = surfaceGui and surfaceGui:FindFirstChildWhichIsA("TextLabel", true)
            if label then
                local text = label.Text:lower()
                if text:find(LocalPlayer.Name:lower(), 1, true)
                    or text:find(LocalPlayer.DisplayName:lower(), 1, true) then
                    return plot
                end
            end
        end
    end
end

_G.Rose20MLoaderStop = function()
    running = false
    for _, connection in ipairs(connections) do connection:Disconnect() end
end

local function readPlot(plot)
    local instanceCache
    if type(_G.JAF_InstanceChans) == "function" then
        local ok, channels = pcall(_G.JAF_InstanceChans)
        local channel = ok and type(channels) == "table" and channels[plot.Name]
        if channel then instanceCache = rawget(channel, "CacheTable") end
    end
    local ok, result = pcall(function() return requestData:InvokeServer(plot.Name) end)
    local cache = ok and type(result) == "table" and result or instanceCache
    if type(cache) ~= "table" then return nil end
    local animals = cache.AnimalList or cache.Animals
    if type(animals) ~= "table" then
        -- Unowned plots have no AnimalList. An owned plot without a readable
        -- list is unresolved, so it must never be deleted.
        if cache.Owner == nil and next(cache) ~= nil then animals = {} else return nil end
    end
    local keepSlots = {}
    local function checkAnimals(list)
        if type(list) ~= "table" then return true end
        for slot, animal in pairs(list) do
            if type(animal) == "table" and animal.Index then
                local amount = generation(animal.Index, animal.Mutation, animal.Traits)
                if type(amount) ~= "number" then return false end
                if amount > THRESHOLD then keepSlots[tostring(slot)] = true end
            end
        end
        return true
    end
    -- Merge live client channels with the server response. If either sees a
    -- valuable slot, its entire plot survives a stale/empty scan result.
    if not checkAnimals(animals) or not checkAnimals(type(instanceCache) == "table"
        and (instanceCache.AnimalList or instanceCache.Animals)) then return nil end
    return keepSlots, cache.Owner or (instanceCache and instanceCache.Owner)
end

-- Do not delete anything until every plot has a valid synchronizer result.
local deadline = os.clock() + SCAN_TIMEOUT
local snapshot, previousSignature, myPlotName = nil, nil, nil
repeat
    local current, complete = {}, true
    myPlotName = (findMyPlot() or {}).Name
    local list = plots:GetChildren()
    if #list == 0 then complete = false end
    local remaining = #list
    for _, plot in ipairs(list) do
        task.spawn(function()
            local slots, owner = readPlot(plot)
            if not slots then
                complete = false
            else
                current[plot.Name] = slots
                if not myPlotName and owner ~= nil then
                    if owner == LocalPlayer or owner == LocalPlayer.Name
                        or owner == LocalPlayer.UserId
                        or type(owner) == "table" and
                            (owner.UserId == LocalPlayer.UserId or owner.Name == LocalPlayer.Name) then
                        myPlotName = plot.Name
                    end
                end
            end
            remaining -= 1
        end)
    end
    while remaining > 0 and running and os.clock() < deadline do task.wait(0.03) end
    if remaining > 0 then complete = false end
    if complete and myPlotName then
        local signatureParts = {}
        for plotName, slots in pairs(current) do
            local names = {}
            for slot in pairs(slots) do names[#names + 1] = slot end
            table.sort(names)
            signatureParts[#signatureParts + 1] = plotName .. ":" .. table.concat(names, ",")
        end
        table.sort(signatureParts)
        local signature = table.concat(signatureParts, "|")
        if signature == previousSignature then
            snapshot = current; break
        end
        previousSignature = signature
    else
        previousSignature = nil
    end
    if previousSignature then task.wait(0.06) else task.wait(0.2) end
until not running or os.clock() > deadline
if not snapshot or not running then
    warn("[20M Loader] Scan o detección de tu base incompletos: no se borró nada.")
    return
end
retained = snapshot
print("[20M Loader] Scanner completo; comenzando limpieza de plots.")

local keptCount, removedCount = 0, 0
for _, plot in ipairs(plots:GetChildren()) do
    if not running then return end
    if plot.Name == myPlotName or next(retained[plot.Name] or {}) then
        keptCount += 1 -- preserve the base AND every podium/brainrot in it
    else
        delete(plot)
        removedCount += 1
    end
end

-- Studs/inlets on the floor and bases are BasePart surfaces, not textures.
-- Smooth them and remove decals/mesh textures without touching brainrots.
local function smooth(object)
    if isProtectedObject(object) then return end
    lightenVisualEffect(object)
    if object:IsA("BasePart") then
        smoothVisiblePart(object)
        pcall(function()
            if object:IsA("MeshPart") then object.TextureID = "" end
        end)
    elseif object:IsA("Decal") or object:IsA("Texture") or object:IsA("SurfaceAppearance") then
        delete(object)
    elseif object:IsA("SpecialMesh") then
        pcall(function() object.TextureId = "" end)
    end
end

local function smoothTree(root, plot)
    if not root or isProtectedObject(root) then return end
    local podiums = plot and plot:FindFirstChild("AnimalPodiums")
    smooth(root)
    for i, object in ipairs(root:GetDescendants()) do
        if not isProtectedObject(object) then
            local visual = object
            local protectedVisual = false
            while visual and visual ~= plot and visual ~= root do
                if isBrainrotVisual(visual) then protectedVisual = true; break end
                visual = visual.Parent
            end
            if not protectedVisual and not (podiums and object:IsDescendantOf(podiums)) then
                smooth(object)
            else
                lightenVisualEffect(object)
            end
        end
        if i % 250 == 0 then RunService.Heartbeat:Wait() end
    end
end

local map = Workspace:FindFirstChild("Map")
if map then
    for _, child in ipairs(map:GetChildren()) do
        if floorNames[child.Name] then smoothTree(child) end
    end
end
for _, child in ipairs(Workspace:GetChildren()) do
    if floorNames[child.Name] then smoothTree(child) end
end
for _, plot in ipairs(plots:GetChildren()) do smoothTree(plot, plot) end
connections[#connections + 1] = Workspace.DescendantAdded:Connect(function(object)
    if not running or isProtectedObject(object) then return end
    local plotAncestor = object
    while plotAncestor and plotAncestor.Parent ~= plots do
        plotAncestor = plotAncestor.Parent
    end
    local isPlotBase = plotAncestor and plotAncestor.Parent == plots
        and not object:FindFirstAncestor("AnimalPodiums")
    local insideFloor = false
    local ancestor = object
    while ancestor and ancestor ~= Workspace do
        if floorNames[ancestor.Name] then insideFloor = true; break end
        ancestor = ancestor.Parent
    end
    if isPlotBase or insideFloor then
        smooth(object)
    else
        lightenVisualEffect(object)
    end
end)

-- Remove heavy lighting effects after keeping the walkable floor and chosen plots.
for _, effect in ipairs(Lighting:GetChildren()) do
    if effect:IsA("PostEffect") or effect:IsA("Atmosphere") or effect:IsA("Sky")
        or effect:IsA("Clouds") then delete(effect) end
end
pcall(function()
    Lighting.GlobalShadows = false
    Lighting.FogEnd = 1e9
    Lighting.EnvironmentDiffuseScale = 0
    Lighting.EnvironmentSpecularScale = 0
    settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
end)
print("[10M Loader] Mapa limpiado con piso conservado. Plots conservados:", keptCount,
    "| Plots borrados:", removedCount)