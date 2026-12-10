Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796870239;
	b=gM01QdOXNXLKHV8FWQTg4w2JlDYgDe1SbQ6LzE67TF9dEk0KQcK5Jmz/k1nzegWDoLzo
	 EFZoIfx99ACJ2GPDRK5vq+5NSvma4yMBQW8T5U4ZcfSm/vM3c+sq+4REBoagw7u6KXuGT
	 WD3iKCq9AYrr1lgCxz0JW0lfWRpL+6rvYZKgTgug1PqV5Emk0PYtRuVG/GZBwmIFdpDD4
	 Hj/H5hicRag8TWiCJiA248VrxQfxsSL0tyW7z5EzML2TxqRjlnJP1dqdjw1M79lIn8vmj
	 C4jpQhlfWIKbjZJdifliKUPo6pSjmrmd7SDf56GsL3uDgQ9z3E7YUT42ohbh56CfSYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870239;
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
	bh=Sie4JW4ZYjTc6laRd9V8MjEVhMTzvnCna1mMPdMbDaA=;
	b=M+QLiVezxKoHnW/WXZx4jBA3GcuCQJEaDLKbMgSW+mOMQhiVzLdjCosEnOFcIjTknKbo
	 Km3Os6BvtulMC6xIAADqaGsIbubqkugOhg5A9C+CQTwgdCLiTNSLPrkH0nQDs9LyYpmW0
	 SMCjB+B2mTLaQ8Shg9pvaVAkHfhVqNkvJXiG6eZXKY88Z8sxNo1Fp5XJ1Wn6kRdunTgVo
	 HP7iO80xTD2msrviEXTfEN2VqERflfWP1zrVrHutE1C8g72HbhXnkILmGjXAw8QJwTUqk
	 yJJXasVO+EBHYyPO2kiJEh/iFdVAmjz4fFVQh/JeVLM/0Rxv4yVjpPA1JTnDUtR/+kA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=L5u2SHRp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.21
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012021.outbound.protection.outlook.com [40.93.195.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2DC8606A31D;
	Thu, 10 Dec 2026 02:37:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2DC8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=L5u2SHRp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b6jq4Y4uc/vUl3VppDu0QhFwQ9X9a1wGjOy39yE1UOpqwUIF8khXWu0Ijpvo9hkaGDEPWw42ywif7585lMfGD4j6MFXrDE0+SK8gzqlQCvDaIgtF8zI5X9nd5kVudJsj5v4SJk/yOihj/skScNGirH1w/kIdZjraxQ7/s28g9lN1TT35aCmiWDd7S7f3zz1Yk3qawUlOsWv054Dfpi1JtheL9O5KUSZQudCGjVJjPDtOuyy5m9bMlP66Bsoge9GhGb9u+m+Ncz+EUrdFzJe1BAi6qSmKvYoVMh1oz/5+UwT7J4Z2LrtTCMQsZOI7PslgOOHz+VVzIAJWeIbegkUgtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Sie4JW4ZYjTc6laRd9V8MjEVhMTzvnCna1mMPdMbDaA=;
 b=aOydCfZTogPgUti8gVC7Lgg+GcS9/Gd+zk0BoVte3sbR676G+pwNReKULHetAJl6jTNVdK4ydg/WMYn1VMMShkQk/J74lHqTWjmd/dkH/EXW5oGVea8UBACx+gLWMT98AVc2xNvEow9JK7itD0hNdRn9ye5CyL+TJscWOO7Kqv7cn3OsNXr8z6OoYMGtqK8tBR25TRLs7VSqjL3myNAbnyEwJ5Go6O+bbEBbdTgaCH3QFLGkCM91lF6y4Ygf5hCyuFxFV+x6EZEBmDHv3n8NtoV8hvq0Ra6wanXEITe34MO6Vs7Z0ZW6klTRTg9AQ6cqNJnNCIcvqlpFtLPQ2ahXLw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Sie4JW4ZYjTc6laRd9V8MjEVhMTzvnCna1mMPdMbDaA=;
 b=L5u2SHRpfk1vkO67Ux5MKd6ihVEABfL4e41qfryPUJ490eC71lfPSI2YZiwcD+lyNGBosPmClPWQGgDGsqGlOg9MJW8d8aXsmd/NwuixRj7OazvuAfvBWyQuXRFzOJchHizlhfQa9IJLoTjXuFpx8QJ69vvdK9E0Unhj1d9kGAiKnFQYlRnOpCXv27572DDNMOu292QIvQiOIXbiY78GqOJXLtW1M7VdshwAiwqv5TKJD8RrLdM67iDbk6foDG939lPoEmWikH65RbkToDjfIqIcBDnInKotKmYs7UgCQX6AEyS9Q8CtZEtWFm4NWa/5YorBvl9LL9LBtyYBQ1ODDA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CH3PR12MB9730.namprd12.prod.outlook.com (2603:10b6:610:253::9)
 by PH7PR12MB5807.namprd12.prod.outlook.com (2603:10b6:510:1d3::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 10 Dec
 2026 02:37:15 +0000
Received: from CH3PR12MB9730.namprd12.prod.outlook.com
 ([fe80::843d:c1f0:b2ed:4128]) by CH3PR12MB9730.namprd12.prod.outlook.com
 ([fe80::843d:c1f0:b2ed:4128%4]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 02:37:15 +0000
Message-ID: <8214d1c2-7127-42fa-8c0b-4bb1a9e24b51@nvidia.com>
Date: Thu, 10 Dec 2026 13:37:07 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 0/3] taskstats: complete TGID accounting and a
 lifetime task counter, v18
To: Bradley Morgan <bradley.morgan@linux.dev>, akpm@linux-foundation.org
Cc: linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org, bsingharora@gmail.com, oleg@redhat.com,
 cyyzero16@gmail.com, thomas.orgis@uni-hamburg.de, shuah@kernel.org
References: <20261209162423.843454-1-bradley.morgan@linux.dev>
Content-Language: en-US
From: Balbir Singh <balbirs@nvidia.com>
In-Reply-To: <20261209162423.843454-1-bradley.morgan@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ME4P282CA0009.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:220:90::19) To CH3PR12MB9730.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CH3PR12MB9730:EE_|PH7PR12MB5807:EE_
X-MS-Office365-Filtering-Correlation-Id: 76c9ec1a-82cc-49a2-87d5-08df5666806b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|11063799006|6133799003|18002099003|22082099003|261009223027099003|261022105027099003|261022075727099003|261028144727099003|10067099003|261026140227099003|56012099006|261026121527099003|261021121427099003|261102123227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	8wE81E3v69sKox2QE801KkggnKqp1XfKB4NYRPQrFDcdsKSSu8vuzkDgPnh+POO0dSG1tfgwtMr69inE8zpNSOw5xNG++qKDRvuJQd7fylaGuKvTCX+mkgTxohEKTt2SdOh9bLWNraBmgCfl+XmHwBFUKUn5rzaL/qQHGmGUg0o8aQa/2924+VR4vQU3GYetv8Zq5LdEMv0dGBHvmvNdTXY1j+5h3KPEZgL1LBha+ddki59UHR5lqPUDlqfIJldYoy7N9wngpf+OA05eNBGOpwbZ+99AykZcoHd2rQjbC6/mNZNiHoAGU1kL4sBXKuSzwoRpDgfer3g1CCr7eOWEzw9CAZWMcrqciAfCNWRb0foHqV2jAPqgg/URbB4BkWtBI8I8n5Tba1rgxxiH7pnF1ARlR4SOe2NRlXqc6ht6/S4FlcZ/ySLQhrhbkVbOF8HRe1ZJBb5YN+M7ezvUaJlz5ULPU63AwDOpVBSyQQbDI+756jflUDvWI7f7VcQ05HE4A7QVX9XK3IkCRLfRp0lxqimQM7Xe5Z9NW9aIEiCMeWS7uaB0eCx2ZwGBPDOlkD3CNvSOQiSKQ2sxpVADmbMxzi3C2b7sTFabPQ7IoUz6s0H9wpujD4P/cXNBGz1UQU4k4zJBPXZo+rFCDvDw8PbjJ6slEJAkrMpSk6FH5y/PHoM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR12MB9730.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(11063799006)(6133799003)(18002099003)(22082099003)(261009223027099003)(261022105027099003)(261022075727099003)(261028144727099003)(10067099003)(261026140227099003)(56012099006)(261026121527099003)(261021121427099003)(261102123227099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?b0E3Ui9Zd3ZuN3VsSWFQQkpXc1JvTmhCbE4zZm1KTkxab0VIeUlBUSt2NUJz?=
 =?utf-8?B?cmhaMWV2VXU1NVUzOUpocGZoY1B6RHNXMEhxdmpjM2hpdDAwdHVyeTkvWSts?=
 =?utf-8?B?SEQ3bng2VVBFOG9HU09PaXZ2amVzTjBtNkIrWlVvSjVpME5VeCtNVkpCRklj?=
 =?utf-8?B?OUZFeFBIWG1zcnJCNDk2RWtxNXkyMjdIQzdHS3B1bW5haTZublhCN3VKemtw?=
 =?utf-8?B?MHNoK2ZWN0pIaE9HcjFwYkNrNC9oWVZnRU56ZUhHbTY2bVBLUHJ2Y0wwQkVN?=
 =?utf-8?B?N1RpSWN6ckJwelgveG42QWFwK0kwMjJUR1AxaUNUSTJOZGZoNTJKZ1F3S2xC?=
 =?utf-8?B?dW1kOG5uazhodUUzRmxlVTlBcWJYUG15akRiOUpzeXI0c2o2WjNwanBWRUMx?=
 =?utf-8?B?NzhKM2FhTGprSnNsbHpmTHRVblIweFJXVlQ2RWJYSmpncWRnUW9oZm1xOWhr?=
 =?utf-8?B?eWswelJMMFpucC9yTld3ME5LaTUvVSs5VTN3TzBGQzhBYzRtRlRrY1hRU3BK?=
 =?utf-8?B?ZHRGaVJIL0JJdktTQnU5RnpFS1pqNXpXcTNNeUN0bXhQbjZ6bStVcGdVZ3do?=
 =?utf-8?B?blR6OENTWHNiZUVpemc1dmJRUDJWYlRudjNldDc2RlRpbGc5VVVZNHpjNEdo?=
 =?utf-8?B?OHNhSjZPb0hRMGM5UGszbks0aEhOeDhxNmdaNUtVR0ltUmtHU0xEcXQzUVNF?=
 =?utf-8?B?OVFDYnZjSnR2QTVXazlQeVB4QjFudUNFWG0rZnRDSUpqV0xydG1ZRmdUdy9l?=
 =?utf-8?B?Y2E3S3ljeXoxYnRvcjl6eDRKM2ptVnVGc2tPbHFxaWJUOUYrSGNWL0F1VzFS?=
 =?utf-8?B?ZUdrSHlRNU9TZ3orSFZxMUdDUWtBa1kzT1RLV0VtRW96N2Q2azcwN0k1VnRI?=
 =?utf-8?B?S3dKdk52R3JXSDdtY1RWOSs2blgwYkg5RW5WNk1nMndnSysxQzYvYlpIQnNZ?=
 =?utf-8?B?UXUzUm85cDJQYXBsNEpsWXpja2JkSjBldERCdFY5MFFPN1REL0dYdXBUemRI?=
 =?utf-8?B?R09nQTh3RzNMb1cwSTJhdWJpcEtibW51bUZmWUFneXFabjd2WmYrWko3Wktz?=
 =?utf-8?B?bnhqVEhUV1MrN3FWMElXVVYxbGMraGJ2SnQ5Uzd1OU4xZE5wWUJHTUE5UXNk?=
 =?utf-8?B?am92aGhVV1JuL3c1QUNqZTU1aGZMdSt4UkNRTVprVGRYeFlwNkI1VGZVclBp?=
 =?utf-8?B?ejkwckNTa3NDY2JkaE0vRXhKTnMxaVBDNHZWOTNvSStFZ2pVaVB0VFFYQ1Rz?=
 =?utf-8?B?M0FuRDhpeGZldllldWlVNXFRWWRuQkpTeGp0VEhaT3Y5eW9zeU1peDNUbGk4?=
 =?utf-8?B?d3Y5dFpTVk1zN3Uxa0xBc1N6NWIrZElNa09HMmYvUkhoZ3Q2Z1BJODAwOWFF?=
 =?utf-8?B?ZHVnTi9Pak95am91YWVMV2pLUmZKYlY3SFplRVdjcjVoSkJTOWgyZTYxWUtq?=
 =?utf-8?B?MkVSZUlRN3IzeTZCa21WTFp5Y1dVNWtBRmdaTWtDaXlLbTdFSk1JaFV1Lytu?=
 =?utf-8?B?STh2OEtmMG9YL3B5K2g3MlRFTHlaS1VSaGlaWldVR0R0dXJrYjNlRHpFOHdn?=
 =?utf-8?B?Z1dzWmdiM01QYUpQOUNHcHVFdTIzYUEzdVRJOTBiMlVNQS8vMUxEL2hIeDFq?=
 =?utf-8?B?cDZMQVlUQ2ZBNURMUXRObDhTYjBpZUU0bEhHcHBCMjFRTzdlUHc2U0dzR2ky?=
 =?utf-8?B?Zm1CdXFOTXpFK2lSSkZXV2FDaUdrUENEVWJzYjgrTG14Z1N1dDd6ZjdwbUR3?=
 =?utf-8?B?eVRPaERnVWFuMWJka2kxZDRDbjVyYWM3M1d6WW5waUdWdVBIcVB3VE5oRTVY?=
 =?utf-8?B?Qnp5dUJjUUFBajZ0c1lvV0l4S3hmUnE4RFJIaTcyc3UwYlV4aENjSGwxMWZj?=
 =?utf-8?B?cHZDaGErN2Vyay83ZEZkNlZFWERtOEJMMG5FNGVFM0tva3NWMGI4ZlFVQ2NJ?=
 =?utf-8?B?WUpZYXBmeEV6bDFPUS9aUjZmMlV1ZW5wMmo3cDI1OTBqRTkya2VZT0MwTGx3?=
 =?utf-8?B?dWdPUEdhQ1BESGMwTzJwOHFjakw1bHlURDdyVkFReWVra1RLYVhVSFJ1cllq?=
 =?utf-8?B?cTlFb0p1ODc1M1NIWWpEbjhZT3JwMFdWSXl4U0pXeGNCeUc4QTlKbWZ5RmdH?=
 =?utf-8?B?Y0QvbmV2bmlWS09Qak9RMDIyTEoxcnU2U29oUGtJdnVEeGFuc0IrQ1M5Qkxk?=
 =?utf-8?B?VGJnZXBmUFlzc0lheDdUTzhnbDdkYjZpOXNpd1F3NWFCMDR6akZZdmMxZG5W?=
 =?utf-8?B?SXA1N3VuWDZCUWVGbTVacERacWhKU1VtTjZ2ck5PdDZSRE1wVUxaZm0wUHZP?=
 =?utf-8?B?cktsTkJHeXVlSDBISTdVWmJWS1FZR1lqMTBaRVJnRy8rdFRYYy81QT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 76c9ec1a-82cc-49a2-87d5-08df5666806b
X-MS-Exchange-CrossTenant-AuthSource: CH3PR12MB9730.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 02:37:15.1837
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WS6pmb/X7/NrASJJ92b3mTaP3cMHTszxuDCUEtoG8Ndx2Ep8X2uc246YvyBalwdbVRtS33sjCpUpRoruJYzx9w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB5807

On 12/10/26 3:24 AM, Bradley Morgan wrote:
> Hi all,
> 
> So this is a RFC, not a PATCH series yet. Dont apply it as is.
> The semantics are the bit I need shooting down first, before
> this becomes a real series.
> 
> It picks up the March thread from Thomas Orgis and Yiyang Chen.
> Thomas wants a counter for total tasks over the group lifetime,
> plus the missing fields filled, so he can get per process CPU,
> memory and IO from TGID exit datasets alone instead of counting
> every thread himself. Yiyang said in March that his retention
> patch only covered ac_etime, ac_utime, ac_stime, nvcsw, nivcsw
> and delay accounting, and adding the other fields makes sense as
> a follow up, with a minor refactor to reuse the PID accounting
> code.
> 
> Link: https://lkml.indiana.edu/2603.3/10973.html
> Link: https://lkml.indiana.edu/2603.3/13249.html
> 
> You would be wondering why the TGID record is still thin. Right
> now, in torvalds HEAD at b83b037f934ea2bca81cc159e11e6814bb435ac7,
> tgid_stats_add_task() only accumulates delay accounting plus
> ac_etime, ac_utime, ac_stime, nvcsw and nivcsw. The PID path fills
> a lot more through bacct_add_tsk() and xacct_add_tsk() and
> exe_add_tsk(), and none of that reaches the TGID record. So a TGID
> query or exit notification still has zero in ac_minflt, ac_majflt,
> coremem, virtmem, the highwater marks, the read and write stats,
> and ac_exe_dev and ac_exe_inode. TASKSTATS_VERSION is 17, and
> there is no lifetime counter field anywhere in struct taskstats.
> Thats the gap, or something.
> 

We intended tgid to be accumulative for time/ctxsw stats. The core idea
documented in taskstats documentation was

"When a user queries to get per-tgid data, the sum of all other live threads in
the group is added up and added to the accumulated total for previously exited
threads of the same thread group."




> Patch 1 adds __u64 ac_tgid_tasks at the end of struct taskstats
> and bumps TASKSTATS_VERSION to 18, in include/uapi/linux/taskstats.h
> and in the tools copy, which is identical to it. Patch 2 fills
> the missing fields in tgid_stats_add_task(). Patch 3 extends the
> selftest in tools/testing/selftests/acct/ to pin the new fields
> down, version, counter, and group walltime, on top of the existing
> CPU non regression check.
> 
> The semantics, so you can shoot them down now. Counter counts
> threads ever created in the group, not threads exited. That is
> what Thomas asked for, and it is the number that lets him get
> tasks per process from a TGID exit dataset alone. Highwater is a
> max across the group, a sum would be nonsense here, and it
> matches how the 2007 code treated it. Coremem, virtmem and the
> IO stats are sums, same as the PID path does per task. Exe dev
> and inode come from the group leader, that is the process binary,
> and it is the only exe a thread group has. Group walltime in
> ac_tgetime is set from the group leader, not summed, every thread
> in the group shares the same leader so the value is the same
> whichever thread sets it.
> 
> One thing I cant work out, and id rather ask than guess. The exe
> and highwater reads use get_task_mm() and get_task_exe_file()
> under the siglock in fill_tgid_exit() and under the sighand lock
> in fill_stats_for_tgid(). The mm is still alive at both points,
> taskstats runs before exit_mm() in do_exit(), and the exe file
> ref is held by the mm, so neither put should be the last one.
> But is that safe enough under those locks, or does the capture
> need a different point? If it needs to move, say so and I will
> move it.
> 
> I left the identity fields out on purpose, so the series stays
> small. ac_uid, ac_gid, ac_pid, ac_ppid, ac_comm, ac_btime and the
> scaled delay max and min handling are not touched here. The delay
> max and min assignment in delayacct_add_tsk() is already being
> looked at separately. If you want any of the identity fields in
> the TGID record too, tell me and I will add them.
> 
> If this shape is ok I will send it as a PATCH series with the
> selftest first. If the counter should count something else, or
> the highwater should work differently, say so now and I will
> rework it before any code goes out as a PATCH.
> 
Let me review the patches, how do we account for threads that exited the group
in the _tgid stats for the remaining bits?

Balbir
