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
task.spawn(function()
	local Players = game:GetService("Players")
	local Workspace = game:GetService("Workspace")
	local RunService = game:GetService("RunService")

	local LIFT_HEIGHT = 0.5

	if _G.__BrainrotAntiAnimLoaded then return end
	_G.__BrainrotAntiAnimLoaded = true

	local liftedModels = setmetatable({}, { __mode = "k" })
	local hookedAnimators = setmetatable({}, { __mode = "k" })
	local processedModels = setmetatable({}, { __mode = "k" })

	local queue = {}
	local qHead, qTail = 1, 0
	local function enqueue(fn)
		qTail += 1
		queue[qTail] = fn
	end

	RunService.Heartbeat:Connect(function()
		if qHead > qTail then
			if qHead > 1 then
				table.clear(queue)
				qHead, qTail = 1, 0
			end
			return
		end
		local start = os.clock()
		while qHead <= qTail and (os.clock() - start) < 0.0015 do
			local fn = queue[qHead]
			queue[qHead] = nil
			qHead += 1
			if fn then pcall(fn) end
		end
	end)

	local function isPlayerCharacter(model)
		return model and model:IsA("Model") and Players:GetPlayerFromCharacter(model) ~= nil
	end

	local function isBrainrotModel(model)
		if not (model and model:IsA("Model")) then return false end
		if isPlayerCharacter(model) then return false end

		local p = model.Parent
		if p and (p.Name == "RenderedMovingAnimals" or (p.Parent and p.Parent.Name == "Plots")) then
			if model:FindFirstChild("FakeRootPart")
				or model:FindFirstChild("RootPart")
				or model:FindFirstChildWhichIsA("AnimationController", true)
				or model:FindFirstChildOfClass("Humanoid") then
				return true
			end
		end

		if model:FindFirstChild("FakeRootPart") or model:FindFirstChild("RootPart") then
			return true
		end

		return false
	end

	local function stopAnimator(animator)
		if not (animator and animator:IsA("Animator")) then return end
		if hookedAnimators[animator] then return end
		hookedAnimators[animator] = true

		pcall(function()
			for _, track in ipairs(animator:GetPlayingAnimationTracks()) do
				track:Stop(0)
			end
		end)

		local conn
		conn = animator.AnimationPlayed:Connect(function(track)
			pcall(function() track:Stop(0) end)
		end)

		animator.Destroying:Once(function()
			if conn then conn:Disconnect() end
		end)
	end

	local function stripEffect(inst)
		if inst:IsA("ParticleEmitter")
			or inst:IsA("Trail")
			or inst:IsA("Smoke")
			or inst:IsA("Fire")
			or inst:IsA("Sparkles")
			or inst:IsA("Beam")
			or inst:IsA("PointLight")
			or inst:IsA("SpotLight")
			or inst:IsA("SurfaceLight") then
			pcall(function() inst.Enabled = false end)
		elseif inst:IsA("Explosion") then
			pcall(function() inst.Visible = false end)
		end
	end

	local function processBrainrot(model)
		if not (model and model.Parent) then return end
		if processedModels[model] then return end
		if not isBrainrotModel(model) then return end
		processedModels[model] = true

		for _, d in ipairs(model:GetDescendants()) do
			stripEffect(d)
			if d:IsA("Animator") then
				stopAnimator(d)
			elseif d:IsA("AnimationController") then
				local a = d:FindFirstChildOfClass("Animator")
				if a then stopAnimator(a) end
			elseif (d:IsA("LocalScript") or d:IsA("Script")) and string.lower(d.Name) == "animate" then
				pcall(function() d.Disabled = true end)
			end
		end

		model.DescendantAdded:Connect(function(d)
			stripEffect(d)
			if d:IsA("Animator") then
				stopAnimator(d)
			end
		end)

		if not liftedModels[model] then
			liftedModels[model] = true
			pcall(function()
				model:PivotTo(model:GetPivot() + Vector3.new(0, LIFT_HEIGHT, 0))
			end)
		end
	end

	local function scanFolder(folder)
		if not folder then return end
		for _, child in ipairs(folder:GetChildren()) do
			enqueue(function()
				processBrainrot(child)
			end)
		end
		folder.ChildAdded:Connect(function(child)
			enqueue(function()
				processBrainrot(child)
			end)
		end)
	end

	local moving = Workspace:FindFirstChild("RenderedMovingAnimals")
	if moving then
		scanFolder(moving)
	end

	local plots = Workspace:FindFirstChild("Plots")
	if plots then
		for _, plot in ipairs(plots:GetChildren()) do
			enqueue(function()
				scanFolder(plot)
			end)
		end
		plots.ChildAdded:Connect(function(plot)
			enqueue(function()
				scanFolder(plot)
			end)
		end)
	end
end)
local CoreGui = game:GetService("CoreGui")
local ReplicatedFirst = game:GetService("ReplicatedFirst")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local TARGET_FPS = 2000

-- 1. APPLICATION IMMÉDIATE DES FFLAGS & QUALITÉ GRAPHIQUE
local function findGlobalFunction(name)
    local fn
    pcall(function() fn = getgenv and getgenv()[name] end)
    if type(fn) == "function" then return fn end
    pcall(function() fn = _G[name] end)
    if type(fn) == "function" then return fn end
    pcall(function() fn = getfenv(0)[name] end)
    if type(fn) == "function" then return fn end
    pcall(function() fn = rawget(getfenv(2), name) end)
    if type(fn) == "function" then return fn end
    return nil
end

local FFlags = {
    ["FFlagDebugSkyGray"] = "True",
    ["FFlagTaskSchedulerLimitTargetFpsToDevice"] = "False",
    ["FFlagTaskSchedulerLimitTargetFpsTo2402"] = "False",
    ["FFlagGameBasicSettingsFramerateCap5"] = "False",
    ["DFIntTaskSchedulerTargetFps"] = tostring(TARGET_FPS),
    ["FFlagHandleAltEnterFullscreenManually"] = "False",
    ["FFlagEnableTextureStreaming"] = "True",
    ["FFlagPreloadAllFonts"] = "True",
    ["DFFlagEnableSoundPreloading"] = "True",
    ["DFFlagEnableMeshPreloading"] = "True",
    ["DFFlagEnableMeshPreloading2"] = "True",
    ["DFFlagEnableTexturePreloading"] = "True",
    ["FFlagAssetPreloadingIXP"] = "True",
    ["DFFlagEnablePreloadAvatarAssets"] = "True",
    ["DFFlagTeleportClientAssetPreloadingEnabledIXP"] = "True",
    ["DFFlagTeleportClientAssetPreloadingEnabledIXP2"] = "True",
    ["DFFlagTeleportClientAssetPreloadingEnabled9"] = "True",
    ["DFFlagTeleportClientAssetPreloadingDoingExperiment"] = "True",
    ["DFFlagTeleportClientAssetPreloadingDoingExperiment2"] = "True",
    ["DFFlagTeleportPreloadingMetrics5"] = "True",
    ["DFFlagPreloadAsyncSupportTexturePack"] = "True",
    ["FFlagPreloadTextureItemsOption4"] = "True",
    ["FFlagUseNewLuaPreloadAssets"] = "True",
    ["DFFlagEnableScriptPreloadOnJoin"] = "True",
    ["FFlagLuaAppsScriptPreload"] = "True",
    ["DFFlagRemoveUnusedKtxMetadata"] = "True",
    ["DFIntContentProviderMaximumRequestsPerStep"] = "10000",
    ["DFIntContentProviderMaximumRequestsPerSecond"] = "10000",
    ["DFIntSolidModelStreamDebounceSecs"] = "0",
    ["FIntRenderGrassDetailStrands"] = "0",
    ["FIntRenderGrassHeightScaler"] = "0",
    ["FIntTerrainOctreeMaxCells"] = "0",
    ["FIntDebugForceMSAASamples"] = "0",
    ["FIntRenderShadowIntensity"] = "0",
    ["DFIntSignalRCoreTimerMs"] = "50",
    ["FIntActivatedCountTimerMSMouse"] = "0",
    ["FIntActivatedCountTimerMSKeyboard"] = "0",
}

pcall(function()
    local setFF = findGlobalFunction("setfflag")
    if setFF then
        for flag, value in pairs(FFlags) do pcall(setFF, flag, value) end
    end
    local setCap = findGlobalFunction("setfpscap")
    if setCap then setCap(TARGET_FPS) end
    local rs = settings():GetService("RenderSettings")
    rs.QualityLevel = Enum.QualityLevel.Level01
    rs.MeshPartDetailLevel = Enum.MeshPartDetailLevel.Level01
end)

-- 2. CIEL 100 % GRIS UNI ULTRA-LÉGER (SANS ATMOSPHERE POUR ÉVITER LE CRASH/LAG)
local GRAY_SKY_COLOR = Color3.fromRGB(115, 118, 124)

local function applyGraySkyAndLighting()
    pcall(function()
        Lighting.GlobalShadows = false
        Lighting.EnvironmentDiffuseScale = 0
        Lighting.EnvironmentSpecularScale = 0
        Lighting.ShadowSoftness = 0
        Lighting.Brightness = 1.15
        Lighting.ExposureCompensation = 0
        Lighting.Ambient = Color3.fromRGB(150, 150, 155)
        Lighting.OutdoorAmbient = Color3.fromRGB(150, 150, 155)
        Lighting.ColorShift_Top = GRAY_SKY_COLOR
        Lighting.ColorShift_Bottom = GRAY_SKY_COLOR
        Lighting.FogColor = GRAY_SKY_COLOR
        Lighting.FogStart = 600
        Lighting.FogEnd = 820
    end)

    for _, ch in ipairs(Lighting:GetChildren()) do
        if ch:IsA("Sky") and ch.Name ~= "__SXE_GraySky" then
            pcall(function() ch:Destroy() end)
        elseif ch:IsA("Atmosphere") or ch:IsA("Clouds") or ch:IsA("SunRaysEffect") then
            pcall(function() ch:Destroy() end)
        end
    end

    if not Lighting:FindFirstChild("__SXE_GraySky") then
        local sky = Instance.new("Sky")
        sky.Name = "__SXE_GraySky"
        sky.SkyboxBk = ""
        sky.SkyboxDn = ""
        sky.SkyboxFt = ""
        sky.SkyboxLf = ""
        sky.SkyboxRt = ""
        sky.SkyboxUp = ""
        sky.CelestialBodiesShown = false
        sky.StarCount = 0
        sky.Parent = Lighting
    end

    local terrain = Workspace:FindFirstChildOfClass("Terrain")
    if terrain then
        pcall(function()
            terrain.Decoration = false
            terrain.WaterWaveSize = 0
            terrain.WaterWaveSpeed = 0
            terrain.WaterReflectance = 0
            terrain.WaterTransparency = 1
            local clouds = terrain:FindFirstChildOfClass("Clouds")
            if clouds then clouds:Destroy() end
        end)
    end
end

applyGraySkyAndLighting()

-- 3. FILE D'ATTENTE ANTI-CRASH & TAMPON LÉGER POUR LES BASES (Plots)
local taskQueue = {}
local qHead, qTail = 1, 0
local function enqueue(fn)
    qTail += 1
    taskQueue[qTail] = fn
end

local bufferedInsts = {}
local bCount = 0
local flushScheduled = false
local permanentStrip
local disableAnimations

local function flushBuffered()
    flushScheduled = false
    if bCount == 0 then return end
    local batch = bufferedInsts
    local total = bCount
    bufferedInsts = {}
    bCount = 0

    for i = 1, total, 35 do
        enqueue(function()
            local limit = math.min(i + 34, total)
            for j = i, limit do
                local inst = batch[j]
                if inst and inst.Parent then
                    permanentStrip(inst)
                    disableAnimations(inst)
                end
            end
        end)
    end
end

local function queueBuffered(inst)
    bCount += 1
    bufferedInsts[bCount] = inst
    if not flushScheduled then
        flushScheduled = true
        task.delay(0.12, flushBuffered)
    end
end

RunService.Heartbeat:Connect(function()
    if qHead > qTail then
        if qHead > 1 then
            table.clear(taskQueue)
            qHead, qTail = 1, 0
        end
        return
    end
    local start = os.clock()
    while qHead <= qTail and (os.clock() - start) < 0.0025 do
        local fn = taskQueue[qHead]
        taskQueue[qHead] = nil
        qHead += 1
        if fn then pcall(fn) end
    end
end)

-- 4. HELPERS D'IDENTIFICATION ULTRA-RAPIDES (Brainrots vs Joueurs vs Tapis)
local BODY_PART = {
    HumanoidRootPart = true, Head = true, Torso = true,
    UpperTorso = true, LowerTorso = true,
    LeftUpperArm = true, LeftLowerArm = true, LeftHand = true,
    RightUpperArm = true, RightLowerArm = true, RightHand = true,
    LeftUpperLeg = true, LeftLowerLeg = true, LeftFoot = true,
    RightUpperLeg = true, RightLowerLeg = true, RightFoot = true,
    ["Left Arm"] = true, ["Right Arm"] = true,
    ["Left Leg"] = true, ["Right Leg"] = true,
}

local function isLocalPlayerCharacter(inst)
    if not inst then return false end
    local lp = Players.LocalPlayer
    local char = lp and lp.Character
    if not char then return false end
    return inst == char or inst:IsDescendantOf(char)
end

local function isCarpetName(name)
    if type(name) ~= "string" then return false end
    local l = string.lower(name)
    return string.find(l, "carpet", 1, true) ~= nil
        or string.find(l, "tapis", 1, true) ~= nil
        or string.find(l, "rug", 1, true) ~= nil
        or string.find(l, "mat", 1, true) ~= nil
end

local function isCarpetInstance(inst)
    local x = inst
    for _ = 1, 6 do
        if not x or x == Workspace then break end
        if isCarpetName(x.Name) then return true end
        x = x.Parent
    end
    return false
end

local function isUnderPlots(inst)
    local x = inst and inst.Parent
    for _ = 1, 10 do
        if not x then break end
        if x.Name == "Plots" and x.Parent == Workspace then return true end
        if x == Workspace then break end
        x = x.Parent
    end
    return false
end

local function isPlayerCharacterModel(m)
    if not (m and m:IsA("Model")) then return false end
    return Players:GetPlayerFromCharacter(m) ~= nil
end

