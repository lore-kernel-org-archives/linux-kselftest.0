Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796917479;
	b=F4JZ9pCksO72yEuda7XoG/XIPwlGJ2Z7N3yu9FQVaCrnujfp0nQ9opy5XOyjGIrE/3RW
	 62o+FKMAba8RvplScmPrmjF0eitnhyAFXf+g9RHl2kWjwx2y2hk1tapapps/s8zjC7mk2
	 DVE2eF6NpWFpyWkj4eq3xe5NAqRSWBUK29zfyDbJxvu+w+u1UuPqAbvJttgavpTsNY7JJ
	 nukzNFeQ4XBS/2LRiQaXRa/AQXX9B4dMwnxXWIWnbgxl6tB0N5TFmCG26jUZ/SU8bP1dc
	 K8I7rGiQA36ps7C/ziqpGLnyNSI2/VhoW0aSB9sIhtHbK/GFUEUda0k8LOBFWqGFziw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917479;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:
	 Content-Language:From:To:CC:Subject:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=ME3PFltnxXsbUqIUexrxT+PsIqmSk2FN0vyd7+hdoN4=;
	b=q4eIfNuxM1LjWVrlTSo4OEYyqzI2ro7wPoLM1auHgjamXJzjNHbni01E6Azzt7CvyXv7
	 6FjSzEzKk3YeDpIjWcNhun+iZL1lKsTO6UBY9f2CS96Cqp3sTPMy0bmXfKVpUaGi55lR5
	 z+3i4kztpyNAPwMClZHFT8ae5UPnMUnMCQR126898MOSwFfzt92YQqNpkWFt7zvgdBNGc
	 rHra6IJzA3LZMcgirvtv2dVDL+ivXvx5up4pM9sj94tWsHQKdK+SwDfm0bM7yyw3+lYjd
	 ZtXvYR2m0FBj7UV63ts5dBhqCAhrV8X650EiOy7K6PrGkLzSa56c66mD1WudbAPOD4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C0qMtGwU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DBC9606A31A
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 15:44:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DBC9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C0qMtGwU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796917479; x=1828453479;
  h=message-id:date:from:to:cc:subject:
   content-transfer-encoding:mime-version;
  bh=ME3PFltnxXsbUqIUexrxT+PsIqmSk2FN0vyd7+hdoN4=;
  b=C0qMtGwUEPooZzXicz7pHpIoqk25egsPM31AZ4bm7XMB5aFCawapbfyx
   pxvxLi06iE0AJGtyLFD6otawVAsv6zZvwLha/Sk8hKNw3V1bl1Fuk7lrS
   C5elovoB2orpCwESglX0CmwE2DcrN2UAMCaHcM14YMABfb1JOoKiyjeBY
   b6wJeiVosZqnCOIAdZgtxg5LUP51Cdt8EX05TLq1R7sQ4BzRteg4otnz6
   NLrkp6NuBEWkm1o+ea+WEm6xBwcdD57SAoJEwQ0zjpB+OO2Q5CrXgeS19
   JR+UhoL9YGpnJona3Mjn9D2fQdigIZSEfcCMeMKIpoPa9BFGUnRCudZn9
   Q==;
