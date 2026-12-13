Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797167401;
	b=iGDH0FlQf2Sfk0rP+fsaxXcGVo6AMDPj44rrIx9gP8ghKEUEz4JIkFjd0IRd7LLxy/qz
	 mVHIfRJDq09j3FAsAEzeezIH8NDkmf//RqXFenoGnoCUzzo9SvlDBosLb0dPzmKhDCFcw
	 63nde1KDLsYHZ2QAu1mLsuG7eyYiTboUvGx63JJhwUwgs8Pd8g94mzqKHkInkKoC+NY+Z
	 dAoEHWIJBTNCh3QYjcWcc2qIZs0/5n0oH8lkiwaN8RlzN8tVlv4T1YR8V48uxn9Q7fznI
	 bVobj7NSCE/9KGhRrx/gzd70ExwaJVh3iDFvTBeApEguV8IzbqGbCy/x5539S06gtGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797167401;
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
	bh=TicmioZxT2WBZn8SPoQ46ok7uxsX13qZmbKeC92SZK4=;
	b=qw7+hD5HIDkFZtxNJhUMCzOZl/MrhEnRKsIZz2dn2K59gj1wrMSu088ip6fE1urkRMIN
	 zj1kZyNGLKHSlKZK+myTYdG/SemiAEEHAMG55gGeAxS/0IunjXNVwm7bQE4gPfGRnd3ma
	 wg8ra+2QateNLCfzzpNx1LD8CNvSjvoOVuNahGo5FNjIsi5hx8t2rbNHXtgXMtCG/gXSA
	 GPgMx458xDFC3Ctg3To+hNHLEGsmCdR1kHRxQwULyzg3rTRGiswslyuV7BsEa+lwnFAt/
	 RbEamHn8Ep+o/1ATCxrwJ8ufNlh6WaSJedqjwmWVQiDFpTHlRric1Osx4H6JZh3pxFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OWlu9wSO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.10
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012010.outbound.protection.outlook.com [40.107.200.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD1F0606A329;
	Sun, 13 Dec 2026 13:10:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD1F0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OWlu9wSO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OjsQK6ZZ21qFXP1617eXB+kOh8yOajQuxKH+DOS+BMz76x5UmKL6sXnCSgyC4BGR+kAVe8sqcFW46SbALAGoiO9ZgTW6ELpJ9JOqvUxo0nwFjX1fuk1j/iUlb38PhMOOXYQKPFQhRah5KZB+Fkyeh3/G6HAX6TFHHO5eWAgu2TOP+y1Z0znrYazLDxZaaPaS0jnpwdrFoeFpSM36U+gfByMl66rYlytrObmZvEh2PDunwpSaUlDsgTM7pw+MZLAou/nOGVfvF/jVqQIpHsNQJdAiMA9+XoAVAFfS/YwMmN1pJQh81IwCpvSpk2USTnFm00sksenmaNGfOZtvRkiYeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TicmioZxT2WBZn8SPoQ46ok7uxsX13qZmbKeC92SZK4=;
 b=sLdWNH8vG9sHyQmInyqR70zM0tM8nIEtLl4duPgh56RdMKhjSYdPqxq66pXpBFfgZ8Cu538bApJLUcn2Qyxw5Gi7kA53frGG/SapouZbo6ySbxvWk8SPRd8FcPblhZqyJuj2EVdfsQDILN9EXhisoBSKxQi0ABIHfcOC9LfjNAzB899yevdV47vGIOjGAT0eiK8GudiAAp8UNn4sY+ZEbq7nzRn2EaqpUMDGK9q5Sf/Hy1eh/o0i8aYuFYnKFWA5IMn/L/iR18dkxxd39M4ivoKYVLthjPCHYIf1V4tpEwxf7NtcTa03iBMsvLBKNWjihEW9d8C4CT6xd+sUW9h2pA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TicmioZxT2WBZn8SPoQ46ok7uxsX13qZmbKeC92SZK4=;
 b=OWlu9wSOMf5jVMT7TJlA1tP6fqh9057eDGdzWWybMYfM65deAdHzsnfTmQrdaiI6v1jznXkVmXnwrRFb9+ffDrxqRoU2+sABkoIChj4JZgVpnP3hJJsAt3VklZVrRwjxm4u9CeJkwRrCeCXoarCjoNJop9msHIVBRQ6H0H8Fnnk3hq6H2zug8sKVVx1Yzz17X5tKFKVgBelGuvhuiKtsTNza3XXesW4fS7mpFYlmlWfH1k+n3sH+Bw1lgbjjmwxDEDmJd8h6au4cdblH+INTWd4T9H9XYbgaKEtRRQiGoSBXC76pycrbMEOJYldnPfLtw28Sj7j4rvciub8sJw5qWQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by SA3PR12MB7784.namprd12.prod.outlook.com (2603:10b6:806:317::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.18; Sun, 13 Dec
 2026 13:09:55 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.013; Sun, 13 Dec 2026
 13:09:55 +0000
Date: Sun, 13 Dec 2026 15:09:46 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Vladimir Vdovin <deliran@verdict.gg>
Cc: netdev-bot+sashiko@kernel.org, dsahern@kernel.org, davem@davemloft.net,
	edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
	willemb@google.com, horms@kernel.org, shuah@kernel.org,
	netdev@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net-next v6 1/2] ipv6: Cache pmtu for all paths of a
 multipath route
Message-ID: <20261213130946.GA613859@shredder>
References: <179698144620.3148.2664627778530970650@kernel.org>
 <20261211103824.83185-1-deliran@verdict.gg>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211103824.83185-1-deliran@verdict.gg>
X-ClientProxiedBy: TL0P290CA0012.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::12) To LV8PR12MB9407.namprd12.prod.outlook.com
 (2603:10b6:408:1f9::13)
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|SA3PR12MB7784:EE_
X-MS-Office365-Filtering-Correlation-Id: 6600138a-1000-45b9-2f2f-08df591a615f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|22082099003|18002099003|10067099003|261026121527099003|261102123227099003|261021121427099003|261022075727099003|261009223027099003|6133799003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	ZCmpu0NdnzijKVrKOrO78ETNQZHF4gOdJ5A3O5rHFy8ZrHY+7XM4IelFw08rI71e+rzl7Fgf+vXIEU5xiYnVAEbIxAuUP6v+DTj83yWS+bFNdhl3Wdc2G5Q6yGb2GywtQZ98s6XLp+EpBeApgW5PB6jckLBIQof6Shzj7Irc0WzmjULyylNi8dOgwMIHju0eucfhP2+LVTRyh/W2h8pdIJDKikGb3nSNlcZdxRTgcxMbRevBCFsiDEVBrMSBE+7H2jhyTBPY527r2OS8loSlrbsURH9T/B05B6hGTI0ItWJdzYoK5KTdT/To0r4wfGUoDAi02aJuqjD5sr+EBWsGUNmXlSvPQsa9+Dncco11uQTzisZ2xpfntCMaqvwqf+ZURk1Pe6uLmrsFTity1Sv8pFCP0wOylBS8SxSQRM4qcNKdlDNJNeCwcZCkqPbU/bqF85WU5eWkgNDzM99z5dHU2bb7gjGsVxs3lAjDmRZbtVgMaTCVtM8rqplN1sBJmDYYPHVCWZkroaSEP7BHqqYb3NtJZ4+I6SH0LDcsceTmR0iUog8+bPdHjpAzhtFzJ+njxnCYIzdUww6f9WlKbTOZmZs8zCpILVAQOVdU6aDRirvN6d+5EWVZvbUTn09EmlXcVs28Ca4NVAb8RTfIkCWIux54lMDWeS9CebcVv0khJ6I=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(22082099003)(18002099003)(10067099003)(261026121527099003)(261102123227099003)(261021121427099003)(261022075727099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?veUzV4+LobvL8vZK9hUwMOL2HNmZ1RXl1D8P9u32oKgNipFGyWehh7nR0dPX?=
 =?us-ascii?Q?i6PL7/HH/Lrf8jFk35IoXVzi3sE19QSG7d8EyXXY1DOCEjztajU0QkMJbeZP?=
 =?us-ascii?Q?TD/AXSoqKsy69o3+DySZ3edLxEBf9gwmtnsvVtCkV4um3Vfh0tWACrxw++b+?=
 =?us-ascii?Q?8UyPBOmhphgb+rO4jgGwDg2zlxKMbZ2rMqRpl3oQ/1rG9PWr9ro6FDrjwDnD?=
 =?us-ascii?Q?t+wafNtbRSNtbYe180RLFzaBHMQJN8vv6aVLUzleA6+xlH0WEZ84wqEYsG3P?=
 =?us-ascii?Q?iDEr0zR7j8zL9rSwoYSwyugbU8slhfk878I3EGcOBSS4pH3502lhd95OHfaS?=
 =?us-ascii?Q?HovUd+hjA54lxrjpBXk9Y+Cxwsll6o1suaiCEuVkgeLxJCgnP76yjLMxhYMC?=
 =?us-ascii?Q?en5vOanTeSzOD4RVaG8Q9IcR2UzXb5mvMuUPYa/lxKxs4VoaoSZca4maSo3J?=
 =?us-ascii?Q?ggXkun2ZbHNe7Kaloi3Ap7+1e1yacSsFhdR9F+TvXm2E3870O+KBsPf1iUOF?=
 =?us-ascii?Q?2dLU/LaRLa7LxgnPJLLvv9nRYfhm8JM22DaQPbIgv7o/Jmh0C/0DMpZHjqDe?=
 =?us-ascii?Q?f5noy5/u7OtR3iTtriiH65zEQQG676+x0Yg9YTy9oxaIOx3zdydLQdlU6DWu?=
 =?us-ascii?Q?F8NzOiD0k+6DtXb9t9KaVS2924a5Gw8Nmk2pd9eeaiu++fZyWhm8p0vKbBp9?=
 =?us-ascii?Q?dDPMaDe94tgL3KZo4YE+YO7P/hEjvprXkTkMjDmxGDnnF1ahpE6uAp2vy4K8?=
 =?us-ascii?Q?kcvK8t5HUOufQFxnsmqbI6wOBtZFhD3Knb4wsg2F22VUJYHVXR0gRRTRP3G8?=
 =?us-ascii?Q?B7wGrvOMOkQJZ197L/ervocifk+fhU8i3HjLCWcMbZxiDRxNHb2sst2kocmD?=
 =?us-ascii?Q?mPD61sodJ+0KVhNCjfFvIO+pLkjKp3HTKo9DC1vzCb8TJ5NisdHGMJX7TUxi?=
 =?us-ascii?Q?ZML/4V1p2JwfxIZdiWsRw6vRb+BrPCyOsSjGLn0ZlZUYS8yx1G3kDeO+R7Yl?=
 =?us-ascii?Q?YY3Rb7lUp8z8b6xzzl1+vOxpVz+cJxwKvWTblV87iiiw40fkoZ7RozYDkgzw?=
 =?us-ascii?Q?3yyFke2gPgoXKhL0zI7Ef3JtdjWm4CzQ8Zht/xFoyS+hiDVL9cWJG9bm3uWm?=
 =?us-ascii?Q?3mijGtEYJjC9A0PK1YJFu7u5OXtjmp1FxQTnAnTUWBiBnSUkS0P5w9c6TfGw?=
 =?us-ascii?Q?YM1MelFMTJxSqzf5j//fnreg5+GZhTg5vGYRfpSPOrWtw8Xtnog8yakLvO+T?=
 =?us-ascii?Q?qvjilpO1omh2KJvoZHmtcVJYYH61ZyutTHl589U+JUWGBOVN45CVufz9WmiX?=
 =?us-ascii?Q?9KLAMjAxJJ77bqzVrR3XIG9owQpJWOKH0gumWO0g8hP1LmpCVF7egxnSiSw8?=
 =?us-ascii?Q?2SQWnsBMiLKSZS5Q2IM5xa2y/f9fk5eRGKEgxtyIfB6NbJ1rJFfupRl6uSg6?=
 =?us-ascii?Q?s3ITXlNvfofOBKklEyrdYI8mO/kSMI0ZNVo+fOf/j7snQID+OxsPeNoWhnK5?=
 =?us-ascii?Q?YWegPtfEfT8JGE8wCAll79OalPotQMNCxI+k9vy/Yfwq5vBOvruJOwMAh15R?=
 =?us-ascii?Q?Q307VCmZ4bb/oAvHrLAd35SSDBD0so1u8iyndWA8SlkwNWIqx5tyu6sxJ3+F?=
 =?us-ascii?Q?V4sAJvBWiW/gh8rwg0yX4s1aNDPB0zi856ETi2DEBIgVQ8RuC1girB6tmd5Q?=
 =?us-ascii?Q?DCGQ5LWqi5Vt84b/V1DUQ3gcwOsGVC67xMI71Hm0Ok3tKkTq?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6600138a-1000-45b9-2f2f-08df591a615f
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 13:09:54.9522
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DJVc5en81RMcmILRdsKJxgMscd6BN8vIycj3PXZDYsN0ZFRQonKVDjuhyhAeK6su8PBm3cHwqnvl9drAahrSMA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB7784

On Fri, Dec 11, 2026 at 01:38:24PM +0300, Vladimir Vdovin wrote:
> > Have the dst accounting effects of one exception per path been
> > considered?
> 
> Each new exception counts toward gc_thresh, so a wide ECMP route can
> reach the threshold sooner. Crossing it triggers a GC check. Allocation
> can still proceed, and ip6_dst_gc() rate-limits the scan.

Yes. Note that the number of exceptions per nexthop is bounded by the
size of the exception table, similar to IPv4. Also, David is working on
removing the IPv6 dst GC, which will make this comment irrelevant and
make IPv6 similar to IPv4 in this regard.

https://lore.kernel.org/netdev/20261202015529.7846-1-dsahern@kernel.org/

> > Can this cache an unreachable dst as a PMTU exception on a path whose
> > device has lost its inet6_dev?
> 
> With an explicit route MTU, fib6_mtu() can pass the check even if that
> nexthop has no inet6_dev. ip6_rt_cache_alloc() can then return a clone
> with dst.error set, and v6 can insert it. I haven't verified how long
> the exception survives after IPv6 is restored on the device.
> 
> Ido, would you prefer a check for dst.error here before insertion?
> That would keep the early return and the multipath walk as in v6.

Yes, something like:

diff --git a/net/ipv6/route.c b/net/ipv6/route.c
index d0cd3a60ac8c..dca8f8f771e6 100644
--- a/net/ipv6/route.c
+++ b/net/ipv6/route.c
@@ -2951,7 +2951,7 @@ static int rt6_nh_update_pmtu(struct fib6_nh *nh, void *_arg)
 	rt = ip6_rt_cache_alloc(res, arg->daddr, arg->saddr);
 	if (rt) {
 		rt6_do_update_pmtu(rt, arg->mtu);
-		if (rt6_insert_exception(rt, res))
+		if (rt->dst.error || rt6_insert_exception(rt, res))
 			dst_release_immediate(&rt->dst);
 	}
 

> > Does this need to run the whole rt6_insert_exception() epilogue once
> > per path?
> 
> Yes, each new exception takes tb6_lock and bumps the serial number.
> An in-place PMTU update skips that work. Group members share a
> fib6_info, while legacy siblings have separate entries on the GC list.
> I'd keep the existing insertion path unless measurements show that
> repeated invalidations are a problem.

OK.

In v7, please also address the duplication Sashiko pointed out in patch
#2 and drop the extra blank line before setup_multipath().

pw-bot: cr