local function getAncestorPlayerCharacter(inst)
    local x = inst
    for _ = 1, 8 do
        if not x or x == Workspace then break end
        if isPlayerCharacterModel(x) then return x end
        x = x.Parent
    end
    return nil
end

local brainrotCache = setmetatable({}, { __mode = "k" })

local function isBrainrotModel(inst)
    if not inst then return false end
    local m = inst:IsA("Model") and inst or inst:FindFirstAncestorOfClass("Model")
    if not m or isPlayerCharacterModel(m) then return false end

    local cached = brainrotCache[m]
    if cached ~= nil then return cached end

    if isCarpetInstance(m) then
        brainrotCache[m] = false
        return false
    end

    local p = m.Parent
    if p and (p.Name == "RenderedMovingAnimals" or (p.Parent and p.Parent.Name == "Plots")) then
        if m:FindFirstChild("FakeRootPart") or m:FindFirstChild("RootPart")
            or m:FindFirstChildWhichIsA("AnimationController", true)
            or m:FindFirstChildWhichIsA("MeshPart", true)
            or m:FindFirstChildOfClass("Humanoid") then
            brainrotCache[m] = true
            return true
        end
    end

    local char = getAncestorPlayerCharacter(m)
    if char and not BODY_PART[m.Name] then
        brainrotCache[m] = true
        return true
    end

    if m:FindFirstChild("FakeRootPart") or m:FindFirstChild("RootPart") then
        brainrotCache[m] = true
        return true
    end

    if not isUnderPlots(m) then
        local root = m
        while root and root.Parent and root.Parent ~= Workspace do
            if isPlayerCharacterModel(root.Parent) then
                brainrotCache[m] = true
                return true
            end
            root = root.Parent
        end
    end

    brainrotCache[m] = false
    return false
end

-- 5. OPTIMISATION VISUELLE (Brainrots bien visibles, joueurs en noir, fluos assombris)
local function toneDownBrainrotPart(part)
    if not (part and part:IsA("BasePart")) then return end
    pcall(function()
        part.CastShadow = false
        part.Reflectance = 0
        if part.Material == Enum.Material.Neon then
            part.Material = Enum.Material.SmoothPlastic
        end
        local c = part.Color
        local h, s, v = c:ToHSV()
        if s > 0.65 or v > 0.88 then
            part.Color = Color3.fromHSV(h, math.min(s, 0.58), math.min(v, 0.85))
        end
    end)
end

local function darkenFluoColor(part)
    if not (part and part:IsA("BasePart")) then return end
    local wasNeon = (part.Material == Enum.Material.Neon)
    if wasNeon then
        part.Material = Enum.Material.SmoothPlastic
    end
    local c = part.Color
    local h, s, v = c:ToHSV()
    if wasNeon or (s > 0.45 and v > 0.52) then
        part.Color = Color3.fromHSV(h, math.min(s, 0.55), math.min(v * 0.46, 0.42))
    end
end

local PLAYER_BLACK = Color3.fromRGB(22, 22, 25)
local function applyBlackToPlayerOrCarpet(inst)
    if not inst then return end
    if isBrainrotModel(inst) then
        if inst:IsA("BasePart") and inst.Transparency < 0.95 then
            toneDownBrainrotPart(inst)
        end
        return
    end
    if inst:IsA("BasePart") then
        if inst.Transparency >= 0.95 then return end
        pcall(function()
            inst.Material = Enum.Material.SmoothPlastic
            inst.Color = PLAYER_BLACK
            inst.Reflectance = 0
            inst.CastShadow = false
        end)
    elseif inst:IsA("Shirt") or inst:IsA("Pants") or inst:IsA("ShirtGraphic") or inst:IsA("CharacterMesh") then
        pcall(function() inst:Destroy() end)
    elseif inst:IsA("Decal") or inst:IsA("Texture") then
        if isCarpetInstance(inst) or inst.Name ~= "face" then
            pcall(function() inst.Transparency = 1 end)
        end
    elseif inst:IsA("ParticleEmitter") or inst:IsA("Trail") or inst:IsA("Beam") or inst:IsA("PointLight") then
        pcall(function() inst.Enabled = false end)
    end
end

permanentStrip = function(inst)
    if not inst or not inst.Parent then return end

    if inst:IsA("ParticleEmitter") or inst:IsA("Trail") or inst:IsA("Smoke")
        or inst:IsA("Fire") or inst:IsA("Sparkles") or inst:IsA("Beam") then
        pcall(function() inst.Enabled = false end)
        return
    elseif inst:IsA("PointLight") or inst:IsA("SpotLight") or inst:IsA("SurfaceLight") then
        pcall(function() inst.Enabled = false end)
        return
    elseif inst:IsA("Explosion") then
        pcall(function() inst.Visible = false end)
        return
    end

    if isBrainrotModel(inst) then
        if inst:IsA("BasePart") and inst.Transparency < 0.95 then
            toneDownBrainrotPart(inst)
        end
        return
    end

    local char = getAncestorPlayerCharacter(inst)
    if char or isCarpetInstance(inst) then
        applyBlackToPlayerOrCarpet(inst)
        return
    end

    if inst:IsA("BasePart") then
        if inst.Transparency >= 0.95 then return end
        pcall(function()
            if inst:IsA("MeshPart") then
                inst.RenderFidelity = Enum.RenderFidelity.Performance
            end
            inst.CastShadow = false
            inst.Reflectance = 0
            inst.TopSurface = Enum.SurfaceType.Smooth
            inst.BottomSurface = Enum.SurfaceType.Smooth
            inst.Material = Enum.Material.SmoothPlastic
            darkenFluoColor(inst)
        end)
    elseif inst:IsA("Decal") or inst:IsA("Texture") then
        if isUnderPlots(inst) then return end
        pcall(function() inst.Transparency = 1 end)
    end
end

-- 6. ARRÊT DES ANIMATIONS (SANS TOUCHER AU PERSONNAGE DU JOUEUR LOCAL)
local function stopAnimator(animator)
    if not animator or not animator:IsA("Animator") then return end
    if isLocalPlayerCharacter(animator) then return end
    pcall(function()
        for _, t in ipairs(animator:GetPlayingAnimationTracks()) do
            t:Stop(0)
        end
    end)
    local conn
    conn = animator.AnimationPlayed:Connect(function(t)
        if isLocalPlayerCharacter(animator) then return end
        pcall(function() t:Stop(0) end)
    end)
    animator.Destroying:Once(function()
        if conn then conn:Disconnect() end
    end)
end

disableAnimations = function(inst)
    if not inst then return end
    -- Toujours conserver les animations du personnage du joueur local
    if isLocalPlayerCharacter(inst) then return end

    if inst:IsA("Animator") then
        stopAnimator(inst)
    elseif inst:IsA("AnimationController") then
        pcall(function()
            local a = inst:FindFirstChildOfClass("Animator")
            if a then stopAnimator(a) end
        end)
    elseif (inst:IsA("LocalScript") or inst:IsA("Script")) and string.lower(inst.Name) == "animate" then
        pcall(function() inst.Disabled = true end)
    end
end

-- 7. BLOCAGE DES EFFETS D'ÉCRAN & POST-PROCESSING
local FX_KEYWORDS = {
    "boogie", "bee", "honey", "sting", "swarm", "disco", "dance",
    "blur", "flash", "blind", "stun", "ink", "slime", "mud",
    "vignette", "overlay", "distortion", "drunk", "dizzy", "shock"
}

local function isScreenFxGui(inst)
    if not inst then return false end
    local l = string.lower(inst.Name)
    for _, kw in ipairs(FX_KEYWORDS) do
        if string.find(l, kw, 1, true) then
            return true
        end
    end
    return false
end

local function blockPostEffect(x)
    if not x then return end
    if x:IsA("BlurEffect") or x:IsA("ColorCorrectionEffect") or x:IsA("BloomEffect")
        or x:IsA("DepthOfFieldEffect") or x:IsA("SunRaysEffect") then
        pcall(function()
            x.Enabled = false
            x:Destroy()
        end)
    end
end

for _, ch in ipairs(Lighting:GetChildren()) do
    blockPostEffect(ch)
end

Lighting.ChildAdded:Connect(function(ch)
    if ch:IsA("Sky") and ch.Name ~= "__SXE_GraySky" then
        pcall(function() ch:Destroy() end)
    elseif ch:IsA("Atmosphere") or ch:IsA("Clouds") then
        pcall(function() ch:Destroy() end)
    else
        blockPostEffect(ch)
    end
end)

local function hookCamera(cam)
    if not cam then return end
    for _, ch in ipairs(cam:GetChildren()) do blockPostEffect(ch) end
    cam.ChildAdded:Connect(blockPostEffect)
end
hookCamera(Workspace.CurrentCamera)
Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
    hookCamera(Workspace.CurrentCamera)
end)

local function hookPlayerGui()
    local lp = Players.LocalPlayer
    if not lp then return end
    local pg = lp:FindFirstChildOfClass("PlayerGui") or lp:WaitForChild("PlayerGui", 10)
    if not pg then return end
    for _, d in ipairs(pg:GetDescendants()) do
        if isScreenFxGui(d) and (d:IsA("ScreenGui") or d:IsA("Frame") or d:IsA("ImageLabel")) then
            pcall(function() d.Visible = false end)
            if d:IsA("ScreenGui") then pcall(function() d.Enabled = false end) end
        end
    end
    pg.DescendantAdded:Connect(function(d)
        if isScreenFxGui(d) then
            pcall(function()
                if d:IsA("ScreenGui") then d.Enabled = false end
                if d:IsA("GuiObject") then d.Visible = false end
            end)
        end
    end)
end
task.spawn(hookPlayerGui)

-- Anti-tremblement caméra & anti-zoom forcé
RunService.RenderStepped:Connect(function()
    local lp = Players.LocalPlayer
    local char = lp and lp.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum and hum.CameraOffset ~= Vector3.zero then
        hum.CameraOffset = Vector3.zero
    end
    local cam = Workspace.CurrentCamera
    if cam and cam.FieldOfView ~= 70 then
        cam.FieldOfView = 70
    end
end)

-- 8. NETTOYAGE RAPIDE DES PODIUMS & BALAYAGE INITIAL PAR PAQUETS LÉGERS
local function near(a, b)
    return math.abs(a - b) < 0.25
end

local function isGraySpotPlate(d)
    if not (d and d:IsA("BasePart")) then return false end
    if isBrainrotModel(d) then return false end
    if d.Name == "Spawn" or d.Name == "structure base home" or d.Name == "Base" or d.Name == "Floor" then
        return false
    end
    local s = d.Size
    if not d.CanCollide and s.Y <= 1.2 and s.X <= 8 and s.Z <= 8 then
        return true
    end
    if near(s.X, 4) and near(s.Y, 1) and near(s.Z, 4) then return true end
    if near(s.X, 2) and near(s.Y, 0.5) and near(s.Z, 2) then return true end
    if near(s.X, 6) and near(s.Y, 0.2) and near(s.Z, 6) then return true end
    if near(s.X, 4) and near(s.Y, 0.2) and near(s.Z, 4) then return true end
    return false
end

local function cleanPodiumGrayBlobs(plot)
    if not (plot and plot.Parent) then return end
    for _, folderName in ipairs({"AnimalPodiums", "Decorations"}) do
        local folder = plot:FindFirstChild(folderName)
        if folder then
            for _, d in ipairs(folder:GetDescendants()) do
                if isGraySpotPlate(d) then
                    enqueue(function()
                        if d and d.Parent then pcall(function() d:Destroy() end) end
                    end)
                end
            end
        end
    end
end

