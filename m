Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796664750;
	b=rQVxPCIeGNLUAw979sErQdKiEfw6SSiKtckbcMAjCTj2nipiLfHjVrxk7tVl08TiJR7N
	 Q5toAtk1k6Rxs6t7iZyUH6geAzOSkHl0daUgwEvznk/rkkcieypBuod//555K24OBzE4H
	 yQPQL4lAAwrc6JsDVLsTg4R+Kx8CE2Q1sfR+LmsH9qeU5QKNPxy/BkchsXyM2OT93ysje
	 8XCoHiiMctd4P7y2tdV+p+ny+JS46WrxJmdo60p3crkZfycouhJTjRWjQKFB9ECskWG9E
	 UgTiNfeSqa+fMR0XT7MKgR8rSxE/jWg4k3Ucz84WmC3YSfmXanwz7y9i0AeWnbqnnjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664750;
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
	bh=9wLujygF9Rc7NFCe8yFi51R8DogNdeMfogOyRdHj14Y=;
	b=wNRrOXmnGJvTNIPjCkZx5Ei7R9gob5vHegG+CEA1td2Ivbn7nmkcr/hqaNurytZF0XCJ
	 fHxoXHZJ6+A2xNJIffJ9skwtzvJGfrxOcDLgP4RFY5/oVnS9/+rkPNAnsvgvaCB8LyhJU
	 MArOs2Q20eNvinfw05c+NQYd0uxLUhLmfBOvialo47NCbZJ42gu0hA3jPJTVpGVxm3fJj
	 5cw4u4in2FRD4os9AZap3vqeloQJzoXJv3/62qZO4GYn11Kz8HELZk80YkGgCs5rqiXEi
	 d6N10LjFKZmakO7NgVEQsOGM/8D9YiLtpITk5PK+MiaratgWqmuEPLMp0sdjIkYzTSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=iIHasb21;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.66
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012066.outbound.protection.outlook.com [52.101.43.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FC6F606A336;
	Mon,  7 Dec 2026 17:32:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FC6F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=iIHasb21
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g3Ukbgs1/bSSQ2ablFqMiTvmy90g/5mCw/hRiO4K+KVo/BpzZTz3MXxap2l60DBei2R3zD+LgvGKbsZ1BDYWGtqfVv61dfhM5rjHR0hVLywYNE0GcMkGpoExxKnr2JGasbNNNwneCGqMn8gCQ2EPHPzUeICrygmCoETmC9Lmd6PGv8Hg9BnXWTBo2tbs95kO3aCqjqXW7J0tiyyMu3O87syggOrH6Mh7aY0iiV+K+QLx/DocpQpzZn+Vn/VlaBDKiIwtcyDVwMmyJm5I5avysYtAxNTI+hz0GMse+qipLwNOm6YgN0Su/NA0vGe6lImIq7ophZEMRzUlv1yl7lk21A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9wLujygF9Rc7NFCe8yFi51R8DogNdeMfogOyRdHj14Y=;
 b=DPcKWqE1iz7zM5uNsRtMu+ooHpiQjnAmshpucWgzTR7z/F5kwYZvQ6rmIJkR+dvkQjWVoQUzIn8Zcdvd5dMeTr9aOiHfKMuQgKTCjr4VhJDs94rZvYUrCBCsS3jKIX/GUnoW+HYIneID3Q4BfsNjE53H464dWTA9w78Xv3da3HjMKDs+ppgNo9Vf9daj9HB1t+k31dtxB5imknPQqAt3f9iN0t7nLpwPsZytbeHz8F/YeJHS72PTnvkMGJJMbAhT+MwqwQ2GxPwJZKITXtKaGqyzGSyb2sP3jp7ICyaC0497o/zyNzv4H7Q3GGpCYoCjsruxG0wJXiBFDyTMkljBKQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9wLujygF9Rc7NFCe8yFi51R8DogNdeMfogOyRdHj14Y=;
 b=iIHasb21U1IitLRDX7PINXxGMpq1gzZVd6LBWOqYInvN8jMymjtut8gWqaprL8BIsvwVF6Mnof8J7qKTvzhaNIoVsvjwGu3mx0YsRrLLG1RX77VJnHjFqQsowUim0lWD9s1YKBOnCLNWLVqdjZ4DTHTJg/C0NOVinU5bZmWoQeh1eYyJwq7bJtdCoqjwkvBdtLrADlEWRWCjBsnC/tzu0gZwReGOE4YTLvobF1Rdb3vD4CUSX+qG3ikeYiiAMFw+1LKyj1BH0ZeCD213Y9uSvRgPYK86x5qSAAoK2QVuoRzrKwHE66uv2j05cQQc/xtDKYH8yNnOaWiyN86yrpQUAw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SN6PR12MB2814.namprd12.prod.outlook.com (2603:10b6:805:72::33)
 by DS7PR12MB6094.namprd12.prod.outlook.com (2603:10b6:8:9d::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 17:32:25 +0000
Received: from SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59]) by SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59%2]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 17:32:24 +0000
Date: Mon, 7 Dec 2026 12:32:22 -0500
From: Yury Norov <ynorov@nvidia.com>
To: Masaharu Noguchi <nogunix@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Yury Norov <yury.norov@gmail.com>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	kunit-dev@googlegroups.com, linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] lib/tests: extend KUnit test for bitops with bitrev
 APIs
