Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796756869;
	b=2UssIVierr++z/rw71+l5baXWKAUP4/qY/y/kgFskBJ7Ea2MRoEKsSEILLD5SBLLtDr0
	 p5XvBzcZg76RCQhqJ+nNaEVEO4xiq299jejdzFhpdiYoNc4adVP4v2bVnDlUHEqlihons
	 huZhhIoU+oAobMqkIcv97UBRyE45uSiTW/3ofuw1ED/wRQJAVMSpBJ581OW0dcDNm45Ro
	 AHZbTFPl/oZwKeGVkG4IlJ2O6v1JqGTOmJD1WBV9iBUKGAYF6vuKdqst2Ahf8ftTW9+xb
	 5q0YXTWpeEcLxykkRRHU6ZU9nghbn9+PdckIL2LFyP4x4cmFcKSb+ktgjotAAUmiaXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756869;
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
	bh=FtvcDziJ1GDUJfoujwlUI2N3j1i/IzMVX4h7B1IIOE4=;
	b=GbZVvCg8oOhnrYXQwIKW8ST6jPHd7+snPzaEB4yhBJxZRfcNOYcBx7wE25XDOEwfsJfT
	 vvScb8iaGW5pXiU9u+QRyFavZ1Egu7ef7dIiocBpGW+NH1/xNNDx3zr0CxufigAuFq+9W
	 tNpdGpnhML1OcXl364q8cf9MaLORWnuuehbgC8eckQfQkZzXHe81bUnYRlYS0bA+QSWkL
	 vUz2rfXUJYYbXwhlpY58Tc/xVzODaMAPvMn0eLg26lKkFVatK71dtKCDLFWgrfT5gkhXn
	 RdyO4W2jSA2jGM2G7Xak7oM5z+BaRJX7ia2SbEaHMKjvaM/5EgD3yVDgYjIMzMh2zfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=aCNxHENj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.17
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012017.outbound.protection.outlook.com [52.101.43.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B62C606A6A4;
	Tue,  8 Dec 2026 19:07:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B62C606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=aCNxHENj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JWoL++DxQYC7I7gDqoZiT0m0GCShIu7ob5tRvYTwg18VStoK3bStFus3HxnWSrENhpBJrSjnXEFxAPun3dFk3JS+qKZZBfJrY0scfbNBaY8bAV/R1ISXEGTqSrtEdxQKP8b4WWiHGnoD+4BAzwDV3N2jZQ3G5tI6IpcGCN9Phx+rNJisb1IGGdqJRSmD1Hb1E1dSxh8Gd699+EHfaigCMK0S6JeP9iCYzvR+/VX5tNr0R4YsE7lHVqjATCuiGQ/qJPtt+57D4G2jeLaoETSriUB3+jBOvuGTTAvLPx2ZvopMufXISAjh6HSwyagqRZ6har6b3RbuXCmYhCi6jnJ+ZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FtvcDziJ1GDUJfoujwlUI2N3j1i/IzMVX4h7B1IIOE4=;
 b=miPrAWH9frRJq5dmThovQNo0qgcv+0X8nBrE74lKPPDjA1lW+GNnbI+kpGFJcbEPY7KsyKyXhXIQNyt7+lINUru76lQKgRyvcSNARTpRtS4byc1zPO6QKkc5SEywP5CzvtFthmTAJeXpVQEPOdrXMXRw71aRBjwPa+CsAAhe/4Z/7gtzp4cNuXRax2Gb5eKkxd5ofm/FhapdM6BEFvJ564R/akwXHu+xalZhslxTK0NHwkwMvztSDml59pIEBDVQKIteZKXIY0tCSZasqVj6wbSfCeYgH9JYgeEt6POSBcATOR+5TPqUO6m7F0CCuolDDkSN83PvGjcKfuO08E8amQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FtvcDziJ1GDUJfoujwlUI2N3j1i/IzMVX4h7B1IIOE4=;
 b=aCNxHENjqzTp5nNLKv5w2c65GrxYlEO7MNrY76MjTaR0Pxz01PUPXionF9ko3QAKQaPUs/D5piZhdCfNh6JFCNdEezkH848vi6mjTDnD5ti5ljWyxcvSA0ZejAZ0/tz+y8oe9Huw/jJ0nrRlGD4Po0Hy1qMjz+eQkyztzs7nefPD4CI5MJGCs/BobtuZr/VPuhv47UKMOfoKq45yKgnq5f3lC3bSXoGBjy6NQPrrGip6/fwipZjK8eh6nK3eqiVdU7HCpX8As8ccSlglDbnxxVPTiFJv7hbNp4hZuBYTr6dB/peW1olIaJSClYSAIpCuxceUwpAjaH4SUhoV+qrZgg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SN6PR12MB2814.namprd12.prod.outlook.com (2603:10b6:805:72::33)
 by IA1PR12MB8519.namprd12.prod.outlook.com (2603:10b6:208:44c::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 19:07:36 +0000
Received: from SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59]) by SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59%2]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 19:07:35 +0000
Date: Tue, 8 Dec 2026 14:07:33 -0500
From: Yury Norov <ynorov@nvidia.com>
To: Masaharu Noguchi <nogunix@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Yury Norov <yury.norov@gmail.com>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	kunit-dev@googlegroups.com, linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] lib/tests: extend KUnit test for bitops with bitrev
 APIs