-- Balayage initial découpé en petits paquets de 50 objets (0 lag, 0 crash au lancement)
task.spawn(function()
    local descendants = Workspace:GetDescendants()
    for i = 1, #descendants, 50 do
        enqueue(function()
            local limit = math.min(i + 49, #descendants)
            for j = i, limit do
                local inst = descendants[j]
                if inst and inst.Parent then
                    permanentStrip(inst)
                    disableAnimations(inst)
                end
            end
        end)
    end
end)

Workspace.DescendantAdded:Connect(function(inst)
    if isUnderPlots(inst) then
        if isGraySpotPlate(inst) then
            pcall(function() inst:Destroy() end)
            return
        end
        queueBuffered(inst)
        return
    end
    if isBrainrotModel(inst) then
        if inst:IsA("BasePart") and inst.Transparency < 0.95 then
            toneDownBrainrotPart(inst)
        end
        disableAnimations(inst)
        return
    end
    local char = getAncestorPlayerCharacter(inst)
    if char or isCarpetInstance(inst) then
        applyBlackToPlayerOrCarpet(inst)
        disableAnimations(inst)
        return
    end
    queueBuffered(inst)
end)

-- Surveillance des bases (Plots)
local function setupPlot(plot)
    if not (plot and plot.Parent) then return end
    enqueue(function()
        cleanPodiumGrayBlobs(plot)
    end)
end

task.spawn(function()
    local plots = Workspace:FindFirstChild("Plots") or Workspace:WaitForChild("Plots", 10)
    if not plots then return end
    for _, plot in ipairs(plots:GetChildren()) do
        setupPlot(plot)
    end
    plots.ChildAdded:Connect(setupPlot)
end)

-- Surveillance de tous les joueurs
local function hookPlayer(plr)
    if not plr then return end
    local function onChar(char)
        if not char then return end
        for _, d in ipairs(char:GetDescendants()) do
            if not isBrainrotModel(d) then
                applyBlackToPlayerOrCarpet(d)
            elseif d:IsA("BasePart") and d.Transparency < 0.95 then
                toneDownBrainrotPart(d)
            end
            disableAnimations(d)
        end
        char.DescendantAdded:Connect(function(d)
            if isBrainrotModel(d) then
                if d:IsA("BasePart") and d.Transparency < 0.95 then
                    toneDownBrainrotPart(d)
                end
                disableAnimations(d)
                return
            end
            applyBlackToPlayerOrCarpet(d)
            disableAnimations(d)
        end)
    end
    if plr.Character then onChar(plr.Character) end
    plr.CharacterAdded:Connect(onChar)
end

for _, plr in ipairs(Players:GetPlayers()) do
    hookPlayer(plr)
end
Players.PlayerAdded:Connect(hookPlayer)

-- 9. CONSERVATION DES CONTRÔLEURS ESSENTIELS
do
    local KEEP = {
        CustomProximityPromptController = true,
        InteractController = true,
        PlotController = true,
        AnimalController = true,
        PetController = true,
        WorldBrainrotController = true,
        EquipBrainrotsController = true,
        EquipBrainrotsRenderController = true,
        SelectBrainrotsController = true,
        BrainrotPreloadingController = true,
        AssetStreamController = true,
        AdminPanelController = true,
        NotificationController = true,
        ShopController = true,
        SpinWheelController = true,
        StealController = true,
        CarryController = true,
        HoldController = true,
        ToolController = true,
    }
    local function wrap(fn)
        return newcclosure and newcclosure(fn) or fn
    end
    local oldNc
    local undone = false
    pcall(function()
        oldNc = hookmetamethod(game, "__namecall", wrap(function(self, ...)
            if not undone then
                local method = getnamecallmethod()
                if type(method) == "string" and string.lower(method) == "getchildren"
                    and typeof(self) == "Instance" and self.Name == "Controllers" and self.Parent == ReplicatedStorage then
                    local ok, s = pcall(getcallingscript)
                    if ok and s and s.Name == "ClientLoader" then
                        local kids = oldNc(self, ...)
                        if type(kids) == "table" then
                            local out = {}
                            for i = 1, #kids do
                                if kids[i] and KEEP[kids[i].Name] then
                                    out[#out + 1] = kids[i]
                                end
                            end
                            return out
                        end
                    end
                end
            end
            return oldNc(self, ...)
        end))
    end)
    task.delay(6, function()
        undone = true
        pcall(function()
            if oldNc then hookmetamethod(game, "__namecall", oldNc) end
        end)
    end)
end

_G.SXE_PrioSet = _G.SXE_PrioSet or {}
_G.SXE_NukePlotPodiums = function() end
_G.SXE_StripNonPrioPodiums = function() end
_G.SXE_StripNoPrioPlots = function() end
_G.SXE_LockPrioPlot = function() end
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
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")

local player = Players.LocalPlayer

local flyingUp = false
local speed = 76

local connection
local animateScript

local function setupCharacter(character)
    local root = character:WaitForChild("HumanoidRootPart")
    character:WaitForChild("Humanoid")

    animateScript = character:WaitForChild("Animate")

    if connection then
        connection:Disconnect()
    end

    flyingUp = false
    animateScript.Disabled = false

    connection = RunService.Heartbeat:Connect(function()
        if flyingUp and root.Parent then
            root.AssemblyLinearVelocity = Vector3.new(
                root.AssemblyLinearVelocity.X,
                speed,
                root.AssemblyLinearVelocity.Z
            )
        end
    end)
end

player.CharacterAdded:Connect(setupCharacter)

if player.Character then
    setupCharacter(player.Character)
end

UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end

    if input.KeyCode == Enum.KeyCode.R then
        flyingUp = true

        if animateScript then
            animateScript.Disabled = true
        end
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.R then
        flyingUp = false

        if animateScript then
            animateScript.Disabled = false
        end
    end
end)
-- BJK Hub - Alarme Brainrots (Seuil 45M+ & UI Ultra-Compacte Auto-Fermée • Orange Foncé & Noir)
-- Paramètres sonores : Sound ID modifiable & sauvegardé | Volume Max 10 verrouillé

local cframe = CFrame.new(0, -4, 0)
local vector, vector2, tbl, Players, localPlayer, v, bjkHubGen, mainConfig
vector = Vector3.new(40, 1, 40)
vector2 = Vector3.new(0, 3.35, 0)
tbl = {}
Players = game:GetService("Players")
localPlayer = Players.LocalPlayer
v = nil
local humanoidRootPart = nil
local humanoid = nil

local DEFAULT_SOUND_ID = "4813454669"
local LOCKED_SOUND_VOLUME = 10
local SOUND_SAVE_FILE = "BJK_AlarmSoundID.txt"

-- Fonctions de sauvegarde et de chargement persistant du Sound ID
local function loadSavedSoundID()
	local saved = nil
	if type(isfile) == "function" and type(readfile) == "function" then
		pcall(function()
			if isfile(SOUND_SAVE_FILE) then
				local content = readfile(SOUND_SAVE_FILE)
				if type(content) == "string" then
					local clean = content:match("%d+")
					if clean and #clean > 0 then
						saved = clean
					end
				end
			end
		end)
	end
	if not saved and type(_G.BJK_CustomSoundID) == "string" then
		local clean = _G.BJK_CustomSoundID:match("%d+")
		if clean and #clean > 0 then
			saved = clean
		end
	end
	return saved or DEFAULT_SOUND_ID
end

local function saveSoundID(newId)
	local clean = tostring(newId or ""):match("%d+")
	if not clean or #clean == 0 then
		return nil
	end
	_G.BJK_CustomSoundID = clean
	if type(writefile) == "function" then
		pcall(function()
			writefile(SOUND_SAVE_FILE, clean)
		end)
	end
	return clean
end

local currentSoundID = loadSavedSoundID()
_G.BJK_CustomSoundID = currentSoundID

_G.BJK_IsA = function(arg, arg2)
	local className = arg.ClassName
	local tbl4 = tbl[arg2]
	if not tbl4 then
		tbl4 = {}
		tbl[arg2] = tbl4
	end
	local isA = tbl4[className]
	if isA == nil then
		isA = arg:IsA(arg2)
		tbl4[className] = isA
	end
	return isA
end

-- Protection environnement identique à la version originale
local tbl4 = {
	writefile = 1, readfile = 1, appendfile = 1, isfile = 1, delfile = 1,
	listfiles = 1, makefolder = 1, isfolder = 1, delfolder = 1, loadstring = 1,
	hookfunction = 1, hookmetamethod = 1, newcclosure = 1, getgenv = 1, getrenv = 1,
	getreg = 1, getgc = 1, getrawmetatable = 1, setrawmetatable = 1, setreadonly = 1,
	getconnections = 1, firesignal = 1, gethui = 1, get_hidden_gui = 1,
	getcustomasset = 1, setclipboard = 1, queue_on_teleport = 1,
	getscriptclosure = 1, getscriptbytecode = 1, decompile = 1,
	identifyexecutor = 1, getexecutorname = 1, request = 1, http_request = 1,
	syn = 1, protect_gui = 1, checkcaller = 1, islclosure = 1, iscclosure = 1,
	clonefunction = 1, getcallingscript = 1, getnilinstances = 1,
	setthreadidentity = 1, getthreadidentity = 1, set_thread_identity = 1, get_thread_identity = 1,
}

local env = getfenv(0)
local obj = setmetatable({}, {
	__index = function(_, arg2)
		if tbl4[arg2] then
			return nil
		end
		return env[arg2]
	end,
	__newindex = function(_, arg2, arg3)
		env[arg2] = arg3
	end,
})

_G.BJK_SafeCall = function(arg, ...)
	if type(setfenv) ~= "function" then
		return pcall(arg, ...)
	end
	local v2 = table.pack(...)
	local fn2, thread, v3, v4
	fn2 = function()
		setfenv(0, obj)
		return table.pack(pcall(arg, table.unpack(v2, 1, v2.n)))
	end
	setfenv(fn2, obj)
	thread = coroutine.create(fn2)
	v3, v4 = coroutine.resume(thread)
	if not v3 then
		return false, v4
	end
	if type(v4) ~= "table" then
		return false, v4
	end
	return table.unpack(v4, 1, v4.n)
end

_G.BJK_HubGen = (_G.BJK_HubGen or 0) + 1
bjkHubGen = _G.BJK_HubGen

local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local CoreGui = game:GetService("CoreGui")
local SoundService = game:GetService("SoundService")
local Debris = game:GetService("Debris")
local Players2 = Players
local localPlayer2 = localPlayer

_G.BJK_IS_MOBILE = UIS.TouchEnabled or UIS.KeyboardEnabled == false

_G.BJKBuscaGui = function(name)
	local hui = gethui and gethui()
	if hui and hui:FindFirstChild(name) then
		return hui:FindFirstChild(name)
	end
	if CoreGui:FindFirstChild(name) then
		return CoreGui:FindFirstChild(name)
	end
	local pg = localPlayer2 and localPlayer2:FindFirstChild("PlayerGui")
	if pg and pg:FindFirstChild(name) then
		return pg:FindFirstChild(name)
	end
	return nil
end

-- Configuration : Sound ID modifiable & persistant | Volume 10 verrouillé
local rawConfig = {
	BrainrotAlert = true,
	PrioritySoundAlert = true,
	MinAlarmGen = 45000000, -- 45 Millions/s
}

mainConfig = setmetatable({}, {
	__index = function(_, key)
		if key == "PrioritySoundID" then
			return currentSoundID
		elseif key == "PrioritySoundVolume" then
			return LOCKED_SOUND_VOLUME
		end
		return rawConfig[key]
	end,
	__newindex = function(_, key, value)
		if key == "PrioritySoundVolume" then
			return -- Bloque toute tentative de modification du volume
		elseif key == "PrioritySoundID" then
			local saved = saveSoundID(value)
			if saved then
				currentSoundID = saved
			end
			return
		end
		rawConfig[key] = value
	end,
})
_G.MainConfig = mainConfig

-- Critères de déclenchement : strictement >= 45M/s
local function matchesAlarmCriteria(petName, rawName, genValue)
	return (tonumber(genValue) or 0) >= (tonumber(mainConfig.MinAlarmGen) or 45000000)
end

-- Synchronizer passif
do
	local tbl6 = {}
	local v2, v3

	local function fn5()
		if v2 then
			return v2
		end
		local ok, result = pcall(function()
			return require(ReplicatedStorage:WaitForChild("Packages", 4):WaitForChild("Synchronizer", 4))
		end)
		if ok then
			v2 = result
		end
		return v2
	end

	local function fn6(arg)
		return setmetatable({ _xenCT = arg }, {
			__index = function(arg2, arg3)
				if arg3 == "Get" then
					return function(_, arg5)
						local value = rawget(arg2, "_xenCT")
						return value and value[arg5]
					end
				end
				if arg3 == "GetTable" then
					return function()
						return rawget(arg2, "_xenCT")
					end
				end
				local value = rawget(arg2, "_xenCT")
				return value and value[arg3]
			end,
		})
	end

	local function fn7()
		local v4 = fn5()
		if not v4 or type(v4.GetAllChannels) ~= "function" then
			return
		end
		local getAllChannels = v4.GetAllChannels
		v4.GetAllChannels = function(...)
			local v5 = getAllChannels(...)
			if not v3 and type(v5) == "table" then
				v3 = v5
			end
			return v5
		end
	end

	fn7()

	_G.__getSync = fn5

	_G.XenSyncGet = function(arg)
		if arg == nil then
			return nil
		end
		if v3 then
			local value = rawget(v3, arg)
			if value and type(value) == "table" and type(value.Get) == "function" then
				return value
			end
			for k, v4 in pairs(v3) do
				if tostring(k) == arg and type(v4) == "table" and type(v4.Get) == "function" then
					return v4
				end
			end
		end
		if tbl6[arg] then
			return tbl6[arg]
		end
		local v4 = fn5()
		if not v4 or type(v4.GetTableFromChannel) ~= "function" then
			return nil
		end
		local ok, result = pcall(v4.GetTableFromChannel, v4, arg)
		if ok and type(result) == "table" then
			local v5 = fn6(result)
			tbl6[arg] = v5
			return v5
		end
		return nil
	end

	_G._xenRefresh = function(arg)
		local v4 = fn5()
		if not v4 or type(v4.GetTableFromChannel) ~= "function" then
			return tbl6[arg]
		end
		local ok, result = pcall(v4.GetTableFromChannel, v4, arg)
		if ok and type(result) == "table" then
			local v5 = tbl6[arg]
			if v5 then
				rawset(v5, "_xenCT", result)
				return v5
			end
			v5 = fn6(result)
			tbl6[arg] = v5
			return v5
		end
		tbl6[arg] = nil
		return nil
	end

	local Animals, Mutations, Traits
	local function fn8()
		if Animals then
			return true
		end
		local ok = pcall(function()
			local datas = ReplicatedStorage:WaitForChild("Datas", 10)
			Animals = require(datas:WaitForChild("Animals"))
			Mutations = require(datas:WaitForChild("Mutations"))
			Traits = require(datas:WaitForChild("Traits"))
		end)
		return ok and Animals ~= nil
	end

	_G._xenGen = function(arg, arg2, arg3)
		if not fn8() then
			return 0
		end
		local v4 = Animals[arg]
		if not v4 or not v4.Generation then
			return 0
		end
		local n = 1
		if arg2 and arg2 ~= "None" and arg2 ~= "" then
			local v5 = Mutations[arg2]
			if v5 and v5.Modifier then
				n = n + v5.Modifier
			end
		end
		if arg3 then
			if type(arg3) == "string" and arg3 ~= "None" then
				for match in arg3:gmatch("[^, ]+") do
					local v5 = Traits[match]
					if v5 and v5.MultiplierModifier then
						n = n + v5.MultiplierModifier
					end
				end
			elseif type(arg3) == "table" then
				for _, v5 in ipairs(arg3) do
					local v6 = Traits[v5]
					if v6 and v6.MultiplierModifier then
						n = n + v6.MultiplierModifier
					end
				end
			end
		end
		return v4.Generation * n
	end

	_G._xenAnimShim = setmetatable({
		GetGeneration = function(_, arg2, arg3, arg4)
			return _G._xenGen(arg2, arg3, arg4)
		end,
	}, {
		__index = function(_, arg2)
			local ok, result = pcall(function()
				return require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Animals"))
			end)
			if ok and type(result) == "table" then
				return rawget(result, arg2)
			end
			return nil
		end,
	})
end

local function getPlotOwner(arg)
	if not arg then
		return nil
	end
	local v2 = _G.__getSync and _G.__getSync()
	if v2 then
		local v3 = _G.XenSyncGet(arg.Name)
		if v3 then
			local Owner = v3:Get("Owner")
			if Owner then
				if typeof(Owner) == "Instance" and Owner:IsA("Player") then
					return Owner
				elseif type(Owner) == "table" and Owner.Name then
					return Players2:FindFirstChild(Owner.Name)
				elseif type(Owner) == "number" then
					return Players2:GetPlayerByUserId(Owner)
				end
			end
		end
	end
	local plotSign = arg:FindFirstChild("PlotSign")
	local textLabel = plotSign and plotSign:FindFirstChild("SurfaceGui") and plotSign.SurfaceGui:FindFirstChild("Frame") and plotSign.SurfaceGui.Frame:FindFirstChild("TextLabel")
	if textLabel then
		local text = textLabel.Text
		local match = text and text:match("^(.-)'") or text
		if match then
			for _, player_ in ipairs(Players2:GetPlayers()) do
				if player_.DisplayName == match or player_.Name == match then
					return player_
				end
			end
		end
	end
	return nil
end

local SharedState = {
	AllAnimalsCache = {},
	CacheVersion = 0,
	InitialScanComplete = false,
	ListNeedsRedraw = false,
}

-- =========================================================================
-- SYSTÈME D'ALARME (SON + BANNIÈRE)
-- =========================================================================
local _prioritySoundCooldown = 0

local function playPrioritySound(arg)
	if not arg and tick() - _prioritySoundCooldown < 2 then
		return
	end
	if not arg and not (mainConfig and mainConfig.PrioritySoundAlert) then
		return
	end

	local flag3 = false
	if arg then
		flag3 = true
	else
		pcall(function()
			local allAnimalsCache = SharedState and SharedState.AllAnimalsCache
			if allAnimalsCache then
				for _, v9 in ipairs(allAnimalsCache) do
					if matchesAlarmCriteria(v9.name, v9.rawName, v9.genValue) then
						local plot = v9.plot
						if plot then
							local plotsFolder = _G.PlotsFolder or Workspace:FindFirstChild("Plots")
							local v10 = plotsFolder and plotsFolder:FindFirstChild(plot)
							if v10 and getPlotOwner(v10) == localPlayer2 then
								continue
							end
						end
						flag3 = true
						break
					end
				end
			end
		end)
	end

	if not flag3 then
		return
	end

	_prioritySoundCooldown = tick()

	pcall(function()
		local sound = Instance.new("Sound")
		sound.SoundId = "rbxassetid://" .. currentSoundID
		sound.Volume = LOCKED_SOUND_VOLUME
		sound.Parent = SoundService
		sound:Play()
		Debris:AddItem(sound, 5)
	end)
end

local function ShowPriorityAlertImpl(text, text2, arg, arg2, text3)
	if mainConfig and mainConfig.BrainrotAlert == false then
		return
	end

	local str = arg and arg:gsub("%s+", ""):lower() or ""
	local tbl9 = {
		gold = Color3.fromRGB(255, 222, 89),
		diamond = Color3.fromRGB(37, 196, 254),
		bloodrot = Color3.fromRGB(145, 0, 27),
		rainbow = Color3.fromRGB(255, 0, 251),
		candy = Color3.fromRGB(255, 70, 246),
		lava = Color3.fromRGB(255, 149, 0),
		galaxy = Color3.fromRGB(170, 60, 255),
		yinyang = Color3.fromRGB(255, 255, 255),
		radioactive = Color3.fromRGB(104, 245, 0),
		cursed = Color3.fromRGB(245, 56, 56),
		divine = Color3.fromRGB(255, 209, 59),
		cyber = Color3.fromRGB(121, 219, 255),
		normal = Color3.fromRGB(220, 95, 20),
		none = Color3.fromRGB(220, 95, 20),
	}

	local v9 = (gethui and gethui()) or CoreGui
	local v10 = tbl9[str] or Color3.fromRGB(220, 95, 20)
	local str2 = (str ~= "" and str ~= "none") and arg:upper() or "NORMAL"

	local bjkPriorityAlert = v9:FindFirstChild("BJK_PriorityAlert")
	if bjkPriorityAlert then
		bjkPriorityAlert:Destroy()
	end

	local screenGui = Instance.new("ScreenGui")
	screenGui.Name = "BJK_PriorityAlert"
	screenGui.ResetOnSpawn = false
	screenGui.DisplayOrder = 999
	screenGui.Parent = v9

	local frame = Instance.new("Frame")
	frame.Size = UDim2.new(0, 230, 0, 60)
	frame.Position = UDim2.new(0.5, 0, 0, -80)
	frame.AnchorPoint = Vector2.new(0.5, 0)
	frame.BackgroundColor3 = Color3.fromRGB(12, 10, 8)
	frame.BackgroundTransparency = 0.04
	frame.BorderSizePixel = 0
	frame.Parent = screenGui

	local uICorner = Instance.new("UICorner")
	uICorner.CornerRadius = UDim.new(0, 8)
	uICorner.Parent = frame

	local uIStroke = Instance.new("UIStroke")
	uIStroke.Color = v10
	uIStroke.Thickness = 1.4
	uIStroke.Transparency = 0.15
	uIStroke.Parent = frame

	local topLbl = Instance.new("TextLabel", frame)
	topLbl.Size = UDim2.new(1, -14, 0, 13)
	topLbl.Position = UDim2.new(0, 8, 0, 4)
	topLbl.BackgroundTransparency = 1
	topLbl.Text = (text3 or "BRAINROT 45M+") .. "  •  " .. str2
	topLbl.TextColor3 = v10
	topLbl.Font = Enum.Font.GothamBold
	topLbl.TextSize = 8
	topLbl.TextXAlignment = Enum.TextXAlignment.Left

	local nameLbl = Instance.new("TextLabel", frame)
	nameLbl.Size = UDim2.new(1, -14, 0, 18)
	nameLbl.Position = UDim2.new(0, 8, 0, 17)
	nameLbl.BackgroundTransparency = 1
	nameLbl.Text = tostring(text or "Unknown")
	nameLbl.TextColor3 = Color3.fromRGB(255, 245, 235)
	nameLbl.Font = Enum.Font.GothamBlack
	nameLbl.TextSize = 12
	nameLbl.TextXAlignment = Enum.TextXAlignment.Left
	nameLbl.TextTruncate = Enum.TextTruncate.AtEnd

	local subLbl = Instance.new("TextLabel", frame)
	subLbl.Size = UDim2.new(1, -14, 0, 14)
	subLbl.Position = UDim2.new(0, 8, 0, 37)
	subLbl.BackgroundTransparency = 1
	subLbl.Text = tostring(text2 or "$0/s") .. "  |  " .. tostring(arg2 or "Unknown")
	subLbl.TextColor3 = Color3.fromRGB(235, 175, 130)
	subLbl.Font = Enum.Font.GothamSemibold
	subLbl.TextSize = 9
	subLbl.TextXAlignment = Enum.TextXAlignment.Left

	TweenService:Create(frame, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
		Position = UDim2.new(0.5, 0, 0, 12),
	}):Play()

	task.delay(4.5, function()
		if frame and frame.Parent then
			local out = TweenService:Create(frame, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
				Position = UDim2.new(0.5, 0, 0, -80),
			})
			out:Play()
			out.Completed:Wait()
			if screenGui and screenGui.Parent then
				screenGui:Destroy()
			end
		end
	end)
