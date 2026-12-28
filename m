Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798476387;
	b=1fbEpQ1Hg75joKGvPaD4K73Vd8dXEt44x/GmihEnXwjWCtYpz/gzdPI53pzVfvAu/MQT
	 DDIwqz05Gq5ubtDewfJjKogi8hrxU1qP5fjFyzbKHZ2lsTJjbwaEtfdUqBsulaKtOQNm7
	 iMAVM//eQl2QD2d7V6nDhXc/+O7TuWv7d5Jo9+4N7ufDVBy/ZeP4+WxikXAGrraxiPQG0
	 8ST7ShvqJwjFnjOL3XFXSm98H6i/0e7FxFgsa/YLpqcHmx7DoZ2TFJ8/Md/xMKZfDospB
	 gNYvv6d9orbywc3yPzls49GXw9GlR+zpj5m6UFuPk8pFq0CVyu1KWO4AjB0YKgseZXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798476387;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=s7GyEVnpD6aE3aR7ZOhL5XVTueC0Yph4KCU1vgvt7CU=;
	b=m2ef0E3SIDCzSpv0s53AFsjoieGQPmZCvAAC4EpCbmiLGzZFfHLUXxMOEtJzoYtTyN5F
	 jWlavb6W12bQyjxYBkoazEDqWtOGjRft7g6m3JQQ5kzSCpMCu/6WSuLkihn1BFP508NxL
	 qUYY6/iQNGUtJFx5CpKJxqh6V0LOk/1ePgXSaDf6Z4xQaeFnCX4O+P+Eo1xM5F5xY0K0j
	 TUcyYDgkDstrsZdpwLpIXN6l/qcogA+AUtMkbhwT/31tnOV1SwtaRE6WwraoqdOevewW6
	 4SoYr7vHwz+5eWPmfPeWaTmfp4nmhveFQMSbZWrB6OWF2rZ1UUfuTR1sAzCEuPcwO4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=t4ZRhz6N;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.50
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013050.outbound.protection.outlook.com [40.93.196.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C724606A31F;
	Mon, 28 Dec 2026 16:46:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C724606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=t4ZRhz6N
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LFncURTAtpOErYHgahkRG33ybjmX1MpijUKbGrve8iavL/cY/02cb1UFB6pG1j+yxhG4H8TRoNAzdLVoyXHP2OKgngdzeCzDELBv/+yQSfjYsxt4gQhbLx0JS1VKpR+KMUby4k4maXb5mqEiy0ANUZ+Hpw5D1Ha5TfzMJlGbPygW07o5H2GjPokkYMAZb5buPgCXm6Ols31QDMIB9Wmkz+ZqMhV4CQ2zjfXIxGw8U80mGX/CEDU2dMxEYoi3Ty5qznE20kCe28DG/oCiNRDIXWkY8fcd42qETdayOYNX4nNImHRHwrlV1C+wcV+gdxtC3ITfiWRfCP8KlJfZgiy+Zg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=s7GyEVnpD6aE3aR7ZOhL5XVTueC0Yph4KCU1vgvt7CU=;
 b=XD8+SWQ5015y0NkT8HRFQyGPHZnocoBUqIYiwQqgxjWrV/GNTUP8YSWndF0IPEkM5DU6S80FHf6QDW1N6OvdO0hXb81KgYLZ2mvJ6un2p+Yo3JEXoCRCWoGUlK6Q9u3R5uRTE9byC/EwdEvg/M30qKvWMm0zCT1DZQoLwYMxyWnFpqP7ynAkoBVXihdvuF9DeboIlg6KA8LqojOfdNN+PB2sla48x6NN9StHfRS+5YXKOxQR/i9oYUcwtVRDQhG3Lss1/wnu1u2Z/nTj+/TfaHWxdvOqZhPgphTvVzMBAL07znc4eE4ua48yY7Pwk5yi6SJGti3ndEtT/IyfYrjdyA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=s7GyEVnpD6aE3aR7ZOhL5XVTueC0Yph4KCU1vgvt7CU=;
 b=t4ZRhz6Ncf2hL32OJveJOXpGgVfxRBzY1KQYiw15aui7oEHtuvPcIOfn554EgWPRXMUfkjrEQ427hmiVZGfjXnIWvWZgm97pcAKdutr59NLm8n658RzAyDOOvlNeoHVcXciiHg97T85cnHl8HwVQs+1HVwBUYq/ROtvj4RP0Rng=
Received: from BN9P222CA0009.NAMP222.PROD.OUTLOOK.COM (2603:10b6:408:10c::14)
 by IA1PR12MB6257.namprd12.prod.outlook.com (2603:10b6:208:3e7::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 16:46:22 +0000
Received: from BN3PEPF00022BBF.namprd04.prod.outlook.com
 (2603:10b6:408:10c:cafe::56) by BN9P222CA0009.outlook.office365.com
 (2603:10b6:408:10c::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 16:46:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BN3PEPF00022BBF.mail.protection.outlook.com (10.167.248.121) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 16:46:22 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 28 Dec
 2026 10:46:21 -0600
Received: from [192.168.0.103] (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 28 Dec 2026 10:46:17 -0600
Message-ID: <80fe05dc-cbea-4975-a190-b72626fa92c4@amd.com>
Date: Mon, 28 Dec 2026 22:16:11 +0530
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 0/5] selftests/resctrl: Add MBM and MBA test support
 for AMD
To: Hyeonjun Hong <hyeonjunhong330@gmail.com>
CC: <tony.luck@intel.com>, <reinette.chatre@intel.com>, <babu.moger@amd.com>,
	<fenghua.yu@intel.com>, <shuah@kernel.org>, <Dave.Martin@arm.com>,
	<james.morse@arm.com>, <peternewman@google.com>, <eranian@google.com>,
	<tan.shaopeng@fujitsu.com>, <linux-kernel@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <x86@kernel.org>
References: <20261201083426.26730-1-swapnil.sapkal@amd.com>
 <20261219192253.930449-1-hyeonjunhong330@gmail.com>
Content-Language: en-GB
From: Swapnil Sapkal <swapnil.sapkal@amd.com>
In-Reply-To: <20261219192253.930449-1-hyeonjunhong330@gmail.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BBF:EE_|IA1PR12MB6257:EE_
X-MS-Office365-Filtering-Correlation-Id: 0a44ac44-dcaa-46ee-67d6-08df65021ac9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|376014|261223233116899003|7416014|23010399003|82310400026|18002099003|22082099003|10067099003|261022105027099003|261022075727099003|261021121427099003|261009223027099003|261028144727099003|261026121527099003|261026140227099003|261102123227099003|5023799004|11063799006|4143699003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	nT4X4XaTlMla5oGpGd8RRObtytohr91Lv6FEzVbc+PtZ0g9uB3lTdgN+9zXnYOAQt9n2Pj62Mn/487YTBmVnPvcZ2uAcQFMZeGDeLcxWIqYzHlcTfx8+8zzWOJrGpJaz9qj/Ii7dGltiLzT7dg1974qPxp4sHNsmUSePnf/ohsydgcWOKk+7bfQqITfOas47fIzrMnwe0PdYFZHhM/sfdwu8jQRvNxEs1Nh7yMB+/fFYeO5TBNqFuT92d2s9efu2OE8rsVs05wrNgqNhBfzm0CO05GRb78KHwLT/MNpJ2uz9Q/UiCWlZ5gwbgAYuQubAhpzonC9YNOOUmK5jtNKBYAVcrP+469uLOBYoFm7Glhjb3BhOBuuzm2TUCXvzrzSTsf/3Z6KhgZkatX5gdND5turEs6BlkFDbLyK4zEEH3kDyWKta5anFw8rigmbX+dP6luoJptavyTZ3YA7cwGQVP2tgWt+YJiReoBlCo3DKSmj10zmDS4ULv1zOJHlDvMSrQkeH55kwngg/pO1r3ZyJBIDJ9nqtwiR3vgs+Z+5a6EKFBoZf0WM8rzU7d+bP2y8pRzttyMawx8p+mfzYVbMPHs96nWWiFklq18bfFTrvc+k/WE5S6ByHAl0skjPD8qVbJ2V/QQCFG1dfe8VxIV4cNNbP7IBSL5KuhIQ94125SzO7RWazdk86IK0UWzJL5gPRScC6wVBax0GUTC0hefO9ow==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(376014)(261223233116899003)(7416014)(23010399003)(82310400026)(18002099003)(22082099003)(10067099003)(261022105027099003)(261022075727099003)(261021121427099003)(261009223027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(5023799004)(11063799006)(4143699003)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	wD/ztBSHfOU45f/irqrGcpax0EaWrKAHtzvi/HCOvRElkp2Ib6FP1jiborRn3uikMFMtPHby9Qdjx1lM0Z9y6ThCyHdD52JnNzdYXyy3l6HpuMQL4J9DPSdlaxiC9TKEcevRGGmoTh3AkM5cBy5Dv75BHQ04fB6+8J+g6FF0xzl/Ab5qZS+o5fF1hOvegpbjnZhEspWU3bRuWUhaP9hNM3iBDxxQ8RHcq2VoeoL2kpgnVpqXXoXioyRvnST0c1biqy1oqbOll07+KLp6H8YJPB3aWIECfMSIJBFotGaLC65QWTm5uz4oybPdd2P4cgJa6JzNGiQ0HJ6hn3Lp8FPDf+lAh53S+FN25jRXCVIuAc8OeyKhx30J1HvamM54po0Yme+wZFttmZ5ziYvgxdAtJahM4lj+qp1ogq6LHsFu3QkgBYRbiSHMmnBOO/d0XJrj
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 16:46:22.3211
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0a44ac44-dcaa-46ee-67d6-08df65021ac9
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BBF.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6257

Hi Hyeonjun,

Thank you for taking the time to run this on real hardware and the report.

On 20-12-2026 00:52, Hyeonjun Hong wrote:
> [You don't often get email from hyeonjunhong330@gmail.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
> 
> Hi Swapnil,
> 
> I ran this series on an AMD system without UMC PMUs to see what the
> tests report there.
> 
> Machine: AMD Ryzen 5 PRO 4650U (Zen 2, family 17h), running a 6.8
> distro kernel. /proc/cpuinfo has mba, cqm_mbm_total and cqm_mbm_local
> but no perfmon_v2. The selftests were built from kselftest/next with
> and without v6 applied.
> 
> Without the series:
> 
>    ok 1 # SKIP Hardware does not support MBM
>    ok 2 # SKIP Hardware does not support MBA
> 
> With the series:
> 
>    # Starting MBM test ...
>    # Mounting resctrl to "/sys/fs/resctrl"
>    # Writing benchmark parameters to resctrl FS
>    # Unable to find memory controller counters
>    # Try loading amd_uncore module
>    not ok 1 MBM: test
>    # Starting MBA test ...
>    # Mounting resctrl to "/sys/fs/resctrl"
>    # Writing benchmark parameters to resctrl FS
>    # Unable to find memory controller counters
>    # Try loading amd_uncore module
>    not ok 2 MBA: test
>    # Totals: pass:0 fail:2 xfail:0 xpass:0 skip:0 error:0
> 

You are right and this is a regression introduced by the series. I
reproduced it on an AMD EPYC (Zen3, family 25), which reports
cqm_mbm_total and cqm_mbm_local but has no perfmon_v2:

   not ok 1 MBM: test
   not ok 2 MBA: test
   # Totals: pass:0 fail:2 xfail:0 xpass:0 skip:0 error:0

Before the series these machines were skipped only as a side effect of
the ARCH_INTEL vendor gate. Patch 5 extends that gate to AMD, and the
feature checks only look at the resctrl monitoring files, so nothing
notices that the perf counters are missing and the tests run and fail.

> Loading amd_uncore does not change this. After "modprobe amd_uncore"
> amd_df and amd_l3 show up under /sys/bus/event_source/devices but no
> amd_umc_* PMU does, and both tests still fail with the same output.
> amd_uncore_umc_ctx_scan() returns early when pmu_version < 2, so I
> think no UMC PMU can be registered on parts without PerfMonV2 and the
> hint cannot help there.
> 

Correct, the early return is there and the UMC PMUs can only be
registered on parts with PerfMonV2. The hint is not useful on those
systems.

> In the v5 discussion Babu mentioned that the test is not expected to
> run on older systems without UMC support. With v6 those systems go from
> SKIP to FAIL. Would it make sense to report SKIP when the vendor is AMD
> and no amd_umc_* PMU exists, for example from the feature_check
> callbacks? 

I am planning to add a patch in v7 that probes for the
counters from mbm_feature_check() and mba_feature_check() so that the
tests are skipped rather than started and failed.

Also it will make the check vendor neutral rather than AMD specific: an 
Intel system that supports resctrl memory bandwidth monitoring but has 
no uncore_imc PMU (a VM, or PERF_EVENTS_INTEL_UNCORE=n) already fails
instead of skipping today, so the same check fixes that case as well.
The patch will be ordered before the AMD enablement so that no commit in 
the series leaves those systems failing.

I will wait for others to comment on this.

> I can test a respin on this machine.
> 

That would be much appreciated. I will send v7 shortly with your
Reported-by and a Closes: tag pointing at this report.

> I used an AI assistant (Claude) to help analyse the series and draft
> this report. I ran the tests myself and checked the results.
> 
> Thanks,
> Hyeonjun Hong

--
Thanks and Regards,
Swapnil