Message-ID: <axbtpmTQ2F9vXefr@yury>
References: <20261207-bitrev-kunit-v3-1-d4e4794dc8b9@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207-bitrev-kunit-v3-1-d4e4794dc8b9@gmail.com>
X-ClientProxiedBy: BN0PR04CA0196.namprd04.prod.outlook.com
 (2603:10b6:408:e9::21) To SN6PR12MB2814.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SN6PR12MB2814:EE_|DS7PR12MB6094:EE_
X-MS-Office365-Filtering-Correlation-Id: 59636178-5041-4889-6de5-08df54880e46
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|10070799003|23010399003|366016|11063799006|6133799003|22082099003|18002099003|3023799007|56012099006|261021121427099003|261021130227099003|261021123027099003|261028144727099003|261102123227099003|261022115727099003|261026121527099003|261022105027099003|261026130827099003|261026140227099003|261022113327099003|261022075727099003|261021135927099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	E/FIRTSjTlIV88RCEEc/o1PpLle2h0rRQ+4fEm+voo/QOfC3TKKrgw+TYk03K/noywdOm6RLMqa20iECEk8hzoZeGEUfnvinOdw/Ija5nTARlAsJhBJgKuRgWIfyiQ4GCslGzv6HYCxuARQsbOf5M+2VUmE162ODV+jbnZq878FW0ATnqSpEVzkEyL4adsAfgtWPWS2NSLEd+pK8Oieh2T1/1XeUv/sJLKO6GD+M6gJi4IFalbZiDFGRSYE1Pd6HYq4CyQAIY1nafE8sUZilGz4fCqLWtX6dGVUBoyh/bl91lhNfAYSPp6pEqsbtBCpcETG9LXcpNIAQpvC26q1m2aGtvP6mzVXAACmhkBlhXDwgBNA7OsksHAZ3xFEieMBb11nn1seTxMcZGMtvVQAzpq45lYCNT9zfUw/m3mj9OooNccrUj3P3s7aISYZp3X5RBxAs1uTpvlMhK7X12VPJoJOD1G0dO9PZQe0dvZi1OKfzyLwfVp8XoMkwvaEfkGuUzTTfnXeR3Nnz3M8p33CIJjM1Z3rA89vEF9nsgF8/kljTBIWikk1OvnseKlCSPOLag1/OSBxgq+w3XIA4AeNzMbWB7Dqu7K5rIDrEKZyiP5EiL9cUcgEd7t/CQFIU5Mmhcdsp6c6x7QicLJhVSCuMfN5IMYnB4IheLwUpEbJhbHw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR12MB2814.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(10070799003)(23010399003)(366016)(11063799006)(6133799003)(22082099003)(18002099003)(3023799007)(56012099006)(261021121427099003)(261021130227099003)(261021123027099003)(261028144727099003)(261102123227099003)(261022115727099003)(261026121527099003)(261022105027099003)(261026130827099003)(261026140227099003)(261022113327099003)(261022075727099003)(261021135927099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?6NsfRPAoOPg7iK8S1Sok3eXiK4+VRDQ12LE/sJqLNK3kRYjVBCQUN2ABxQ3/?=
 =?us-ascii?Q?UxXxaoEgoFcsAuhN9r7JW9yU+FjxtypOGOEAI7fZ4XbD1woaiaEjnq820F7E?=
 =?us-ascii?Q?cOcUUPdqqYdTPK/Q/pe5701PbH09Ro1O2xeSSz/+r1seeLWGp2fymm9H3d9q?=
 =?us-ascii?Q?EAXuZAwLvvUNy86GGGfZu2GynNDTrwukA2BQOt+fvINcbOVKkhRCEJnNQgoB?=
 =?us-ascii?Q?Crbp1xs3nxsCQBZHd5bbjDl+kCi4UxnScrJlmVjqkXJK/4vx4z5kjKf0m1/R?=
 =?us-ascii?Q?iq7i98mRFdTyBcSaSPjiCUb+ms/9GztWj/s5jZsX8IzpdhHZZ+sCPYOWgGGS?=
 =?us-ascii?Q?ar+EOL3NXz68Z2z/5Gs/JQC3+0aNOWawtsy1t2n0DvGs28BZkhfTaFZYodbw?=
 =?us-ascii?Q?YSGPNfLKUTAF/CYI2HM0YN1xEFGth8Xw4k66c6TH1c0AZ9yYNy1Kfk3kmi78?=
 =?us-ascii?Q?jiAJkPZiplcaV7NiGQZfm477RHT73uhCPqNVCfhkdfgdCEk7d/x9dhZtWmc8?=
 =?us-ascii?Q?nChoe6PQB0ZJblTsZY9O9iOtDiyN1m9xtNLpuH1T7trd8iHQ8SmNkVvRoIl4?=
 =?us-ascii?Q?mZeMOuZFVNHPFaaktrOMQMgqRPRLHCUgWrvghyZN4dAXCexY424V8WgihmSP?=
 =?us-ascii?Q?VCc6A0hgJcXgk6lmLYVnCrTQaMTNJQ9nxxW83gkRTMtLX6LLnFPpawZgl42d?=
 =?us-ascii?Q?mrXeY3ecsdS0ktJ/lqUj0fckaJHvQ07Z/0A51LTFxc3uc9clEqb0IQ9jwmNr?=
 =?us-ascii?Q?ZcwhOoReRERE2zAxAiIVm4LqpVv9ClT6NyAzHSypShg2jziXGc4ohrF8ZF3r?=
 =?us-ascii?Q?5oMwRzrphlWk5ixYgTSrEoLmaUpvXLxtmFbZELug39RjxD2BKPkArtrwjdX7?=
 =?us-ascii?Q?tmwcgogSBSNGK8Kzjy4gXH5NVUrY6jPL1Zdx01XYjC62f/q7cNViMdHYQisZ?=
 =?us-ascii?Q?Op25Cvq4VJTGkGBsTN4Mh3NSUPNG28YtTSGUYQ3CGGY7k1K1DDaJp1y8XKhV?=
 =?us-ascii?Q?DezCAMbZMid8YQYH/CTGZo0QfA9RdUxh4kqYw4qJ1zYF5AAZGB046RgWLLbP?=
 =?us-ascii?Q?JVlO27CRXm7jaw7JpA5mUkUvYhftf0L/xheivw/C60HoRxQvE66n1NFhL8OU?=
 =?us-ascii?Q?SyJB2aCj0BQGfk8pYQUvV5q4jurX5skBhkpxstefPNQ2Usn/dQfkLjr4ab+C?=
 =?us-ascii?Q?VryC4RlqH3aCxJ8WbV2vkWeH7QsPy+CJxpd32ZsZl9Gc6OuO03nXvjtbNGK/?=
 =?us-ascii?Q?mTBA4+lHdfIOuf7RPZfGFNqq8WzwZuM9CyaJlVPWMrNxjPGBN1SDCiVaF7OT?=
 =?us-ascii?Q?ylhFFroEf9lB3viz1XYaSY8fMM8YX0yuxQCyXHwlOwhX2jq4HzMJkOzZVlP2?=
 =?us-ascii?Q?3D0s8VGity0oTvQFeYnigWOjsdUGIQpBQmfVUOKgCwkCpKHZz3kBxMZbTotJ?=
 =?us-ascii?Q?2/xzvcSibzMTabgqiPdOsuIwLcYRDOgDXuZzOdx7ct12hbvBGgZPFDoJiRKJ?=
 =?us-ascii?Q?AQjWfGHEJPcEATl2F0KjE/PFt8Jm2fIK9iKO3dV3iPi3zVYJA2bmlzJq8rtc?=
 =?us-ascii?Q?btHLTiSKm1UKz37keIP8nj5TKx+ywLYX/PAGiFdUckiWwyc6CoCvLkcyCUJB?=
 =?us-ascii?Q?1ZlFNfiKyKw2/z+kAbOhnj8IuLEShKLP0j1KoYGzUCkv+vKkhdxKdUGMxstl?=
 =?us-ascii?Q?MB+M/M7QglpoFYZNakQtrOh4V/hVwqs89dckB/BaSk4Vn5CIcoW0Zjt1I0QD?=
 =?us-ascii?Q?z9xZu584UgewH5g7AZJWIdAj1CUMnILo5ND2U/mPkGpe1GMM8mHt?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 59636178-5041-4889-6de5-08df54880e46
X-MS-Exchange-CrossTenant-AuthSource: SN6PR12MB2814.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 17:32:24.3313
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LPLnJb2eP004BGNLEA1etFeQRBAzu9xvg29wV2ftLqGRiT3oHt89j5EX37z94CSO+LDbpEj8LyhYTWyCnY3UhQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6094

On Mon, Dec 07, 2026 at 02:21:18PM +0900, Masaharu Noguchi wrote:
> Extend the bitops KUnit test suite (lib/tests/bitops_kunit.c) to cover
> the bit reversal APIs in include/linux/bitrev.h, and have BITOPS_KUNIT
> select BITREVERSE:
> 
>  - bitrev8() (exhaustive over all 256 u8 values plus involution check)
>  - bitrev16(), bitrev32(), and bitrev8x4() (boundary patterns,
>    involution checks, and single-bit / inverted single-bit sweeps)
>  - compile-time constant evaluation via BUILD_BUG_ON()
> 
> Runtime tests use OPTIMIZER_HIDE_VAR() to ensure the runtime
> architecture/generic table implementation is exercised rather than
> folded into the compile-time constant path.
> 
> Tested under ARCH=um with:
>   ./tools/testing/kunit/kunit.py run \
>     --kconfig_add CONFIG_BITOPS_KUNIT=y 'bitops'
> 
> Sample KUnit output:
> 
>     [PASSED] test_bitrev8
>     [PASSED] test_bitrev16
>     [PASSED] test_bitrev32
>     [PASSED] test_bitrev8x4
>     [PASSED] test_bitrev_const
>     ===================== [PASSED] bitops ======================
>     Testing complete. Ran 39 tests: passed: 39
> 
> Also verified W=1 compilation of lib/tests/bitops_kunit.o with no
> warnings.
> 
> Signed-off-by: Masaharu Noguchi <nogunix@gmail.com>
> ---
> Note: An LLM (Gemini) was used to help draft the initial test cases and
> commit message; all changes were reviewed, verified, and signed off by 
> the submitter.
> ---
> Changes in v3:
> - Add inverted single-bit sweep to test_bitrev8x4() to match the commit
>   message (missed in v2; reported by Yury Norov).
> - Drop redundant KUNIT_EXPECT_EQ() calls in test_bitrev_const() that
>   repeated the preceding BUILD_BUG_ON() checks (suggested by Yury Norov).
> - Link to v2: https://lore.kernel.org/r/20261206-bitrev-kunit-v2-1-9d5f63c52774@gmail.com
> 
> Changes in v2:
> - Merge the bitrev tests into lib/tests/bitops_kunit.c and have
>   BITOPS_KUNIT select BITREVERSE instead of adding a separate
>   bitrev_kunit.c module (suggested by Yury Norov).
> - Link to v1: https://lore.kernel.org/r/20261205-bitrev-kunit-v1-1-f8b712691e04@gmail.com
> ---
>  lib/Kconfig.debug        |   1 +
>  lib/tests/bitops_kunit.c | 187 +++++++++++++++++++++++++++++++++++++++++++++++
>  2 files changed, 188 insertions(+)
> 
> diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
> index 2d22638ec13a..d9888fb8852c 100644
> --- a/lib/Kconfig.debug
> +++ b/lib/Kconfig.debug
> @@ -2726,6 +2726,7 @@ config TEST_SYSCTL
>  config BITOPS_KUNIT
>  	tristate "KUnit test for bitops" if !KUNIT_ALL_TESTS
>  	depends on KUNIT
> +	select BITREVERSE

A random test shouldn't pick some core functionality. Please do it the
other way - protect the corresponding block in the test with #ifdef.


Please make sure your patch applies on top of -next or bitmap-for-next
cleanly.

Thanks,
Yury

>  	default KUNIT_ALL_TESTS
>  	help
>  	  This option enables the KUnit test for the bitops library
> diff --git a/lib/tests/bitops_kunit.c b/lib/tests/bitops_kunit.c
> index 7fd9d697f131..0f118218c9f5 100644
> --- a/lib/tests/bitops_kunit.c
> +++ b/lib/tests/bitops_kunit.c
> @@ -5,6 +5,9 @@
>   */
>  
>  #include <linux/bitops.h>
> +#include <linux/bitrev.h>
> +#include <linux/build_bug.h>
> +#include <linux/limits.h>
>  #include <linux/module.h>
>  #include <kunit/test.h>
>  
> @@ -179,6 +182,185 @@ static void test_get_count_order_long(struct kunit *test)
>  }
>  #endif
>  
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
> +		u32 inverted = ~single;
> +
> +		OPTIMIZER_HIDE_VAR(single);
> +		OPTIMIZER_HIDE_VAR(inverted);
> +		KUNIT_EXPECT_EQ(test, bitrev8x4(single), expected);
> +		KUNIT_EXPECT_EQ(test, bitrev8x4(inverted), ~expected);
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
> +}
> +
>  static struct kunit_case bitops_test_cases[] = {
>  	KUNIT_CASE_PARAM(test_set_bit_clear_bit, bitops_gen_params),
>  	KUNIT_CASE_PARAM(test_change_bit, bitops_gen_params),
> @@ -188,6 +370,11 @@ static struct kunit_case bitops_test_cases[] = {
>  #ifdef CONFIG_64BIT
>  	KUNIT_CASE_PARAM(test_get_count_order_long, order_long_gen_params),
>  #endif
> +	KUNIT_CASE(test_bitrev8),
> +	KUNIT_CASE(test_bitrev16),
> +	KUNIT_CASE(test_bitrev32),
> +	KUNIT_CASE(test_bitrev8x4),
> +	KUNIT_CASE(test_bitrev_const),
>  	{},
>  };
>  
> 
> ---
> base-commit: 0810bd27d7bbccb4f579f1fbb1afc98687c4c7c3
> change-id: 20261205-bitrev-kunit-0aa52a7ed8b2
> 
> Best regards,
> -- 
> Masaharu Noguchi <nogunix@gmail.com>
