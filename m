Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796499726;
	b=PJx3u6SLd+Vdcjjuk3IFc1LbA7W0+CeOep9gwr93L8dZB7vitUQ66zBUFCwZqSBKGemu
	 dCLJXvVJbn8TX+7T8X4kwF/MdLLuYKv/rkq6LFhrUV/WrC/C5A13Z1Vq4OqUYLadvSg9V
	 aFCNx+fSVF+uDLzSreKgbJ0YHcd3UgZgcqohHJ6mSXJ4JI1ARikhWdNI4XKU8EUQblg8Z
	 kgLJxpRtVEnzukttsfdzVETZDbpFxBzdbifnCafgdYh8ghpt9VIJtWR99hlxpwgNzzo8D
	 iDx6N7ND56ce3HlXceFl1ppDzue7km4pTKGzBdukk3KbJIBzpwaNSl4vVUoCZ6/cIig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796499726;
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
	bh=hi8QkSXSHF8QA3DXUjYoVnV/DIgVMt8cBLTcXGS1/3I=;
	b=y1xTp7wylnXJTVr2PW4c79wX0XhmC4HoCsIEnP0bEYiBRaKT0YINAQPQ2sUZjbsOxJR+
	 Lx6nT3r0E1wAo1TdbOy20E8eq1wIy1DcRhUE/hoZxWy1gQRv98RzJZXaRsvDuv3V6KpLX
	 uY5XTnIn4EGvDdJVxGFKQuF0emGhAaskgNkL7QNcMOhfvf5javG3EP1NKJVkgWU/F9KDe
	 YUcoxfLCRivDneAW5CUKEMFwWG0C1Ltx05j9tSAA90Y8b+fvWX09KEglwHm/ioWJEhH0q
	 /ZVuHSdyu03dYBtagQDqtgq7KLsw+b25a63ay1MloP7/hop++wWFtzOKRkE6bCGMeQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=SNnTyn4u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.48
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013048.outbound.protection.outlook.com [40.93.196.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BB4F606A31F;
	Sat,  5 Dec 2026 19:42:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BB4F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=SNnTyn4u
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=B/cKMpxk25SUa7JXy+NTM4CswX9wapOuj6a8ZkhiuDlKgxtulJBTUEztd50ZJ8ni9gspyZ5RrGLgNFAD9djoqEL+d7T/tefCsrSB2hoq4zLY6wS3uIl+THkP6M5gfQEmlmthFOpA6pFtpSTTa7Wl1jVeA+iassT7QfN9RNmLgwS/NyVT6ZVx83lgQxPOa/Ou3AqA4V68NcVW6OH4NjxZH1HYJNbuRLGwETrmWrLrLPXYgTHCLhE3XwMwwyQkPObWqB4Wvdm6VHRGtMQvtJS78o0ErSPVdPpfYVn0zNrRlSodmOTUBFJpVvfpG6GKOFCWRzVMJD8uFR0+htPHoRhGxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hi8QkSXSHF8QA3DXUjYoVnV/DIgVMt8cBLTcXGS1/3I=;
 b=Im4p/8BANs5JpRM+v34azC1au8Ho8zJOq+Oi6FJSP4mi5rIkmbEZRTh5Gw/FdaFMvI9Eq3BOkAarJwme2nNKZxdZ/IoJIrle68GVHUH/3zeqlegw5cUuFGBJD7qyEEE9820dhQNPB9/TmhUYcxd6Hrv44h9mdNlcbK37Dd14pjLvbAZarAIEaF8LjKZc6ed3WznGsOdQXx/9Bk5SRSShEI7PxmYezKQLXHqwAnoIMrWK/xevjSgc6kKJULqnfKDU6A6ZPjmMSvmYvN8SP/dfq3UFv6yLQKn5ayV4GG4wu8eCqAkpUAPQgZViyaVoKnqE/PrKAely8jjchLOP65qb9A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hi8QkSXSHF8QA3DXUjYoVnV/DIgVMt8cBLTcXGS1/3I=;
 b=SNnTyn4uNVEekO9v0rrcDNjhhAGk7vC0S/46CSub2oYeyfqyXf5/4gKpU6NHXn2kQ+Oz2dQGzXuYcvGTKL80s0ZmEdr7aRjk8Bd/Aar1Inthd4nenKiQMqg66ZddoyBgslejb7ZE7QJ/AIfGVyrSE6J7pW4uLBEESWcO4waDthMyN70YknJxfOXj8y9Sk+esJbtNNoQ3BzVnqyI7IaqpumvEEr8qNPtFNfJwQnSXodVse6HardqbCsZ444f/9g4CYrlrOjnVi0HSouIqMtyNJ62JSh4DvRthOiNtvHQkwecV4eOPDR5BBnziS3xpBDue9B6AtGLCvGgIkKdltgk0eg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SN6PR12MB2814.namprd12.prod.outlook.com (2603:10b6:805:72::33)
 by DS7PPF758100970.namprd12.prod.outlook.com (2603:10b6:f:fc02::947) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Sat, 5 Dec
 2026 19:42:01 +0000
Received: from SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59]) by SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59%6]) with mapi id 15.21.0688.010; Sat, 5 Dec 2026
 19:42:01 +0000
