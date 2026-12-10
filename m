Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796919755;
	b=OUV82blEoJg7y+Rz4ZZjRELIF9zLN1H2ToeiN/lRPthFEXvJhNpZm/GMAfwefglV7xlB
	 6mhOmxRcze2BtEWdFJ5MisAPRZ+4h5ZB5PvGgRylvnBPJ3PnH2BJ44eCaE+nGY9x/TzIQ
	 +DcQUBJmBc8Wz1FZflmG449YoHQo/Azufo0y2TVHbZG/3AOiHEBnRM3om3GMygEu2Vepf
	 SmB2CrY6fTiHtSHlXO7jK/db5o/oT/1dPuvtHkNhfXV+1K0vkV5zoUmH6z6MIHL/CbtFd
	 +xkitgv7sRAAuMCLNNQt14750HjOiU6JD/f32Dmc5fXgleq5DzYKmMoqDTxkc5qWCLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919755;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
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
	bh=SCa0gnlxPGEfXlHgP39VOe+D+s54oM+n83Z5uj4/3nE=;
	b=pvuwEXM2WOMyYoLcwyhm/fnvEU3A/wziQ4x3d9cZ8K+IE2QJO5BxmSHUPqhjExtzwW9w
	 2rLMoI0kUBv6I5qkILwE+WArPN/tldpxGN0hZWCrDLOSPSD+jPJ9QOD5+llNjDB+eVvCZ
	 Dudli1S7MneJrXnN5BvC3WEmc+fy3wqz0JnRVpew3WSb9JpI++61YMzhRuEi909wkJdTu
	 olHuXOHVovD2BEzkzrkqp9hfzGbsiY5bufdWniymqfKyecI6eoPfSy7ccgWJ/rWRTnI8q
	 uR6Nb4PmR5LiVW5WWELSxWXHKlppnji09gbvrxwdjg7tS1mWLhrDfYzwOHUSeMvqmOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m6sNiXWA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC652606A31A
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 16:22:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC652606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m6sNiXWA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796919755; x=1828455755;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=SCa0gnlxPGEfXlHgP39VOe+D+s54oM+n83Z5uj4/3nE=;
  b=m6sNiXWAGXXPXq7Z98R0NnEabWRf1vMuyL1oyAmeOaKTZGvONUuXAvWt
   Ay5uy8GP/B/KrbsGXUXcv3gMwIaDMgKQH2QsE5182cdJrkPq8yKsHGP70
   P+4t7YaDBBTqZJ0ZhklzPzF/Bq+Hz/ftqiVUQ1Pb0u1xoLdfUrEHjHQNm
   hLj4Af1cAx9H+Od2PjsxNSarV17LzevFCQliT5881UStkAmztG/KKlnar
   5T7CdFzCa3116Rj2fBqzEz/bp7qgP1e2SBeKn9+tujBNRBNMKFNQt47qf
   uCvmUOMdRiL7k8ARn7LnkHTMuHO75gyzl1ztgBlX8Q6U/4WzmaJSpUk/R
   g==;
