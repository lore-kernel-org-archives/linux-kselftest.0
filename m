Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797413614;
	b=nTG+Kgv4dIBae7IoihXmQ/EsdhI8vSoOaKY2I2/lcjXHGIIrrxzM54F7lSTFwNxIJPSK
	 7LlgFSfZ5wE6poQz9CfbC3vXa/rvIehVwdw0bicF8LdaFv2wf+CUQn8Tvu7IA4isUDUJM
	 iZqYDbX3uvLizrVeJRKc0PBU7wsQFIVJQ+fOjbIE4P8yguVJ00ik129veNPq94o54Jqa9
	 je5bzCpqoBWaKBtr3joVWZljJvJ6+lfhWvvF7wMaWNF7X3eKe+CvLhnkM22qvysjlX0PC
	 +s3WnSJuoXafpp7X6KVDjqezRts2qq58xQEHMCiMpCPLSWvJZBegwzJ8QvJtJ0YpmQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413614;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=KoRqq0Ki7EaPMhoiWCHI38xsf8wrxt7vO5wbS1oogWI=;
	b=phctHz5PN0rlIVLGFQu1NIQB0GDTgymQc8r+0uLMlFOs7PHXsATSqSz3/CPQyG9QNUBT
	 3GWf/0aaoLZUt013drh3Zuizi6AguToxPSfw2Rwvp1PNTRiebR9FxSHGutL74pLoCvxte
	 lqxzzCNQxa0rb0SqxOV8qKM09WjJOHG2rJZgXlJ4dIJLgtXcNAFafzsNKv3XPzauEGFmD
	 K3FhUsk+AGubvfJyiUXbtO886fingbpK7GkejhrFYj+Sh5qQXNg163di2GW3mEjPJIYwq
	 WALpB5pgVMV59crrXvtMWNNmyDq4YO+XXJh13sd5bENyPSyV3avqnbC4vP6DEiWx0Dg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=rXLsHAw1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.5
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010005.outbound.protection.outlook.com [52.101.201.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EAA8606A321;
	Wed, 16 Dec 2026 09:33:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EAA8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=rXLsHAw1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Jo2S0O3dFe3DlCesixc7n/QWT1SKI1nsC/i+BjnFsR3MeUOjDQGrhzvC0RkJk1UL55z0l2/GPBXdxA8FUxJNz0HZkw62k+WLiQguZKBgXE9U2SkLVXm2wgZA0Lb76QypiqI95yHy9dJHvEW5MNpAQDQtXKtAhFl2STyDmwD/+Mxs1VpbV136PfmytGc2b3W444H+57o3reOWx7+CNap1hMnEB3ksofCHHjm+xvWMGPFncDTaBntaC5ZhB2MKw8N2mStmmhavhxaskIHrWX8LyzNMhuNlA5JJX43O/1VyyGHOyXGrNFRN67B3PtRQ8tuz+zqhtTf+/nzH0KtRZ5y94g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KoRqq0Ki7EaPMhoiWCHI38xsf8wrxt7vO5wbS1oogWI=;
 b=S61mZWsq1rFjNV1fstLfyMCponXx031Ugn9RA4GOcMBj72e+C802pvrbtdTsLigqkdDGRKwI+K3TlZL8+gNFp8L7r9SofD8pEdgOw4RDvpBaO92pFE9aLbfiZCAvHKPvCtbdnrHVn+wMeJLgQYX33jYfyMk3RnHOUXyqGAc2yoaVv6lZuH8dzRrQ3B55dV/WHQ0oqCQjQvjdTE3ATBgDyU3Pv/89x+d3+cNt3Xp2VcBeLcydgcrqEp+QRPD3Oc2Um3dZgtoXbItGwtOGHN2BxuP1ti4kInGggiaDRmMkCHr81sh/ScXsomYzIgp3G8sXEpgXZ8jBK4wMPjU1Ajx2sA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KoRqq0Ki7EaPMhoiWCHI38xsf8wrxt7vO5wbS1oogWI=;
 b=rXLsHAw1xuhyBpMzJr/NJQXmZcVQsu3Oy8G4AY/+j9jko0lIx6A+OezSpqrDO5iXlqV1X6XXbRfTDAGztgeLj5+nwZcoK75tw22mzJPsCAguZ4MrKq35rdzMg/tzNP7Wg3ExjW6+xbIzxeQ6uzlwqKgrLYJZtQ9rr2irWI5YkRyPAMTTXyUGxRO5WQv6y6Fyyg5jc07O6FmHXz1q7FIBDloXKLgJnUj7dPXa8PqzItaE9ANbKyF6fnRoUdmGdSeHjP9jiaAfCcINghiLqkFpX+Bvu4f7wznTpAaTCJG/FQGtyWVfG1sLto/MM8RoZ0QxzbHlpuk+dzP4wGZTnU+J1Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CH3PR12MB9730.namprd12.prod.outlook.com (2603:10b6:610:253::9)
 by IA1PR12MB7567.namprd12.prod.outlook.com (2603:10b6:208:42d::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 09:33:28 +0000
Received: from CH3PR12MB9730.namprd12.prod.outlook.com
 ([fe80::843d:c1f0:b2ed:4128]) by CH3PR12MB9730.namprd12.prod.outlook.com
 ([fe80::843d:c1f0:b2ed:4128%3]) with mapi id 15.21.0688.015; Wed, 16 Dec 2026
 09:33:28 +0000
Message-ID: <a81e31b2-b774-414f-a844-cc230525f7cb@nvidia.com>
Date: Wed, 16 Dec 2026 20:33:20 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v2 2/3] taskstats: fill missing fields in TGID
 accounting
To: Bradley Morgan <bradley.morgan@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org, Balbir Singh <bsingharora@gmail.com>,
 Oleg Nesterov <oleg@redhat.com>, Yiyang Chen <cyyzero16@gmail.com>,
 "Dr . Thomas Orgis" <thomas.orgis@uni-hamburg.de>,
 Shuah Khan <shuah@kernel.org>
References: <20261215112109.2101048-1-bradley.morgan@linux.dev>
 <20261215112109.2101048-3-bradley.morgan@linux.dev>
Content-Language: en-US
From: Balbir Singh <balbirs@nvidia.com>
In-Reply-To: <20261215112109.2101048-3-bradley.morgan@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ME3P282CA0137.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:220:1c4::16) To CH3PR12MB9730.namprd12.prod.outlook.com
 (2603:10b6:610:253::9)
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
X-MS-TrafficTypeDiagnostic: CH3PR12MB9730:EE_|IA1PR12MB7567:EE_
X-MS-Office365-Filtering-Correlation-Id: e6bd08c7-833e-441e-1f91-08df5b57a403
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|18002099003|22082099003|10067099003|261009223027099003|261021123027099003|261102123227099003|261026140227099003|261022105027099003|261026121527099003|261021121427099003|261022075727099003|261028144727099003|6133799003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	A5fvpAXytx8CV23LUPDoxEGfHVoGttdwbmDmiQsO5vr1UrJwrdzGWilMa9AK16jYbqzUSHPSRbjJR+mSim4pzJQkIQT9UelT8UUEOOcOa/PpoxhhlddBRHnnT0WcBW2iFoLQ0ug4L/LDT/iQl5wOEgvbAeGDsmVy81N6YguXfc9p6HWGK8KerTt5FML8ChHX/TahIU2cyMcWDPN90ebnRbUHtWMUMnAPieMQTCw0qZshirfUicBGd1ygKvAT81ZUij4nALbQSyqdPkTvMYu1FT0RXHUm/O8NBvsNImRXNjDhq2ZrBi0KOiog9nhHWwC7pSMowFPzv5mD3boisPr4WJQRkjSibNwf3WK77i9DhldhxojTmvEeLpXiSETPU8cqGMdlNcVQ683lT5jpaNSCJnSdO8RGGN/aP7TyvoW1a9+pteCZ1NwZB7fUB0Qi81Wr3BZT5reX+FSCVo4fT+B4wCOElpxQNbfFVHvv4n05OxTp/Zngm6ghDvRen8tWgRmLCiekqYMThEbapgpGuZCOSLPB8OhrW93oeWOgcAGlnr0BJxaUfQCdvSVcjrCBmTX8aFP+GPLgwiwE0TCyePxssInm1SPUDDqJF8KUAgBVMtjzFWD2phQTzXytgjtZE795CYTT2wjjQGZeGocaq9oEIrYFeyIU3O8Mvi/PQDZLXsE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR12MB9730.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(18002099003)(22082099003)(10067099003)(261009223027099003)(261021123027099003)(261102123227099003)(261026140227099003)(261022105027099003)(261026121527099003)(261021121427099003)(261022075727099003)(261028144727099003)(6133799003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OXM0SGJLQkZ4RHZkUnJpbnJaU01nWUR4ZUhSak05enlkZ3NMcy94VG1Vd3pY?=
 =?utf-8?B?T1ZzRDJVeHNYYVhuT21NODdiSlV1VFBhWTl3ZGx6YTZiemxHY3ZNMlZSd1pZ?=
 =?utf-8?B?RVRPWUVobGxMZlZlTjlYMUZQZTZaRzc1dzFHK2pYWFJHK0t5aEk4eCt3dXcr?=
 =?utf-8?B?azd0WStERUVWcGZKREZHYjNVamlHNHZHdDM1OWZLU0xVcDlRaENmUitUT0NU?=
 =?utf-8?B?SlZIOThEMGtGdWxybFZLR2VObkZ0dmw3Y1BuS2t0c2NXV1MwTklWSVlEajgx?=
 =?utf-8?B?ck92QUlUOW55eW1JbDVCbFNheng2MTltS0JVMDRndytJVmIrVmR1NW91elo2?=
 =?utf-8?B?WWc1cUZ5U1NJU3BVRjNuNWt4a3JBbUVYSGk2ZlhFQ1VITSsyWVdWM0FwZU5q?=
 =?utf-8?B?ZmM5ejNqbmVtM1NEOTYraEdCT3hIY0NvSE9pOUU4K3B0RXE2bXU4bURGUGVk?=
 =?utf-8?B?cnBlRXRhTVFvUlF4S1dzeHlsTjloR2lUeUNCRDhKb0RYeWY0QkJBNUp5T3c1?=
 =?utf-8?B?aG90djNtNkF0M2phWHRzUjlzWmNYUEsrbE1ZUXhwS0pMMS9ubm1iK1JSZmww?=
 =?utf-8?B?T0VNb1o2dS9IbVU3YjM5eDFRQVQ4NzByZXk5VS84cDRISStEWnJDTkI2WHhF?=
 =?utf-8?B?dFZVUDlTa3dSOHFRN2N3aTlhWGpUTWZ6RDhxQ2FnYWFFcmxkeG9IbUxBVUs4?=
 =?utf-8?B?RStBbjBreWs3Y0VRQ2RwM290SnJoeENVVEYzakZNclVXS1UrVXlUSUk2YXUv?=
 =?utf-8?B?VUtCTW5zL1hzNWhzQ3MvV1dlOFN4K1dFTmVCcHVxdjNSNnpUQ2g3SjI3cHIx?=
 =?utf-8?B?WDM5VVJ1SHUzQVZJTWpPSllibkRZZ0NhV3U5MGR6aXBQeVRIZXNQdUNVSW1Q?=
 =?utf-8?B?RzU4Tm40YlpxdXJWUkM0ODRLNk9wZWJmZlVYMzMxUFlROVlTdXEydkpjVXY0?=
 =?utf-8?B?TlVzOWpQVXNCZy9wcHhibFFoM3BaTDYxaFFqR29waTc4WFRBSXkwRVVuelFW?=
 =?utf-8?B?K25CQjdIK1ZYYnVvSG1YZ21QNEhLMk1wMzlIYmdJU2pFMFgyUGRoTE5oRGgr?=
 =?utf-8?B?aGJINlZYaVA5MEZoQjgzV1lMTnhhWngySkN6OC80bUNCdkZkd2VYTkZ0SHBQ?=
 =?utf-8?B?K0VFQndHaE1vampvL3gzbWJKd0ZqeTU3UU12TThvVFJETXF0Nk10TFZ4cDJL?=
 =?utf-8?B?ZlZ1MUtpcHh1eTQzajhUQ1pVNHc0dEJINVRDQU9VWGt5MS9hS2VHL1hKeWtD?=
 =?utf-8?B?YXI3N29nQzNQdFphV0t0ZTJnWGtyNGUwelFOR3orQVl2SCtTMytaVm1scDNH?=
 =?utf-8?B?ZjhQSlJ5bnJYbVI4Z0lHY0x4Wng0eEZiZmc1VS93dWVDQ2Z1YVh1UEN6dm03?=
 =?utf-8?B?anNVN2kwUW8yZzEzRHZ0c01Nc0pSQWxsRnAwV0ZGUGtFenRlbW9LZXBjMCtE?=
 =?utf-8?B?aytpdXNzNjdhcGZZeHFNdnBBcnV1TnhWdUI2SnlwNUt2WTRENk1rODg1MVlH?=
 =?utf-8?B?ejhKRk5YUGI3REFxbm84TlVpWjNDLzRiZUIxdC9pUFh6YVAyTzVkdFZhSFp6?=
 =?utf-8?B?azFBQjBFdzAvZ2VXYlRCWjJyWFo1Tk15SDFNYzFoVDdKdHRzSlVmamxpMWN2?=
 =?utf-8?B?NmRDVnFwWU5uWmFET2lUQmZTR3NHQ1VVOWNDTXZ1WnBFL3NGVm1YZmh5eGo2?=
 =?utf-8?B?UHhqMHZtTVNnam5wWHJvb2ZUcGxhUUE4dFZhQ2J6ZXk4Sk1qVWVXMHpGWjFv?=
 =?utf-8?B?Z0tHa3BmZ3ZlNmFJOE5raUxxSWQ5S1VtbU1XQmVFQWdRbCtzUHh5NVhSSWdH?=
 =?utf-8?B?U21VQVhSUkFOblUxd3ZYVGtCRStRQ2c1YWRPZVREMUZDWGJyVjBsdWlqdWtn?=
 =?utf-8?B?M0hvSlIwRmFScmRnU2xtZTFaN3FvcGd4T2d1OUEya21yTmRYWWViRFNDdmpm?=
 =?utf-8?B?bGhyWE90ZEpiS0pCRkJ5RWFaL2RHZC9mSDdkbUlndnFjZlZGUEwvOEJIbTZk?=
 =?utf-8?B?b0pQK1FNT0VQQkY4eC9XWnpoK1ozSkhuUEVNS2JGQmRzdDhmbkRTMkJCTTVy?=
 =?utf-8?B?b285RFpvQzJFQjRHYWQ4d2Q1RU5RTFNLamU2Nm9GMzNjazhOUFZXRFVrdytD?=
 =?utf-8?B?M2RiRGdHRy9ESTJ6aXNYU0lLbFBKcVUzM0hBMHRtN3k1dDJTTlhxaklvOHM3?=
 =?utf-8?B?RUt4V2VFQTJwYVVYbVIyaGpqQ3BjWWNwbVM3WHprM0RyVVYwUjdVc2VnMXlq?=
 =?utf-8?B?eEZhRllhNGp3TFRYd1JBV0FCUUp4dXZlNzVpY2hhcWdQMStycjAxU3BxOEpD?=
 =?utf-8?B?NFpFRUE0T2ZPbGoxSnFoVE1MUkJOamhlVnhwalZISHBTN2Z6NDNMdz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e6bd08c7-833e-441e-1f91-08df5b57a403
X-MS-Exchange-CrossTenant-AuthSource: CH3PR12MB9730.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 09:33:28.3025
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wU/LQUHaO4Sf4W9L5nVy3x4AIeqdh3b81ZGEGsB2Z5g1qFIvacC7BlzB3YCel3BQRnuNWfZTG/5X1iiTbQuHpw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB7567

On 12/15/26 10:21 PM, Bradley Morgan wrote:
> The TGID record is still thin. tgid_stats_add_task() only
> accumulates delay accounting plus ac_etime, ac_utime, ac_stime,
> nvcsw and nivcsw, and everything else in the record stays zero.
> Thomas has to count every thread himself to get the rest, which
> is the exact overhead he wanted rid of.
> 
> You cant just call bacct_add_tsk() and xacct_add_tsk() here, they
> assign instead of adding, and bacct sets per task identity fields
> that make no sense summed across a group. So this adds an accumulate
> version of the extended accounting in tsacct.c, xacct_add_tgid_tsk(),
> and does the rest in tgid_stats_add_task() itself.
> 
> Sums across the group, ac_minflt, ac_majflt, the scaled times,
> coremem, virtmem and the read and write stats. Max, not sum, for
> hiwater_rss and hiwater_vm, a sum would be nonsense. Group walltime
> in ac_tgetime, set from the group leader, not summed. Well, the
> counter bit is a edge case within itself, dead threads counted once
> at exit, live threads counted on each query, the live scan is never
> written back so a thread is never counted twice..
> 
> Hiwater and exe are sampled once per group, outside the siglock.
> Yiyang pointed out every thread shares one mm, so reading it per
> thread just bounces mm_users for the same numbers, and sashiko
> flagged get_task_mm() and get_task_exe_file() taking alloc_lock
> under siglock with IRQs off, mmput() can sleep in there. So the
> query path picks one live thread under the sighand lock, drops
> the lock, then samples that thread. The exit path samples the
> exiting thread before taking siglock, taskstats runs before
> exit_mm() so the mm is still there. A failed sample leaves the
> stored exe alone instead of clobbering it with zeroes when the
> leader is already going away.
> 
> Link: https://lkml.indiana.edu/2603.3/10973.html
> Link: https://lkml.indiana.edu/2603.3/13249.html
> Signed-off-by: Bradley Morgan <bradley.morgan@linux.dev>
> ---
>  include/linux/tsacct_kern.h |  3 ++
>  kernel/taskstats.c          | 92 ++++++++++++++++++++++++++++++++++++-
>  kernel/tsacct.c             | 23 ++++++++++
>  3 files changed, 116 insertions(+), 2 deletions(-)
> 
> diff --git a/include/linux/tsacct_kern.h b/include/linux/tsacct_kern.h
> index d8ddce26e..01f06f331 100644
> --- a/include/linux/tsacct_kern.h
> +++ b/include/linux/tsacct_kern.h
> @@ -23,12 +23,15 @@ static inline void bacct_add_tsk(struct user_namespace *user_ns,
>  
>  #ifdef CONFIG_TASK_XACCT
>  extern void xacct_add_tsk(struct taskstats *stats, struct task_struct *p);
> +extern void xacct_add_tgid_tsk(struct taskstats *stats, struct task_struct *p);
>  extern void acct_update_integrals(struct task_struct *tsk);
>  extern void acct_account_cputime(struct task_struct *tsk);
>  extern void acct_clear_integrals(struct task_struct *tsk);
>  #else
>  static inline void xacct_add_tsk(struct taskstats *stats, struct task_struct *p)
>  {}
> +static inline void xacct_add_tgid_tsk(struct taskstats *stats, struct task_struct *p)
> +{}
>  static inline void acct_update_integrals(struct task_struct *tsk)
>  {}
>  static inline void acct_account_cputime(struct task_struct *tsk)
> diff --git a/kernel/taskstats.c b/kernel/taskstats.c
> index bf517788b..a5d5e88b8 100644
> --- a/kernel/taskstats.c
> +++ b/kernel/taskstats.c
> @@ -22,6 +22,8 @@
>  #include <net/genetlink.h>
>  #include <linux/atomic.h>
>  #include <linux/sched/cputime.h>
> +#include <linux/sched/mm.h>
> +#include <linux/mm.h>
>  
>  /*
>   * Maximum length of a cpumask that can be specified in
> @@ -212,7 +214,7 @@ static int fill_stats_for_pid(pid_t pid, struct taskstats *stats)
>  static void tgid_stats_add_task(struct taskstats *stats,
>  				struct task_struct *tsk, u64 now_ns)
>  {
> -	u64 delta, utime, stime;
> +	u64 delta, utime, stime, utimescaled, stimescaled;
>  
>  	/*
>  	 * Each accounting subsystem calls its functions here to
> @@ -228,17 +230,88 @@ static void tgid_stats_add_task(struct taskstats *stats,
>  	do_div(delta, NSEC_PER_USEC);
>  	stats->ac_etime += delta;
>  
> +	/* group walltime, same for every thread, set not summed */
> +	delta = now_ns - tsk->group_leader->start_time;
> +	do_div(delta, NSEC_PER_USEC);
> +	stats->ac_tgetime = delta;
> +
>  	task_cputime(tsk, &utime, &stime);
>  	stats->ac_utime += div_u64(utime, NSEC_PER_USEC);
>  	stats->ac_stime += div_u64(stime, NSEC_PER_USEC);
>  
> +	task_cputime_scaled(tsk, &utimescaled, &stimescaled);
> +	stats->ac_utimescaled += div_u64(utimescaled, NSEC_PER_USEC);
> +	stats->ac_stimescaled += div_u64(stimescaled, NSEC_PER_USEC);
> +
>  	stats->nvcsw += tsk->nvcsw;
>  	stats->nivcsw += tsk->nivcsw;
> +
> +	stats->ac_minflt += tsk->min_flt;
> +	stats->ac_majflt += tsk->maj_flt;
> +
> +	/* total tasks over the group lifetime, one per thread */
> +	stats->ac_tgid_tasks++;
> +
> +	/* extended accounting, summed, hiwater sampled once outside */
> +	xacct_add_tgid_tsk(stats, tsk);
> +}
> +
> +struct tgid_mm_sample {
> +	u64 hiwater_rss;
> +	u64 hiwater_vm;
> +	u64 exe_dev;
> +	u64 exe_inode;
> +	bool have_mm;
> +	bool have_exe;
> +};
> +
> +/* Every thread shares one mm, sample it once, no siglock held. */
> +static void sample_tgid_mm(struct task_struct *tsk,
> +			   struct tgid_mm_sample *sample)
> +{
> +	struct file *exe_file;
> +	struct mm_struct *mm;
> +
> +	memset(sample, 0, sizeof(*sample));
> +	mm = get_task_mm(tsk);
> +	if (mm) {
> +		sample->hiwater_rss =
> +			get_mm_hiwater_rss(mm) * PAGE_SIZE / 1024;
> +		sample->hiwater_vm =
> +			get_mm_hiwater_vm(mm) * PAGE_SIZE / 1024;
> +		sample->have_mm = true;
> +		mmput(mm);
> +	}
> +	exe_file = get_task_exe_file(tsk);
> +	if (exe_file) {
> +		sample->exe_dev =
> +			huge_encode_dev(exe_file->f_inode->i_sb->s_dev);
> +		sample->exe_inode = exe_file->f_inode->i_ino;
> +		sample->have_exe = true;
> +		fput(exe_file);
> +	}
> +}
> +
> +/* A failed sample leaves the stored values alone, no clobber. */
> +static void apply_tgid_mm_sample(struct taskstats *stats,
> +				 const struct tgid_mm_sample *sample)
> +{
> +	if (sample->have_mm) {
> +		if (sample->hiwater_rss > stats->hiwater_rss)
> +			stats->hiwater_rss = sample->hiwater_rss;
> +		if (sample->hiwater_vm > stats->hiwater_vm)
> +			stats->hiwater_vm = sample->hiwater_vm;
> +	}
> +	if (sample->have_exe) {
> +		stats->ac_exe_dev = sample->exe_dev;
> +		stats->ac_exe_inode = sample->exe_inode;
> +	}
>  }
>  
>  static int fill_stats_for_tgid(pid_t tgid, struct taskstats *stats)
>  {
> -	struct task_struct *tsk, *first;
> +	struct task_struct *tsk, *first, *live = NULL;
> +	struct tgid_mm_sample sample;
>  	unsigned long flags;
>  	int rc = -ESRCH;
>  	u64 now_ns;
> @@ -263,10 +336,19 @@ static int fill_stats_for_tgid(pid_t tgid, struct taskstats *stats)
>  		if (tsk->exit_state)
>  			continue;
>  
> +		if (!live) {
> +			get_task_struct(tsk);
> +			live = tsk;
> +		}
>  		tgid_stats_add_task(stats, tsk, now_ns);
>  	}
>  
>  	unlock_task_sighand(first, &flags);
> +	if (live) {
> +		sample_tgid_mm(live, &sample);
> +		apply_tgid_mm_sample(stats, &sample);
> +		put_task_struct(live);
> +	}
>  	rc = 0;
>  out:
>  	rcu_read_unlock();
> @@ -281,15 +363,21 @@ static int fill_stats_for_tgid(pid_t tgid, struct taskstats *stats)
>  
>  static void fill_tgid_exit(struct task_struct *tsk)
>  {
> +	struct tgid_mm_sample sample;
>  	unsigned long flags;
>  	u64 now_ns;
>  
> +	if (!READ_ONCE(tsk->signal->stats))
> +		return;
> +
> +	sample_tgid_mm(tsk, &sample);
>  	spin_lock_irqsave(&tsk->sighand->siglock, flags);
>  	if (!tsk->signal->stats)
>  		goto ret;
>  
>  	now_ns = ktime_get_ns();
>  	tgid_stats_add_task(tsk->signal->stats, tsk, now_ns);
> +	apply_tgid_mm_sample(tsk->signal->stats, &sample);
>  ret:
>  	spin_unlock_irqrestore(&tsk->sighand->siglock, flags);
>  	return;
> diff --git a/kernel/tsacct.c b/kernel/tsacct.c
> index 48320684c..8b8c4fac1 100644
> --- a/kernel/tsacct.c
> +++ b/kernel/tsacct.c
> @@ -119,6 +119,29 @@ void xacct_add_tsk(struct taskstats *stats, struct task_struct *p)
>  	stats->cancelled_write_bytes = 0;
>  #endif
>  }
> +
> +/* Same math as xacct_add_tsk(), summed. Hiwater is sampled once. */
> +void xacct_add_tgid_tsk(struct taskstats *stats, struct task_struct *p)
> +{
> +	u64 coremem, virtmem;
> +
> +	/* convert pages-nsec/1024 to Mbyte-usec, see __acct_update_integrals */
> +	coremem = p->acct_rss_mem1 * PAGE_SIZE;
> +	do_div(coremem, 1000 * KB);
> +	stats->coremem += coremem;
> +	virtmem = p->acct_vm_mem1 * PAGE_SIZE;
> +	do_div(virtmem, 1000 * KB);
> +	stats->virtmem += virtmem;
> +	stats->read_char += p->ioac.rchar & KB_MASK;
> +	stats->write_char += p->ioac.wchar & KB_MASK;
> +	stats->read_syscalls += p->ioac.syscr & KB_MASK;
> +	stats->write_syscalls += p->ioac.syscw & KB_MASK;
> +#ifdef CONFIG_TASK_IO_ACCOUNTING
> +	stats->read_bytes += p->ioac.read_bytes & KB_MASK;
> +	stats->write_bytes += p->ioac.write_bytes & KB_MASK;
> +	stats->cancelled_write_bytes += p->ioac.cancelled_write_bytes & KB_MASK;
> +#endif
> +}
>  #undef KB
>  #undef MB
>  

Acked-by: Balbir Singh <balbirs@nvidia.com>

