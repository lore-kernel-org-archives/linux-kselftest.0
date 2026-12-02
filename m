Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796242220;
	b=4e67QyXFAEtqGQBqH5C5WWDhYthSzphVJlwUxNqSAOrw8bme+DXWUL28Dnbx87Sxgj6j
	 MHqblprF8gaPNni4AdcQ1qdQaoFlT4xTm3tkVBUmvEgi0Qbg8xYzNW+sHYrYt9XgU6JQ0
	 uystxHx9MKf+UrnEcJKjBBH5BDEv0BoNvb6EhKs33Ny9ZhUsn/vwJHRVVqYf/J6++QOdQ
	 AMCVwJUgb0wZyjywHK1ppSP1Hm4XdOlaVicO58gwgo+QRO2hyKzh4Q2FoYLkRizFyVmOm
	 h8GfM6TCDPsnUqdO3dWb436DcMzVBi0YG70Z3ndP7apVLlhGZZCEES1gjqSuykMnoFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242220;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=yX2m3ArlVSWOkve4zTICmhFe6Q0d+gtMaXqGRrXz5r8=;
	b=WZ3OB1K7sHld2sDLnJP6u1g2gmJKgB91QDgg7ITQmkIU9EAtDCKVa9o+tjV3sMnAvcPD
	 OzoGDs906cO5FjiuRC6rHTtjubzB7ssY6yAZb+xWKIPZ/pvvfBzYUWHniCK/FF9IZIHPE
	 DbqdrlQxZsT32mdS8vXJnXFPb+ry77DoyRpt577cq9u2lS6owit3wKpeqFcum5X3buKKK
	 kSCHvsibS8VXaPzjjY48RuLHIQSoinu1T9S1J9m/vUqTrqTkHsfYRv2e7LfQT/TNDLJFy
	 D/dRwtiw5Mlx1jtfZ/pUHpaoVxxCEJSuzVYvlwiTnzu2cOTqe5ZSU601V/6beC9nn4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=J6A7+0BY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.51
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010051.outbound.protection.outlook.com [52.101.85.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2D8E606A322;
	Wed,  2 Dec 2026 20:10:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2D8E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=J6A7+0BY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kf0dIgMg4Ckj+eZO0p6zcczFT/Zie/yN0MsNEBtRXleqDYx+SkSe9VpNwlvO5Uyj2k2AsLk8tiCU5wYpl2sfP2G10BXMVnx8x0fr8ySPRzHkhOr6udRaajgGK6xIxvKM8i0v5Ge3VRv13l3cp/1ekupRQ99p7wZQigkBSZprhzoGXy9JVJgTwT6fLcT/0qObe45kauLaNjemA118TcjTkn+Adz2ENQGGqoy3cr2w2u7qw9eHf5Bfxjep9S/8kwtH1Wzir4A1DeLBdjUrCIoC7ZMvW1l1TsNE2A4M/zV6yn1uDWJN/m2nM0NKb9PT/ClMbyuzrXQ6y4jOFrO6VHgQPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yX2m3ArlVSWOkve4zTICmhFe6Q0d+gtMaXqGRrXz5r8=;
 b=rEaDxoBm/CzZUmW6BFsB5P+l87szdFQAxkp6EvVTGjizgBdKfk2GiIcyIo46q0ywnF1J0ZH/Y0kt1tv49D3RDj9++xFOKz9OmfuMAIwH4IPMkgqkBjbyi7tqQVzcMirDXLN7VpGv9cpk6OuiLGPTITARJtpoKUhaNneQQO4UXxNGlnNzCQ8EREeMtkCdCQht+5XU+4dWmzlVq1M6hO1DVFQ/onyfpjX6M6TaK6PkiErZ/wGf41Qbo2A1Fkr81ax1iRy8zb9Mpn1ejwLNddU1C1KzHPVhU620cMbw1NfG6gYl//8VEZ2OjzAkFX0vrCCXXf3U6zyncbmZ/PtCUEX1aA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yX2m3ArlVSWOkve4zTICmhFe6Q0d+gtMaXqGRrXz5r8=;
 b=J6A7+0BYI4mpL3RKVqHJ4QSHJo34aMSLnKRu2cxoSRUDfs4feUtE1BDWmv0tzR9kRjEdeHS6ZT9UqSLk3z1zvOa8iQy8Pse1LuefqiDhfUPHFhiHQhHGT2JhZRXQAaQ+mh5Qqh+fed/AGKsl7JbB+MOv3iDmTP4zQG5Js/suiL/rkz/MrVFJC1WxFiVqWkXiMNWvQBwOIcO0IViYJW7UBiIZ8U9+TS19PYkzExmSbNc2mUfKFSy+++OgsLfN2AAnvyQtJ0UMpTbUTQSEdem72ol3mbhTyxTkZNAWQ7RgP+yRtoO0bBm4unWb0GOtXvz98UIHaX1yutAthITHe6qnog==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SN6PR12MB2814.namprd12.prod.outlook.com (2603:10b6:805:72::33)
 by MW4PR12MB7030.namprd12.prod.outlook.com (2603:10b6:303:20a::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 20:10:11 +0000
Received: from SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59]) by SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59%6]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 20:10:11 +0000
Date: Wed, 2 Dec 2026 15:10:09 -0500
From: Yury Norov <ynorov@nvidia.com>
To: Masaharu Noguchi <nogunix@gmail.com>
Cc: Yury Norov <yury.norov@gmail.com>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	linux-kernel@vger.kernel.org, kunit-dev@googlegroups.com,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH] lib/tests: extend KUnit test for bitops with hweight APIs
Message-ID: <axB7IWY2TIKivJOF@yury>
References: <20261202-bitops-hweight-v1-1-d0232905d1c0@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202-bitops-hweight-v1-1-d0232905d1c0@gmail.com>
X-ClientProxiedBy: MN2PR05CA0041.namprd05.prod.outlook.com
 (2603:10b6:208:236::10) To SN6PR12MB2814.namprd12.prod.outlook.com
 (2603:10b6:805:72::33)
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
X-MS-TrafficTypeDiagnostic: SN6PR12MB2814:EE_|MW4PR12MB7030:EE_
X-MS-Office365-Filtering-Correlation-Id: 613b120e-7270-4ee3-cbbc-08df50b044cd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|10070799003|366016|1800799024|23010399003|11063799006|6133799003|261009223027099003|3023799007|22082099003|18002099003|260925022911599003|260925021311599003|260925021911599003|10067099003|56012099006|261026130827099003|261021123027099003|261102123227099003|261022113327099003|261021121427099003|261021135927099003|261026121527099003|261026140227099003|261028144727099003|261021130227099003|261022105027099003|261022115727099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	UYoIPkxEbcwNPm9mXpXYwszJKCZn3l510MbWQr+Zo2u0sNmWAOOtszcguO9o7vVko1AAKW4b3/rd/MGtQMgh0SvaOkCkC/oHCy6di1sGjIV0c8/pbq0PcCGo6DC8eMt6ZBgdyrrL1MkMxlIpLcBkXm/kZ/d9LsYp3iNtAzJoTVlWzqe6YAKgAQTIraI8u/y4zURFn6BePnGy1/P9X4dwPMe9r0m0Dp6aU5NrJBpLyFOwV2qYu66JZVLs/UGR2OeaDTkQwwIBk+Ls3wZLEYuhg9a2xSg/NV1co08zsKzPskH6QTNRzApC0VJ1jVLCBOdGtZqjjLuUAda3BumVER8TnLe1CFFy0GHn7KBtYPQPCJyNvIu3QN2E1hAnqKIBk7ztue8K9006PTgk/O/hxtFjIrc80ydbJENLbR/gMFJRTSgQ5rRLACo8DwyVSF70OMChngA+exXGTMX+Go9UEFF8GRT13KPvpI8C5hJz+GO1hADaGCqZqCQTtxTZMMymFohROxol3gkgln8QfAOGAFrhoZnYb+6qAQytmRziVbr6tvKNjz6tG52JjAnjfuyIgG92rbakguoij4A4pEQBxZeG2lVJD/n2pPFDLNzbsn08zmTZkB6vvZvFetJaMRgSmxo17GcmBiIlC0JNMgNARmZapxEUTsvMw2+LeQdoUPVEgb8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR12MB2814.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(10070799003)(366016)(1800799024)(23010399003)(11063799006)(6133799003)(261009223027099003)(3023799007)(22082099003)(18002099003)(260925022911599003)(260925021311599003)(260925021911599003)(10067099003)(56012099006)(261026130827099003)(261021123027099003)(261102123227099003)(261022113327099003)(261021121427099003)(261021135927099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021130227099003)(261022105027099003)(261022115727099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?0PdHN8TBjnxANzcAM6tTShITZ8Sojc8c605/fQX1DBuxeWCaCQ1NsxeaVbtP?=
 =?us-ascii?Q?SiLx3+ZQm+PHqhWv3bez2bvhpsZ55WONecNJbchphyRUiiNlZrXZG07uHIiB?=
 =?us-ascii?Q?bi5afxpEMDnbS5BoB0oYz53rersuNT5Dl1KccYlSKLw7wJfoqC14jluYq8ic?=
 =?us-ascii?Q?7/M8UjHFVtUL8tGoDb33iG1t5AA1NacBXN+UdQbVX1Ec8hc8pi4h/LVGbVEh?=
 =?us-ascii?Q?+FvxQYpmaSq+RNVZmkdSHfl2nM3xxCAd8HTsDlqPE4g1afySkxveZ4Yfn4mE?=
 =?us-ascii?Q?VujpXhVLqCBZs0Jn3DodWVW09z7HHTwnWCDIZkugY8dGm1eLCCvyIOBtjXFo?=
 =?us-ascii?Q?k6uPUvn67u0thY8yu+OfcIJWEqHcgCLLsfrlSq0YAShORpgZK6oZNccH3I5Z?=
 =?us-ascii?Q?YizUGnpO4MibdHl5ONfMpFCScisZdKZMFyTvfL7u8XENeeFohrh6OjrL6Jbz?=
 =?us-ascii?Q?hbp/P2kkTJkO7Gyskc9g2ql8OtRYox6pp4RHSRciKKWJudAvLO8Q0+/Eq6K+?=
 =?us-ascii?Q?IoK4DA+paU4r7Ri5SQSHJx4FF/m+JFLJrqwlOiijHn3qEVhDNNZEFY2UNkl1?=
 =?us-ascii?Q?EI67WYN9RLKFBB/9kaRdw5dQeNoJXc2qwwc31nJi6qmIx6VXxFUVXcDM++zh?=
 =?us-ascii?Q?T4y63ltf+OZWvIlkqG3SRGeJIB5mXX/XtaQ571lCMCce30N8c/KLTrauqYGQ?=
 =?us-ascii?Q?AM9BUqcsh5L9JO6byMhVGeBAMt30KvO2Z4g2KTLtDdZm8rs00Bf/y8dewH6e?=
 =?us-ascii?Q?RiDAekQV55lkT5l/feMVMf+Dk2LZSwxO8OT4PJVYwdY6ILF7/IwK9E/UHlcU?=
 =?us-ascii?Q?lSg6ryBlVeiDgBmiZEvTk6fHS64IPpbx3iTCc0NMniGDXRSwJxfo4LuL6UQe?=
 =?us-ascii?Q?mX1+pxb1LVjTAkVMcIkgGMCL9zLp5w5kGoD280QaWcnPWUObPkn24FOECRAg?=
 =?us-ascii?Q?wrLAkejnL/MxvrBWdVHT74hWNCEHF83al9uznILXXnQgLXscNLTUU23WO8p2?=
 =?us-ascii?Q?M6ZNYnfqexNgr3Qx1qY8J2bPPf1IZPlXPbqiKWjEpUEVkt5PgCW8yMeUHIt1?=
 =?us-ascii?Q?JUVEAO95dJH4CeDEpFZ5/ZZeUxV1F8ud3DOphuOgTKuX2Od9fSJiLQhsw68P?=
 =?us-ascii?Q?i2iU0kfz0Yacbrh1uBlo73gS99Unz77uUn4+tGFNewE/405TCnIDrvVoVQKc?=
 =?us-ascii?Q?zbuoCeFW6vNjl4W/tIaYWdFo1eizxWkbOKptJGdomCfF5AbECD3rqDcIBzWx?=
 =?us-ascii?Q?eJKOzOW7D4MtM4mZDJbDmyXMwKHYLF7FnUJrD+6KD0uhgDeu4gE6eU83VsXI?=
 =?us-ascii?Q?g0y3GbW+t8nLKND+fsjnzRURV5Fb8kY8Kw6w6emmA5bgllG2jBCThLZBYi9H?=
 =?us-ascii?Q?XaoNREXVlyI1k3Sn0zojTRyD9og+YMFkCQjBhB+oV/GIK+KvutTQgOTKFrHh?=
 =?us-ascii?Q?ZXjmmahnnWK+37ZfLfFDG/XLse7H0q2Lw+CObqKdQJCVoPnYNprfB0MXngcb?=
 =?us-ascii?Q?qdSo+tGfzrPlNMRH1hcWbFiBBBIy8WF9xRdl+oeqrP8fzRzSp1Jrv1EtN7Lf?=
 =?us-ascii?Q?1OyILFkQ7PF4cfIojIhZsOVZ0hzGi1mqvwSI5wFrIO9kCpqHcCehPnHMStOv?=
 =?us-ascii?Q?YrbTIpxYJXU3+Wrrd6sKcG0ZGaTrPvVy95NZziYhjEr+iB+9JpZXg6wZFoN7?=
 =?us-ascii?Q?qTa/nJpF02D30ppWYMxD+N5Yzlbn+9ungatAEH7CCqDieCpBhDTpM51yOjQd?=
 =?us-ascii?Q?mMqhaMhtGw9Qzizp1t3IelePmEBlid4EWtNFkKHteZcF8CvJpTSw?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 613b120e-7270-4ee3-cbbc-08df50b044cd
X-MS-Exchange-CrossTenant-AuthSource: SN6PR12MB2814.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 20:10:11.1063
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3y4QcWym9vJb5o6nTZOC694baR/kGADLIlPDOdiGSkTeHeoyPHAKqV1u920efoYX7rXgNXH/m/mtHDb5ya6nVg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7030

On Wed, Dec 02, 2026 at 07:24:19PM +0900, Masaharu Noguchi wrote:
> Extend the bitops KUnit test suite to cover the Hamming weight APIs:
> 
>  - hweight8() (exhaustive over all 256 u8 values)
>  - hweight16(), hweight32(), hweight64(), and hweight_long()
>    (boundary patterns, single-bit and inverted single-bit sweeps)
>  - compile-time constant evaluation via hweightN() and HWEIGHT*()
> 
> Runtime tests use OPTIMIZER_HIDE_VAR() to ensure the runtime
> architecture/software implementation is exercised rather than folded
> into the compile-time constant path.
> 
> Tested under ARCH=um with:
>   ./tools/testing/kunit/kunit.py run \
>     --kconfig_add CONFIG_BITOPS_KUNIT=y 'bitops'
> 
> Sample KUnit output:
> 
>     [PASSED] test_hweight8
>     [PASSED] test_hweight16
>     [PASSED] test_hweight32
>     [PASSED] test_hweight64
>     [PASSED] test_hweight_long
>     [PASSED] test_hweight_const
>     ===================== [PASSED] bitops ======================
>     Testing complete. Ran 40 tests: passed: 40
> 
> Also verified W=1 compilation of lib/tests/bitops_kunit.o with no
> warnings.
> 
> Signed-off-by: Masaharu Noguchi <nogunix@gmail.com>

Added in bitmap-for-next. Thanks!

> ---
> Note: An LLM (Gemini) was used to help draft the initial test cases and
> commit message; all changes were reviewed, verified, and signed off by
> the submitter.
> ---
>  lib/tests/bitops_kunit.c | 219 +++++++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 219 insertions(+)
> 
> diff --git a/lib/tests/bitops_kunit.c b/lib/tests/bitops_kunit.c
> index 7fd9d697f131..d2d906c4d240 100644
> --- a/lib/tests/bitops_kunit.c
> +++ b/lib/tests/bitops_kunit.c
> @@ -179,6 +179,219 @@ static void test_get_count_order_long(struct kunit *test)
>  }
>  #endif
>  
> +static unsigned int reference_hweight64(u64 val)
> +{
> +	unsigned int count = 0;
> +
> +	while (val) {
> +		count += val & 1;
> +		val >>= 1;
> +	}
> +
> +	return count;
> +}
> +
> +static void test_hweight8(struct kunit *test)
> +{
> +	unsigned int i;
> +
> +	for (i = 0; i <= U8_MAX; i++) {
> +		u8 val = i;
> +
> +		OPTIMIZER_HIDE_VAR(val);
> +		KUNIT_EXPECT_EQ(test, hweight8(val), reference_hweight64(i));
> +	}
> +}
> +
> +static void test_hweight16(struct kunit *test)
> +{
> +	static const struct {
> +		u16 val;
> +		unsigned int expected;
> +	} cases[] = {
> +		{ 0x0000, 0 },
> +		{ 0x0001, 1 },
> +		{ 0x8000, 1 },
> +		{ 0x00ff, 8 },
> +		{ 0xff00, 8 },
> +		{ 0x5555, 8 },
> +		{ 0xaaaa, 8 },
> +		{ 0x0f0f, 8 },
> +		{ 0x1234, 5 },
> +		{ U16_MAX, 16 },
> +	};
> +	unsigned int i;
> +
> +	for (i = 0; i < ARRAY_SIZE(cases); i++) {
> +		u16 val = cases[i].val;
> +
> +		OPTIMIZER_HIDE_VAR(val);
> +		KUNIT_EXPECT_EQ(test, hweight16(val), cases[i].expected);
> +	}
> +
> +	for (i = 0; i < 16; i++) {
> +		u16 single = BIT(i);
> +		u16 inverted = ~single;
> +
> +		OPTIMIZER_HIDE_VAR(single);
> +		OPTIMIZER_HIDE_VAR(inverted);
> +		KUNIT_EXPECT_EQ(test, hweight16(single), 1);
> +		KUNIT_EXPECT_EQ(test, hweight16(inverted), 15);
> +	}
> +}
> +
> +static void test_hweight32(struct kunit *test)
> +{
> +	static const struct {
> +		u32 val;
> +		unsigned int expected;
> +	} cases[] = {
> +		{ 0x00000000U, 0 },
> +		{ 0x00000001U, 1 },
> +		{ 0x80000000U, 1 },
> +		{ 0x0000ffffU, 16 },
> +		{ 0xffff0000U, 16 },
> +		{ 0x55555555U, 16 },
> +		{ 0xaaaaaaaaU, 16 },
> +		{ 0x12345678U, 13 },
> +		{ U32_MAX, 32 },
> +	};
> +	unsigned int i;
> +
> +	for (i = 0; i < ARRAY_SIZE(cases); i++) {
> +		u32 val = cases[i].val;
> +
> +		OPTIMIZER_HIDE_VAR(val);
> +		KUNIT_EXPECT_EQ(test, hweight32(val), cases[i].expected);
> +	}
> +
> +	for (i = 0; i < 32; i++) {
> +		u32 single = BIT(i);
> +		u32 inverted = ~single;
> +
> +		OPTIMIZER_HIDE_VAR(single);
> +		OPTIMIZER_HIDE_VAR(inverted);
> +		KUNIT_EXPECT_EQ(test, hweight32(single), 1);
> +		KUNIT_EXPECT_EQ(test, hweight32(inverted), 31);
> +	}
> +}
> +
> +static void test_hweight64(struct kunit *test)
> +{
> +	static const struct {
> +		u64 val;
> +		unsigned int expected;
> +	} cases[] = {
> +		{ 0x0000000000000000ULL, 0 },
> +		{ 0x0000000000000001ULL, 1 },
> +		{ 0x0000000080000000ULL, 1 },
> +		{ 0x0000000100000000ULL, 1 },
> +		{ 0x8000000000000000ULL, 1 },
> +		{ 0x00000000ffffffffULL, 32 },
> +		{ 0xffffffff00000000ULL, 32 },
> +		{ 0x5555555555555555ULL, 32 },
> +		{ 0xaaaaaaaaaaaaaaaaULL, 32 },
> +		{ 0x0123456789abcdefULL, 32 },
> +		{ U64_MAX, 64 },
> +	};
> +	unsigned int i;
> +
> +	for (i = 0; i < ARRAY_SIZE(cases); i++) {
> +		u64 val = cases[i].val;
> +
> +		OPTIMIZER_HIDE_VAR(val);
> +		KUNIT_EXPECT_EQ(test, hweight64(val), cases[i].expected);
> +	}
> +
> +	for (i = 0; i < 64; i++) {
> +		u64 single = BIT_ULL(i);
> +		u64 inverted = ~single;
> +
> +		OPTIMIZER_HIDE_VAR(single);
> +		OPTIMIZER_HIDE_VAR(inverted);
> +		KUNIT_EXPECT_EQ(test, hweight64(single), 1);
> +		KUNIT_EXPECT_EQ(test, hweight64(inverted), 63);
> +	}
> +}
> +
> +static void test_hweight_long(struct kunit *test)
> +{
> +	const unsigned long alt_low = ~0UL / 3;		/* 0x5555... */
> +	const unsigned long alt_high = alt_low << 1;	/* 0xaaaa... */
> +	const unsigned long half_mask = GENMASK(BITS_PER_LONG / 2 - 1, 0);
> +	unsigned long val;
> +	unsigned int i;
> +
> +	val = 0UL;
> +	OPTIMIZER_HIDE_VAR(val);
> +	KUNIT_EXPECT_EQ(test, hweight_long(val), 0UL);
> +
> +	val = ~0UL;
> +	OPTIMIZER_HIDE_VAR(val);
> +	KUNIT_EXPECT_EQ(test, hweight_long(val), (unsigned long)BITS_PER_LONG);
> +
> +	val = alt_low;
> +	OPTIMIZER_HIDE_VAR(val);
> +	KUNIT_EXPECT_EQ(test, hweight_long(val), (unsigned long)(BITS_PER_LONG / 2));
> +
> +	val = alt_high;
> +	OPTIMIZER_HIDE_VAR(val);
> +	KUNIT_EXPECT_EQ(test, hweight_long(val), (unsigned long)(BITS_PER_LONG / 2));
> +
> +	val = half_mask;
> +	OPTIMIZER_HIDE_VAR(val);
> +	KUNIT_EXPECT_EQ(test, hweight_long(val), (unsigned long)(BITS_PER_LONG / 2));
> +
> +	for (i = 0; i < BITS_PER_LONG; i++) {
> +		unsigned long single = BIT(i);
> +		unsigned long inverted = ~single;
> +
> +		OPTIMIZER_HIDE_VAR(single);
> +		OPTIMIZER_HIDE_VAR(inverted);
> +		KUNIT_EXPECT_EQ(test, hweight_long(single), 1UL);
> +		KUNIT_EXPECT_EQ(test, hweight_long(inverted),
> +				(unsigned long)(BITS_PER_LONG - 1));
> +	}
> +}
> +
> +static void test_hweight_const(struct kunit *test)
> +{
> +	static_assert(HWEIGHT8(0x00) == 0);
> +	static_assert(HWEIGHT8(0xa5) == 4);
> +	static_assert(HWEIGHT8(0xff) == 8);
> +	static_assert(HWEIGHT16(0x0000) == 0);
> +	static_assert(HWEIGHT16(0x5a5a) == 8);
> +	static_assert(HWEIGHT16(0xffff) == 16);
> +	static_assert(HWEIGHT32(0x00000000U) == 0);
> +	static_assert(HWEIGHT32(0x12345678U) == 13);
> +	static_assert(HWEIGHT32(0xffffffffU) == 32);
> +	static_assert(HWEIGHT64(0x0000000000000000ULL) == 0);
> +	static_assert(HWEIGHT64(0x0123456789abcdefULL) == 32);
> +	static_assert(HWEIGHT64(0xffffffffffffffffULL) == 64);
> +	static_assert(HWEIGHT(0x0123456789abcdefULL) == 32);
> +
> +	KUNIT_EXPECT_EQ(test, hweight8(0x00), 0U);
> +	KUNIT_EXPECT_EQ(test, hweight8(0xa5), 4U);
> +	KUNIT_EXPECT_EQ(test, hweight8(0xff), 8U);
> +	KUNIT_EXPECT_EQ(test, HWEIGHT8(0xa5), 4U);
> +
> +	KUNIT_EXPECT_EQ(test, hweight16(0x0000), 0U);
> +	KUNIT_EXPECT_EQ(test, hweight16(0x5a5a), 8U);
> +	KUNIT_EXPECT_EQ(test, hweight16(0xffff), 16U);
> +	KUNIT_EXPECT_EQ(test, HWEIGHT16(0x5a5a), 8U);
> +
> +	KUNIT_EXPECT_EQ(test, hweight32(0x00000000U), 0U);
> +	KUNIT_EXPECT_EQ(test, hweight32(0x12345678U), 13U);
> +	KUNIT_EXPECT_EQ(test, hweight32(0xffffffffU), 32U);
> +	KUNIT_EXPECT_EQ(test, HWEIGHT32(0x12345678U), 13U);
> +
> +	KUNIT_EXPECT_EQ(test, hweight64(0x0000000000000000ULL), 0UL);
> +	KUNIT_EXPECT_EQ(test, hweight64(0x0123456789abcdefULL), 32UL);
> +	KUNIT_EXPECT_EQ(test, hweight64(0xffffffffffffffffULL), 64UL);
> +	KUNIT_EXPECT_EQ(test, HWEIGHT64(0x0123456789abcdefULL), 32U);
> +	KUNIT_EXPECT_EQ(test, HWEIGHT(0x0123456789abcdefULL), 32U);
> +}
> +
>  static struct kunit_case bitops_test_cases[] = {
>  	KUNIT_CASE_PARAM(test_set_bit_clear_bit, bitops_gen_params),
>  	KUNIT_CASE_PARAM(test_change_bit, bitops_gen_params),
> @@ -188,6 +401,12 @@ static struct kunit_case bitops_test_cases[] = {
>  #ifdef CONFIG_64BIT
>  	KUNIT_CASE_PARAM(test_get_count_order_long, order_long_gen_params),
>  #endif
> +	KUNIT_CASE(test_hweight8),
> +	KUNIT_CASE(test_hweight16),
> +	KUNIT_CASE(test_hweight32),
> +	KUNIT_CASE(test_hweight64),
> +	KUNIT_CASE(test_hweight_long),
> +	KUNIT_CASE(test_hweight_const),
>  	{},
>  };
>  
> 
> ---
> base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d
> change-id: 20261202-bitops-hweight-b04ab21f2122
> 
> Best regards,
> -- 
> Masaharu Noguchi <nogunix@gmail.com>