Date: Sat, 5 Dec 2026 14:41:58 -0500
From: Yury Norov <ynorov@nvidia.com>
To: Masaharu Noguchi <nogunix@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Yury Norov <yury.norov@gmail.com>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	kunit-dev@googlegroups.com, linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] lib/tests: add KUnit tests for bitrev
Message-ID: <axRpBn3NLRvC8kET@yury>
References: <20261205-bitrev-kunit-v1-1-f8b712691e04@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261205-bitrev-kunit-v1-1-f8b712691e04@gmail.com>
X-ClientProxiedBy: MN2PR16CA0043.namprd16.prod.outlook.com
 (2603:10b6:208:234::12) To SN6PR12MB2814.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SN6PR12MB2814:EE_|DS7PPF758100970:EE_
X-MS-Office365-Filtering-Correlation-Id: 60c47350-bd5f-4626-bb9a-08df5307d478
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|10070799003|366016|1800799024|6133799003|11063799006|261009223027099003|3023799007|22082099003|18002099003|261028144727099003|56012099006|261026140227099003|261026121527099003|261022113327099003|261021123027099003|261026130827099003|261022075727099003|261022105027099003|261022115727099003|10067099003|261021121427099003|261021130227099003|261102123227099003|261021135927099003;
X-Microsoft-Antispam-Message-Info:
	Gxb6r9pYAQ2igkeL6LbJy8oBQOWseg8Appq6MNKtR8fLf38fZRGDWq4sQkCwo+0Dv462s14D/JJ5v4QAYHIxRedgYTg2XK1eauAnj8iYa5LDRCpmG2jQ8KG3XgoLRWlTmzmFXdXHZ3lCJu+JYj/2GM+4Wldvg3LViZ63abgaLTTJGeIBmFNwEPunxCrOqZAv5yrUpWmXhRmSuzD8p+j5KIyBlTo+X57FkH2WBH6/tnfQaXaad6lZvfYKLVU2LF0oZjZrdDFl5Z339stjUx6enoUNy24OO/pv+SVo7smVtYPntJ7hI6YHo2fye4OR3KzgHzgOjLuNVJ6sY3YJYQeJAYwX0UxgvsCm10AkH3p5M6+6nDIjyIjwj7IvMuuSmAdVZmeBxsSytNm8u88HEFNMjBT05ByooBBrytpHTJQvRd6h0PFeFWL/sMSyiCpo9DOo4Mfe8O5w5wGlSTzrlNM7Jlw7b2SeXFmhxbbIDNJBeQizs2Idz2EE61hfrGMtw65iKpDZNpxCiTqMDOXqncA8T3QYvRvUL9c9nVe/ar6LKQdLg27CGcGokzp988bKPmLL5ro4DEIRHWTx3EUrVe6+0/HnvX7tgAsoXENApeMz8X5P1qWeNxK+4Y03LoFa7V96jqsp2S8fECnaPLI/mIC0QighyF0khAtTRD2ETt/xvDQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR12MB2814.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(10070799003)(366016)(1800799024)(6133799003)(11063799006)(261009223027099003)(3023799007)(22082099003)(18002099003)(261028144727099003)(56012099006)(261026140227099003)(261026121527099003)(261022113327099003)(261021123027099003)(261026130827099003)(261022075727099003)(261022105027099003)(261022115727099003)(10067099003)(261021121427099003)(261021130227099003)(261102123227099003)(261021135927099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?IRNSnj8AVtA2LuMP3nPbqXLSRNeWMpYHdqy/l0FbMZSecLEExW+GvIupObBk?=
 =?us-ascii?Q?AEVkd1I/fhJRzyxtRtfxWOEhKmm1xarlXF1xPwgAaTpeKQqujxygp7gHkd2w?=
 =?us-ascii?Q?ujgIJD/SJIM+EhgfW5CcHwdehZ/33d3muFF+u9T7Alp0H/4vpJaLMoeEWKdw?=
 =?us-ascii?Q?XSbBnloGj0qs4vdkGqJsun5ajkwsm1GwtpSQ7cL8lLV1LG5rE+8pQOTv1EPJ?=
 =?us-ascii?Q?510ARWFAJHHNLkpSI0NOT24ZTNq5+0k5oklQQKatr66ti/eNkcfgk3chkmsp?=
 =?us-ascii?Q?cRpnVnkPw0vjictLyrISovGZf2apBwX17Kx0e92d4UKgJshhlo8BiQa1c61j?=
 =?us-ascii?Q?rhAHz+nRMyNk+M7mpz/OdJerUI+Zn24xqpZWhWT/+uNMwYTYGu2+2YoH2Jzi?=
 =?us-ascii?Q?WvOPoQIilL4BoB/UCChoQa17a3HhSWfconcbf6Xq0Yr610auwEGIAUO08/JR?=
 =?us-ascii?Q?yxTYDvIHVzpJSMHCeZwbTES4KXi2mL+14pkimAL9HEftANrG0Z+OMXrDzn4u?=
 =?us-ascii?Q?9rprWwtg4M2XShPRgKsHSX5knncZmbZ4Ercj1LkJzFGEJJB5A+72+uXLX7j0?=
 =?us-ascii?Q?k7Fbyme+bTjdikOxLzC94ykPJwEk1+INhImRM6oPR5GbNldwpN8VjLXDH8P8?=
 =?us-ascii?Q?mDtzvxFmRxg2DXy6EAGVFWjj/LnjwamTrPnwH4Ki6iZsIAm/Dn/CbgGA09Oh?=
 =?us-ascii?Q?SldPBjbriHBnhY5zFG3mvxjCwfujzgLKLEyo11IhuvHFis/6BR47PriLTbsM?=
 =?us-ascii?Q?eaEP0mhrTJiwUFbSHH/qLtDPug/6y88QRBvJoFbhxNfnfBsCKy82rMxwBJhG?=
 =?us-ascii?Q?SAVjiZj3FZrFqi7UxogT3YZp0T6mLvueiyOWH+Q9lkFuxNgjX7j7mnbKUiZ9?=
 =?us-ascii?Q?4hKg2k3NcR2cyiCA9kKYiH1YX1SZwyLRe1RrxyuDRM6zZjyrOPbm2mUYSox4?=
 =?us-ascii?Q?sQQkUVeR8AWicksGPmXmnKlSq/El+HhNt2wY3C47pHL4vDpfoRGoq9gzNB3H?=
 =?us-ascii?Q?5uuqKQ4A5J5TsiMPlPqm4FuIaXGPYWrUZ9JxJdzfyzKGoyo3fA/Qkjl/S/tL?=
 =?us-ascii?Q?e58WiuR9dSCkmG/iqOfUyLsdaovbOBOT+9/v4cRhs0K8ljWn9bIrCbkHLNLd?=
 =?us-ascii?Q?bExbAF5G7fsrX5toZbVIouEz2xjUmNKms1dH+pJbzVtPTffc32n8Vk75LpNV?=
 =?us-ascii?Q?gkDXXC7VPbQs9xTpj8emtZydwhkZrSaVntzvSNX6MR+toyaqc80h6LOcr6CO?=
 =?us-ascii?Q?2X1UMWrcb5mrsqaEiy+SjwXeG7GQLB/w3zc2e1B7FZV2KlTp+bSOavEM/7Zw?=
 =?us-ascii?Q?8hEZwDiP2ir9OEWSJTrterUJIuE8WAU2BwrhBn4PyUDhwdX75vgbIVNGoKdY?=
 =?us-ascii?Q?bpivBN070lPvnRkvoJXNm2undYME/yTVbBMFt015lqOKQrIcuoQy6meh6JSw?=
 =?us-ascii?Q?Kvx7Oa+8DANoLItkiihl/XJkh3EbSYBW612gnTJwg19BGG9LQOAsivGNIWN/?=
 =?us-ascii?Q?M1X+DOn5H1+0rGYEXkjXcA0ZfITX5ROFV+3sxDl/xxTdOAaUx3XL7Bp8+6Nc?=
 =?us-ascii?Q?3pqDBEtFXnfymHKmGKQ3HnR9XnWlMSldEszeZwz2fisJYMYigOweNLVV2vBn?=
 =?us-ascii?Q?xOyco8KBH6r6uYFo197xRk2+aAoxCG95MqQDxVrgJmh1N5uhpo86WUJLtEVf?=
 =?us-ascii?Q?Z/RXKjpPRixOVOKDjmErytLAFY/t4DY+T9bySQlEeZ1q6TpGrArtFFZ6StWZ?=
 =?us-ascii?Q?pPNfMDt4YQtJucHd1FSTmdWdc2B4/b5/NayNOzodz9bth1YhBw2C?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 60c47350-bd5f-4626-bb9a-08df5307d478
X-MS-Exchange-CrossTenant-AuthSource: SN6PR12MB2814.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 19:42:00.7694
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eeRBHdFluXAEwUoy3wlTfzdd4m+Tk4P+wDIrUnEPp7qeFPT2LBcIn0l3FzQQSbyS0aFK1pRFRwhHG6Vn0bejcg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PPF758100970

On Sat, Dec 05, 2026 at 06:02:50PM +0900, Masaharu Noguchi wrote:
> Add a KUnit test suite (lib/tests/bitrev_kunit.c) for the bit reversal
> APIs in include/linux/bitrev.h:
> 
>  - bitrev8() (exhaustive over all 256 u8 values plus involution check)
>  - bitrev16(), bitrev32(), and bitrev8x4() (boundary patterns,
>    involution checks, and single-bit / inverted single-bit sweeps)
>  - compile-time constant evaluation via BUILD_BUG_ON() and runtime
>    verification of constant expressions
> 
> Runtime tests use OPTIMIZER_HIDE_VAR() to ensure the runtime
> architecture/generic table implementation is exercised rather than
> folded into the compile-time constant path.
> 
> Tested under ARCH=um with:
>   ./tools/testing/kunit/kunit.py run \
>     --kconfig_add CONFIG_BITREV_KUNIT_TEST=y 'bitrev'
> 
> Sample KUnit output:
> 
>     [PASSED] test_bitrev8
>     [PASSED] test_bitrev16
>     [PASSED] test_bitrev32
>     [PASSED] test_bitrev8x4
>     [PASSED] test_bitrev_const
>     ===================== [PASSED] bitrev ======================
>     Testing complete. Ran 5 tests: passed: 5
> 
> Also verified W=1 compilation of lib/tests/bitrev_kunit.o with no
> warnings.
> 
> Signed-off-by: Masaharu Noguchi <nogunix@gmail.com>

Can you make it a part of bitops_kunit.c? We don't need a separate
unit for each bit op, I think.

> ---
> Note: An LLM (Gemini) was used to help draft the initial test cases and
> commit message; all changes were reviewed, verified, and signed off by 
> the submitter.
> ---
>  MAINTAINERS              |   1 +
>  lib/Kconfig.debug        |  15 ++++
>  lib/tests/Makefile       |   1 +
>  lib/tests/bitrev_kunit.c | 215 +++++++++++++++++++++++++++++++++++++++++++++++
>  4 files changed, 232 insertions(+)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 84cb98ef4c49..596ecc59a139 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -4847,6 +4847,7 @@ F:	lib/bitrev.c
>  F:	lib/hweight.c
>  F:	lib/test_bitops.c
>  F:	lib/tests/bitops_kunit.c
> +F:	lib/tests/bitrev_kunit.c
>  F:	tools/*/bitops*
>  
>  BITOPS API BINDINGS [RUST]
> diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
> index 2d22638ec13a..e9cbdd50e437 100644
> --- a/lib/Kconfig.debug
> +++ b/lib/Kconfig.debug
> @@ -2736,6 +2736,21 @@ config BITOPS_KUNIT
>  
>  	  If unsure, say N.
>  
> +config BITREV_KUNIT_TEST
> +	tristate "KUnit test for bitrev" if !KUNIT_ALL_TESTS
> +	depends on KUNIT
> +	select BITREVERSE
> +	default KUNIT_ALL_TESTS
> +	help
> +	  This builds the bitrev KUnit test suite.
> +	  It tests bitrev8(), bitrev16(), bitrev32(), and bitrev8x4(),
> +	  covering both runtime and compile-time constant evaluation paths.
> +
> +	  For more information on KUnit and unit tests in general please refer
> +	  to the KUnit documentation in Documentation/dev-tools/kunit/.
> +
> +	  If unsure, say N.
> +
>  config BITFIELD_KUNIT
>  	tristate "KUnit test bitfield functions at runtime" if !KUNIT_ALL_TESTS
>  	depends on KUNIT
> diff --git a/lib/tests/Makefile b/lib/tests/Makefile
> index df0537e1b91f..bda89cb3d278 100644
> --- a/lib/tests/Makefile
> +++ b/lib/tests/Makefile
> @@ -7,6 +7,7 @@ CFLAGS_bitfield_kunit.o := $(DISABLE_STRUCTLEAK_PLUGIN)
>  obj-$(CONFIG_842_DECOMPRESS_KUNIT_TEST) += 842_decompress_kunit.o
>  obj-$(CONFIG_BASE64_KUNIT) += base64_kunit.o
>  obj-$(CONFIG_BITOPS_KUNIT) += bitops_kunit.o
> +obj-$(CONFIG_BITREV_KUNIT_TEST) += bitrev_kunit.o
>  obj-$(CONFIG_BITFIELD_KUNIT) += bitfield_kunit.o
>  obj-$(CONFIG_BITS_TEST) += test_bits.o
>  obj-$(CONFIG_SHDI3_KUNIT_TEST) += shdi3_kunit.o
> diff --git a/lib/tests/bitrev_kunit.c b/lib/tests/bitrev_kunit.c
> new file mode 100644
> index 000000000000..83d9ec7a2a26
> --- /dev/null
> +++ b/lib/tests/bitrev_kunit.c
> @@ -0,0 +1,215 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * KUnit tests for bitrev8(), bitrev16(), bitrev32(), and bitrev8x4().
> + *
> + * Exercises both the runtime implementation (architecture-specific or
> + * generic table lookup) and the compile-time constant evaluation paths
> + * defined in include/linux/bitrev.h.
> + */
> +#include <kunit/test.h>
> +
> +#include <linux/bitops.h>
> +#include <linux/bitrev.h>
> +#include <linux/build_bug.h>
> +#include <linux/limits.h>
> +#include <linux/module.h>
> +
> +static u32 reference_bitrev(u32 val, unsigned int bits)
> +{
> +	u32 res = 0;
> +	unsigned int i;
> +
> +	for (i = 0; i < bits; i++) {
> +		res = (res << 1) | (val & 1U);
> +		val >>= 1;
> +	}
> +
> +	return res;
> +}
> +
> +static void test_bitrev8(struct kunit *test)
> +{
> +	unsigned int i;
> +
> +	for (i = 0; i <= U8_MAX; i++) {
> +		u8 val = i;
> +		u8 rev;
> +
> +		OPTIMIZER_HIDE_VAR(val);
> +		rev = bitrev8(val);
> +		KUNIT_EXPECT_EQ(test, rev, (u8)reference_bitrev(i, 8));
> +
> +		OPTIMIZER_HIDE_VAR(rev);
> +		KUNIT_EXPECT_EQ(test, bitrev8(rev), (u8)i);
> +	}
> +}
> +
> +static void test_bitrev16(struct kunit *test)
> +{
> +	static const struct {
> +		u16 val;
> +		u16 expected;
> +	} cases[] = {
> +		{ 0x0000, 0x0000 },
> +		{ 0x0001, 0x8000 },
> +		{ 0x8000, 0x0001 },
> +		{ 0x00ff, 0xff00 },
> +		{ 0xff00, 0x00ff },
> +		{ 0x5555, 0xaaaa },
> +		{ 0xaaaa, 0x5555 },
> +		{ 0x0f0f, 0xf0f0 },
> +		{ 0x1234, 0x2c48 },
> +		{ U16_MAX, U16_MAX },
> +	};
> +	unsigned int i;
> +
> +	for (i = 0; i < ARRAY_SIZE(cases); i++) {
> +		u16 val = cases[i].val;
> +		u16 rev;
> +
> +		OPTIMIZER_HIDE_VAR(val);
> +		rev = bitrev16(val);
> +		KUNIT_EXPECT_EQ(test, rev, cases[i].expected);
> +
> +		OPTIMIZER_HIDE_VAR(rev);
> +		KUNIT_EXPECT_EQ(test, bitrev16(rev), cases[i].val);
> +	}
> +
> +	for (i = 0; i < 16; i++) {
> +		u16 single = BIT(i);
> +		u16 expected = BIT(15 - i);
> +		u16 inverted = ~single;
> +
> +		OPTIMIZER_HIDE_VAR(single);
> +		OPTIMIZER_HIDE_VAR(inverted);
> +		KUNIT_EXPECT_EQ(test, bitrev16(single), expected);
> +		KUNIT_EXPECT_EQ(test, bitrev16(inverted), (u16)~expected);
> +	}
> +}
> +
> +static void test_bitrev32(struct kunit *test)
> +{
> +	static const struct {
> +		u32 val;
> +		u32 expected;
> +	} cases[] = {
> +		{ 0x00000000U, 0x00000000U },
> +		{ 0x00000001U, 0x80000000U },
> +		{ 0x80000000U, 0x00000001U },
> +		{ 0x0000ffffU, 0xffff0000U },
> +		{ 0xffff0000U, 0x0000ffffU },
> +		{ 0x55555555U, 0xaaaaaaaaU },
> +		{ 0xaaaaaaaaU, 0x55555555U },
> +		{ 0x12345678U, 0x1e6a2c48U },
> +		{ U32_MAX, U32_MAX },
> +	};
> +	unsigned int i;
> +
> +	for (i = 0; i < ARRAY_SIZE(cases); i++) {
> +		u32 val = cases[i].val;
> +		u32 rev;
> +
> +		OPTIMIZER_HIDE_VAR(val);
> +		rev = bitrev32(val);
> +		KUNIT_EXPECT_EQ(test, rev, cases[i].expected);
> +
> +		OPTIMIZER_HIDE_VAR(rev);
> +		KUNIT_EXPECT_EQ(test, bitrev32(rev), cases[i].val);
> +	}
> +
> +	for (i = 0; i < 32; i++) {
> +		u32 single = BIT(i);
> +		u32 expected = BIT(31 - i);
> +		u32 inverted = ~single;
> +
> +		OPTIMIZER_HIDE_VAR(single);
> +		OPTIMIZER_HIDE_VAR(inverted);
> +		KUNIT_EXPECT_EQ(test, bitrev32(single), expected);
> +		KUNIT_EXPECT_EQ(test, bitrev32(inverted), ~expected);
> +	}
> +}
> +
> +static void test_bitrev8x4(struct kunit *test)
> +{
> +	static const struct {
> +		u32 val;
> +		u32 expected;
> +	} cases[] = {
> +		{ 0x00000000U, 0x00000000U },
> +		{ 0x01020408U, 0x80402010U },
> +		{ 0x80402010U, 0x01020408U },
> +		{ 0x55555555U, 0xaaaaaaaaU },
> +		{ 0xaaaaaaaaU, 0x55555555U },
> +		{ 0x0f0f0f0fU, 0xf0f0f0f0U },
> +		{ 0x12345678U, 0x482c6a1eU },
> +		{ U32_MAX, U32_MAX },
> +	};
> +	unsigned int i;
> +
> +	for (i = 0; i < ARRAY_SIZE(cases); i++) {
> +		u32 val = cases[i].val;
> +		u32 rev;
> +
> +		OPTIMIZER_HIDE_VAR(val);
> +		rev = bitrev8x4(val);
> +		KUNIT_EXPECT_EQ(test, rev, cases[i].expected);
> +
> +		OPTIMIZER_HIDE_VAR(rev);
> +		KUNIT_EXPECT_EQ(test, bitrev8x4(rev), cases[i].val);
> +	}
> +
> +	for (i = 0; i < 32; i++) {
> +		unsigned int byte_shift = (i / 8) * 8;
> +		unsigned int bit_in_byte = i % 8;
> +		u32 single = BIT(i);
> +		u32 expected = BIT(byte_shift + (7 - bit_in_byte));
> +
> +		OPTIMIZER_HIDE_VAR(single);
> +		KUNIT_EXPECT_EQ(test, bitrev8x4(single), expected);

Commit message claims you test inverted single-bit, which is not the
case here.

> +	}
> +}
> +
> +static void test_bitrev_const(struct kunit *test)
> +{
> +	BUILD_BUG_ON(bitrev8(0x00) != 0x00);
> +	BUILD_BUG_ON(bitrev8(0x01) != 0x80);
> +	BUILD_BUG_ON(bitrev8(0xa5) != 0xa5);
> +	BUILD_BUG_ON(bitrev8(0x12) != 0x48);
> +	BUILD_BUG_ON(bitrev8(0xff) != 0xff);
> +
> +	BUILD_BUG_ON(bitrev16(0x0000) != 0x0000);
> +	BUILD_BUG_ON(bitrev16(0x1234) != 0x2c48);
> +	BUILD_BUG_ON(bitrev16(0xffff) != 0xffff);
> +
> +	BUILD_BUG_ON(bitrev32(0x00000000U) != 0x00000000U);
> +	BUILD_BUG_ON(bitrev32(0x12345678U) != 0x1e6a2c48U);
> +	BUILD_BUG_ON(bitrev32(0xffffffffU) != 0xffffffffU);
> +
> +	BUILD_BUG_ON(bitrev8x4(0x00000000U) != 0x00000000U);
> +	BUILD_BUG_ON(bitrev8x4(0x12345678U) != 0x482c6a1eU);
> +	BUILD_BUG_ON(bitrev8x4(0xffffffffU) != 0xffffffffU);
> +
> +	KUNIT_EXPECT_EQ(test, bitrev8(0x12), (u8)0x48);
> +	KUNIT_EXPECT_EQ(test, bitrev16(0x1234), (u16)0x2c48);
> +	KUNIT_EXPECT_EQ(test, bitrev32(0x12345678U), 0x1e6a2c48U);
> +	KUNIT_EXPECT_EQ(test, bitrev8x4(0x12345678U), 0x482c6a1eU);

The KUNIT_EXPECT_EQ()s repeat the BUILD_BUG_ON() checks. What for do
you need them?

> +}
> +
> +static struct kunit_case bitrev_test_cases[] = {
> +	KUNIT_CASE(test_bitrev8),
> +	KUNIT_CASE(test_bitrev16),
> +	KUNIT_CASE(test_bitrev32),
> +	KUNIT_CASE(test_bitrev8x4),
> +	KUNIT_CASE(test_bitrev_const),
> +	{},
> +};
> +
> +static struct kunit_suite bitrev_test_suite = {
> +	.name = "bitrev",
> +	.test_cases = bitrev_test_cases,
> +};
> +
> +kunit_test_suite(bitrev_test_suite);
> +
> +MODULE_DESCRIPTION("KUnit tests for bitrev");
> +MODULE_LICENSE("GPL");
> 
> ---
> base-commit: 0810bd27d7bbccb4f579f1fbb1afc98687c4c7c3
> change-id: 20261205-bitrev-kunit-0aa52a7ed8b2
> 
> Best regards,
> -- 
> Masaharu Noguchi <nogunix@gmail.com>
