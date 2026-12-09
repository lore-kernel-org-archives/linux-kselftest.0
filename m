Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796828370;
	b=0Wezwjtdp35GzgRw5Oi6wKc203WXZF6R78gNtUbNAKJWLWf+UAYALgnUHwQHJOfH4v7J
	 th6lvJBOyDTZG9uLFtxol7adiBBWwUdYUYKcd0ICe7MJ8hq5TPeS57DDX/a4LBGJOtl2x
	 uaCIWAKKxjQFek7Buygsjyg+2fXA+1yhMhoq6ZZ6JNde99bam8tJ2T3zu54VoqnocwszB
	 7PplYEqywZmcVx7/drnJKH69LP2B4AXWlsbpBJ+Z3zoCPh34vZfs4n5TL4mMeoOp+6ZcC
	 sHYZHirE8E7rf2wAeBwDoyOKPvBx3Uj7Dwx8jKpOSaURPS9Lr9L0P5BOevR98hIhBiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828370;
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
	bh=cnRkEte1eKHgs+w/Bi0qPNEhgIYdqR5VzOFEO4esR9o=;
	b=GSOarzn8W3g80A+5xpVMddspquFz8QGnvJGHSvvFkMORBulPRUT9rxD6TXIZK3vFZHvU
	 nMmOidCkrd2DXyyBcI7MtMUfagAdoXfVAJxs+vWY3wO15Ta4N8mXeTshvNAo2U21y4u91
	 dYS9jluuADuOGv1GL6wYA9DW+TfKNhrHVsQvG5tdJLhWviNEA9XAM3qzLGeenDyZbrig9
	 O7YcYpo1m+umdMkphuiaL9i49LnyW2DtwCsGrQbzOlDmU/rX7JHDxxmafLApyLzZ34T38
	 f8DfIUiRwc3uEJka8kq28LJovc0+jpuB6OULU2NFLRhZn3Z0Qvccj3/fIy49F84T38Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sJ+w2CxA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.46
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010046.outbound.protection.outlook.com [52.101.85.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84D46606A31D;
	Wed,  9 Dec 2026 14:59:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84D46606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sJ+w2CxA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mbNl3OafRGYivYIEPa0pXWQveQj4DJP1u8qa8Vakd1qEnjId/D8Mgu0Vz0+3ewDV1g8XhCHzVX9Eyc66FdTDrAQWaIxHLmXLyGlelo2XiCAi18aNAH9eYylzrlnXIujMojfOZ0isIzpQmFjiFEa7nMf997FwRzlUiv9avKn2U/l/8QWB5wX6T0JZ4DfWu78z54Aa5gHPqsrt560eo8Bn6O7jq38eoqHeY3arkmQ8XRfJfYzxMIZx9z7342PLqP4C7Rw3UKXPtorUJw/LA3c/HR/lOHPlA91jZNtx/EFo+1+nDLRRyO0w+1ShupQ6BMh+8xBjDghKrIb/4wXGyVbB3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cnRkEte1eKHgs+w/Bi0qPNEhgIYdqR5VzOFEO4esR9o=;
 b=Wi177zpVAWESejRyShW6eoEgvHZ72xrtC4B7Sky+vKiBP0/L/BQSXEkXj2HLK0+6WYSs6aSAkvQi2PfqPt1CpU3lfVFj2YVelfDdvn3+f4tbciP1R712CFKqvy23X6ND8GfChT7wRgD212lw9LOOTxG+gy+IuJA1/4yhpHLgS/lGbwPp/F5SBiBb2+VLea8D9ZL6ycCbdkK9+x2BECFAEOjHUAv8PY8kKDEBgOfzGDm/fe/COuA9xHfY4d8TQHehtIvN5GIWnvOagGgUe6LxB+9QTbEPMJ7ta3YISNLVH7A12jE29B8/N1VrLLnBhsM9KHizu27DyXVxTBhNKHCjrQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cnRkEte1eKHgs+w/Bi0qPNEhgIYdqR5VzOFEO4esR9o=;
 b=sJ+w2CxAbNaSPEzkME5pt/VT/wRPgRd2fX/VAm3GDWp0f/zsK92NALAdQ2sjuiV+nqtoJ+u0QNlAII+SV1UamT4PhoLbNN6a+2EZ22UMl6NKAz96oovD40KzMWl0DE83mMekSYr54uVZXLGjjQuzHejnd82T2CBjaQ6R2wsOfU36xEaqhjp7LlSLWoHgphDj0DI7XEQwQ/ihf3nqPMCV0izQOwBBIED7PWs+rwzRCWBpHs9hnAPfyEMl949JjqUGhJyzvLSyfYd1bWR8EQlV7bmQBuVXTsbOZ8xZFeyEnlfniyJvAlbGvbVOiiNTIV30CXuuOGhj/hUzqQOa/YFdnQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::22) by LV3PR12MB9185.namprd12.prod.outlook.com
 (2603:10b6:408:199::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 9 Dec
 2026 14:59:18 +0000
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205]) by CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205%5]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 14:59:18 +0000
Message-ID: <a697a41f-034d-4146-bc14-566192552333@nvidia.com>
Date: Wed, 9 Dec 2026 15:59:13 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v5 6/6] selftests: net: add leased devmem RX and
 TX netdev unregister tests
