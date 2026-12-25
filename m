Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798201227;
	b=iKtlqhG88aCwgr1CjCYMW9v+3tJZic3YZyaQ5ampoEv1GuoeqbeS5ru3fnye1P4Cs1j8
	 EmCOvGOS/nhZR0XT3DXcfuZ3EkH86Jm4EM8UNTUoRpYeM4M2oHch8yyZhBB7WgOXBq8Ju
	 j+ro5DtQAwsrJX5GEFTmx8TupE52pM0pTAxgeaTynFlzUnQo2Y50jKAJ2RSDxxjXUj57Z
	 A7A9VI5Nm18u7TbwRlcZ9UPtiMQMv1P3O6pUuyoxkDDXhW/WH3P0JdeXd8KJTisaCf6fm
	 CAwuqmDl3k/+nTFZj2EWRM/DrD8lFQfDEE1s8VVevnj7mE/1e43xK+G0H7gQzk4LrOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798201227;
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
	bh=LBpvbQ4kcOL+PvkW6CakoD43loxB3HBaFxfzPHympTg=;
	b=eTewkiiercxalCeUNeOG3/7xixebgVApw20UH6JTOzwUyoNc7i6ybSvAJEmkFIbMYtm9
	 vS16N68NIKbnc1J+qMgyUK6rcIYOS9MOUDIHQJXmWBZp9ZPzgMQNUmecCeC3jJ0ZN8URG
	 NiAqKbGxqtHSyILCpn1HkmRl1sXVddguv9DatoZDaQ4/53HelnTozTuwMs9kh9xRjn9fs
	 0sYZ8jWDaZ1L86PR8XeclnUOlfpUUNOAU+OcFmwa7ohaKZjx+W7QjOFSTfubZestea6ld
	 Nu6jEb8XOHae/mU5GQsuAq33EhU3REG2g1wmjW5JBPsJZoC3Vu1+TLQpzXJWGOUIk3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=QncbCKdJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.32
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012032.outbound.protection.outlook.com [40.93.195.32])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D90EF606A31A;
	Fri, 25 Dec 2026 12:20:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D90EF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=QncbCKdJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=P8kT7T4+kse6lgsAjyjj9q49rOe1Aca6yfgniSYqmd7LJjjLh+jYpy69f3qUjNsnv0OgkDb7IWYAjnEv7m0vvtKB+Lv66K4b1BJaDKgJ/FHi3N5TV1cgfsY5+KaLfh3IVij9ZrITkqdtn+9elVLdk2aVF0J9sMgeFx7MZmOK+CMiYg8BdxWH/0Dko13LpH+0yo6sXuFhEHFG+in8UbwvTdbHn6HRRYvSmxxEj1PzJEnKPU4EUwkqrh20qnBxvrlaCJwx3hcjlvezM1MINQ7+JF15rcOWv5QQwZ+Tv/7Au8aFrdJG9oBRCtgS9yMv8SF52eauvVm3cC1RMQ6q2fv1uA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LBpvbQ4kcOL+PvkW6CakoD43loxB3HBaFxfzPHympTg=;
 b=j8PnuyixlnpL8sTj6VVyHNh+Hf6FoNTPSkCWxOixWA9lx+wF7GQyVYF60JefXVOtGUn5u3ckGjJDiZbOeaHD6LxT3EvxTvNR2oWCNEI6H60u2VACDrSWJY6Ws0bt9hDnNdfI6BWd98wx6QXjQPopUkITxdLMqF1cP48TZwzwRDqz8joNC2jwL/95ACapkYh2BOY9xqM/suUBgc8Wc9qX8txcFhsxj5CY3E2CJqfuahtm0M0RaVPP9gTqs2j5/JM9P09jlqwSFcbYWQbY9UpWGeLahCQUM1Xwr0yFAq/foZA3bvoc5cavtDdBaTlaeB/Mczcq9wiY/isV5oJc7offBw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LBpvbQ4kcOL+PvkW6CakoD43loxB3HBaFxfzPHympTg=;
 b=QncbCKdJHtHmepout8OR1gRXZJ5/ZdvbpVvQ+hkEC31WTql5BpsyELhkVnp2qBPzcuKJxpsbTvjb4H+8FoYdsIcc2DEkAZE+pmOyZojxBjUz69ncWxe3vMLZn5mRpVgDcX7/ubo8j+1OZ+OXrrIbSre4gBg9tQslP2meE/ybpHT2hnJJPQAWnMy4Ubepz7u3CHuCglPzZSgBjcLuleHNrQXCy176CzMKvLScmmJAii1XbaM8jA52sNH/T/eq4dPROiBgqUbTWaZo9o9kJhdNhJG5ZG0thHv1y7h/hwYsFvCzEVzC8yjH36+nAerOLtl9V/gdVEtq8bPtGFZxHytCmQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by SA5PPF8ECEC29A9.namprd12.prod.outlook.com (2603:10b6:80f:fc04::8d5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 25 Dec
 2026 12:20:23 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0755.011; Fri, 25 Dec 2026
 12:20:22 +0000
Date: Fri, 25 Dec 2026 14:20:14 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Qipeng Ding <goodmandqp@gmail.com>
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
	dsahern@kernel.org, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
	horms@kernel.org, shuah@kernel.org, fmancera@suse.de,
	kuniyu@google.com, hangbin.liu@linux.dev
Subject: Re: [PATCH net-next] selftests: net: fib_tests: preserve failures
 within route count groups
Message-ID: <20261225122014.GA2963796@shredder>
References: <20261225073156.968-1-goodmandqp@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261225073156.968-1-goodmandqp@gmail.com>
X-ClientProxiedBy: TL0P290CA0008.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::19) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|SA5PPF8ECEC29A9:EE_
X-MS-Office365-Filtering-Correlation-Id: 275482ee-7bdc-4128-9752-08df628172de
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|261223233116899003|23010399003|1800799024|366016|7416014|11063799006|56012099006|5023799004|22082099003|18002099003|261021130227099003|6133799003|10067099003|3023799007|261022075727099003|261022115727099003|261022113327099003|261026135527099003|261026121527099003|261021123027099003|261021135927099003|261021133027099003|261022105027099003|261026140227099003|261021121427099003|261028144727099003|261102123227099003|261009223027099003|261026130827099003;
X-Microsoft-Antispam-Message-Info:
	idPx1Y/9JviBHuwmKtXJE65+6Cf1KB+0zwXWnCW+UMJTJr7mOctI9cl/LXt4BQlYzIaInJX7Ybupeq+nuY/i4RE8Of2QWEqa/nC4cv6glBCA4ZHW5c8vXATNjswTIfZMgimNDbtx2jQRx3hUl70SYkwXmZHxrs/fwnOPHpTLR4LCFYJt9EsLJ9LI9/ed0YSx+0HEGgRAGLCMmgXWPWi3VjyF5H/fPnmwf0kAcsMvES7IdwkGf74heee9vPOtdyE0zdruUy4gRWKM+3kXtEyMDv4/QYkPjMmxmzkluDUPAIVUdiMH+Zq8QAm1T4a22XyxjzMyT0F724eNxQnNfSjuFHTiQ+ApaIvDzfcPaJvMH6bKkDKMo8Jh7Qkq5UXlY0+cJ74KWzzAqjXVk28scChIWrJErg9NLaVoodSx4Y48G8dr5jCHDCeXxmx/nV5KEeXZsOgiMbvRtigwIEcRn3P6lskemBkNm2STYrHb47+BOQdGyR+g5KR6ObCAvFO66jxx9a/P4Le3TxGbgTxU9s/BZYKFWfVVb52Zi0laYLhxgsmY78+5yleMxTTX2nM1d5cRYz3LSXdy3xSeHGFWixAKzZ9a6aXG3LZvpfMcZZeeIRKiSiJnT+0UVp3Pl5LBLAi0UTrG0OqMm3q+7XB9Ckh57/LaoQU67kLvuiKQ+l9z2E4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(23010399003)(1800799024)(366016)(7416014)(11063799006)(56012099006)(5023799004)(22082099003)(18002099003)(261021130227099003)(6133799003)(10067099003)(3023799007)(261022075727099003)(261022115727099003)(261022113327099003)(261026135527099003)(261026121527099003)(261021123027099003)(261021135927099003)(261021133027099003)(261022105027099003)(261026140227099003)(261021121427099003)(261028144727099003)(261102123227099003)(261009223027099003)(261026130827099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?yUpwtJe6qdPIszxwjqyPaGkDYAGCEeZBrX5nHBNRs99Vyo7Licba3MlNDlsc?=
 =?us-ascii?Q?SHrO2cUVCIajXSPb7d9bqPgWNdsjKms/Hor7wYIPAEH4KTn4Dcy4pVcKlM3m?=
 =?us-ascii?Q?FtTfemh1F9L2b4rJI7qHQdz7kOZa83d3lOpTImHipVrZU4s4wPnSw6mmg0D2?=
 =?us-ascii?Q?t0siLxRZOuxZEIef3XzAXBfRXsOnodXUKWtFdWQnb8XtYCuM4TGGvl+Ql/2R?=
 =?us-ascii?Q?mhU0xXvXG+MzDqZe3DljpW9MEI09YuZyAaPmJqowJzO+VmvWSfPCGYPJM0Da?=
 =?us-ascii?Q?HsuDCOXJeBZHDLI+JKAeJp9Op/VtC/Lv+vYrTVloVQD+b/rh3Iaxo4bdEhkf?=
 =?us-ascii?Q?Pshfd4HNX1ZzKZAAOJcdDVVia8643jGn2nhTmA/eDvbgSCASMipToNb8/55/?=
 =?us-ascii?Q?m/+erCD6CSKLkRrDT61aAmlhwaeNTgx/p8Kyn8Kj85gVZq25eXCYBDWO9at5?=
 =?us-ascii?Q?Y0lBQ2zWt3y/q4nn83nZRIi8p26p4lRMC+0Om94SrduJnoVwqi+2bCC5qRBi?=
 =?us-ascii?Q?3VyP0HJBDrr5fdgY+XE5rBbAsAQCzTgrtjI9wMkhiq1MeUS176A+dSQcQznn?=
 =?us-ascii?Q?ijWjkARqNnKf4rzD707pUXCkj747EohwgiRMMsyF9MN4N9MNBoqwtdYSwOgp?=
 =?us-ascii?Q?UtsbYg025nOLqtiBxWzRFTjsrbUbMgQsozqP1BPsNVyUtW2jNYzGFGqBn3w2?=
 =?us-ascii?Q?HFkuLEJYMHKo6oc/r7dMPlnQk9398AlU5vT3ht9mSpDH8uuDYR08v1IhNbw5?=
 =?us-ascii?Q?kKYWCZCh43FUd/znWHXosXrLOdstRlayVuDpImizdp0Va9PuwHi5PK7kb7g6?=
 =?us-ascii?Q?lJrAEtnUCaNiym7pANhlrYv+rM9ztGVRal0+suo5H0O26m544c5t0qwylYTF?=
 =?us-ascii?Q?njg6/N9AFyk98Y1qMIXLJJafss5vI7wjmGgLpXUM6iYAeaGQMdpV1cmZKWlo?=
 =?us-ascii?Q?HO+zALDhItAGQeofjUdTFql112dUs037TQrXBPVSQUZfD20fcQ29aNncQ9eG?=
 =?us-ascii?Q?Wu5K8XNPESbiDXvktGDb2yqIwoCcLulVZubkZIFtNKVNI5jpeDOX3fB81KGC?=
 =?us-ascii?Q?x1oWjxrDmZtSKCT7GiSnCjn/OPOR28JTnvpij8XKcvGYwcIQJSgq7eI0DnH2?=
 =?us-ascii?Q?vJvDDxWaj6VRV9DWWYiMMAwVA/15c8CehtbrT8CaQnF4iOg4GQIarF2fOXMe?=
 =?us-ascii?Q?yjgDZK+LJ1hCQzhAKpxVDWwa9sV8r8EM4MrhOpi/nOpglExA01Io6bwY2vbI?=
 =?us-ascii?Q?KeH889tyEccawuUrTkANU4ecivu5KId/lIi17ytAWd7whWE2Y0/LXaZNuh0c?=
 =?us-ascii?Q?9wm+l/ZdPL2mjFWUCFVfnYbCYmX+FkVOJDnqBtdhd3xRk4LXFSS0jDuapeZ1?=
 =?us-ascii?Q?TiD5LIQFp4YydNgcc2MvsUubhkyDLZNdvcv+dI4eWn5nNBXXxSLSy2j6r5Uc?=
 =?us-ascii?Q?ao+ZSIEnOrVEICG7Im8afZOCIUJyCOcquEdlgRjtDJ2aUqJOwIRfStDnvNNU?=
 =?us-ascii?Q?HCkQ9GMtG6PqACtTTHO0Oi2nyJ2MtufpmUjiUXB6tZ29rFg/sOEHjUfTpLPI?=
 =?us-ascii?Q?1goKaBChSOEU5Hu+zmogyH2PU7N6y0Q3fYCg92jWhLxcvGfh8LvcnP3J6zT7?=
 =?us-ascii?Q?vAdMZQm1Vfq8n3GnroykZ6msPme/1nOAQqHJmvtv/PKpZyD23YcGu/6XHk2P?=
 =?us-ascii?Q?oL+xy6NR7kY2v3936eTcp4hfiqvD7HMizDIMHehwveJuCj2xXAeXhnz+QhL8?=
 =?us-ascii?Q?8Mud9MyZKQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 275482ee-7bdc-4128-9752-08df628172de
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 12:20:22.8580
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vHX07R9JpCSXp3F413+pbUkdmOoACwSfi1ncxtRR9+B3RCfRSzxzT05tOnXkwKjIYidVJsGOqr0M7WxfgbtT/w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA5PPF8ECEC29A9

net-next is closed:

https://netdev.bots.linux.dev/net-next.html

Please post v2 when it reopens.

On Fri, Dec 25, 2026 at 03:31:56PM +0800, Qipeng Ding wrote:
> check_rt_num() resets RET to zero each time a count matches. Some
> callers perform multiple checks before logging a single result. A
> successful final check can therefore hide an earlier failure and
> make the entire script exit successfully despite a failure message.
> 
> Commit 4841fb8f557d ("selftests: fib_tests: use per-test return value
> in subtests") separated the global exit code ret from the per-test
> status RET, but it still resets RET inside check_rt_num().
> 
> Initialize RET before each independently logged group of checks.
> Do not reset it on a subsequent successful count, so that any earlier
> failure within the same group is retained. Independent groups still
> start with a clean per-test status.
> 
> The original comparison and logging helpers were run with synthetic
> integer count fixtures covering all 38 match/mismatch combinations
> of the eight groups. The fix corrects all 11 mistaken group verdicts.
> An additional sequence with each of the 14 checks individually
> failing, plus an all-pass sequence, improves the final status from
> 9/15 to 15/15 correct. The full networking selftests were not run.

What does it mean? That you didn't run the selftest? You need to run the
selftest that you are patching and make sure that it is passing on both
regular and debug kernels. You will need ipv6toolkit installed. There
are docker images that you can use:

https://github.com/linux-netdev/nipa/tree/main/docker

> 
> Found during data-driven white-box reconciliation of structured
> protocol data with open-source code using AI. ChatGPT assisted with
> source review, the minimal fix, the changelog and the offline tests.
> 
> Fixes: d7dbda878920 ("selftests: fib_tests: add fib6 from ra to static test")
> Fixes: fdd973148a11 ("selftests: net: add ipv6 RA route to ECMP merge test")
> Fixes: 3e9e84e92c9c ("selftest: net: Add GC test for temporary routes with exceptions.")

These should be dropped. Not a regression.

> Signed-off-by: Qipeng Ding <goodmandqp@gmail.com>
> ---
>  tools/testing/selftests/net/fib_tests.sh | 11 +++++++++--
>  1 file changed, 9 insertions(+), 2 deletions(-)

I will let the authors of the test review the diff itself.

pw-bot: cr