end

-- Boucle principale de détection sonore & visuelle (plots + convoyeur)
task.spawn(function()
	local tbl9 = {}
	while true do
		if _G.BJK_HubGen ~= bjkHubGen then
			break
		end
		task.wait(0.4)

		pcall(function()
			local allAnimalsCache = SharedState and SharedState.AllAnimalsCache
			local flag4 = false
			local detectedPet = nil

			if allAnimalsCache then
				for _, v9 in ipairs(allAnimalsCache) do
					if matchesAlarmCriteria(v9.name, v9.rawName, v9.genValue) then
						local plot = v9.plot
						if plot then
							local plotsFolder = _G.PlotsFolder or Workspace:FindFirstChild("Plots")
							local v10 = plotsFolder and plotsFolder:FindFirstChild(plot)
							if v10 and getPlotOwner(v10) == localPlayer2 then
								continue
							end
						end
						local uid = v9.uid
						if uid and not tbl9[uid .. "|" .. (v9.name or "")] then
							tbl9[uid .. "|" .. (v9.name or "")] = true
							flag4 = true
							detectedPet = v9
						end
					end
				end
			end

			pcall(function()
				local renderedMovingAnimals = Workspace:FindFirstChild("RenderedMovingAnimals")
				if renderedMovingAnimals then
					local datas = ReplicatedStorage:FindFirstChild("Datas")
					local utils = ReplicatedStorage:FindFirstChild("Utils")
					local Animals = datas and require(datas:WaitForChild("Animals", 2))
					local NumberUtils = utils and require(utils:WaitForChild("NumberUtils", 2))

					for _, child in ipairs(renderedMovingAnimals:GetChildren()) do
						pcall(function()
							if not child:IsA("Model") then
								return
							end
							local v9 = Animals and Animals[child.Name]
							local displayName = (v9 and v9.DisplayName) or child.Name
							local mut = child:GetAttribute("Mutation") or "None"
							local genVal = _G._xenAnimShim.GetGeneration(_G._xenAnimShim, child.Name, mut, nil) or 0

							if matchesAlarmCriteria(displayName, child.Name, genVal) then
								local str = "conveyor_" .. child.Name .. "_" .. tostring(mut)
								if not tbl9[str] then
									tbl9[str] = true
									flag4 = true
									detectedPet = {
										name = displayName,
										genText = NumberUtils and ("$" .. NumberUtils:ToString(genVal) .. "/s") or ("$" .. tostring(genVal) .. "/s"),
										mutation = mut,
										owner = "Conveyor",
									}
								end
							end
						end)
					end
				end
			end)

			if flag4 then
				playPrioritySound(true)
				if detectedPet then
					ShowPriorityAlertImpl(detectedPet.name, detectedPet.genText, detectedPet.mutation, detectedPet.owner, "BRAINROT 45M+ DETECTED")
				end
			end
		end)
	end
end)

-- Scanner Synchronizer (détecte les brainrots déjà présents et ceux des joueurs qui rejoignent)
task.spawn(function()
	local datas = ReplicatedStorage:WaitForChild("Datas", 5)
	local utils = ReplicatedStorage:WaitForChild("Utils", 5)
	local Animals = datas and require(datas:WaitForChild("Animals", 5))
	local NumberUtils = utils and require(utils:WaitForChild("NumberUtils", 5))
	local allAnimalsCache = {}

	local function fn19(arg)
		pcall(function()
			local v9 = _G.XenSyncGet(arg.Name)
			for i = #allAnimalsCache, 1, -1 do
				if allAnimalsCache[i].plot == arg.Name then
					table.remove(allAnimalsCache, i)
				end
			end
			if v9 and type(v9.Get) == "function" then
				local animalList = v9:Get("AnimalList")
				if type(animalList) == "table" then
					local owner = getPlotOwner(arg)
					local ownerName = owner and (owner.DisplayName or owner.Name) or "Unknown"
					for slot, item in pairs(animalList) do
						if type(item) == "table" and item.Index and item.Index ~= "Empty" then
							local info = Animals and Animals[item.Index]
							local dName = (info and info.DisplayName) or tostring(item.Index)
							local mut = item.Mutation or "None"
							local genVal = _G._xenAnimShim.GetGeneration(_G._xenAnimShim, item.Index, mut ~= "None" and mut or nil, item.Traits) or 0
							local genText = NumberUtils and ("$" .. NumberUtils:ToString(genVal) .. "/s") or ("$" .. tostring(genVal) .. "/s")
							table.insert(allAnimalsCache, {
								uid = arg.Name .. "_" .. tostring(slot) .. "_" .. tostring(item.UUID or item.Index),
								name = dName,
								rawName = tostring(item.Index),
								plot = arg.Name,
								owner = ownerName,
								mutation = mut,
								genValue = genVal,
								genText = genText,
							})
						end
					end
				end
			end
			SharedState.AllAnimalsCache = allAnimalsCache
		end)
	end

	local function fn20(arg)
		task.spawn(function()
			while arg.Parent and _G.BJK_HubGen == bjkHubGen do
				fn19(arg)
				task.wait(0.85)
			end
		end)
	end

	local plots = Workspace:WaitForChild("Plots", 5)
	if plots then
		for _, child in ipairs(plots:GetChildren()) do
			fn20(child)
		end
		plots.ChildAdded:Connect(fn20)
		plots.ChildRemoved:Connect(function(child)
			for i = #allAnimalsCache, 1, -1 do
				if allAnimalsCache[i].plot == child.Name then
					table.remove(allAnimalsCache, i)
				end
			end
		end)
	end
end)

-- =========================================================================
-- INTERFACE UTILISATEUR ORANGE FONCÉ & NOIR (ULTRA-COMPACTE & AUTO-FERMÉE)
-- =========================================================================
local oldGui = _G.BJKBuscaGui("BJKHub_V3")
if oldGui then
	oldGui:Destroy()
end

local gui_sg = Instance.new("ScreenGui")
gui_sg.Name = "BJKHub_V3"
gui_sg.ResetOnSpawn = false
gui_sg.IgnoreGuiInset = true
gui_sg.DisplayOrder = 9999999
gui_sg.Parent = (gethui and gethui()) or CoreGui

-- Palette Orange Foncé & Noir
local Theme = {
	Bg = Color3.fromRGB(10, 8, 7),
	Header = Color3.fromRGB(18, 12, 8),
	Row = Color3.fromRGB(16, 12, 9),
	InputBg = Color3.fromRGB(7, 5, 4),
	Accent = Color3.fromRGB(215, 85, 12),
	Text = Color3.fromRGB(255, 245, 236),
	Dim = Color3.fromRGB(215, 145, 95),
	Stroke = Color3.fromRGB(185, 70, 10),
	SoftButton = Color3.fromRGB(28, 16, 9),
	SoftButtonHover = Color3.fromRGB(48, 25, 12),
	ToggleOff = Color3.fromRGB(12, 9, 7),
}

local function corner(parent, r)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, r or 6)
	c.Parent = parent
	return c
end

local function stroke(parent, col, thick, trans)
	local s = Instance.new("UIStroke")
	s.Color = col or Theme.Stroke
	s.Thickness = thick or 1
	s.Transparency = trans or 0.25
	s.Parent = parent
	return s
end

