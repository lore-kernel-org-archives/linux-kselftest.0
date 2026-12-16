Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797390599;
	b=yEjdotmxUplfBYlmBt4nfXSkFqTsiTkDWlmKcBsgJdoAS6T8S7v3xlPBee0gQ3KJ9z42
	 PEpYhS9Dtv+LEFcBl5n4WOD1hm8rZf9R3OJEpxVUqQUcbXnGYpFfJQC6Exn7vWYmiMqmM
	 OiT7bweFSLznoFI5x0gFiwQPvLMbblsjPj9tzRI11Rhwtn6XSR9cwSrvBBQ+ftocEJNZP
	 KkLPDndJdo8/TnzI6J+6b3IQQt/rCiQpNrEAkLmPlKSvUjBDk47yZyXEeGw73rBM9a8tR
	 PUiNq3cAr/BzPhl+S0LgQwm20mi5gqiRZOImGWBnAyFWNPjaCT4RFEclCsafvPeNIhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797390599;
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
	bh=aW6l9xmTRS8gUpSjMEhTMmb7aycAWlogQOQIXy9XBAg=;
	b=qIkRdrdf7BXkmYPE4A9BgyL1iDM6XHN239e7YPJqpplQVEzYmYg/sSdJvOO/Acl+WpF0
	 h0MzKLPCGE9wYoF7gXxPnJa0KYw/CDMU7MdyeyHXpC2ki8pAYHKPy+TIfR4bsE+/5reUn
	 6HOMaW0t3nZsrDCybu8w4EMuDEHh4D/jrSuTeFnWOXvZP46AhNOCVWfd20FF6cEVVxh9r
	 jVOYnOiZqwFD0I9eW+u5sAYDd+36eHe68rU1dk5FvsF7N3C0pYacubGjUjxDZKyLWTg7t
	 MmDI3DmcmO6PZOGe4x+1SzyrURf+DYau5vGveUC+uqs8hVNIXvpxiul9KlDHljvqSCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hIbS7TjK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.57
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010057.outbound.protection.outlook.com [52.101.201.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5601606A337;
	Wed, 16 Dec 2026 03:09:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5601606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hIbS7TjK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=axJ4u2LqosAJiL3p41HKckEYi06JbWr9SyCepW28cnsimMHOF3CqJ0uCGXEtN5rTpa4mtUsbvD5UnudC/Unr+OlfrmHOFt++jsqgdFxd5jDsp7z+Z9z5KLGnV3du3YU8/ZEg9fU1HgXw9se6qcNW4incLRchBzK2rxR2EPFkpo6kH5PvF6T7+40Q3p5ABmoj94voA8BizSy2Ph44lSNBIcg4zmmXNyadMTNW55x4/okKRugN4S09Z6hGcDuRd4GgSPQrfupFG3X/lBE9TG5N1etiszAiS002XC1yY2kNTFqcRRtxTrbTlVJahasXQwK7j699UKdOga60gw9awInqMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aW6l9xmTRS8gUpSjMEhTMmb7aycAWlogQOQIXy9XBAg=;
 b=qm6B0LjAN3XGmqmuHyykNUNQmjCHFycU/wAt0UE0WEkkvAWTmHlAkFou0HFtrepNweYNFIVza4O4ETg0zs9iPBmaRTEl3iFKkx4HJ5hYoKwjS856IPI1EQUF3raIIh9pyotFQa4lmYhasiLv/WQgnLRcskWQx3htGUtBoS03yL2TeaYb0tnMX9MmeFshjvU5cOKJ9sZx2xfrri1yTgD9OzqeMQ3+EHnvgc3ASuDvb64rseEvIlZPRtso52N3tBXAeG24sogmLvSJ50emcWF++P15ltRXuCrpCKhstB6vgyYyFKInorisHonJY1nkF6HsEQHJlsAzE40L8GdrDaF7gw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aW6l9xmTRS8gUpSjMEhTMmb7aycAWlogQOQIXy9XBAg=;
 b=hIbS7TjKxZV/CariozwfDbr7zgCoWCMgvmkBVTsww55f5CaV7dzDoJmqLihH8R3RJrAv1FHdD99YQDSuRp1WvM4bMKbZ8fIqrdd2H5JkdfxjcvxywvJUFT8C5IbvZ55qB257+9QHJ57EuzRUZ4DXvBDQvHqqttSq3jh02Ydzo2pmhCBfMWygstTDrTIbIGA0S3ORkFeMZUT5UP+l5OYPuc37WPzhSgNlN0f4oXyZFFaMvopgUz3TFQwi6HVqDR9V9qgCUiTjgtxnOFU4BGfvph1Z2xh4LmQ+mb43dotccGRUiys9KOqIfZTCjUyI1TpbLT10adUxBzYSEtHtSAvEOA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CH3PR12MB9730.namprd12.prod.outlook.com (2603:10b6:610:253::9)
 by MN0PR12MB5860.namprd12.prod.outlook.com (2603:10b6:208:37b::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 03:09:53 +0000
Received: from CH3PR12MB9730.namprd12.prod.outlook.com
 ([fe80::843d:c1f0:b2ed:4128]) by CH3PR12MB9730.namprd12.prod.outlook.com
 ([fe80::843d:c1f0:b2ed:4128%3]) with mapi id 15.21.0688.015; Wed, 16 Dec 2026
 03:09:53 +0000
Message-ID: <d23840ab-2eae-44fa-bcad-d4a27032c719@nvidia.com>
Date: Wed, 16 Dec 2026 14:09:41 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v2 1/3] taskstats: add TGID lifetime task counter,
 version 18
To: Bradley Morgan <bradley.morgan@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org, Balbir Singh <bsingharora@gmail.com>,
 Oleg Nesterov <oleg@redhat.com>, Yiyang Chen <cyyzero16@gmail.com>,
 "Dr . Thomas Orgis" <thomas.orgis@uni-hamburg.de>,
 Shuah Khan <shuah@kernel.org>
References: <20261215112109.2101048-1-bradley.morgan@linux.dev>
 <20261215112109.2101048-2-bradley.morgan@linux.dev>
Content-Language: en-US
From: Balbir Singh <balbirs@nvidia.com>
In-Reply-To: <20261215112109.2101048-2-bradley.morgan@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MEVP282CA0043.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:220:206::7) To CH3PR12MB9730.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CH3PR12MB9730:EE_|MN0PR12MB5860:EE_
X-MS-Office365-Filtering-Correlation-Id: 987a04c9-e1be-4eef-8312-08df5b220e39
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|56012099006|11063799006|5023799004|4143699003|6133799003|22082099003|18002099003|261028144727099003|261026140227099003|261022075727099003|261026121527099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	7NYWwNxmc1V7/M1V9dnLY+6Zm+cVUSU6Uat59zV0Ewuiq7PeMZSWhKvGMWuEx76rH3kwxkQqjMmCZXHPuD9ENVLWSdReq4FiiXePpBqDqOnlofZVjlcSgJp3tuZ/rp3Mb8JvBLkg9B/mobRzaVKGgApEzJLMhPs6R6YIRFSOO3ot8O418fq+LiDA7v+VQd4H4onlIVzjRG0M92q4OvOQuvojQ7mSyOV2nTm674hatLxbWaXVhjHBp9PAVq7IESwMXD2QeC54r3s3azOVhhTsudXXe368r83ktDNIwObdCzlCFQ6w5ZMYFfbIusSxTlRvVtZwetmISbvwt27w9c5XxJWqkzXeadfhQgBPbhI7P3d+alGVLmjNMy8Jc6/Lv1EO6cdsHByrE32b0qma0I7XwPP2oPK5tUDGwWRIOfJnNMl1pOUohWtz+nMq1PICmq4rB3pjALq1sdjp2aVR6OScSHPynVN9MhC2jREl9SvATYheqTW3Fja677pANdtZtoOpvpdCTwYdU7Ulp0LeDHJ18vpyolF5E0lpkdFRc0lRea2+qOmm3aLiSbE82mej9t1xWABNDQQdJHa4UlPKK+DoAHwygVENMBrTHu86wRiYZMTcBPKunBrmPY0BXpsOgL/Lm1m/lf9Pgvsqq+mhEqk9L9OjIkvxkStIFnVCjwqTcEI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR12MB9730.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(56012099006)(11063799006)(5023799004)(4143699003)(6133799003)(22082099003)(18002099003)(261028144727099003)(261026140227099003)(261022075727099003)(261026121527099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QUxhOXBEL3dXNStTYVAvYWkvVEJPTElNY1RDUXpIQXBQSWg3bkdCSURLSDA2?=
 =?utf-8?B?ZERDeXJ6T1NiS0xMYnlWd3JQak5UaVFtbjFydHgxc1BnUlhEdTA4SzJxQmps?=
 =?utf-8?B?ZTVCOXNQWXcvTno0N0xvTVpuZGhaT1FaNjg5RDZxbUNVOXh6QjFDcHFlTHZC?=
 =?utf-8?B?YjIzSlJiczU5bE81c09QaWpzdUxkK045YmlRTFF3dUYzcVJsQUkraTQxNzBQ?=
 =?utf-8?B?SDRwVzhBb2pILzdENE9jcE53RzhNYkgwK2RGekRJTHRTaEY2aU5XYnVlZDAy?=
 =?utf-8?B?NlpPN2lycDlGTytVZ2kzZGswNWNFSFk2UHdvY0MwYVgxNzN4bkpuOVhCUThY?=
 =?utf-8?B?Q3RUSnpMNWRkenFpY2xDZEdOemd2bW96K203RkxlcEk0bUlYQVdYb3lRZDFv?=
 =?utf-8?B?UEdGMk0zUzkyRHU3YlkxKzVpQ1VsdG9HYmw1TWx3RXpjTlI2SkJUemJOZ0FE?=
 =?utf-8?B?dGo5eS9lQ04rdUswMVYvTHl2M3M4OEFFTytqMEFIdHEzWWtKclVydGUxamYz?=
 =?utf-8?B?SVV2dUJlR3pkemk4R0xSK3UwY3Z4a0FrdXdNZHluZi9jWkwwTndWVCtGRXZZ?=
 =?utf-8?B?TXozOC9DWnZTVEtKY1NtTUlkVG5BS1M2RkxFb3FXRVU0SjFKVFoxRVV2bVJh?=
 =?utf-8?B?Z0Y4M3Jpd2xIOWRkc0JQRmk1YmMvMGZGck1yeGVLWkhBMWZLOWlYdzg1RUgr?=
 =?utf-8?B?emVjejRWVmIyY1ZIZ3NUeG5ya1BZcHM0ejhKZDVHaVJWaEZlYlZ6QVVaUzVK?=
 =?utf-8?B?ZFlmalNndCsranExTEdJbG1JUUJSVHRNZlg4UzVqU0VaWnZIUXhoUjBodk5s?=
 =?utf-8?B?WkNOcEhWaUoyY3dPS0Q1RjNLZ3FydlRCb0ZvK1BXUXRHazY0QUlUaXBGdlRw?=
 =?utf-8?B?MXhma2IvTDI4NkswSXgrQ1JkN0U3OW4zSFhCUStncEdWemZtRVU4WlZpM0ky?=
 =?utf-8?B?bTBZTnl3QVZFQ1RyTGJ5UExRZlhSVUt2S2ZaVW0wTTZWR09JcVkwNnJnVXBa?=
 =?utf-8?B?bjhIZkttSlExTWdpOTNZZ2x6K0xwNytpL3k0U3hXdHU0cjVmR0hCcTRKWnJm?=
 =?utf-8?B?Nk9LY2MxTU1Hc0E0Z2VkV2FEQUtzSTBBQzZldFZMelAwL0dBenQxUDY1ZFYv?=
 =?utf-8?B?ZlBaVWtrUFQ5Y09SWHQ2Z01GRnkrTktBalBrRjF3RmZYRVBHV0RQZ2RjN21V?=
 =?utf-8?B?Rko1aXRkRUFJbWd5WS8vMGpJSWQwMkcyWDFKYTlyWUZsS2ZrNjM2UlNkbWR5?=
 =?utf-8?B?M20vN1ZLVHhjQ05zNWN0dXp0MzR4NDQxTnVvOUtmWTQ4SWpiUU9tWDd5ZzNx?=
 =?utf-8?B?Qy9EMGlSZk8wb0dKOU9iZU1PVXdIdm91R25uRUNkdlZnUk1nbHBMME9CWEUx?=
 =?utf-8?B?WlVseVF1OEt0NGl2UzQzNDVlWnR6WVIvZ0VtU0JERkprR3dVeHdFVmZHWTc1?=
 =?utf-8?B?U3NFOGhJZVlwSzRIVkdFMEJxMzNPQy9HR3RleWluVTNNTkl2VE96L3FIZ2d1?=
 =?utf-8?B?VG44anROQW1xTldJRkRwa0lhTTg4RDBTQjBIbC9UaHUwUXBmbzBoRitNR2tS?=
 =?utf-8?B?SzRJb2Z1Y29KZVRJL3NhV3dNMEpBMEpmdGJnZDJWQklESkNmSmU4SlZXdGVH?=
 =?utf-8?B?OERZVmp4T0xaTlR4UVZabUlTV2l0OW00dzQ5MEtJV2Z3bDZZR2MxbGY5cWpv?=
 =?utf-8?B?U001ajJJckI0MXpxM2t0SC9kM3JOMzR1MkpqanJqREFnWUhPNW5rTUlhVjF5?=
 =?utf-8?B?NzZCL25STjI1RjFqeXJlYll6ejBSaGZNUmxwMWFoR2FJU2plcGtEK2JHNDV3?=
 =?utf-8?B?cE1JVjZrQUpBNzA4RjZjSXJ4eVRUMyt5L2tZKy8xV25qWXdKS1ExQ1JYVDVi?=
 =?utf-8?B?cHRkMHlJb1R4U1BPQ3pLZUVQOVQ5ME9rSjlReGxHaG01TWJ0dFlpSktPWnFO?=
 =?utf-8?B?eU5kcG1keWR3N2txNi8wdmtQdmxpTjdJaEV6bi9KUUtXR28vNzg5bm0rZllS?=
 =?utf-8?B?VGtBSC96M2pYZEhpTXNUMC9ycEw0V3FLa0plOE8zT0xGL2JTOENJSmxQb284?=
 =?utf-8?B?Z0hnaHhmUlkvMVhEeC9mQlR4ZXNhK01RUWV6emV4ZUNDeE9nQ0ZSSUEwcGl4?=
 =?utf-8?B?bmV5VWlWREN1c3VsN2tuV2w5bVhEWHNNNEFjTFQ2YWZNdDR1UEhJOTB2R0RS?=
 =?utf-8?B?NnNYTXB2dDRRclFFMjhjNmYrR3BIQ2NIUG1sS2xCc2o1VktFK0c5c2oza0lV?=
 =?utf-8?B?TDNFQ0U1ZDI2SE5Sb3dVcDc0Z0p3YlBGcmV4V0dyQVVDSUhubGlGeGx6QVJl?=
 =?utf-8?B?dHA1ZGhabzFQY2RFRGd3Vmw5eHhvalF0d0w1eCtrTHg5cVJHZlF5QT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 987a04c9-e1be-4eef-8312-08df5b220e39
X-MS-Exchange-CrossTenant-AuthSource: CH3PR12MB9730.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 03:09:53.6712
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1YL38MpYKAil4yL40PPxSHKuaxnNSLJxBe6phcCCA9gYcDtcQ+XaKBjKto25EQSiAUtSECmWBQhOKB4ciKuCUg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB5860

On 12/15/26 10:21 PM, Bradley Morgan wrote:
> Thomas asked for a counter for total tasks over the group
> lifetime, so he can get tasks per process from a TGID exit dataset
> alone instead of counting every thread himself. There is no such
> field right now. TASKSTATS_VERSION is 17 and the TGID record has
> nothing that says how many threads a group ever had, e.g, some
> counter you could read on exit and be done with it.
> 
> Add __u64 ac_tgid_tasks at the end of struct taskstats and bump
> TASKSTATS_VERSION to 18. It goes at the end, per the rules in the
> header comment, so old user space keeps working. The tools copy
> of the header is identical to the kernel one, so it gets the same
> change.
> 
> This patch adds the field only. Nothing fills it in yet, that is
> the next patch.
> 
> Link: https://lkml.indiana.edu/2603.3/10973.html
> Signed-off-by: Bradley Morgan <bradley.morgan@linux.dev>
> ---
>  include/uapi/linux/taskstats.h       | 5 ++++-
>  tools/include/uapi/linux/taskstats.h | 5 ++++-
>  2 files changed, 8 insertions(+), 2 deletions(-)
> 
> diff --git a/include/uapi/linux/taskstats.h b/include/uapi/linux/taskstats.h
> index 3ae25f3ce..97c343598 100644
> --- a/include/uapi/linux/taskstats.h
> +++ b/include/uapi/linux/taskstats.h
> @@ -35,7 +35,7 @@
>   */
>  
>  
> -#define TASKSTATS_VERSION	17
> +#define TASKSTATS_VERSION	18
>  #define TS_COMM_LEN		32	/* should be >= TASK_COMM_LEN
>  					 * in linux/sched.h */
>  
> @@ -241,6 +241,9 @@ struct taskstats {
>  	struct __kernel_timespec compact_delay_max_ts;
>  	struct __kernel_timespec wpcopy_delay_max_ts;
>  	struct __kernel_timespec irq_delay_max_ts;
> +
> +	/* v18: total tasks over the group lifetime */
> +	__u64	ac_tgid_tasks;	/* total tasks ever in the thread group */
>  };
>  
>  
> diff --git a/tools/include/uapi/linux/taskstats.h b/tools/include/uapi/linux/taskstats.h
> index 3ae25f3ce..97c343598 100644
> --- a/tools/include/uapi/linux/taskstats.h
> +++ b/tools/include/uapi/linux/taskstats.h
> @@ -35,7 +35,7 @@
>   */
>  
>  
> -#define TASKSTATS_VERSION	17
> +#define TASKSTATS_VERSION	18
>  #define TS_COMM_LEN		32	/* should be >= TASK_COMM_LEN
>  					 * in linux/sched.h */
>  
> @@ -241,6 +241,9 @@ struct taskstats {
>  	struct __kernel_timespec compact_delay_max_ts;
>  	struct __kernel_timespec wpcopy_delay_max_ts;
>  	struct __kernel_timespec irq_delay_max_ts;
> +
> +	/* v18: total tasks over the group lifetime */
> +	__u64	ac_tgid_tasks;	/* total tasks ever in the thread group */
>  };
>  
>  
One note on "old user space keeps working": the struct does grow by 8
bytes, so an exit notification carrying both the PID and TGID records
grows by 16. Please mention the size change in the changelog so that anyone with
a fixed-size receive buffer knows to check. Also, have we tested that old user
space, I assume it's with the sample with MAX_MSG_SIZE set to 2048?

> +
> +    /* v18: total tasks over the group lifetime */
> +    __u64    ac_tgid_tasks;    /* total tasks ever in the thread group */

Nit: the two comments say the same thing, one of them is enough.

Also, what is the use case for total tasks ever?

Acked-by: Balbir Singh <balbirs@nvidia.com>