X-CSE-ConnectionGUID: zLJEPAJQTYuK3SbFXHHxzg==
X-CSE-MsgGUID: zdKBoTpVSWeR8zBGWy/Q1Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5842632"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5842632"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:44:39 -0800
X-CSE-ConnectionGUID: FgDeJ46QTTiezgj0we61PA==
X-CSE-MsgGUID: wB/Y0sm8Tva3y9VAZjpskg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15720921"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:44:39 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 07:44:38 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 07:44:38 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.71) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 07:44:37 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=D/miHXpIUDT2tx2na8q/LIhTlxo37AQy/3gkT9VHzyfdbh2zixTilW/a4hdSpbuqnx99QGu+eILp46RQL2ZYdRnR9u05pD3PBfrFApQywZbBTe009ibxq6lD3YcfC41Zg/Ogqo3hMMhmtiT2MueLHQyO5SRSoFwtZ5DoovkT3sincX1urWUsTEGJSHMQ/hGPD9AhyGYaoOYJZA8+nOJG+C+WyPERDksv2b9D+hckPSmrIPkRhRVmaE2IRAn7MRonfKjKWuoIvXhHkuG9OnxHQFmG9qJcGpPMaZCB9qxyi6QWO9Ubm8SYsggNqNLYAIpNXmjTeFg+y35Rx3X0uqXmgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ME3PFltnxXsbUqIUexrxT+PsIqmSk2FN0vyd7+hdoN4=;
 b=ZdqXlejf6XHsoKyMq1yniaC23hdroUtm/Pr/ULbpJczCNDUg32Y9Zv25/LUEBbfrQw7FgVYZJP37BPBmGx5qTm2dg07Tads2TeSm7HpH2nnerNlGwoJVRqMYfg453b+OLN1U6v4wxqDAzKGE2HawCL48J759ZzUURyVbLxlOSSzUzZXZ4XiiH08vjDxXuKAyhOc6jTQDvicC++nZayWfNov5CnFTwG1EKl9CkHS3s15TTdpW5y5nSfXh7Daio39KiWKC/j3bNE+Cbeof20U2B5C0H2L085200ZnaBsDZFRy6NV2JSKthWT4o4HhO7fvrcIjba6tAdFjeGZuzo5j3Eg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by MW4PR11MB5773.namprd11.prod.outlook.com (2603:10b6:303:180::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 15:44:30 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 15:44:30 +0000
Message-ID: <3f13e654-d09f-4c96-ab6e-d602421db758@intel.com>
Date: Thu, 10 Dec 2026 07:44:29 -0800
User-Agent: Mozilla Thunderbird
Content-Language: en-US
From: Reinette Chatre <reinette.chatre@intel.com>
To: Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>
CC: "linux-kselftest@vger.kernel.org" <linux-kselftest@vger.kernel.org>
Subject: selftests: resctrl patch ready for inclusion
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR03CA0030.namprd03.prod.outlook.com
 (2603:10b6:303:8f::35) To SJ2PR11MB8370.namprd11.prod.outlook.com
 (2603:10b6:a03:540::20)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|MW4PR11MB5773:EE_
X-MS-Office365-Filtering-Correlation-Id: 1b98207c-1eb9-4e8f-3906-08df56d47ac3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|11063799006|18002099003|56012099006|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: B3HSKnzHALSiZIxesCvQyPfCd1Wy0mg7UO6rD1nyB4MS+MiJMf+nSNuJW1o9Rn0G6JedFlmpPF9LLPk5HDatJ7Jp07IoOeiT0T/LTVJIOQpiL0PJNRnmmEzorXBZC9gu5ooNd2N7YYjFVxMVnCoTZzee1xCnEBq9foJCfL+/d5J6vK8piy6JSpgIm+9owlAovlgJRuJxl6sn921plE4/lS3eNaZdYuYj9m6uQgF5YUNm1axxDoyodR5uGaYUgJeUXmUXCg91AY7epkxSXb7wjq6+M3l3e6xQmhQ6IQr0nDxYY+nowyC3oBw8GcjotXTZOBfg+2i4jvbofQmviQJ+/v6L9d/n53RtwF1BoXXlZM7HFlnCl7C+13WFnWCyMzalg3wYIxNupU9SXFnjea+kQwFF9+8hSSqOf4/aFh4aZ7QJcFKyYNlffzJDIHEqKV9rauvXiMKExBrgg99T3GYhj2IuRrpXyaLumB6CQWryKj8QnB0NNTsj4O0CGOOh9u2gbUsSvTpjNCytTb1UEm/wZ1Z3oafiRjnW0VICRhonrjqXRsyqMBUvVYFk6ZNyUly6n2/ziRe3imMZ5sF5bAn8aSOdHqh5Nbu2B/extsi4ZEbHfzhvzACfqxmAmOrU7q/K
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(11063799006)(18002099003)(56012099006)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZFlLanJSbmJzdjI2OXZZZDRrekNnbVUwSk16L29oRTNkZTBqQXJ4Q21qWEJk?=
 =?utf-8?B?eHd1ZG43bnpLVXc4MG42b2ZtbHk3M1VrREdSYVJQSkFKbHpuZVNZdjBwRGU5?=
 =?utf-8?B?Tk56aUhFK3ltVWsxUnZweFlTNTlYTGJ3SW5tTXh1eHJacTROdXZLaUpJbUw1?=
 =?utf-8?B?UnlFQWJkL0ovOG40eFY3U3dXTVVhaXE1TkJaUkxSQ0hERmN1QUpyTW40MXd0?=
 =?utf-8?B?eE5URklFRGhYeHRld3d3eFI2WEEvU3VDdFRodGJCTndUTTRlSmtWT3JiQlFn?=
 =?utf-8?B?Z29hRFNIZWpXVmxxVkRuUjVjUXp0WVY5MHFBYm03Q3Vyb2F3VkhDdHVPU2o3?=
 =?utf-8?B?b1ZQS0YyVGI5L3VZaTJKTU84TFZqS1hMeVphU251MEZJR1YyVHRpbWtOOUky?=
 =?utf-8?B?NFNnWkhMWjI5b0JXQkpWUWdBNHIraWJ0R2RSK1JxZmFkV3N0TnVRenllMTUx?=
 =?utf-8?B?emM2RkNtU1NkM0pBWjJQenl5dndQcDJqdFNudnppY21qWmpLSkhDbjAxM1Yw?=
 =?utf-8?B?Rmd4QlA1ajZHWnM1QXdpV3QzM1RVVVNFYkt2NUdDcDNZWC9uWHduYmVZeUtM?=
 =?utf-8?B?ODRVQk5xMTNtNkNJYWRRZk9DanpEaFg2aERzaFhFbHV1MGRzTHo2LzJBekhD?=
 =?utf-8?B?eU5Pa0RzWDZ5TDFockpUbXBVMHEyUEtFWk8zRkJ2cEdCL3pkMHloSXYrak9M?=
 =?utf-8?B?NGNhN0pSSG5nVXNFbUlqZXJoTzQzTDhSTFkrODBYT3ZITWdTQ1hVNmlUZFdY?=
 =?utf-8?B?K0dpLzZFc0w1U3RYRXRNSUhyOTczKzVGOG1oZzhlejVaM25Nb205UnZPZTVH?=
 =?utf-8?B?cXVyQXBHdUlPalJNZ3crVmJlcXlVbU1aZTFma0NNT3Q4Y29lZnVTZ0JjUWdG?=
 =?utf-8?B?czdqa0d6dnppa1lrc0lxWEg5Z3gxZFk0WERuSGhpWWJMWnlxUUdnTVdBQ05y?=
 =?utf-8?B?OTh1KzcyYXlnb2N5ZDB4OU9EMGdwN0xzaEt6UUNHM2ViV1ZBOXhWVDdQZC9S?=
 =?utf-8?B?c0JnTU9wUnhEclNHZGV0NWc4QUhiVStHdnJhbnBEOXhBV0J0QWU2SDVDa0xn?=
 =?utf-8?B?STNMbzRqTTlMZWFsTUFMOWswWWdBOU9pRHFmWFdnL2JFeGVSN012alBEQlFl?=
 =?utf-8?B?TjVBRGZHajRTZUhpYnBQeWlFM2lKSnFzTnZRblkweXNYek05dFVlbzJjR1dH?=
 =?utf-8?B?aUx4UUhwQzJJR3plWEpReFpHM2cxaGtXY0ZPYWRGbUxtOWRLWXhMTXpadUth?=
 =?utf-8?B?SWxPRUVobjFPa050Zm9aQXJvczhHQ3JFTTlkWUg4b2ZPNUZJaitQdzdkeDRJ?=
 =?utf-8?B?SVVMMGVmMkFmMXdGcWo2NWd4WkxPdi9zSUM3U3FHSlA2RlU3ODlzb1lCdmhF?=
 =?utf-8?B?dDhDVnE4M3JobFJkaHhmanRXbjVPSnoxQXdXcmNVQ2U4SUg3RHZ2bXBrZmlX?=
 =?utf-8?B?UGhQSUgyL2ZRQmhjMWphZERxc0dXVkJMMVhES3UrQTl4NzZ1Z2hzbmxCRU56?=
 =?utf-8?B?OVFLeEs2OHVtZEJlUEIxNVdHT0pHT29zcGN1TkdhL2ppa2ZqNlBSQk1lSXpz?=
 =?utf-8?B?UHNMeGlmUTY3SmZPQy9yTXhEbVhrOHl5aFdNWVFta1FOejJxOUYxdkFKdFZx?=
 =?utf-8?B?blBpRWNrblhIZm9RNDRmaVlFcGlWWFVwZzY2NVpsR2Z5WU9Lc3BDR2I2bTZM?=
 =?utf-8?B?MTZQTlk2STBDMkV3YkFBeU9TZGFsT01qUG5jbHpKZ1RuR2ZSMUNZc3QwNTBx?=
 =?utf-8?B?OHVBWlRUK2ZITm4rcGdaZWJ6TmxOU1ZkQmZobXVnNlRhYW5oREg3VFBkeUFZ?=
 =?utf-8?B?SE1ZTCtPdUMvMFpHakt5VzZ0aVhkc1BCRlFvdmFLNkhkQXZlN1NXbkIxbGZW?=
 =?utf-8?B?S0EyMmF5SFhUdVJNRXdJaGhxenJtcTJNMTViaVJmRktZUG5MaGlLU2dTQUxz?=
 =?utf-8?B?a01ENmF3TXVYeitrM0tiRnZzQ2hqR3M4d3E1MXV0OTlPQStMUjEvVUlXNDBj?=
 =?utf-8?B?OUFRVGdJdU9HUGNIdjY3OGlNcGtDb0k0OFBxaGdVMnZLNjFTOVNCcFdrU0VE?=
 =?utf-8?B?NGhKRlh1aXZPN2NpTnRqc3Z4OFdKcHYzclBBZE1MSWpSL09mN1F2dzV5clJR?=
 =?utf-8?B?S0pqTjhMVXpXck1xN0JCVnUvbkZUTzJXeVVOaGRwZ1N6anlJMWU5QmROWkw5?=
 =?utf-8?B?aXdzRVdmMlFEOE9pYTVLVXlISGMxM1h0L0F6S3dvSjFPZkUyWmFKRW9uRHpp?=
 =?utf-8?B?Z3JPWmoyai96K3BmbU9kTko3UHAxNEdsRG9UckJFQ3FkRjlxYldXRktCT2My?=
 =?utf-8?B?aEhHZzNoVUlaWEhGaGlvTC9nTVdSVTcwUWNTZUJ5amJtZ2hCQ0V2MVM0UDJF?=
 =?utf-8?Q?TjisipIW7TEvOX8M=3D?=
X-Exchange-RoutingPolicyChecked: I5vABy2skt9XyqXvo1IjHdO9qVnGuRFMvrL96Z07DJIDkr2xiRoF8g+H1QQaDMDwz9e5yVATxQN/n3YLpL/pP+xohGRB0jI2+HdNhHJUjKLA7d0eE2GiawCaLLT8HCuMobjyfGh/+sz21yY4Cq1IF+jtYlkhiaCgf2Op+39CoBSK5Hj6PpIzPJAm3XJTqZ53Oq2npqq8SENmVNgM2lScFDxVIvjDkuDlmDkWD+vVnzci/rSbkXVD/3M/fjXU2tbe4awH7g34bNxRpKxQ5vWqKYtLgU53r6y1YQRAcmH/q914cFkQNy5Jclktz4OOdoyczxAxT8j0813Ze61GHr9G4A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 1b98207c-1eb9-4e8f-3906-08df56d47ac3
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 15:44:30.5808
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vsLYqR9ZjvYehr9Phqgx2zCalaHtotzbWYNo+Ipfu4oYHfktInRshzvOrB/KIxHdAawZ0fVdDu8pbhnv0cC6XyFm+Q0y2C46VzW3k1EvQ3Y=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR11MB5773
X-OriginatorOrg: intel.com

Hi Shuah,

If you are still accepting patches for the upcoming merge window, could you please
consider including one from resctrl:
	
	selftests/resctrl: Recognise aarch64 as a vendor for L3_NONCONT_CAT
	https://lore.kernel.org/lkml/20261115081245.8622-1-icheng@nvidia.com/

Thank you very much

Reinette