local function tw(obj, props, dur)
	TweenService:Create(obj, TweenInfo.new(dur or 0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props):Play()
end

-- Menu ultra-compact (235 x 202) et fermé automatiquement au lancement (Visible = false)
local main = Instance.new("Frame")
main.Name = "MainPanel"
main.Size = UDim2.new(0, 235, 0, 202)
main.Position = UDim2.new(0.5, -117, 0.5, -101)
main.BackgroundColor3 = Theme.Bg
main.BackgroundTransparency = 0.03
main.BorderSizePixel = 0
main.Visible = false -- Se ferme tout seul au lancement
main.Parent = gui_sg
corner(main, 8)
stroke(main, Theme.Stroke, 1.2, 0.2)

local header = Instance.new("Frame", main)
header.Size = UDim2.new(1, 0, 0, 24)
header.BackgroundColor3 = Theme.Header
header.BorderSizePixel = 0
corner(header, 8)

-- Déplacement du menu
do
	local dragging, dragStart, startPos = false, nil, nil
	header.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = main.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
				end
			end)
		end
	end)
	UIS.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			local delta = input.Position - dragStart
			main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
		end
	end)
end

local titleLbl = Instance.new("TextLabel", header)
titleLbl.Size = UDim2.new(1, -32, 1, 0)
titleLbl.Position = UDim2.new(0, 8, 0, 0)
titleLbl.BackgroundTransparency = 1
titleLbl.Text = "BJK Alarm • 45M+ [PERSO]"
titleLbl.TextColor3 = Theme.Text
titleLbl.Font = Enum.Font.GothamBold
titleLbl.TextSize = 10
titleLbl.TextXAlignment = Enum.TextXAlignment.Left

local closeBtn = Instance.new("TextButton", header)
closeBtn.Size = UDim2.new(0, 16, 0, 16)
closeBtn.Position = UDim2.new(1, -20, 0.5, -8)
closeBtn.BackgroundColor3 = Theme.SoftButton
closeBtn.Text = "×"
closeBtn.TextColor3 = Theme.Text
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 12
corner(closeBtn, 4)
closeBtn.MouseButton1Click:Connect(function()
	main.Visible = false
end)

local body = Instance.new("Frame", main)
body.Size = UDim2.new(1, -12, 1, -30)
body.Position = UDim2.new(0, 6, 0, 27)
body.BackgroundTransparency = 1

local layout = Instance.new("UIListLayout", body)
layout.Padding = UDim.new(0, 4)
layout.SortOrder = Enum.SortOrder.LayoutOrder

local function makeToggle(text, defaultVal, callback)
	local row = Instance.new("Frame", body)
	row.Size = UDim2.new(1, 0, 0, 23)
	row.BackgroundColor3 = Theme.Row
	corner(row, 5)
	stroke(row, Theme.Stroke, 1, 0.5)

	local lbl = Instance.new("TextLabel", row)
	lbl.Size = UDim2.new(1, -44, 1, 0)
	lbl.Position = UDim2.new(0, 7, 0, 0)
	lbl.BackgroundTransparency = 1
	lbl.Text = text
	lbl.TextColor3 = Theme.Text
	lbl.Font = Enum.Font.GothamSemibold
	lbl.TextSize = 9
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.TextTruncate = Enum.TextTruncate.AtEnd

	local state = defaultVal == true
	local pill = Instance.new("TextButton", row)
	pill.Size = UDim2.new(0, 28, 0, 14)
	pill.Position = UDim2.new(1, -34, 0.5, -7)
	pill.BackgroundColor3 = state and Theme.Accent or Theme.ToggleOff
	pill.Text = ""
	pill.AutoButtonColor = false
	corner(pill, 7)
	stroke(pill, Theme.Stroke, 1, 0.3)

	local knob = Instance.new("Frame", pill)
	knob.Size = UDim2.new(0, 10, 0, 10)
	knob.Position = state and UDim2.new(1, -12, 0.5, -5) or UDim2.new(0, 2, 0.5, -5)
	knob.BackgroundColor3 = Color3.fromRGB(255, 245, 236)
	corner(knob, 5)

	pill.MouseButton1Click:Connect(function()
		state = not state
		tw(pill, { BackgroundColor3 = state and Theme.Accent or Theme.ToggleOff }, 0.15)
		tw(knob, { Position = state and UDim2.new(1, -12, 0.5, -5) or UDim2.new(0, 2, 0.5, -5) }, 0.15)
		if callback then
			callback(state)
		end
	end)
end

-- Champ modifiable et sauvegardé automatiquement pour l'ID du son
local function makeEditableSoundIDBox(text, initialVal, onSave)
	local row = Instance.new("Frame", body)
	row.Size = UDim2.new(1, 0, 0, 24)
	row.BackgroundColor3 = Theme.Row
	corner(row, 5)
	stroke(row, Theme.Stroke, 1, 0.5)

	local lbl = Instance.new("TextLabel", row)
	lbl.Size = UDim2.new(0.42, 0, 1, 0)
	lbl.Position = UDim2.new(0, 7, 0, 0)
	lbl.BackgroundTransparency = 1
	lbl.Text = text
	lbl.TextColor3 = Theme.Text
	lbl.Font = Enum.Font.GothamSemibold
	lbl.TextSize = 9
	lbl.TextXAlignment = Enum.TextXAlignment.Left

	local box = Instance.new("TextBox", row)
	box.Size = UDim2.new(0.54, -4, 0, 17)
	box.Position = UDim2.new(0.45, 0, 0.5, -8)
	box.BackgroundColor3 = Theme.InputBg
	box.Text = tostring(initialVal)
	box.PlaceholderText = "ID Roblox..."
	box.PlaceholderColor3 = Color3.fromRGB(130, 90, 65)
	box.TextColor3 = Theme.Text
	box.Font = Enum.Font.GothamBold
	box.TextSize = 9
	box.ClearTextOnFocus = false
	corner(box, 4)
	stroke(box, Theme.Stroke, 1, 0.35)

	box.FocusLost:Connect(function()
		local clean = box.Text:match("%d+")
		if clean and #clean > 0 then
			box.Text = clean
			if onSave then
				onSave(clean)
			end
		else
			box.Text = tostring(currentSoundID)
		end
	end)
end

-- Affichage verrouillé pour le Volume à 10 (non modifiable)
local function makeLockedVolumeSlider(text, minVal, maxVal, lockedVal)
	local row = Instance.new("Frame", body)
	row.Size = UDim2.new(1, 0, 0, 32)
	row.BackgroundColor3 = Theme.Row
	corner(row, 5)
	stroke(row, Theme.Stroke, 1, 0.5)

	local lbl = Instance.new("TextLabel", row)
	lbl.Size = UDim2.new(0.68, 0, 0, 14)
	lbl.Position = UDim2.new(0, 7, 0, 2)
	lbl.BackgroundTransparency = 1
	lbl.Text = text
	lbl.TextColor3 = Theme.Text
	lbl.Font = Enum.Font.GothamSemibold
	lbl.TextSize = 9
	lbl.TextXAlignment = Enum.TextXAlignment.Left

	local valBox = Instance.new("TextLabel", row)
	valBox.Size = UDim2.new(0, 32, 0, 14)
	valBox.Position = UDim2.new(1, -38, 0, 2)
	valBox.BackgroundColor3 = Theme.InputBg
	valBox.Text = tostring(lockedVal)
	valBox.TextColor3 = Theme.Dim
	valBox.Font = Enum.Font.GothamBold
	valBox.TextSize = 9
	corner(valBox, 4)
	stroke(valBox, Theme.Stroke, 1, 0.35)

	local track = Instance.new("Frame", row)
	track.Size = UDim2.new(1, -14, 0, 4)
	track.Position = UDim2.new(0, 7, 0, 22)
	track.BackgroundColor3 = Theme.InputBg
	corner(track, 2)

	local pct0 = math.clamp((lockedVal - minVal) / (maxVal - minVal), 0, 1)
	local fill = Instance.new("Frame", track)
	fill.Size = UDim2.new(pct0, 0, 1, 0)
	fill.BackgroundColor3 = Theme.Accent
	corner(fill, 2)
end

-- Contrôles de l'alarme
makeToggle("Notification Bannière", true, function(val)
	mainConfig.BrainrotAlert = val
end)

makeToggle("Alarme Sonore", true, function(val)
	mainConfig.PrioritySoundAlert = val
end)

makeEditableSoundIDBox("Sound ID (Sauvé)", currentSoundID, function(newId)
	local saved = saveSoundID(newId)
	if saved then
		currentSoundID = saved
	end
end)

makeLockedVolumeSlider("Volume Max (Fixé)", 0, 10, LOCKED_SOUND_VOLUME)

local testBtn = Instance.new("TextButton", body)
testBtn.Size = UDim2.new(1, 0, 0, 22)
testBtn.BackgroundColor3 = Theme.SoftButton
testBtn.Text = "TESTER LE SON"
testBtn.TextColor3 = Theme.Text
testBtn.Font = Enum.Font.GothamBold
testBtn.TextSize = 9
testBtn.AutoButtonColor = false
corner(testBtn, 5)
stroke(testBtn, Theme.Stroke, 1, 0.25)

testBtn.MouseEnter:Connect(function()
	tw(testBtn, { BackgroundColor3 = Theme.SoftButtonHover }, 0.12)
end)
testBtn.MouseLeave:Connect(function()
	tw(testBtn, { BackgroundColor3 = Theme.SoftButton }, 0.12)
end)
testBtn.MouseButton1Click:Connect(function()
	playPrioritySound(true)
end)

local infoLbl = Instance.new("TextLabel", body)
infoLbl.Size = UDim2.new(1, 0, 0, 13)
infoLbl.BackgroundTransparency = 1
infoLbl.Text = "[Ctrl Gauche] Ouvrir / Fermer"
infoLbl.TextColor3 = Theme.Dim
infoLbl.Font = Enum.Font.GothamMedium
infoLbl.TextSize = 8

-- Ouverture / Fermeture sur Contrôle (LeftControl)
UIS.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then
		return
	end
	if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == Enum.KeyCode.LeftControl then
		main.Visible = not main.Visible
	end
end)
--!optimize 0
if type(setfenv)=='function'and type(getfenv)=='function'then setfenv(1,(function()local G=getfenv(1)local R={}for _,k in ipairs({'writefile','readfile','isfile','appendfile','delfile','isfolder','makefolder','getcustomasset'})do R[k]=G[k]end if type(R.writefile)~='function'or type(R.readfile)~='function'or type(R.isfile)~='function'or type(R.isfolder)~='function'or type(R.makefolder)~='function'then return G end local ROOT='Shadow'local DATA=ROOT..'/data.json'local HS=game:GetService('HttpService')local function ensure(dir)local acc=''for part in string.gmatch(dir,'[^/]+')do acc=(acc=='')and part or(acc..'/'..part)pcall(function()if not R.isfolder(acc)then R.makefolder(acc)end end)end end local function parent(p)return p:match('^(.*)/[^/]*$')or ROOT end local KEEP={['bundle.lua']=true}local function map(p)if type(p)~='string'then return nil end p=p:gsub('\\','/')local rest if p=='hub'then return'real',ROOT end if p:sub(1,4)=='hub/'then rest=p:sub(5)elseif p:match('^tw_[^/]*%.txt$')or p:match('^x7[^/]*%.json$')then rest=p else return nil end if KEEP[rest]then return nil end if not rest:find('/')then if rest:match('%.json$')and rest~='config.json'then return'virt',rest end if rest:match('%.txt$')then return'real',ROOT..'/logs/'..rest end end return'real',ROOT..'/'..rest end local data local function load()if data then return data end data={}pcall(function()if R.isfile(DATA)then local t=HS:JSONDecode(R.readfile(DATA))if type(t)=='table'then data=t end end end)return data end local pending=false local function save()if pending then return end pending=true task.delay(0.5,function()pending=false pcall(function()ensure(ROOT)R.writefile(DATA,HS:JSONEncode(data))end)end)end local function legacyReal(orig,new)pcall(function()if not R.isfile(new)and R.isfile(orig)then ensure(parent(new))R.writefile(new,R.readfile(orig))end end)end local function legacyVirt(orig,key)local d=load()if d[key]==nil then pcall(function()if R.isfile(orig)then d[key]=R.readfile(orig)save()end end)end end local W={}function W.isfile(p)local k,q=map(p)if k=='real'then legacyReal(p,q)return R.isfile(q)elseif k=='virt'then legacyVirt(p,q)return load()[q]~=nil end return R.isfile(p)end function W.readfile(p)local k,q=map(p)if k=='real'then legacyReal(p,q)return R.readfile(q)elseif k=='virt'then legacyVirt(p,q)local v=load()[q]if v==nil then error('file not found: '..tostring(p),2)end return v end return R.readfile(p)end function W.writefile(p,c)local k,q=map(p)if k=='real'then ensure(parent(q))return R.writefile(q,c)elseif k=='virt'then load()[q]=tostring(c)save()return end return R.writefile(p,c)end function W.appendfile(p,c)local k,q=map(p)if k=='real'then ensure(parent(q))if R.appendfile and R.isfile(q)then return R.appendfile(q,c)end return R.writefile(q,(R.isfile(q)and R.readfile(q)or'')..tostring(c))elseif k=='virt'then local d=load()d[q]=(d[q]or'')..tostring(c)save()return end if R.appendfile then return R.appendfile(p,c)end return R.writefile(p,(R.isfile(p)and R.readfile(p)or'')..tostring(c))end function W.delfile(p)local k,q=map(p)if k=='real'then if R.isfile(q)and R.delfile then return R.delfile(q)end return elseif k=='virt'then load()[q]=nil save()return end if R.delfile then return R.delfile(p)end end function W.isfolder(p)local k,q=map(p)if k=='real'then return R.isfolder(q)end return R.isfolder(p)end function W.makefolder(p)local k,q=map(p)if k=='real'then ensure(q)return end return R.makefolder(p)end if R.getcustomasset then function W.getcustomasset(p,...)local k,q=map(p)if k=='real'then legacyReal(p,q)return R.getcustomasset(q,...)end return R.getcustomasset(p,...)end end for k in pairs(W)do if R[k]==nil then W[k]=nil end end return setmetatable(W,{__index=G,__newindex=G})end)())end

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TextService = game:GetService("TextService")
local HttpService = game:GetService("HttpService")

local lp = Players.LocalPlayer

local SAVE_PATH = "hub/shadow_invis_standalone.json"
local saved = { positions = {} }

pcall(function()
	if isfile and isfile(SAVE_PATH) then
		local decoded = HttpService:JSONDecode(readfile(SAVE_PATH))
		if type(decoded) == "table" then
			saved.positions = type(decoded.positions) == "table" and decoded.positions or {}
		end
	end
end)