X-CSE-ConnectionGUID: yLh+YpBHSCuIw/Z+l7a6Dg==
X-CSE-MsgGUID: QNiRwlCaQgSc0UG+qAYdTg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5923487"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5923487"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 08:22:34 -0800
X-CSE-ConnectionGUID: AsWPVs6LQamJ4pHZLmrY0A==
X-CSE-MsgGUID: ZfT97AKVTXij9JdetYdx/Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15421293"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 08:22:34 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 08:22:33 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 08:22:33 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.47) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 08:22:33 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YNTF04ze7CFhBxtSbUCzxtBzUlIeyeqvsMbuYeQ8cRg1xnuQO5pDk9Ev//Lb2IbjGLQgW5J3ck+KV7yTE1pgWJOwCXR8TC0wqVqmY3EZ9+mWOi1+P+Fu/xLzRtvYgnD7sVysqzHNcc1qHqBbCQcqF4EtkYZSkIWAtncOFCJMJcHpI9Ia31jC0aakYt8aQhmsh594nnYIasuHodjEP7rWM3IHhhYNmkvhBgz/vsX49VAnUPOgCaSLKIGaVIh5UQ2Gals6FFq+uoa5p1tPQLOvIme/qDGlkobxWJxiMkN7IobBoGtTJkS2iFfupdduNqatgtD8XqHtQRVQgaIh/5/zYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SCa0gnlxPGEfXlHgP39VOe+D+s54oM+n83Z5uj4/3nE=;
 b=jv1BHnIEljOpJs1/HpHg4iQ++5NlSkNdlYJ6p2q2GFcTfOi+q745Sv9lLsl/iPacZshKyHyTUM2PptUh1ERDseCEYYIshqDetfi36nWyMRI6BgsYXzfLiucwvvOgb8mUAhm0Wfvi+qxgbuol8kP8unr8Kv2RkL2DRuYiIG8f6EBvhDzKr+qm2aeE6zUoBnoWd80iZHwNHQiIUVzi3nnjmkEKxrGPgNorv1uQUjqGPVBWsePYa4Wd000EYp2W4SsCydfH/q7d68TCJPrfU7+xNlDcsGxDjp2C+oGmIvy5Dht4qcAzstd2z+4HY5aDq65cbfO6oz4xbdDh9QLQbqTwug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by DS0PR11MB9478.namprd11.prod.outlook.com (2603:10b6:8:28f::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 16:22:32 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 16:22:31 +0000
Message-ID: <70097913-a658-446c-bbe5-51074a59e621@intel.com>
Date: Thu, 10 Dec 2026 08:22:30 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: selftests: resctrl patch ready for inclusion
To: Shuah Khan <skhan@linuxfoundation.org>, Shuah Khan <shuah@kernel.org>
CC: "linux-kselftest@vger.kernel.org" <linux-kselftest@vger.kernel.org>
References: <3f13e654-d09f-4c96-ab6e-d602421db758@intel.com>
 <5ef1360b-3790-4c99-b516-b95eeec7f72c@linuxfoundation.org>
Content-Language: en-US
From: Reinette Chatre <reinette.chatre@intel.com>
In-Reply-To: <5ef1360b-3790-4c99-b516-b95eeec7f72c@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MW4PR04CA0137.namprd04.prod.outlook.com
 (2603:10b6:303:84::22) To SJ2PR11MB8370.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|DS0PR11MB9478:EE_
X-MS-Office365-Filtering-Correlation-Id: 25d1b1cb-7c62-4aad-23a7-08df56d9ca90
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|10067099003|56012099006|261026121527099003|18002099003|22082099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: rXda1cvY3OPHqSQ9H3/3ZoOSxCEcUTbPcAeH8fYuvhDZ9IvM2WVDN90cPzC/XZ/KgneQUCnLzgVjn/4SyBOkyyCnEIlof3Et8XRsG13lWs5EiEcCHosNOZpTHAEBrhgdLqD7mjzdYGnEE4FpK2xQ25GDUJBo5vAJJrbUOo0+El3ybnDW4aze/G5GyHkShXMdrXpxuFAZx+ttdhgEpOzfUPvnAL6VaaCAoL/N7XNQ3ZBhQ/D8qoJFZTt1STyqcizkZHppUO0BTBPERT6G6PyIBIgeELdFkBxL2VnqB4hHtixWiGoqi6dOLUmXGS25COIOsqE1pnHscYmVwkoul1ozR8IzmUON/UGnaiKFmctCDKoU4cOwNTVAdgykbYtMOYuDXxbz6bbrSPRNzZZaW+RuvJFHGdmGLWSLwXCqmlJCwv6wS38HdlcJ1BIQ8fTzgxcBUUL8taSmHi71yvayEYZ3EAryvo7FPJXwaUqyy3Z85H22MrvT1hP+OMl3M5lnl5mhOiqWvI3voiP+5PfICjRcwvxJgJCYahxbLGrrGZUSO15Vfb5rXvHf71Nx/YiAeARrAqEGwpK+IV868iI20zkzeO5+3L0dNTD7K6YCRkM1S+8Kq8afj9Gjd5t6Bh4RqaS+
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(10067099003)(56012099006)(261026121527099003)(18002099003)(22082099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SExWMk1vd3BoMk1xWlhGcm9HQ3FscXNiV05sbkVRMTd1ZFdPS2phZjMxY1gz?=
 =?utf-8?B?d21USm1NRGx3ekZ0bVhHZXFhVW51U2swU0ppSEx5UzR3U1ZSZi9wYXdManpr?=
 =?utf-8?B?b3pWbVlSMWd0Qk8zZEs2WXd1WWVMQ0V5SEV0VGp0dlNtUnBhN1hDWjkwaVpi?=
 =?utf-8?B?S0ZJYTg4L2trTXd2SFlXc3RCQTRCcjBhREpVcnRka2tHaGppZ3J3VkRMZkpv?=
 =?utf-8?B?OC81VjdmVDgxK2JtMy9QUnVOZmF0NVdkOVpRc3gwYlRhS1puZlB4bmpHNWIy?=
 =?utf-8?B?M0lPMFQ1M3dVMjQ0WnBFL1BBR202ckdOVnVBU0dzT2VCZjR1Y2NPQkZLUHBv?=
 =?utf-8?B?dkFBYzQyNGtEemdZNjZJL2hUT1hib3JKWU8wYXl5UHNUZmROTkUzVUN3VHJZ?=
 =?utf-8?B?YStwU2cwZW9zVkNLWUhnSlk2cEZyRDhCSmNoekQxRzhuZ0VvanR5UG5QTnA1?=
 =?utf-8?B?VmpJNStLdFZNRUlxQkFFdGM3bzR4b1ZEZGF3UUhRRVBBSUpOSDVNNFVOSEZC?=
 =?utf-8?B?bEE4eVhoaEF4bmNwcytUUm5DSkNZcGl6UnExZWpiR0Q2TStxQ25NL0VZZ1VY?=
 =?utf-8?B?VjJnM3luOGRyTGZNUHBRb1RVZkFncGZ6UWtkNjNNOXBheFJyQ3pkSkgyL2lh?=
 =?utf-8?B?VzNWMDV0UGU2KzV0SW4yVHlEWVdNSXFJbDBHU1A4Y0c1TUpUNDNjYkVlWHlo?=
 =?utf-8?B?VDRQcFB3N0EvK2U2RWVjTEFHcG53Umlqck85QkpNUGpmYjNETTJtUGh0NXlY?=
 =?utf-8?B?UEhOeE5CMW43V0NmcEk0Sk01TzJ4RWgrZ2lvSkNGOG95Vm9CdmYzK09TZFlG?=
 =?utf-8?B?cmhTRjdGeTdWU2wzNzFvNUNORm9TbG5KeEd5SDdNVkNrMUo2RzE2eDNJUEdz?=
 =?utf-8?B?cVMrUFV3UVJuYy9sRGd0d2xhMUpRNGh2Qzd6dnlRT1dGRS93ajhMSnMwTWZF?=
 =?utf-8?B?SSs1cWpLQU9wSmFsMTA4ekdRaUV3cksvNk55L1dRaWlpR2Z2MHhxcHVrV0to?=
 =?utf-8?B?MldqUWpFbWlxNFBIZXdEQ2FTTmpYeVFoWkZIM256VERMbERFUDd5b3pUL3Jn?=
 =?utf-8?B?cCt1MXkrZHJoVi9LYm9RbzJRUEZacUpQbWVXOXFkYjdnNjJVREJidGg1VW9Z?=
 =?utf-8?B?eVVKY1FpZ1dNampnZjh2Y0VaSCtlTVlrSXQ2RU1jMTVTQk1taVU0MDFSeEc1?=
 =?utf-8?B?bld3Q090L3lPWWxkSUZpdE0vUEptMlo1L1lqZEw2a0xMai9OdTJPQ3F1blFP?=
 =?utf-8?B?L3F1NGtwVW1YUnh5aXhnZUxkZGFjMDRaNE1mZ1VUZ3Z1M0o1SE9WOExoa1FM?=
 =?utf-8?B?a1hKV2pMTnNRUHAzTHA2cHVzbDZWMmcrUzF4Qk5uRmQvN3IvKzJyd3d5OTNM?=
 =?utf-8?B?eTE4MU9ibitHNktWbGpIRHM1cmFIUFRuOGYwNVM4TXEzNkNqUE4zTU1zUmxp?=
 =?utf-8?B?VEZZMzB0NGdNeENCZmY0ZTE5NlNVaWJ5VXlsOFhYeHdadERTYmhPc0JIZDZG?=
 =?utf-8?B?NUVlZlBlbWtOUGVPTDlndUlUQW56V09XU0U2NCszR1N1UmhPaHAraSs3NWti?=
 =?utf-8?B?bGhVMUxmaEFZelhWU0o0WkpmK3J3Wk9zaEJWS3hSOVZkU3FET0p3WEhWUHpw?=
 =?utf-8?B?NkxvREk5b0lHQytZOE5jR3NmUDE5eEZxY2JXVWxMcDUvN0lGNWNZcUV4c2Qw?=
 =?utf-8?B?aG90bHBZVjV3WGVZbVUrMjlLRklnNXlhMXRGUExXbWZmVXlmRG82bFpVWnVt?=
 =?utf-8?B?NWFNMHpxa2hud0ZXTENZdEpVU3hhYUI2TzhLWjQ3ZU9KSzEyL0dMNDZZenNF?=
 =?utf-8?B?bW9LbVhWRmowWnZzRlpNeU5PYnRGejl4djViY2pQMHdIMmNldzlMU2E4TjAv?=
 =?utf-8?B?OEMxSCtJbEF5M3dEdVEwaWROYWlMcUVQNDY5Rlh5Kyt5dm5zRVgyOUoxWE5q?=
 =?utf-8?B?ekxBdXhPZyticElYOU1lSVZUTVM1Tkp1RWl4bGxrL00wc1hibkRjekMwb29n?=
 =?utf-8?B?Mm1pbGNJZEVaTjRkRnVSUExjYzBzOHJpbUJiZzVScGljL3pOVGVsaFFzemMx?=
 =?utf-8?B?V3dlOFZFRnZ1ZnVTcG9DV0RUM254NzNRRjlEeUd2bE1SeXFKdmROZE80d25J?=
 =?utf-8?B?L0pqaGY4UzJKYzQyRkNKUERNM3JIVGsyNGw4N3ZHZmNqWTJrVGM2SnM0b2VU?=
 =?utf-8?B?MTA5T1gyVnVBT0FlNnhWbjdUdUJZODFCNXN1SFBwU1lYUmpjdzQ5RmRNczBL?=
 =?utf-8?B?RmF1SnhaOEo2WURiN2ZDS1JPaEo5SkVZbnRCVm1hWjBXTHhBbXMzcldYZjdr?=
 =?utf-8?B?eER0T3ppbTVIWU9CUnhqWk5NWUNVSkdoTHVUcVp1T241eWdQZDlMN0hOaERj?=
 =?utf-8?Q?KmUdqn0wTtBTLNbI=3D?=
X-Exchange-RoutingPolicyChecked: V1VMUR+p6qqf2Law7hrOSZU2jwidQkErCs0SYKv96WgU7NU2CsFooeen1Ij1DDkscso1j2m50eAld0BsXPIacAtN7HTHI/DKV9mOHMKEwiP1hZJlJpZoVIAAO+S1/hySCId1RZYkM0gQc8PRHPe7FjRyVNCu1S9A+ApA2I+3UkZaZumOQ+y8WICzomprtfB7oTmaxIiQvfuwR7zUsk0552cy7+9jmLGKzFYyBms3Zxo2bKyATZuPRwixlvsAauMCCK/0mPwnDZwzgUxO6gq+2JKyiKojVkSSnsko5mWoQmAUQglv3t8iUIT8wNYgRxfIAX1AbM/frmEs+dKaF6SN2w==
X-MS-Exchange-CrossTenant-Network-Message-Id: 25d1b1cb-7c62-4aad-23a7-08df56d9ca90
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 16:22:31.8389
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +NJGESA4Tf7J8V2BVhv4VkFmXRw/J5GxtlZdUfMwReYHRwTQH8Vw2tYhuZBMsunCFoYNzvK1AxhqRPj7qyy4MTtSrBWeU85TnrjhXbjGSWk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB9478
X-OriginatorOrg: intel.com



On 12/10/26 8:21 AM, Shuah Khan wrote:
> On 12/10/26 08:44, Reinette Chatre wrote:
>> Hi Shuah,
>>
>> If you are still accepting patches for the upcoming merge window, could you please
>> consider including one from resctrl:
>>     
>>     selftests/resctrl: Recognise aarch64 as a vendor for L3_NONCONT_CAT
>>     https://lore.kernel.org/lkml/20261115081245.8622-1-icheng@nvidia.com/
>>
> Thanks. Applied to ksefltest next branch for  Linux 7.5-rc1
Thank you very much Shuah.

Reinette