To: Mina Almasry <almasrymina@google.com>, netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>,
 linux-kselftest@vger.kernel.org, Stanislav Fomichev <sdf.kernel@gmail.com>,
 Bobby Eshleman <bobbyeshleman@meta.com>,
 Nikolay Aleksandrov <razor@blackwall.org>,
 Daniel Borkmann <daniel@iogearbox.net>, David Wei <dw@davidwei.uk>,
 Pavel Begunkov <asml.silence@gmail.com>, Jens Axboe <axboe@kernel.dk>,
 Weiming Shi <bestswngs@gmail.com>, io-uring@vger.kernel.org,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
References: <20261204231030.3815575-1-almasrymina@google.com>
 <20261204231030.3815575-7-almasrymina@google.com>
Content-Language: en-US
From: Dragos Tatulea <dtatulea@nvidia.com>
In-Reply-To: <20261204231030.3815575-7-almasrymina@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AM8P190CA0006.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:20b:219::11) To CHAPR12MB999248.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::22)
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
X-MS-TrafficTypeDiagnostic: CHAPR12MB999248:EE_|LV3PR12MB9185:EE_
X-MS-Office365-Filtering-Correlation-Id: cc865a0f-f6f8-4e3d-ace0-08df5604ffb2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|7416014|376014|366016|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261021123027099003|56012099006|11063799006|4143699003|10067099003|22082099003|18002099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	xUd6dxdoU66hTWehIytA7+SmTKYLiaoe5KKJjnvk5oiVpMMX6HniVmxKGjUGbwE+g1gPEHRQdx9/jdvZsF+H87+NelN+4dv7r9TS3WgFkO+xMqqjuH4YGJy5Luw3Tj3fv+wyKQwMAXw8kJ1dm8jnpUMnA5Go227FAhfh42TbkhNHRWT9/ejRsDojpQBWdeWTZONp9exBrLsPQC93CPWirEezdp/3KNrq6ap/UMwn4o5laqs0acAo8qSNYgTYplrDo/lg2KVXT9GzUfbO8/EbblwSxx1hpC/BUHdE35lfu9LD88kBJVeUtvBfepxOQ5xFEc5dMvIdqD2fPb+NuYG5UTZPGcm+mPHBXLIQ7u22/4fWoQttM9jCknTgIcyOV6hxr/92iH1/gwzwb8EXbM+QjeGAb+FR7xJUfdW9go9iYL67Uh1PcuCyBT/nArmX8Gmyk3d/Kw7CDJ6Ya3nUXJyNEQNsfAt9qeN93/YVnhSXXZ/xuIlnYp8Bd528USq8+3RbEWmTrbRl8kRp5KHApbJU4uc6hn/RFjuU3GMzAip1yD90z3A8Kfb31GcNatw3evJZzOQ17JBkQT3Y9P2g9/+FL9KJ9j11YqLI+VWN1qrYfYhNG+r4/CM4syfb8f2QovjfruSu68+MD3iHT5rb+L4zt+y9YndeDzOLz45lmsQml2c=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHAPR12MB999248.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(7416014)(376014)(366016)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021123027099003)(56012099006)(11063799006)(4143699003)(10067099003)(22082099003)(18002099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?c015aXFFTURZbDFlMzlWQTZVemY4NjlWWVIwQTJlK2diblVCWG9jNGpaVHJq?=
 =?utf-8?B?SjNxNXFCcDJaRUs5allwdDJ0Ry9CSmJGMERscE9uU0VuTmJzMXhmQm05citp?=
 =?utf-8?B?REZ1VWVzKzUxQUFTS0k5aW9rMElMZUprZHBMaXdBUXpnY29TRU1hNEdJdDlp?=
 =?utf-8?B?bTZEaWYrdlJPRmxyRTRkb1BubjQrRkt1YysvZjhtN2xTOU45Q2F2VElpZWdF?=
 =?utf-8?B?SDA1Vk9PU3dmN2N0dnpnYlk1WE9MK21LbXpWVDM5dlNUbllLSWU2QW9OMDJp?=
 =?utf-8?B?U3RNdGlKR2ZXMk4rcFRyQmNKZ3dJcko5Zk4ySDcxY1RKTkdsV2JlMUtRN2Rl?=
 =?utf-8?B?Uzk5L2lJT0x5TEQzc0JnQU1DUkdaVlUvS25xYmRRVmk5d3l3eWQrTS9VcnVm?=
 =?utf-8?B?ZjJaclFkS3ByNklYNGhpM05Qd2tIYWE3dng0UFRndFpSbk56Q2tlYWNBU3hU?=
 =?utf-8?B?MWdBZUFVUzhpWGY3eFl2bVdGcG5zeTA3b1VzUlR0RVZ4ZVR2cHZuanczeWpY?=
 =?utf-8?B?ZmdHNStVRlJ4eWxnSXBMVTIzaUNZeHFSSVJIbmM1WVgydUc3V083c2J2aE1u?=
 =?utf-8?B?QUZ4TE92SnpyVmNqWWV0MFYxT0FZOVB6TEgxSi9tVWRaOGhyMURwS2k1OU1o?=
 =?utf-8?B?YjhOZlpFdE5QcEptTDRtNHRUc2RhVDFnSWEzUVhOOWNkL3VSRDZGN2hYbVp2?=
 =?utf-8?B?SWdkanpud3JaZitSZWRkbmlOSXFweFB5cEtnTUt1enk4RlV1V1NBWjF2UEhX?=
 =?utf-8?B?Tnd5bDVOZUQvWUFCdTUwR1AwYnI4b0NxSGJZZkNVaFNiaDFxNm9sNmtOSHBV?=
 =?utf-8?B?cy9YWnAwWFlhQXZFTW53bXZsOGc3SnJvVitNQjJTVEM5cFJZM2lkSTRTbGor?=
 =?utf-8?B?SkNZbGhzck0vMldySDk3cUtQZ203anRpc1Z3M29KTzVTS3R0L01BK2E3UXBP?=
 =?utf-8?B?QWpGQk1FaFJXYXJ6WDNQZEFuMHVydHRXSHI2bXVqYjljY2RwRUI4VmdBdVYx?=
 =?utf-8?B?SjdFWStJcFZiUGNQSHVBc0xvRlA4aEtYbXBvUVc1bHJCb0ZiTi8wR2hsYTF5?=
 =?utf-8?B?VXV4SDk1NWNpQXNkb3ZlMGFqc09EdmZqTFVXYVNiUy92OTNHR2FaMEphODVY?=
 =?utf-8?B?Z2RxRm9vU0tGUDM5aDlSSHJiTTdLL2NuRlFuOEdTRnZkaXRGbkNJSU4zWEpv?=
 =?utf-8?B?dmdEczdKMUNFTzMzSVlRYnpwbFJFdzhnRkVlRWo4TDd2TCtDYTNuR0VqUmoz?=
 =?utf-8?B?Q245SGRzWFBibmcrQkxBcUVCWHNvVGYyUVpONEZMRDF4ZnBvQ1hwSnJ0S2tK?=
 =?utf-8?B?UHIwQ2dReUlCd1FHU0VEZTZrWll1S3huelFFMGpOZnc3RE5uUTgycUZ1YllW?=
 =?utf-8?B?emFqckVUNUIrckY3aUJQQkhZSzM3WWhEZHVRbDJUd21yb1F2VFVIZ3dRMlVO?=
 =?utf-8?B?dkxBYk9GSHRNemhLZG0zN0FPbDB0dGorZjJyL3lBbTJJc3hodXBkQnNoS2Rh?=
 =?utf-8?B?RHhRNC9VWFVlWHJmUlV2ZEFmM3hkQmkxS0FsVkhzb0RWaWVFVTBYdTgrT2tO?=
 =?utf-8?B?YXVmczIwbFFQeWV4em5EMlZjZ2Z6Q0JwN0NyaUtRVWg5d1RNcWxoMHpKbFpJ?=
 =?utf-8?B?SVh5UERBOE1xY1hhdXJQR2pBQ1FvTTB6dFdwVU10ZktKZitORm9ZNU1sRUlO?=
 =?utf-8?B?ak9URjRtaEp6dzJsZmhCV3pYTURmazRjUnlyZjhhNitDWkhCNGJkTVltVUtN?=
 =?utf-8?B?Rkh4VkY4dU90WVg4MTVMYUZYNDVBU2wzMjBjY2RYbTRrYnZzR3lCZ3FhWUM4?=
 =?utf-8?B?NDBEQjBtVlFBUzV3YzM2QWlyS0lhUzNER3R1S1lvVjlBLzlKV1FoWEZxdXRz?=
 =?utf-8?B?UkppMlV1bDQwOCtPQXFMU3psOG5GVHQ5VldTZEJuOUhyQU1BaGE2aWZyYjZG?=
 =?utf-8?B?bXord2R4cXdqS3RNcVFpMHlxZ3JIcWtjVVlVRytBMTM1dHB4akJ2bnZFZEtX?=
 =?utf-8?B?dk43OWZadk9MUEcxSXhsbkp6SnFQZ1FSd0VLanZnbUEwWWhMYVowdG1vVjJV?=
 =?utf-8?B?V0llTXlYZDdRYXdXK2I3WkZGR256bGVnc1JRWGUvdm9tbThyeDJFbW5DY1JU?=
 =?utf-8?B?Y2ZlN3VjZnd5c3diK1pKaUhYOVlPbll0dTFFNWZmMEpJSHhiam1Ua2JwcDhG?=
 =?utf-8?B?MEtwN1hDd1VMNkVpblBjeXFSay96RnlxempHdDd0bm1rWTBRWTZOamZVT3dt?=
 =?utf-8?B?dm1nNDlqNEwrTjkxa2gzZ0VCUkl1Vis1eXdCdUVFa0pYTFV2OWJBSmtuK25u?=
 =?utf-8?B?STMyS0cvRkdocms5MW9BU0lNd0FQZ3pkYXAxTEM3R1JBZVpySUo3Zz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cc865a0f-f6f8-4e3d-ace0-08df5604ffb2
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999248.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 14:59:18.0736
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Jtth8Hbm9Me+gdyt778/aLd0BcJgq3EaAU5fbwnf7n+4DPrm7Zjl+HTLtSEu1WJdJr+K2omTSEKctODSyYXajA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR12MB9185

On 05.12.26 00:10, Mina Almasry wrote:
> Extend nl_netdev.py to cover netdev unregistration and validation for
> devmem RX and TX bindings on a virtual netkit device leasing an RX queue
> from netdevsim:
> 
> 1. devmem_lease_bind_rx_unregister_check: verifies direct bind-rx on a
>    leased-out physical queue and mixed unleased/leased bitmaps on netkit
>    are rejected with EOPNOTSUPP, and verifies clean immediate dmabuf
>    detach both when netkit is deleted first (while netdevsim stays up)
>    and when netdevsim is unregistered directly (cascading unregistration
>    to netkit).
> 2. devmem_lease_bind_rx_netns_check: binds a leased RX dmabuf, moves
>    netkit into a child netns, and verifies clean dmabuf detach and
>    physical queue cleanup when the netns exits while the netlink socket
>    remains open.
> 3. devmem_lease_bind_tx_unregister_check: binds a TX dmabuf to a netkit
>    device backed by a leased netdevsim queue and verifies the physical
>    TX mapping remains attached when netkit is deleted first and detaches
>    immediately when netdevsim is unregistered.
> 
> Signed-off-by: Mina Almasry <almasrymina@google.com>
> ---
> v4 -> v5:
> - Add negative checks for direct bind-rx on leased-out physical queues
>   and mixed unleased/leased bitmaps on netkit.
> - Add devmem_lease_bind_rx_netns_check for netkit netns exit teardown.
> - Update devmem_lease_bind_tx_unregister_check to verify the physical TX
>   mapping remains attached when netkit is deleted first.
>
> [...]
> +
> +def devmem_lease_bind_rx_unregister_check(nf) -> None:
> +    """Verify leased RX devmem bindings detach cleanly on virt/phys unregister."""
> +    for remove_virt_first in (False, True):
Seems like a good candidate for @ksft_variants.

> +        dmabuf_fd = _create_udmabuf()
> +        defer(os.close, dmabuf_fd)
> +        nf_priv = NetdevFamily()
> +        defer(nf_priv.close)
> +        nsimdev = NetdevSimDev(queue_count=2)
> +        defer(nsimdev.remove)
> +        nsim = nsimdev.nsims[0]
> +
> +        ip(f"link set dev {nsim.ifname} up")
> +        with EthtoolFamily() as ef:
> +            ef.rings_set({"header": {"dev-index": nsim.ifindex},
> +                          "tcp-data-split": "enabled"})
> +
> +        nk_ifname, nk_ifindex = _create_netkit_single(rxqueues=2)
> +        ip(f"link set dev {nk_ifname} up")
> +
> +        res = _queue_lease(nf, nk_ifindex, nsim.ifindex)
> +
> +        _devmem_bind(nf_priv.bind_rx, {
> +            "ifindex": nk_ifindex,
> +            "fd": dmabuf_fd,
> +            "queues": [{"id": res["id"], "type": "rx"}],
> +        }, phys_attrs={
> +            "ifindex": nsim.ifindex,
> +            "fd": dmabuf_fd,
> +            "queues": [{"id": 0, "type": "rx"}],
> +        })
> +        ksft_ge(_dmabuf_attach_count(dmabuf_fd), 1)
> +        phys_q = nf.queue_get({"ifindex": nsim.ifindex, "id": 1, "type": "rx"})
> +        ksft_in("dmabuf", phys_q)
> +        ksft_in("lease", phys_q)
> +
> +        if not remove_virt_first:
> +            # Reject direct bind-rx on a leased-out physical queue.
> +            with ksft_raises(NlError) as e:
> +                nf_priv.bind_rx({
> +                    "ifindex": nsim.ifindex,
> +                    "fd": dmabuf_fd,
> +                    "queues": [{"id": 1, "type": "rx"}],
> +                })
> +            ksft_eq(e.exception.error, errno.EOPNOTSUPP)
> +
> +            # Reject mixed unleased + leased queue bitmaps on the virtual device.
> +            with ksft_raises(NlError) as e:
> +                nf_priv.bind_rx({
> +                    "ifindex": nk_ifindex,
> +                    "fd": dmabuf_fd,
> +                    "queues": [
> +                        {"id": 0, "type": "rx"},
> +                        {"id": res["id"], "type": "rx"},
> +                    ],
> +                })
> +            ksft_eq(e.exception.error, errno.EOPNOTSUPP)
> +
> +        if remove_virt_first:
> +            ip(f"link del dev {nk_ifname}")
> +            phys_q = nf.queue_get({"ifindex": nsim.ifindex, "id": 1,
> +                                   "type": "rx"})
> +            ksft_not_in("dmabuf", phys_q)
> +            ksft_not_in("lease", phys_q)
> +            ksft_eq(_dmabuf_attach_count(dmabuf_fd), 0)
> +            nsimdev.remove()
> +        else:
> +            nsimdev.remove()
> +            ksft_ne(cmd(f"ip link show dev {nk_ifname}", fail=False).ret, 0)
> +            cmd(f"ip link del dev {nk_ifname}", fail=False)
> +        ksft_eq(_dmabuf_attach_count(dmabuf_fd), 0)
> +
> +        nf_priv.close()
> +
> +
> +def devmem_lease_bind_rx_netns_check(nf) -> None:
> +    """Verify leased RX devmem bindings detach cleanly on netns teardown."""
> +    dmabuf_fd = _create_udmabuf()
> +    defer(os.close, dmabuf_fd)
> +    nf_priv = NetdevFamily()
> +    defer(nf_priv.close)
> +    nsimdev = NetdevSimDev(queue_count=2)
> +    defer(nsimdev.remove)
> +    nsim = nsimdev.nsims[0]
> +
> +    ip(f"link set dev {nsim.ifname} up")
> +    with EthtoolFamily() as ef:
> +        ef.rings_set({"header": {"dev-index": nsim.ifindex},
> +                      "tcp-data-split": "enabled"})
> +
> +    nk_ifname, nk_ifindex = _create_netkit_single(rxqueues=2)
> +    ip(f"link set dev {nk_ifname} up")
> +
> +    res = _queue_lease(nf, nk_ifindex, nsim.ifindex)
> +    _devmem_bind(nf_priv.bind_rx, {
> +        "ifindex": nk_ifindex,
> +        "fd": dmabuf_fd,
> +        "queues": [{"id": res["id"], "type": "rx"}],
> +    }, phys_attrs={
> +        "ifindex": nsim.ifindex,
> +        "fd": dmabuf_fd,
> +        "queues": [{"id": 0, "type": "rx"}],
> +    })
> +    ksft_ge(_dmabuf_attach_count(dmabuf_fd), 1)
> +
> +    with NetNS() as netns:
> +        ip(f"link set dev {nk_ifname} netns {netns.name}")
> +        ip(f"link set dev {nk_ifname} up", ns=netns)
> +
> +    ksft_busy_wait(lambda: _dmabuf_attach_count(dmabuf_fd) == 0, deadline=10)
> +    phys_q = nf.queue_get({"ifindex": nsim.ifindex, "id": 1, "type": "rx"})
> +    ksft_not_in("dmabuf", phys_q)
> +    ksft_not_in("lease", phys_q)
> +    nf_priv.close()
> +
> +
> +def devmem_lease_bind_tx_unregister_check(nf) -> None:
> +    """Verify leased TX devmem bindings detach cleanly on virt/phys unregister."""
> +    for remove_virt_first in (False, True):
> +        dmabuf_fd = _create_udmabuf()
> +        defer(os.close, dmabuf_fd)
> +        nf_priv = NetdevFamily()
> +        defer(nf_priv.close)
> +        nsimdev = NetdevSimDev(queue_count=2)
> +        defer(nsimdev.remove)
> +        nsim = nsimdev.nsims[0]
> +
> +        ip(f"link set dev {nsim.ifname} up")
> +
> +        nk_ifname, nk_ifindex = _create_netkit_single(rxqueues=2)
> +        ip(f"link set dev {nk_ifname} up")
> +
> +        _queue_lease(nf, nk_ifindex, nsim.ifindex)
> +
> +        _devmem_bind(nf_priv.bind_tx, {
> +            "ifindex": nk_ifindex,
> +            "fd": dmabuf_fd,
> +        }, phys_attrs={
> +            "ifindex": nsim.ifindex,
> +            "fd": dmabuf_fd,
> +        })
> +        ksft_ge(_dmabuf_attach_count(dmabuf_fd), 1)
> +
> +        if remove_virt_first:
> +            ip(f"link del dev {nk_ifname}")
> +            ksft_ge(_dmabuf_attach_count(dmabuf_fd), 1)
> +            nsimdev.remove()
> +        else:
> +            nsimdev.remove()
> +            ksft_ne(cmd(f"ip link show dev {nk_ifname}", fail=False).ret, 0)
> +            cmd(f"ip link del dev {nk_ifname}", fail=False)
> +        ksft_eq(_dmabuf_attach_count(dmabuf_fd), 0)
> +
> +        nf_priv.close()
A lot of setup and teardown in could be shared. Maybe even
doing tx/rx variants would work.

Thanks,
Dragos

