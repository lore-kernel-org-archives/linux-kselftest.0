Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798206569;
	b=DzX+CkLx8gUcdLw57mhU710YsOsbDGQNFCPwtrOw1W4iMvaMze1ewXnWVH0MS1F3F2U9
	 D4hvVDCr0V8JrfM4Xo1leEpU9xtndLNxKTyvx7Uv3UBgo6Az83KYlITLIucP9IzuWAS6R
	 sHYOcNYRkLR6b73dDeb/J+MO02GvVWAk45z64h1aTzg/nXgH4PodGd1yWUrC7dPai4vlD
	 knRRoXoqHtYv46K4Q/Pmx4zRjcM9bDvEfkOo8GHqRGqU3/GVPYDs/Kwd5sy4rKUfeG4ou
	 N4c5DgAv3LzxZqVrnNyS0yXeksd30+lVpxMxTVP4Gmp9A14nwjO2BWT4UL+Q9dnbZeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798206569;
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
	bh=zFgalYmDbzuD2uQ9idG3VITYRq6cP87qFj8yJeEg74w=;
	b=qI/T+nWgqcG0EGIAEicxbriWZMNenPBNl+s8IPtnPaZIqpCh9HamTNhIoyqr4JdanTZH
	 oTDIYV4R+2Dyo2Bkv2lYBrCf3U8IzEfTEUlT+otiAWIFFeJ5mq+QWF6JQTjlSFEXfjyvX
	 GD2B94pZF3K4AXVijWuJDc5vdXt+JGC4pczLLKGhTde8xGI7NoFb6xcm5t84uv9AcxW0a
	 rEaYDJFUXO2rKL8JVKTbneGKppeJI0b2ukEw0vVmLTRDqL6cFJi6nqOaahURlQDPkvUo0
	 R7JzhnjGAPWeKlh3q5j437VUvnnYZ8lGBsR/iJccWjje2vDHrrVMxdHhGpeN4c6LIIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=niqohyl5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.25
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012025.outbound.protection.outlook.com [52.101.48.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9BE9606A31A;
	Fri, 25 Dec 2026 13:49:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9BE9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=niqohyl5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RSUhgq+XSLLSTU9SFVHTzCBC/YPsLZPzDhqM1fgr/4jWZ141TLE4UUjWYAWy6Xa4NcWQBbMivL40gNLY/8R3vYK7mZzhUSYzBiq5VBdd9N2OSNPKY8CyXZzZ5XMOLRaknXylT8pT+S3SEKW2Lk5NtocHcHphlHfAahCsazRKfth/A+S1eHBfFl8izkrcGuvJJ82j8ivj9x1i5MV7sgdabwqF09IHrcbVVcQHT4CcsOlxXeQhxJu/G+gnyMtJq82N/TFXGX7ysVYrtlWm+xBt1yUobylSHNcwGMdumOAKq7Z+fEovvI4ETNJ+PL2woPZf0xltzzPF8Mjjo55yFdK9Rg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zFgalYmDbzuD2uQ9idG3VITYRq6cP87qFj8yJeEg74w=;
 b=jYVXcGk7EFZKfbKbu1e/UGX+P4XfgNwF7lzVeD5vUJYNYVzWrELdcYbdmWVioDaaj3MZZwTg/C+ya2hLxc3tvafbsatQ3F8Pj5JnMn/4a6efJqDp2K/WJuUVNH3DBEyyMIHk8usJs+EzdfVHSVlbeiRgYpoppMga9aVouHCer8b112tvQgJ32hZ5d0re0eO+iB7wNJduN50Rwx4UQ/6+1vaTzONfSS6PoVbv09XfUNGxQbuYTny3K64m24QeuTfeaHbia0vX9gOWp3bJiFbW8x9UqAUilE2RRlsS/bPJG/651XeLL2X5Bs6BIdVbslrnFoArbDes4vYUgbgM1zqH1A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zFgalYmDbzuD2uQ9idG3VITYRq6cP87qFj8yJeEg74w=;
 b=niqohyl5EifVzoRbKTPH/qPdlDMRj1DQDhof536Ahpd+jv+x6yOIN8wyjIm37uDMYA+8OTg+RVPwqYhxJGRmLgTtTrA96BMV/XmVCPcFJbbufaypASy9vG6YXjrhqpwT7UWy6U8fKB6icCP6PBmdz3jzUmL/HUfoPUMW8GC1wtuAixIe8dStIPlF3B9AOCH2Qvbd49Qwbv8c6HJDOZbdFCjPzKMTcoraEchmVwHb8wb+pBffKdvVvt3+7zVCSs81YjOZT/OExJGMXnIAc+2Ju6bw9hkA3GtDY4F5ju+jpPgg7JImDi3BQfrx4JIaORLsEjsGMWWFNPx9juwsmXTwlg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by IA3PR12MB692094.namprd12.prod.outlook.com (2603:10b6:208:712::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Fri, 25 Dec
 2026 13:49:26 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0755.011; Fri, 25 Dec 2026
 13:49:26 +0000
Date: Fri, 25 Dec 2026 15:49:16 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Dave Seddon <dave.seddon.ca@gmail.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Petr Machata <petrm@nvidia.com>, Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org, magomedov.murat@gmail.com
Subject: Re: [RFC PATCH net-next 0/2] vxlan: FDB entries with a different
 source VNI
Message-ID: <20261225134916.GA3036136@shredder>
References: <20261221222554.1077961-1-dave.seddon.ca@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221222554.1077961-1-dave.seddon.ca@gmail.com>
X-ClientProxiedBy: TL2P290CA0027.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::11) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|IA3PR12MB692094:EE_
X-MS-Office365-Filtering-Correlation-Id: 431b081d-1683-4f86-fb15-08df628de3c4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|261223233116899003|23010399003|366016|1800799024|11063799006|5023799004|56012099006|22082099003|18002099003|261102123227099003|261022075727099003|261021121427099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	PjVWcTUfGctPEwB6fX4drxhVNswRYEj6OM27ASz8sdubQG20P9zdQC6a9Kdg2H2KqvDD9+TJVc31Y6KuhxAzXLOFny+aLO8oFwT0LNCD7hBrNkmoMu5niYsAi65itY8iL+QUbiE6L+WU4yMInTzHeRPCOgCVFXVRqKWHVPDpJXS0ZzYOPhfyngG9O52h+LWD/KI4jifRWKn+c2abcxOSL0TDI45RipXZVuKsJ1jVT0eJoPxZjnkpe44nN6z+3IlfGGQ7QQr5mpguSPqA0mH6JKhCfIaMsNxy7yqHEFP1kX2eIuXa158vB7eWTL+A0937Ogu/vfIYXPX21WWXa3f4LPXunuiOiU61b/oreqkK21EBjL5dwOl3JD3YrRu2ROiYjkomPGj2HVUjrawc9Lp9N4FKwoi7Wl5KQZxw9BUIkrOyNH3CwRRKA+ICBBHxBH5+w1hZZcX5qZKVPfuBzO4WbWNLuSVNU2DDhm0mNfhliDq5iFlZhuHtSc3Sxis6+wrwohZNl4QQFCpjqwl4dJtdkabJYstHi7/VexN9yj+Vw7W9qFOBwq4yqJiwmNfPYYAwlQwM562M/bI12jqDC5MvBWqLrOryzqNrOnmyRxQewC6+Z4ZDHPuq3/lYGEiVHltPzfcaBGwJncxLv/I5w2d/NovXN6jDBdaIOwxRmCyT9Fc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(261223233116899003)(23010399003)(366016)(1800799024)(11063799006)(5023799004)(56012099006)(22082099003)(18002099003)(261102123227099003)(261022075727099003)(261021121427099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?a+4oXrN20vBjJ1tJU7AHAd7QZtunM2Wy5c5hWJ+3qggV/NYCH7OLtJ9t88uX?=
 =?us-ascii?Q?AJww0NjcUiJHldyuPmxonQJJDzTfgVXLHDZ6SVx0TOpDq88vlXb79bdPSys9?=
 =?us-ascii?Q?Jd8wd+dXr9xH+4s7ECdHXptKUFamQKjxU8b4X1Y6r0hCOPFzJzBEqrP240mN?=
 =?us-ascii?Q?IotCHnrvebgMdUbg/yYgjjejHTl8Jwao3Y9+e6W/wJpEa96MbF7sPFZS2zQx?=
 =?us-ascii?Q?AkZEn3R+7O9MdUCal2QMmSWtwrw1QwQNsWCkCK7+rwh5iVBWl8os3i9gAZKB?=
 =?us-ascii?Q?TyTwM5hSrQOA0B5gUSFsKYBjddv0CmEdBmCEnQnQOmlSS/88ebMJTXv4LHvJ?=
 =?us-ascii?Q?ChfTS3mJUTTX5vUhEKc1A84LUwifSIZ+40jtXI7XcJ1R7iKvSLornqacJ3J7?=
 =?us-ascii?Q?UY2ediYZv9blvD38LPJ2N0ud+VqrAmhPVwID/9hhN/eXW+Qy5jSeC2KMSEQX?=
 =?us-ascii?Q?6VxPWB44PIHl0ZrW097Rh82EfCHaH9URKfRWckky5YAIw3ecJZcY+EnVnrl+?=
 =?us-ascii?Q?ZVjkzIFwSm3+MIcBGhkGciDEyEtDVBG+pgcFiCCTA3AKZACK0YEG0Y7QlZny?=
 =?us-ascii?Q?2ftJR9X4A2dbxaBRXfK2vW06L3Mi8YLlrlpwhGXgNDVWf4pytFxtEiTzKZX3?=
 =?us-ascii?Q?+eY+8qQUidg1iBtzDcLR6Y4FtmfXMno8zTJCLZb+4WlGGpj4d/ZFCj2oAOqJ?=
 =?us-ascii?Q?YSv4lEcwvnBL34paixt8P56Y1KnFF3U5ahYtnYULrCSlh7zUuH1OLHmSW0gn?=
 =?us-ascii?Q?80T7W7SGm9EGDlc8xK2RZdCJTdpWvB3XxR4WKpK1O/TKi/KZm4yTEd+XXg+r?=
 =?us-ascii?Q?zUV56v1rMe3shHc8uO7QbPo38Ec2lN0ctsmdbEKteFGxmSbI+Jo7G1AN4WpR?=
 =?us-ascii?Q?12I9MuyJ2s9nQQ3iJyZJaVCYxql4DP8Pybr0pZxL+SPMgAynWMwA0ZV25hoS?=
 =?us-ascii?Q?BlN2eZbC4NAg8SzIXFerjECXkKEeNvMhwSLodDlUCdBsh/TA4uE48hhToWLU?=
 =?us-ascii?Q?vt+KnVWFUlJf1zO45htf/ZAUOUE4McPCVeNLgJ/DIJViEVpI5iIqp/beLMRa?=
 =?us-ascii?Q?2AvKVgJEUIV3ztQNGAf8jn6qUTxMDIo5bmBauZvvAmgT2UiMJFJNcwcsrl0U?=
 =?us-ascii?Q?m1yVZxbBhgxe8QLMrExkKBzpSOUEhBqGkZv34iWPatTb7pgPY+3mJMnjFacL?=
 =?us-ascii?Q?QQCD3/jnixo7zyOEFtvSuLxiuP7XmBIOL5pWGPjP73ADSHauiswmtetM3DqG?=
 =?us-ascii?Q?uiONbkLKzSIxTy86oF9n8VEDRjg3QLMUlt191cVdLLijmyuHDi+X3/GV0mDr?=
 =?us-ascii?Q?K0+VNaPw34Gj7hhPoHfc/vu4rOzvfAY5ns5LhO+FJY1/a9eXg+vzGJA9vE9J?=
 =?us-ascii?Q?JtzToAvskflRTkqlZkXcEuVZksWOs9pEgdjxzMd6QEOnOXbhFbiL88U3fHKk?=
 =?us-ascii?Q?qdAjJlLbWxH4qsahZ7E8czOvnpcrCq2CYd4V84qLl/leqTxwnTsCL73YyjPN?=
 =?us-ascii?Q?uzPJybrF0mfM4sBAoF0uc4GL26hwavNz20qNyac4VqbXgMU0U1lfFHZoKlyY?=
 =?us-ascii?Q?tOLokVTb6JObh05ut0l4uyq4B/z0JtBCooLUCMWoOd142TznEdNjQB3tB85D?=
 =?us-ascii?Q?ugoNS9WtgB1pwiW68ZOH/p5ou9vjXrD4hXLTEt4dTQ4QN1LwySVT/ReOxuzl?=
 =?us-ascii?Q?P8+XktqlOQCJ1T5mDerPuRPe3K3bFGm4IzDc/DhM870mELJJRuSPagzN9JQ4?=
 =?us-ascii?Q?ma92oQQCZg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 431b081d-1683-4f86-fb15-08df628de3c4
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 13:49:26.2554
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oX71RXaIOYIFlPvgQ/CztAhZsisdHsKeT+JqYy6nV5N+Gn5Syu5CpSwmWK+jgTv1R5lwBVyGmybKtnEEJlKYRA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR12MB692094

On Mon, Dec 21, 2026 at 02:25:52PM -0800, Dave Seddon wrote:
> Hi,
> 
> I added an FDB entry with src_vni 300 on a VXLAN device with VNI 100
> and no "external" flag. "bridge fdb show" listed the entry, but
> "bridge fdb get" could not find it and frames to that MAC did not use
> it. Adding the same MAC without src_vni created a second entry.
> 
> Commit 3ad7a4b141eb [1] added src_vni so that one FDB could hold the
> same MAC on several VNIs. For FDB adds, bridge(8) says src_vni is used
> only in external mode [2].
> 
> On devices without "external", lookup used to match the MAC alone.
> Since the switch to rhashtable in 1f763fa808e9 [3], lookup also uses
> the device VNI. In this example the kernel stores 300 but looks for 100.
> 
> I see two ways to make the two agree:
> 
>  a) store the device VNI in this case, or
>  b) reject a source VNI that differs from the device VNI.
> 
> Which would you prefer?

c) do nothing, unless there is a real use case for configuring a src_vni
that differs from the device's VNI when the device is not in external
mode. Such entries only used to work because the driver ignored the
bogus src_vni during lookup, so I don't consider this a regression worth
fixing unless someone is actually affected by it.