Message-ID: <axhVdYKzzp1iaJ29@yury>
References: <20261208-bitrev-kunit-v4-1-8b2a0b9f1498@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-bitrev-kunit-v4-1-8b2a0b9f1498@gmail.com>
X-ClientProxiedBy: SJ0PR03CA0361.namprd03.prod.outlook.com
 (2603:10b6:a03:3a1::6) To SN6PR12MB2814.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SN6PR12MB2814:EE_|IA1PR12MB8519:EE_
X-MS-Office365-Filtering-Correlation-Id: e77b388a-808a-411f-fd83-08df555e84cf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|10070799003|366016|376014|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|260925022911599003|260925021911599003|260925021311599003|261022113327099003|261026130827099003|261022105027099003|261022115727099003|261026140227099003|261026121527099003|261022075727099003|261028144727099003|261009223027099003|261021121427099003|261021130227099003|261021123027099003|261021135927099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	fq/v/Cj+DSa0S04VWoz9qVewaVdqQ9nscSzI7iIqhTHTa54xEdaewgvu6GF0Osf5IcRANkk091RMaiiC65SFgBP9vP/bD9diUM4JoVxGo8xakToWIY5h9DqZviz5c81OHlHDovCC/cEjK2WCPcifIPYMs+cb+je7rHvtF+y8dQnkPyIzfe6x7jt8Vy0LbfIeblGEVF3hUOlFs1MA95LGpFNapyjctFV4p5l+azvz/kNkkviPW2gkM10A0aUBo60TcUhglYaP9VA2BxpFuFf5wCG3+ZD827sbULd6zTQ9B6CXK2pb3iEtx0qckkQMT7Sy2L1TMVv9H/J4+r9iiK0xvFzqyzQ/r8362PbbZ/NgD8j7N1Fw/o6fK+om4hVdfWZr4XB4TzOiY6EiVpnliSzeAQMeb1q4fo8BWUWEoKV9jhsDIGbqZcNCbYKZTSgmHab22SBgcMxHP+Jc4rvpn7HoC8Cf3Hjy9nKT6m0976zXYtEGTdux/gV2DrVMeV8+5g2DPzrsfWoz+PjqrItv3u1AxamDBekw86O53QncI3Y0lM00CnjY3AdOyMXnVYeL8Lz48DlmzP8BX/75JyL4m30j8lcr9Go/aoZwuCVZriCFIbq7BrBviyCpxFpEa3WKmSbOY9mWNUq/DuekDtREg3m/FA+YzzOK/Ui1mhBz4n+RLxQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR12MB2814.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(10070799003)(366016)(376014)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(260925022911599003)(260925021911599003)(260925021311599003)(261022113327099003)(261026130827099003)(261022105027099003)(261022115727099003)(261026140227099003)(261026121527099003)(261022075727099003)(261028144727099003)(261009223027099003)(261021121427099003)(261021130227099003)(261021123027099003)(261021135927099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?4VSui4rd6mEhmQ1rnvj2AUdRaUh4pmrQhKWmSFpYQSEeMoMRY5O1J/fZMfFi?=
 =?us-ascii?Q?7TkMq9HeHIq2yf0z7DbK1cocqUC0i9nC/IIUlaTBA8SeW2Roej0CQRi57BBW?=
 =?us-ascii?Q?Sz3GozL7ERSYvhZT8B1lrlT+LrxTbNyLcnk6lPK05ibg1SNoWNGARAR6MSeJ?=
 =?us-ascii?Q?D+Ls0J3uAahSywh5qax6KN+pYvzfDH5igBJbNp0rUVNZ+t4i1MscsbWQ/HVf?=
 =?us-ascii?Q?c6wSFdOE4Zgd7z1LwbLNkVd0fMv6bylTwo+yl5wJJLblsa4MJtHAG/b9Qm7t?=
 =?us-ascii?Q?QU27hYPmFnXKVVY9RP2s9gtvU/C/vpKYMKQhDPCEifBFcX/5nqJ4UJPFNGkO?=
 =?us-ascii?Q?+CPXV0pvcILKVnVBcspbzjHLMmd5ga2AW99feqqM9uw3RmKydfzzbya5TqKY?=
 =?us-ascii?Q?4ruMJ3oWIEsTOymoInF4sFxb1g6UZIDrxtFd1DzqnfvKMk0OEBzPzZ7Zc1XV?=
 =?us-ascii?Q?xVvD7cXeH/OkxMj3Xprxt6utneq0QKg7NkucVwKomBJ2H1ey0ysJ7TXs1YKk?=
 =?us-ascii?Q?nsO4lGlpLPcs2RPlicwRxlwPdJKl3iQS3XT41vq38eZ+Glk7Eo6bAf1gAWfx?=
 =?us-ascii?Q?3YTlv4uCvIRXY5WNF114uxEALggV9jt2osfuizl4LgUO2E921qvcb7ExjYdc?=
 =?us-ascii?Q?GBmRKBKX/aJq7Id8yBLrCBAAgxE7jDgKIrSdWzMcQy5BQhpWFHKANWYYJebz?=
 =?us-ascii?Q?2p62SZ4aKJ6IileyIpOID1bYLFs1JbFFFguTaZL2QVwhww3ri0rnYG+xJVpI?=
 =?us-ascii?Q?r+X7xboBF8jX+QiwcH5R8+1z/Y6CSzljyjHpPyUb+htAq9zzwXY3vwGWIdH0?=
 =?us-ascii?Q?l+c7tv5asZcHh9J+U9dgOzm0uHalQ3VmW5s7UIuvBXkAko8TANzpdsmPejle?=
 =?us-ascii?Q?6xzL5qaWUM+qAD6QGVLMYVxhC/NrhgwttTirqyopblJrpISGLGowhwumX3HJ?=
 =?us-ascii?Q?Nny2j3SlVkrO53q8QPXOTX3phiOMwaM6KD/wqcO2tzrb0CpioMl/qQm1knnZ?=
 =?us-ascii?Q?gu18e/n6f3YR0Fx9p7UxVS6bFuzOaahJg7NlzRQNUB+Cp/NCA9STaeSh2NWw?=
 =?us-ascii?Q?AY4PM/amYMKevpCF5hgjVyMZ1Ro5NhA2aBG5O2QpyXMxp4K7+B8xkCBOmW1n?=
 =?us-ascii?Q?9145v6gN7nGMxOo1YXMEpR4gwLMPmSGLgazr0QF8YOPWH/53ItTHt6ui44AS?=
 =?us-ascii?Q?AiCBPd471+P03z6C7w4IlGGEVsTuLBELXpVVCdb4bkLbHPlIPBw6Gwn2OZnH?=
 =?us-ascii?Q?8Mje7f/tHyApMHr427bFOGU46uQG8Zez6y0VAUZIxsZQiTeuVB7UgFeD0t02?=
 =?us-ascii?Q?ZKOaOHV4fl88vuFdoi9A1OXQQqnYPWJjEJWrdIFR+ZOE03bU4MpvhB/J51g8?=
 =?us-ascii?Q?ks7SweP9KT2ilT8sMlZG963eEL2gHNaW5iWkUUR5fBzcbZeAUbQaHJOeOm+T?=
 =?us-ascii?Q?h4F9+FZcoKIt4Elxks+WZxM7gVFyWPrlEE2u9XvC+P3qPMyJySpGRe03zzzP?=
 =?us-ascii?Q?Ls7GuVUCzo5hKWL0JTR/8m5DPmvsyNpytex9dH+U9Unkvz3j6PupV2KQZ7ce?=
 =?us-ascii?Q?8CvorJo3vXjLmRpMmbCMPp928J/0buDUrr9/3CI/M+UNihZKMGgmvDBiVIdu?=
 =?us-ascii?Q?zKoLiiO8be1bdqTVijr+ygSePswV8aegjzuNtJOtSzixmpPlKRLfCIK+d5Sd?=
 =?us-ascii?Q?LyJA1DqnEeGAOFBltlV6rNJRLrQmItTnYrhCtXw039GH2M7SDex5n+O3M2Qt?=
 =?us-ascii?Q?wUeOdNOausJYDFcetzAMNve/Xn6kupU9cgJZebu1tzVNxMTYCbmD?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e77b388a-808a-411f-fd83-08df555e84cf
X-MS-Exchange-CrossTenant-AuthSource: SN6PR12MB2814.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 19:07:35.5830
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KAj1jHtkTVCaHvZp47epOTxOJTfh9rznMg+0qJ2FH25PToiY8GRjOIZuzwP07OPCv70AzeuhasqrXdzfCBzIAQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB8519

On Tue, Dec 08, 2026 at 12:44:32PM +0900, Masaharu Noguchi wrote:
> Extend the bitops KUnit test suite (lib/tests/bitops_kunit.c) to cover
> the bit reversal APIs in include/linux/bitrev.h, guarded by
> CONFIG_BITREVERSE:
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
>     --kconfig_add CONFIG_BITREVERSE=y \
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
>     Testing complete. Ran 45 tests: passed: 45
> 
> Also verified W=1 compilation of lib/tests/bitops_kunit.o with no
> warnings.
> 
> Signed-off-by: Masaharu Noguchi <nogunix@gmail.com>

Added in bitmap-for-next. Thanks.

> ---
> Note: An LLM (Gemini) was used to help draft the initial test cases and
> commit message; all changes were reviewed, verified, and signed off by 
> the submitter.
> ---
> Changes in v4:
> - Drop 'select BITREVERSE' from BITOPS_KUNIT and guard the bitrev test
>   block with #ifdef CONFIG_BITREVERSE instead (suggested by Yury Norov).
> - Rebase onto bitmap-for-next (6de46ada1e65).
> - Link to v3: https://lore.kernel.org/r/20261207-bitrev-kunit-v3-1-d4e4794dc8b9@gmail.com
> 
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
>  lib/tests/bitops_kunit.c | 193 +++++++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 193 insertions(+)
> 
> diff --git a/lib/tests/bitops_kunit.c b/lib/tests/bitops_kunit.c
> index d2d906c4d240..a414597e113f 100644
> --- a/lib/tests/bitops_kunit.c
> +++ b/lib/tests/bitops_kunit.c
> @@ -5,6 +5,11 @@
>   */
>  
>  #include <linux/bitops.h>
> +#ifdef CONFIG_BITREVERSE
> +#include <linux/bitrev.h>
> +#include <linux/build_bug.h>
> +#include <linux/limits.h>
> +#endif
>  #include <linux/module.h>
>  #include <kunit/test.h>
>  
> @@ -392,6 +397,187 @@ static void test_hweight_const(struct kunit *test)
>  	KUNIT_EXPECT_EQ(test, HWEIGHT(0x0123456789abcdefULL), 32U);
>  }
>  
> +#ifdef CONFIG_BITREVERSE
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
> +#endif
> +
>  static struct kunit_case bitops_test_cases[] = {
>  	KUNIT_CASE_PARAM(test_set_bit_clear_bit, bitops_gen_params),
>  	KUNIT_CASE_PARAM(test_change_bit, bitops_gen_params),
> @@ -407,6 +593,13 @@ static struct kunit_case bitops_test_cases[] = {
>  	KUNIT_CASE(test_hweight64),
>  	KUNIT_CASE(test_hweight_long),
>  	KUNIT_CASE(test_hweight_const),
> +#ifdef CONFIG_BITREVERSE
> +	KUNIT_CASE(test_bitrev8),
> +	KUNIT_CASE(test_bitrev16),
> +	KUNIT_CASE(test_bitrev32),
> +	KUNIT_CASE(test_bitrev8x4),
> +	KUNIT_CASE(test_bitrev_const),
> +#endif
>  	{},
>  };
>  
> 
> ---
> base-commit: 6de46ada1e657ef47098933a6a2c73dd6a9abcb3
> change-id: 20261205-bitrev-kunit-0aa52a7ed8b2
> 
> Best regards,
> -- 
> Masaharu Noguchi <nogunix@gmail.com>