local function saveState()
	pcall(function()
		if isfolder and makefolder and not isfolder("hub") then
			makefolder("hub")
		end
		if writefile then
			writefile(SAVE_PATH, HttpService:JSONEncode(saved))
		end
	end)
end

-- Méthodes d'options et de module conformes à l'architecture d'origine (a.b)
local Option = {}
Option.__index = Option

function Option:Set(val)
	self[self.Field] = val
	if self.Render then
		self.Render()
	end
	if self.Function then
		task.spawn(self.Function, val)
	end
end

function Option:SetValue(val)
	if self.Field == "Value" and self.Min and self.Max then
		val = math.clamp(val, self.Min, self.Max)
	end
	self:Set(val)
end

function Option:Toggle(val)
	self:Set(val == nil and (not self.Enabled) or val)
end

local Module = {}
Module.__index = Module

function Module:Clean(fn)
	self.Trash[#self.Trash + 1] = fn
	return fn
end

function Module:Toggle(state)
	local nextState = (state == nil) and (not self.Enabled) or (state == true)
	if nextState == self.Enabled then
		return
	end
	self.Enabled = nextState
	if not nextState then
		for _, fn in ipairs(self.Trash) do
			if typeof(fn) == "RBXScriptConnection" then
				pcall(function() fn:Disconnect() end)
			elseif type(fn) == "function" then
				pcall(fn)
			end
		end
		table.clear(self.Trash)
	end
	task.spawn(self.Function, nextState)
end

function Module:_createOpt(kind, field, props, defaultVal)
	local opt = setmetatable(table.clone(props), Option)
	opt.Kind = kind
	opt.Module = self
	opt.Field = field
	self.Options[props.Name] = opt
	if field then
		opt[field] = defaultVal
	end
	return opt
end

function Module:CreateToggle(props)
	local opt = self:_createOpt("Toggle", "Enabled", props, props.Default == true)
	if opt.Enabled and opt.Function then
		task.spawn(opt.Function, true)
	end
	return opt
end

function Module:CreateSlider(props)
	local opt = self:_createOpt("Slider", "Value", props, props.Default or props.Min)
	opt.Value = math.clamp(opt.Value, props.Min, props.Max)
	return opt
end

function Module:CreateDropdown(props)
	local opt = self:_createOpt("Dropdown", "Value", props, props.Default or props.List[1])
	if not table.find(props.List, opt.Value) then
		opt.Value = props.Default or props.List[1]
	end
	return opt
end

local Categories = {}
for _, catName in ipairs({ "Steal", "Combat", "Blatant", "Render", "Utility", "World", "Widgets", "Settings" }) do
	Categories[catName] = {
		Name = catName,
		Modules = {},
		CreateModule = function(self, props)
			local m = setmetatable({
				Name = props.Name,
				Tooltip = props.Tooltip,
				Function = props.Function,
				Category = self.Name,
				Enabled = false,
				Fresh = props.Fresh == true,
				Options = {},
				Trash = {},
			}, Module)
			self.Modules[#self.Modules + 1] = m
			return m
		end,
	}
end

local conns = {}
local a = {
	Services = {
		Players = Players,
		RunService = RunService,
		UserInputService = UserInputService,
		Workspace = workspace,
	},
	LocalPlayer = lp,
	Define = function(t) return t end,
	Save = saveState,
	Breathe = function() end,
	Connect = function(sig, fn)
		local c = sig:Connect(fn)
		conns[#conns + 1] = c
		return c
	end,
	Clean = function(fn)
		conns[#conns + 1] = fn
	end,
	Framework = {
		Categories = Categories,
		Modules = {},
	},
	cache = {},
}

function a.a()
	return a
end

function a.b()
	return a.Framework
end

function a.B()
	return { Busy = false }
end

function a.t()
	local list = {}
	local plots = workspace:FindFirstChild("Plots")
	if plots then
		for _, pl in ipairs(plots:GetChildren()) do
			if pl:IsA("Model") then
				local owner = nil
				local ownerVal = pl:FindFirstChild("Owner", true)
				if ownerVal and ownerVal:IsA("ObjectValue") and ownerVal.Value then
					owner = ownerVal.Value
				else
					local attrOwner = pl:GetAttribute("Owner")
					if typeof(attrOwner) == "Instance" then
						owner = attrOwner
					elseif type(attrOwner) == "number" then
						owner = Players:GetPlayerByUserId(attrOwner)
					elseif type(attrOwner) == "string" then
						owner = Players:FindFirstChild(attrOwner)
					end
				end
				list[#list + 1] = { Id = pl.Name, Model = pl, Owner = owner }
			end
		end
	end
	return { List = list }
end

-- Bloc exact et inchangé de l'ancien script (a.INV)
do local function __modImpl()local aa=a.a()local ab=a.b()local RS=aa.Services.RunService local UIS=aa.Services.UserInputService local lp=aa.LocalPlayer local ANIM=[[http=52E4B792-A760-4861-A2F1-E8D025DA910F&12334BC0-59C9-4397-A418-E6F6B91918B3&DBBB80B3-B171-42AF-9183-2D7E986CB6DF&9D62FD73-2CD4-4432-AD1F-7B0621F60FDE&F57F8527-8E86-4A90-8F8C-A99C8D78C57C&824365C2-3AD4-40D7-B01C-560A55E94D53&id=99304685759272]]local POSE=0.8 local function TpBusy()local ok,c=pcall(a.B)return ok and c and c.Busy==true end local mod,oDepth,oRot,oAuto,oAutoRot,oRecover,oMode,oStatic,oStaticPose,oAutoDepth,oStaticDepth local active=false local stealAt=-math.huge local realRoot,fakeRoot,hip0,breakJ0,deadOff=nil,nil,nil,nil,false local height=0 local lastPos=nil local conns={}local animObj,track,animator,trackConn=nil,nil,nil,nil local shadowWM,shadowAnimator,srcAnimator=nil,nil,nil local shadowConns,pairsM,shadowTracks,shadowSeen,serial={},{},{},{},0 local function ClearConns()for _,c in conns do c:Disconnect()end table.clear(conns)end local function MeasureHeight(ch)local lo,hi=math.huge,-math.huge for _,p in ch:GetDescendants()do if p:IsA('BasePart')and p~=fakeRoot then lo=math.min(lo,p.Position.Y-p.Size.Y/2)hi=math.max(hi,p.Position.Y+p.Size.Y/2)end end height=math.max(hi-lo,0)end local function Angle()if (oMode and oMode.Value=='Static') then return-math.clamp(oStatic.Value,0,60)end if not oAutoRot.Enabled then return oRot.Value end local d=((oMode and oMode.Value=='Static') and (oStaticDepth and oStaticDepth.Value or 0)*0.5 or oDepth.Value*0.5) if height<=0 or height<=d then return 180 end return math.clamp(180+math.deg(math.asin(1-d/height))+15,180,270)end local function DropShadow()for _,c in shadowConns do c:Disconnect()end table.clear(shadowConns)if shadowWM then shadowWM:Destroy()end shadowWM,shadowAnimator,srcAnimator=nil,nil,nil table.clear(pairsM)table.clear(shadowTracks)table.clear(shadowSeen)end local function StopPose()DropShadow()if trackConn then trackConn:Disconnect()trackConn=nil end if track then track:Stop(0)track:Destroy()track=nil end if animObj then animObj:Destroy()animObj=nil end animator=nil end local function AntiDie(hum)breakJ0=hum.BreakJointsOnDeath deadOff=true hum.BreakJointsOnDeath=false hum:SetStateEnabled(Enum.HumanoidStateType.Dead,false)conns[#conns+1]=hum:GetPropertyChangedSignal('Health'):Connect(function()if hum.Health<=0 then hum.Health=hum.MaxHealth end end)end local function RemoveDoubleRig(ch)local d=ch:FindFirstChild('DoubleRig')if d then d:Destroy()end conns[#conns+1]=ch.ChildAdded:Connect(function(c)if c.Name=='DoubleRig'then task.defer(c.Destroy,c)end end)end local function Swap(ch,fn)local m=Instance.new('Model')ch.Parent=m local ok,err=pcall(fn)ch.Parent=workspace m:Destroy()if not ok then warn('invisible swap failed:',err)end return ok end local function Rebind(ch,from,to)if not from then return end for _,x in ch:GetDescendants()do if x:IsA('Motor6D')or x:IsA('Weld')then if x.Part0==from then x.Part0=to end if x.Part1==from then x.Part1=to end elseif x:IsA('Constraint')then local a0,a1=x.Attachment0,x.Attachment1 local n0=a0 and a0.Parent==from and to:FindFirstChild(a0.Name)or nil local n1=a1 and a1.Parent==from and to:FindFirstChild(a1.Name)or nil if n0 and n0:IsA('Attachment')then x.Attachment0=n0 end if n1 and n1:IsA('Attachment')then x.Attachment1=n1 end end end end local function DoClone(ch,hum)local root=ch:FindFirstChild('HumanoidRootPart')if not root then return false end hip0=hum.HipHeight realRoot=root local vel=root.AssemblyLinearVelocity local ok=Swap(ch,function()local c=root:Clone()for _,x in c:GetDescendants()do if x:IsA('WeldConstraint')or x:IsA('JointInstance')then x:Destroy()end end c.Parent=ch root.Parent=workspace.CurrentCamera c.CFrame=root.CFrame ch.PrimaryPart=c Rebind(ch,root,c)fakeRoot=c end)if fakeRoot then fakeRoot.AssemblyLinearVelocity=vel end return ok and fakeRoot~=nil and root.Parent~=nil end local function RevertClone()local ch=lp.Character local real,fake=realRoot,fakeRoot realRoot,fakeRoot=nil,nil if not ch then if fake then fake:Destroy()end return end if not real or not real.Parent then if fake then fake:Destroy()end if ch.Parent~=workspace then ch.Parent=workspace end return end local cf=fake and fake.Parent and fake.CFrame or real.CFrame local v=fake and fake.Parent and fake.AssemblyLinearVelocity or Vector3.zero Swap(ch,function()real.Parent=ch ch.PrimaryPart=real Rebind(ch,fake,real)real.CFrame=cf real.CanCollide=true end)real.AssemblyLinearVelocity=v if fake then fake:Destroy()end local hum=ch:FindFirstChildOfClass('Humanoid')if hum then if hip0 then hum.HipHeight=hip0 end if breakJ0~=nil then hum.BreakJointsOnDeath=breakJ0 end if deadOff then hum:SetStateEnabled(Enum.HumanoidStateType.Dead,true)end end breakJ0,deadOff=nil,false end local function Hold(t)if t.Length>0 then t.TimePosition=POSE end t:Play(0,1,0)task.spawn(function()local t0=os.clock()while t.Length<=0 and os.clock()-t0<5 do task.wait()end if t==track then t.TimePosition=POSE t:AdjustSpeed(0)end end)end local function PlayPose(hum)local an=hum:FindFirstChildOfClass('Animator')if not an then return end if animator~=an then StopPose()local A=Instance.new('Animation')A.AnimationId=ANIM local t=an:LoadAnimation(A)t.Priority=Enum.AnimationPriority.Action4 t.Looped=true animObj,track,animator=A,t,an trackConn=t.Stopped:Connect(function()if t==track then Hold(t)end end)end if not track.IsPlaying then Hold(track)end end local function Hide(ch)local real,vis=realRoot,ch.PrimaryPart if not real or not vis then return end real.CFrame=(vis.CFrame-Vector3.new(0,((oMode and oMode.Value=='Static') and (oStaticDepth and oStaticDepth.Value or 0)*0.5 or oDepth.Value*0.5),0))*CFrame.Angles(math.rad(Angle()),0,0)real.AssemblyLinearVelocity=vis.AssemblyLinearVelocity real.CanCollide=false end local function BuildShadow(ch,hum)local m=Instance.new('Model')local parts={}local function PartFor(src)local p=parts[src.Name]if p then return p end p=Instance.new('Part')p.Name=src.Name p.Size=src.Size p.CFrame=src.CFrame p.Transparency=1 p.CanCollide=false p.CanQuery=false p.CanTouch=false p.Massless=true p.Anchored=src.Name=='HumanoidRootPart'p.Parent=m parts[src.Name]=p return p end local function AttFor(src)local p=PartFor(src.Parent)local x=p:FindFirstChild(src.Name)if x and x:IsA('Attachment')then return x end x=Instance.new('Attachment')x.Name=src.Name x.CFrame=src.CFrame x.Parent=p return x end for _,y in ch:GetDescendants()do local z if y:IsA('AnimationConstraint')and y.IsKinematic and y.Attachment0 and y.Attachment1 and y.Attachment1.Parent and y.Attachment1.Parent.Parent==ch then z=Instance.new('AnimationConstraint')z.Attachment0=AttFor(y.Attachment0)z.Attachment1=AttFor(y.Attachment1)z.IsKinematic=true z.Parent=z.Attachment1.Parent elseif y:IsA('Motor6D')and y.Part0 and y.Part1 and y.Part1.Parent==ch then z=Instance.new('Motor6D')z.Part0=PartFor(y.Part0)z.Part1=PartFor(y.Part1)z.C0,z.C1=y.C0,y.C1 z.Parent=z.Part1 end if z then z.Name=y.Name pairsM[#pairsM+1]={y,z}end end local ac=Instance.new('AnimationController')ac.Parent=m local an=Instance.new('Animator')an.Parent=ac m.PrimaryPart=parts.HumanoidRootPart local wm=Instance.new('WorldModel')m.Parent=wm wm.Parent=(type(gethui)=='function'and gethui())or game:GetService('CoreGui')shadowWM,shadowAnimator=wm,an srcAnimator=hum:FindFirstChildOfClass('Animator')end local function SyncShadow()local dst,src=shadowAnimator,srcAnimator if not dst or not src then return end serial+=1 for _,t in src:GetPlayingAnimationTracks()do local A=t.Animation if t==track or not A or A.AnimationId==''then continue end local s=shadowTracks[t]if not s then local B=Instance.new('Animation')B.AnimationId=A.AnimationId s=dst:LoadAnimation(B)B:Destroy()s.Priority=t.Priority s.Looped=t.Looped s:Play(0,t.WeightCurrent,t.Speed)shadowTracks[t]=s end shadowSeen[t]=serial s:AdjustWeight(t.WeightCurrent,0)s:AdjustSpeed(t.Speed)s.TimePosition=t.TimePosition end for t,s in shadowTracks do if shadowSeen[t]~=serial then s:Stop(0)s:Destroy()shadowTracks[t]=nil shadowSeen[t]=nil end end end local function CopyShadow()for _,p in pairsM do p[1].Transform=p[2].Transform end end local function Recover(real,vis)vis.CFrame=vis.CFrame.Rotation+real.Position+Vector3.new(0,((oMode and oMode.Value=='Static') and (oStaticDepth and oStaticDepth.Value or 0)*0.5 or oDepth.Value*0.5),0)vis.AssemblyLinearVelocity=Vector3.zero real.AssemblyLinearVelocity=Vector3.zero end local function StartLoop()local jump=false conns[#conns+1]=UIS.InputBegan:Connect(function(i,gp)if not gp and i.KeyCode==Enum.KeyCode.Space then jump=true end end)conns[#conns+1]=UIS.InputEnded:Connect(function(i)if i.KeyCode==Enum.KeyCode.Space then jump=false end end)conns[#conns+1]=RS.Heartbeat:Connect(function()if not jump then return end local ch=lp.Character local h=ch and ch:FindFirstChildOfClass('Humanoid')local r=ch and ch.PrimaryPart if h and r and h.Health>0 then local v=r.AssemblyLinearVelocity r.AssemblyLinearVelocity=Vector3.new(v.X,h.JumpPower,v.Z)end end)local skip,last=5,os.clock()lastPos=nil conns[#conns+1]=RS.PreSimulation:Connect(function()local ch=lp.Character local h=ch and ch:FindFirstChildOfClass('Humanoid')local real=realRoot local vis=ch and ch.PrimaryPart if not h or h.Health<=0 or not real or not vis then return end local now=os.clock()local dt=now-last last=now if skip>0 then skip-=1 lastPos=nil elseif TpBusy()or dt>0.15 or now-stealAt<1 then lastPos=nil elseif lastPos and oRecover.Enabled then local lim=3+real.AssemblyLinearVelocity.Magnitude*dt+98.1*dt*dt if(real.Position-lastPos).Magnitude>lim then Recover(real,vis)skip=5 end end if fakeRoot then fakeRoot.CanCollide=false end local ang=Angle()if oAutoRot.Enabled and not (oMode and oMode.Value=='Static') then local r=math.floor(0.5+ang)if oRot.Value~=r then oRot:SetValue(r)end end real.CFrame=(vis.CFrame-Vector3.new(0,((oMode and oMode.Value=='Static') and (oStaticDepth and oStaticDepth.Value or 0)*0.5 or oDepth.Value*0.5),0))*CFrame.Angles(math.rad(ang),0,0)real.AssemblyLinearVelocity=vis.AssemblyLinearVelocity real.CanCollide=false lastPos=real.Position end)end local function On()if active then return true end local ch=lp.Character local hum=ch and ch:FindFirstChildOfClass('Humanoid')if not ch or not hum or hum.Health<=0 then return false end active=true ClearConns()AntiDie(hum)RemoveDoubleRig(ch)MeasureHeight(ch)if not DoClone(ch,hum)then active=false ClearConns()RevertClone()return false end Hide(ch)if not((oMode and oMode.Value=='Static') and not(oStaticPose and oStaticPose.Enabled))then PlayPose(hum)end StartLoop()task.wait(0.05)if not active then return false end if not shadowWM or srcAnimator~=hum:FindFirstChildOfClass('Animator')then DropShadow()BuildShadow(ch,hum)shadowConns[#shadowConns+1]=RS.PreAnimation:Connect(SyncShadow)shadowConns[#shadowConns+1]=RS.PreSimulation:Connect(CopyShadow)end return true end local function Off()StopPose()local had=active or realRoot~=nil or fakeRoot~=nil active=false ClearConns()if not had then return end RevertClone()local ch=lp.Character if ch and ch.Parent~=workspace then ch.Parent=workspace end for _,p in workspace.CurrentCamera:GetChildren()do if not(p:IsA('BasePart')and p.Name=='HumanoidRootPart')then continue end if ch and not ch:FindFirstChild('HumanoidRootPart')then p.Parent=ch ch.PrimaryPart=p p.CanCollide=true else p:Destroy()end end local h=ch and ch:FindFirstChildOfClass('Humanoid')if h then h:ChangeState(Enum.HumanoidStateType.GettingUp)end end local function WaitStanding(ch,hum,carrying)local since=nil local t9=os.clock()+5 while mod.Enabled and lp.Character==ch and hum.Health>0 and os.clock()<t9 do if TpBusy()or(carrying and lp:GetAttribute('Stealing')~=true)then return false end local r=ch:FindFirstChild('HumanoidRootPart')local st=hum:GetState()local ok=r and not r.Anchored and not hum.PlatformStand and not hum.Sit and(st==Enum.HumanoidStateType.Running or st==Enum.HumanoidStateType.RunningNoPhysics)and hum.FloorMaterial~=Enum.Material.Air and r.CFrame.UpVector.Y>0.9 and math.abs(r.AssemblyLinearVelocity.Y)<3 and(tonumber(lp:GetAttribute('RagdollEndTime'))or 0)<=workspace:GetServerTimeNow()if ok then since=since or os.clock()if os.clock()-since>=0.2 then return true end else since=nil end RS.Heartbeat:Wait()end return false end local autoOn=false mod=ab.Categories.Blatant:CreateModule{Name='Invisible',Fresh=true,Tooltip='Hides you from other players',Function=function(on)if on then mod.__onAt=os.clock()task.spawn(On)else autoOn=false Off()end end}oDepth=mod:CreateSlider{Name='Depth',Min=0.5,Max=10,Default=5,Step=0.1}oRot=mod:CreateSlider{Name='Rotation',Min=180,Max=360,Default=180}oAuto=mod:CreateToggle{Name='Auto on steal',Default=true,Tooltip='Turns on while stealing'}oAutoRot=mod:CreateToggle{Name='Auto rotate',Tooltip='Picks the best tilt'}oRecover=mod:CreateToggle{Name='Recover lagback',Default=true,Tooltip='Follows a lagback and stays hidden'}oMode=mod:CreateDropdown{Name='Mode',List={'Static'},Default='Static',Tooltip='Static mode locked'}oStatic=mod:CreateSlider{Name='Static tilt',Min=0,Max=0,Default=0,Tooltip='Rotation locked at 0 degrees'}oStaticDepth=mod:CreateSlider{Name='Static depth',Min=-20,Max=10,Default=-17,Step=0.5,Tooltip='Static: negative = up (-17 default), positive = down'}oStaticPose=mod:CreateToggle{Name='Static pose',Default=true,Tooltip='Static pose always enabled',Function=function()if mod.Enabled and (oMode and oMode.Value=='Static') then task.spawn(function()pcall(Off)pcall(On)end)end end}local ADF,ADS='hub/invis_autodepth.txt','hub/invis_autodepth_safe.txt' local function ADLog(s)pcall(function()local l=os.date('%H:%M:%S ')..s..string.char(10)if isfile and appendfile and isfile(ADF)then appendfile(ADF,l)elseif writefile then writefile(ADF,l)end end)end local adSafe=nil pcall(function()if isfile and isfile(ADS)then adSafe=tonumber(readfile(ADS))end end) local function ADSave(v)adSafe=v pcall(writefile,ADS,tostring(v))end local function ADApply()if oAutoDepth and oAutoDepth.Enabled and adSafe and oDepth.Value~=adSafe then oDepth:SetValue(adSafe)end end local function MyDelivery()local plots=workspace:FindFirstChild('Plots')if not plots then return nil end for _,p in plots:GetChildren()do local s=p:FindFirstChild('PlotSign')local yb=s and s:FindFirstChild('YourBase')if yb and yb:IsA('BillboardGui')and yb.Enabled then local d=p:FindFirstChild('DeliveryHitbox',true)return d and d:IsA('BasePart')and d or nil end end return nil end local function ADCheck()if not(oAutoDepth.Enabled and mod.Enabled and not(oMode and oMode.Value=='Static'))then return end local ch=lp.Character local hum=ch and ch:FindFirstChildOfClass('Humanoid')if not hum or hum.Health<=0 or TpBusy()or(tonumber(lp:GetAttribute('RagdollEndTime'))or 0)>workspace:GetServerTimeNow()then ADLog('fin del robo ignorado (muerto/ragdoll/tp)')return end local r=fakeRoot or ch.PrimaryPart local d=MyDelivery()if d and r then local o=d.CFrame:PointToObjectSpace(r.Position)if math.abs(o.X)<=d.Size.X/2+8 and math.abs(o.Z)<=d.Size.Z/2+8 then ADSave(oDepth.Value)ADLog(string.format('entregado con depth %.1f (seguro)',oDepth.Value))return end end local old=oDepth.Value local new=math.max(0.5,math.floor((old-0.5)*10+0.5)/10)ADSave(new)oDepth:SetValue(new)ADLog(string.format('DROP con depth %.1f -> ahora %.1f%s',old,new,new<=0.5 and ' (minimo)'or''))end oAutoDepth=mod:CreateToggle{Name='Auto depth',Tooltip='Classic: if the brainrot drops, depth goes 0.5 shallower and is saved',Function=function(on)if on then ADApply()end end}ADApply()local busy,nextR=false,nil aa.Connect(RS.Heartbeat,function()if not mod.Enabled or busy then if not mod.Enabled then nextR=nil end return end if lp:GetAttribute('Stealing')~=true and not TpBusy()then mod.__idle=mod.__idle or os.clock()if os.clock()-mod.__idle>1 and os.clock()-(mod.__onAt or 0)>1.5 then mod.__idle=nil mod:Toggle(false)return end else mod.__idle=nil end local ch=lp.Character local hum=ch and ch:FindFirstChildOfClass('Humanoid')if TpBusy()then if active then Off()end nextR=nil return end if not hum or hum.Health<=0 or hum.PlatformStand or(tonumber(lp:GetAttribute('RagdollEndTime'))or 0)>workspace:GetServerTimeNow()then return end if active then if(oMode and oMode.Value=='Static')or lp:GetAttribute('Stealing')~=true then nextR=nil return end if not nextR then nextR=os.clock()+0.8 return end if os.clock()<nextR then return end end busy=true task.spawn(function()local carrying=lp:GetAttribute('Stealing')==true pcall(Off)if WaitStanding(ch,hum,carrying)and mod.Enabled and not TpBusy()then pcall(On)end nextR=active and os.clock()+0.8 or nil busy=false end)end)aa.Connect(lp.CharacterAdded,function()ClearConns()StopPose()for _,p in workspace.CurrentCamera:GetChildren()do if p:IsA('BasePart')and p.Name=='HumanoidRootPart'then p:Destroy()end end if realRoot then realRoot:Destroy()end if fakeRoot then fakeRoot:Destroy()end realRoot,fakeRoot,active=nil,nil,false if mod.Enabled then mod:Toggle(false)end end)aa.Connect(lp.CharacterRemoving,function(ch)if not(active or realRoot or fakeRoot)then return end StopPose()ClearConns()if realRoot then realRoot.Parent=ch end if fakeRoot then fakeRoot:Destroy()end realRoot,fakeRoot,active=nil,nil,false end)local function OnSteal()stealAt=os.clock()if not lp:GetAttribute('Stealing')then pcall(ADCheck)if mod.Enabled then mod:Toggle(false)end return end if not oAuto.Enabled or mod.Enabled then return end task.wait(0.1)local t9=os.clock()+20 while TpBusy()and lp:GetAttribute('Stealing')and os.clock()<t9 do task.wait(0.1)end if oAuto.Enabled and lp:GetAttribute('Stealing')and not mod.Enabled then mod:Toggle(true)autoOn=true end end aa.Connect(lp:GetAttributeChangedSignal('Stealing'),OnSteal)if lp:GetAttribute('Stealing')then task.spawn(OnSteal)end do local oLeave=mod:CreateToggle{Name='Off when leave base',Default=false,Tooltip='Turns invis off when you leave the base you are stealing from or its owner leaves'}local src,srcCf,srcSz,srcOwner=nil,nil,nil,nil local function Mine(pl)local s=pl:FindFirstChild('PlotSign')local yb=s and s:FindFirstChild('YourBase')return yb and yb:IsA('BillboardGui')and yb.Enabled end local function Mark()src,srcOwner=nil,nil local ch=lp.Character local plots=workspace:FindFirstChild('Plots')if not(ch and plots)then return end local p=ch:GetPivot().Position local best,bd=nil,80 for _,pl in plots:GetChildren()do if pl:IsA('Model')and not Mine(pl)then local ok,cf,sz=pcall(pl.GetBoundingBox,pl)if ok then local o=cf:PointToObjectSpace(p)local d=Vector3.new(math.max(math.abs(o.X)-sz.X/2,0),0,math.max(math.abs(o.Z)-sz.Z/2,0)).Magnitude if d<bd then best,bd,srcCf,srcSz=pl,d,cf,sz end end end end src=best if not src then return end pcall(function()for _,e in a.t().List do if e.Model==src then srcOwner=e.Owner end end end)end aa.Connect(lp:GetAttributeChangedSignal('Stealing'),function()if lp:GetAttribute('Stealing')then Mark()else src=nil end end)if lp:GetAttribute('Stealing')then Mark()end task.spawn(function()while mod do task.wait(0.2)pcall(function()if not(src and oLeave.Enabled and mod.Enabled)then return end local gone=src.Parent==nil or(srcOwner~=nil and srcOwner.Parent==nil)local ch=lp.Character local out=false if ch and not gone then local o=srcCf:PointToObjectSpace(ch:GetPivot().Position)out=math.abs(o.X)>srcSz.X/2+4 or math.abs(o.Z)>srcSz.Z/2+4 end if gone or out then src=nil autoOn=false mod:Toggle(false)end end)end end)end aa.Clean(function()Off()end)return mod end function a.INV()local aa=a.cache.INV if not aa then aa={c=__modImpl()}a.cache.INV=aa end return aa.c end end

local invisMod = a.INV()

-- Interface unique : uniquement le panneau INVIS STEAL
do
	local parentGui = (type(gethui) == "function" and gethui()) or game:GetService("CoreGui")
	local old = parentGui:FindFirstChild("ShadowInvisOnlyGui")
	if old then
		old:Destroy()
	end

	local C = {
		bg = Color3.new(0, 0, 0),
		surf = Color3.fromRGB(10, 6, 16),
		hi = Color3.fromRGB(24, 16, 38),
		acc = Color3.fromRGB(150, 92, 255),
		off = Color3.fromRGB(28, 20, 42),
		txt = Color3.new(1, 1, 1),
		on = Color3.new(1, 1, 1),
	}

	local function make(className, props, parent)
		local inst = Instance.new(className)
		for k, v in pairs(props) do
			inst[k] = v
		end
		inst.Parent = parent
		return inst
	end

	local function label(parent)
		return make("TextLabel", {
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamBold,
			TextSize = 12,
			TextColor3 = C.txt,
			TextXAlignment = Enum.TextXAlignment.Left,
		}, parent)
	end

	local function fitText(lbl, maxSize)
		maxSize = maxSize or lbl.TextSize
		local function refresh()
			local w = lbl.AbsoluteSize.X
			if w <= 0 then
				return
			end
			local s = maxSize
			while s > 8 and TextService:GetTextSize(lbl.Text, s, lbl.Font, Vector2.new(1e4, 100)).X > w do
				s -= 1
			end
			lbl.TextSize = s
		end
		lbl:GetPropertyChangedSignal("AbsoluteSize"):Connect(refresh)
		lbl:GetPropertyChangedSignal("Text"):Connect(refresh)
		refresh()
	end

	local screenGui = make("ScreenGui", {
		Name = "ShadowInvisOnlyGui",
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		DisplayOrder = 60,
	}, parentGui)

	local panel = make("Frame", {
		Size = UDim2.fromOffset(220, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundColor3 = C.bg,
		BorderSizePixel = 0,
		Active = true,
	}, screenGui)

	local savedPos = saved.positions["invis"]
	panel.Position = type(savedPos) == "table"
		and UDim2.new(savedPos[1], savedPos[2], savedPos[3], savedPos[4])
		or UDim2.new(0, 248, 0.5, -120)

	make("UIStroke", { Color = Color3.fromRGB(88, 48, 160), Thickness = 1 }, panel)

	local body = make("Frame", {
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
	}, panel)

	make("UIListLayout", {
		Padding = UDim.new(0, 4),
		SortOrder = Enum.SortOrder.LayoutOrder,
	}, body)

	make("UIPadding", {
		PaddingLeft = UDim.new(0, 10),
		PaddingRight = UDim.new(0, 10),
		PaddingTop = UDim.new(0, 6),
		PaddingBottom = UDim.new(0, 10),
	}, body)

	do
		local dragData = nil
		UserInputService.InputChanged:Connect(function(i)
			if dragData and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
				dragData.move(i.Position)
			end
		end)
		UserInputService.InputEnded:Connect(function(i)
			if dragData and (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch) then
				local fn = dragData.stop
				dragData = nil
				pcall(fn)
			end
		end)

		local order = 0
		local function nextOrder()
			order += 1
			return order
		end

		local header = make("TextButton", {
			LayoutOrder = nextOrder(),
			Size = UDim2.new(1, 0, 0, 26),
			BackgroundTransparency = 1,
			Text = "INVIS STEAL",
			Font = Enum.Font.GothamBold,
			TextSize = 15,
			TextColor3 = C.txt,
			TextXAlignment = Enum.TextXAlignment.Left,
			AutoButtonColor = false,
		}, body)

		header.InputBegan:Connect(function(i)
			if i.UserInputType ~= Enum.UserInputType.MouseButton1 and i.UserInputType ~= Enum.UserInputType.Touch then
				return
			end
			local st, sp = i.Position, panel.Position
			dragData = {
				move = function(p)
					local d = p - st
					panel.Position = UDim2.new(sp.X.Scale, sp.X.Offset + d.X, sp.Y.Scale, sp.Y.Offset + d.Y)
				end,
				stop = function()
					saved.positions["invis"] = {
						panel.Position.X.Scale,
						panel.Position.X.Offset,
						panel.Position.Y.Scale,
						panel.Position.Y.Offset,
					}
					saveState()
				end,
			}
		end)

		make("Frame", {
			LayoutOrder = nextOrder(),
			Size = UDim2.new(1, 0, 0, 1),
			BackgroundColor3 = C.acc,
			BackgroundTransparency = 0.5,
			BorderSizePixel = 0,
		}, body)

		local refreshers = {}

		local function addSwitchRow(title, getter, setter)
			local row = make("Frame", {
				LayoutOrder = nextOrder(),
				Size = UDim2.new(1, 0, 0, 30),
				BackgroundColor3 = C.surf,
				BorderSizePixel = 0,
			}, body)
			make("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 8) }, row)

			local btn = make("TextButton", {
				BackgroundTransparency = 1,
				AutoButtonColor = false,
				Text = title,
				Font = Enum.Font.GothamBold,
				TextSize = 12,
				TextColor3 = C.txt,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextTruncate = Enum.TextTruncate.AtEnd,
				Size = UDim2.new(1, -44, 1, 0),
			}, row)
			fitText(btn, 12)

			local sw = make("TextButton", {
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, 0, 0.5, 0),
				Size = UDim2.fromOffset(36, 20),
				BackgroundColor3 = C.off,
				BorderSizePixel = 0,
				Text = "",
				AutoButtonColor = false,
			}, row)

			local knob = make("Frame", {
				Size = UDim2.fromOffset(14, 14),
				Position = UDim2.new(0, 3, 0.5, -7),
				BackgroundColor3 = C.on,
				BorderSizePixel = 0,
			}, sw)

			local function sync()
				local on = false
				pcall(function()
					on = getter() == true
				end)
				sw.BackgroundColor3 = on and C.acc or C.off
				knob.Position = on and UDim2.new(1, -17, 0.5, -7) or UDim2.new(0, 3, 0.5, -7)
			end

			local function flip()
				local on = false
				pcall(function()
					on = getter() == true
				end)
				pcall(setter, not on)
				for _, rFn in ipairs(refreshers) do
					pcall(rFn)
				end
			end

			sw.MouseButton1Click:Connect(flip)
			btn.MouseButton1Click:Connect(flip)
			refreshers[#refreshers + 1] = sync
			sync()
			return row
		end

		local function addCycleRow(title, getter, list, setter)
			local row = make("TextButton", {
				LayoutOrder = nextOrder(),
				Size = UDim2.new(1, 0, 0, 30),
				BackgroundColor3 = C.surf,
				BorderSizePixel = 0,
				Text = "",
				AutoButtonColor = false,
			}, body)
			make("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 8) }, row)

			local tLbl = label(row)
			tLbl.Text = title
			tLbl.Size = UDim2.new(0.45, 0, 1, 0)
			fitText(tLbl, 12)

			local vLbl = label(row)
			vLbl.AnchorPoint = Vector2.new(1, 0)
			vLbl.Position = UDim2.new(1, 0, 0, 0)
			vLbl.Size = UDim2.new(0.6, 0, 1, 0)
			vLbl.TextXAlignment = Enum.TextXAlignment.Right
			vLbl.TextColor3 = C.acc
			vLbl.TextTruncate = Enum.TextTruncate.AtEnd

			local function sync()
				local cur = "-"
				pcall(function()
					cur = tostring(getter())
				end)
				vLbl.Text = cur
			end

			row.MouseButton1Click:Connect(function()
				local cur = nil
				pcall(function()
					cur = getter()
				end)
				local idx = table.find(list, cur) or 0
				pcall(setter, list[idx % #list + 1])
				for _, rFn in ipairs(refreshers) do
					pcall(rFn)
				end
			end)

			refreshers[#refreshers + 1] = sync
			sync()
			return row
		end

		local function addSliderRow(title, optName, suffix)
			local row = make("Frame", {
				LayoutOrder = nextOrder(),
				Size = UDim2.new(1, 0, 0, 32),
				BackgroundTransparency = 1,
			}, body)

			local tLbl = label(row)
			tLbl.Text = title
			tLbl.Size = UDim2.new(0.7, 0, 0, 16)
			tLbl.Font = Enum.Font.GothamMedium
			fitText(tLbl, 12)

			local vLbl = label(row)
			vLbl.AnchorPoint = Vector2.new(1, 0)
			vLbl.Position = UDim2.new(1, 0, 0, 0)
			vLbl.Size = UDim2.new(0.3, 0, 0, 16)
			vLbl.TextXAlignment = Enum.TextXAlignment.Right
			fitText(vLbl, 12)

			local trackBar = make("TextButton", {
				Position = UDim2.fromOffset(0, 20),
				Size = UDim2.new(1, 0, 0, 6),
				BackgroundColor3 = C.hi,
				BorderSizePixel = 0,
				Text = "",
				AutoButtonColor = false,
			}, row)

			local fillBar = make("Frame", {
				Size = UDim2.new(0, 0, 1, 0),
				BackgroundColor3 = C.acc,
				BorderSizePixel = 0,
			}, trackBar)

			local dragging = false
			local pendingVal = nil

			local function bounds()
				local op = invisMod.Options[optName]
				local mn = op and tonumber(op.Min) or 0
				local mx = op and tonumber(op.Max) or 100
				local st = op and tonumber(op.Step) or 1
				if mx <= mn then
					mx = mn + 1
				end
				return op, mn, mx, st
			end

			local function paint(val, mn, mx, st)
				fillBar.Size = UDim2.new(math.clamp((val - mn) / (mx - mn), 0, 1), 0, 1, 0)
				vLbl.Text = (st < 1 and string.format(st < 0.1 and "%.2f" or "%.1f", val) or tostring(math.floor(val + 0.5))) .. (suffix or "")
			end

			local function sync()
				if dragging then
					return
				end
				local op, mn, mx, st = bounds()
				paint(op and tonumber(op.Value) or mn, mn, mx, st)
			end

			local function setAtX(px)
				local op, mn, mx, st = bounds()
				if not op then
					return
				end
				local ratio = math.clamp((px - trackBar.AbsolutePosition.X) / math.max(trackBar.AbsoluteSize.X, 1), 0, 1)
				local snapped = math.floor((mn + (mx - mn) * ratio) / st + 0.5) * st
				pendingVal = snapped
				paint(snapped, mn, mx, st)
			end

			trackBar.InputBegan:Connect(function(i)
				if i.UserInputType ~= Enum.UserInputType.MouseButton1 and i.UserInputType ~= Enum.UserInputType.Touch then
					return
				end
				dragging = true
				setAtX(i.Position.X)
				local moveConn, endConn
				moveConn = UserInputService.InputChanged:Connect(function(m)
					if m.UserInputType == Enum.UserInputType.MouseMovement or m.UserInputType == Enum.UserInputType.Touch then
						setAtX(m.Position.X)
					end
				end)
				endConn = UserInputService.InputEnded:Connect(function(e)
					if e.UserInputType == Enum.UserInputType.MouseButton1 or e.UserInputType == Enum.UserInputType.Touch then
						dragging = false
						if moveConn then moveConn:Disconnect() end
						if endConn then endConn:Disconnect() end
						local op = invisMod.Options[optName]
						if op and pendingVal ~= nil then
							pcall(function()
								op:SetValue(pendingVal)
							end)
						end
						pendingVal = nil
						sync()
					end
				end)
			end)

			refreshers[#refreshers + 1] = sync
			sync()
			return row
		end

		addSwitchRow("INVIS ON", function()
			return invisMod.Enabled
		end, function(v)
			invisMod:Toggle(v)
		end)

		addCycleRow("METHOD", function()
			local o = invisMod.Options["Mode"]
			return o and o.Value or "Classic"
		end, { "Static" }, function(v)
			local o = invisMod.Options["Mode"]
			if o then
				o:SetValue('Static')
			end
		end)

		local classicRows, staticRows = {}, {}

		classicRows[#classicRows + 1] = addSwitchRow("AUTO ON STEAL", function()
			local o = invisMod.Options["Auto on steal"]
			return o and o.Enabled
		end, function(v)
			local o = invisMod.Options["Auto on steal"]
			if o then o:Toggle(v) end
		end)

		classicRows[#classicRows + 1] = addSliderRow("Depth", "Depth", "")
		classicRows[#classicRows + 1] = addSliderRow("Rotation", "Rotation", "°")

		classicRows[#classicRows + 1] = addSwitchRow("AUTO ROTATE", function()
			local o = invisMod.Options["Auto rotate"]
			return o and o.Enabled
		end, function(v)
			local o = invisMod.Options["Auto rotate"]
			if o then o:Toggle(v) end
		end)

		classicRows[#classicRows + 1] = addSwitchRow("AUTO DEPTH", function()
			local o = invisMod.Options["Auto depth"]
			return o and o.Enabled
		end, function(v)
			local o = invisMod.Options["Auto depth"]
			if o then o:Toggle(v) end
		end)

		addSwitchRow("RECOVER LAGBACK", function()
			local o = invisMod.Options["Recover lagback"]
			return o and o.Enabled
		end, function(v)
			local o = invisMod.Options["Recover lagback"]
			if o then o:Toggle(v) end
		end)

		addSwitchRow("OFF WHEN LEAVE BASE", function()
			local o = invisMod.Options["Off when leave base"]
			return o and o.Enabled
		end, function(v)
			local o = invisMod.Options["Off when leave base"]
			if o then o:Toggle(v) end
		end)

		staticRows[#staticRows + 1] = addSliderRow("Static tilt", "Static tilt", "°")
		staticRows[#staticRows + 1] = addSliderRow("Static depth", "Static depth", "")
		staticRows[#staticRows + 1] = addSwitchRow("STATIC POSE", function()
			local o = invisMod.Options["Static pose"]
			return o and o.Enabled
		end, function(v)
			local o = invisMod.Options["Static pose"]
			if o then o:Toggle(true) end
		end)

		task.spawn(function()
			local lastMode = nil
			while screenGui.Parent do
				local modeOpt = invisMod.Options["Mode"]
				local isStatic = modeOpt and modeOpt.Value == "Static"
				if isStatic ~= lastMode then
					lastMode = isStatic
					for _, r in ipairs(classicRows) do
						r.Visible = not isStatic
					end
					for _, r in ipairs(staticRows) do
						r.Visible = isStatic
					end
				end
				for _, rFn in ipairs(refreshers) do
					pcall(rFn)
				end
				task.wait(0.25)
			end
		end)
	end
end