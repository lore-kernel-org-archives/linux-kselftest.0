Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796902984;
	b=xkq6BaaJ0625nMykr5eIloTn94P20Cp9uNOZW66eW9OK9u8ClsBg8R8cLAc0mvXRc8Yo
	 /I18KDwUY+CuaJJonda0BxKPBdZF/spUdhONYgaQXnyquj1oZbJJK4nBzfIfChppzIGkn
	 C9cv2mSicE/oKlu3/oHfKLwa8vRVMRXtaIL0kut1Ag2AcnB/iJxrWb0W7JNv6DK7vBBpd
	 A52hKRI19tZ8KiAd+datl3dSdT85gst+I6zQRwmwSRnuGe4qpvL+LwGRCHY9M8wNejYJy
	 TkLJEe2V3Ueeb5AZP+liPiL7VQbPvTgDk3xckZkB5GevfPth6pxEVgIdcgV0aqiQZ2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902984;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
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
	bh=rAwSzn78viNixIw2jC4nFigtamKw+0pdfrfqW0+MnSw=;
	b=OPcVKTCnFTLqqfwOlIlHepWl5krHCphpDl5LQB+ApZe5a1mtyIWDzDn83k+jfVdHd8SQ
	 JtrKsGrFT5eHNeuO/GwzQgeXR3TMUL1it6MrhEV6AnzTAryTIci4UK+HK8QFExcRLXnW1
	 /GdSQ/ykw+55mJKlfRv0EwGWp71IUfwH4OWYBfe0OxAInuBVxz18FdgKB74EIEutTm8fW
	 O7dXlJ6UEOE8vuPqUT3ot3UwyuOH50bxVAL0Wsu6iFybbV0wL86RO0Rqiy7ZlaDbnkRw9
	 feNjXchjAgxMyuaXza3egoXvCDHwhMlCRMrwmBgQ+SFMmiYPNFIWnwL+vMO3il8fxVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qZSLJiMc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.23
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012023.outbound.protection.outlook.com [52.101.48.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E35EB606A327;
	Thu, 10 Dec 2026 11:43:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E35EB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qZSLJiMc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lywfx/0syJxMml1O+V1o2yfmT5fQ29VXmZX3ePY0gTb0/lALRrwZjvg0oZ47oF+r62JkMmyKnr9MZLHsYf6LDjmaTfHKyFEYnPYOQ/qG2OJA4W0kI/6fLZOib/9+7KT0727gwY/CInWCj+lHX0j/aPSi8HKPAtUSwvxiqY2m4BY9qbB5zsoJ6V9k+xiRb/4KsUUK72gJ/iocFHcEidydUBMF0xDzd1Usg821hvHd4LG9CBIHGLDAPhgcYVMt26dqrQpJrUrW5qZIAnFtN+DFfvdjzZ0Sv4LSVoiregJ5e5UGGut1XO/lOE8hNK8eeYQmnZgw9uxfYLz/k3fLqAdY1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rAwSzn78viNixIw2jC4nFigtamKw+0pdfrfqW0+MnSw=;
 b=qKGOSJ/jCRFpbk/KrZyLpvr8IX63gOvAaPCMCKeGOsvbxJpXQVGcMueO5ZmTfPxZt9u1u1pWuB6KXSV/mz5H+pUpvm5w5K/QZiNUwhHeAU08/1iRNy4/VC/jfv/Qn/eiqqBUGcraFkWCLfInOGw5KtfKgiIyMgg6opXQvPhciU8VhzJEilZCTIf9PDA7u+9T1v741vSkGcd+nPWMNHUam9ZaGmh1n+H00g0mKIXeq4dmRadQ0Ib+Q/6YCog8cl8H8ngW4Sx0t614icitEUky2q+rqF1D5Q+Cl7BLSVLueUmy5WrxsQkL6WYQAkpfKZwZ46SHa551EQ9GYHXcfhc5mQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rAwSzn78viNixIw2jC4nFigtamKw+0pdfrfqW0+MnSw=;
 b=qZSLJiMcVmkNFA/hfwl8S8KtwPV5/+75sKca1YEneQ4aET/CF6f4XZ/0KieTZxfANshIUJK4yqaPSw9X6wa+ft9BDPH83LHCVx2BNaszeGfskU1ZQwJ2dk1SqTdj6ADOruHeJFdjmCKojl84urEcoLJYohGhZrd43rYwUTmFxphfjWFQPYFVQLhCrpWesw3AbThuDmY78H68FFdloqXB/LiKiVhSMsdOKlnUo7GjxTOtM2x77E8/wFcUqZ0wh3kOogzoqIGM8UzRd3H9tZJxrpQvVyhmGRIRIm55IbUGzQwAz4B0G8vl6/VARKQEU5KMjdAhmjVsqASGuyWWgwez/A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by DS7PR12MB5717.namprd12.prod.outlook.com (2603:10b6:8:70::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 11:42:58 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 11:42:58 +0000
From: Ido Schimmel <idosch@nvidia.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	willemb@google.com,
	dsahern@kernel.org,
	horms@kernel.org,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	Ido Schimmel <idosch@nvidia.com>
Subject: [PATCH net-next 1/2] selftests: fib_nexthops: Reduce torture tests run time
Date: Thu, 10 Dec 2026 13:42:18 +0200
Message-ID: <20261210114219.2103883-2-idosch@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210114219.2103883-1-idosch@nvidia.com>
References: <20261210114219.2103883-1-idosch@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TL2P290CA0004.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::13) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|DS7PR12MB5717:EE_
X-MS-Office365-Filtering-Correlation-Id: f2a92be3-5fa7-4cc9-1e28-08df56b2bcc0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|7416014|1800799024|376014|11063799006|6133799003|22082099003|18002099003|3023799007|10067099003|56012099006|261026140227099003|261102123227099003|261009223027099003|261021121427099003|261026121527099003|261022075727099003|261021123027099003|261022105027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	C0UE5JdQay1bhiv5ZSH8sZiXgrE1CcceoOftt7Z+F6LyRH2nPCdTwapRqKzKSWzQu077y7z+ZeDg/wypObItWowWmv5m0lI3eeVn3K6p6g/GC+yma/uK0Ia/VFC+lrrtKlViSts5DSj2www6PuTqd8guLUmGXQ5M6XqRQdKjj13yy8aNG/ez8JLSHwQp5cH3QetpgYDmCf/4JTjCACbSAaFjca1fpmjZsY0hXXLpAAIbI0GVEwqaNZuOBwrohg6MoozepcyOqzjno2d52+FYuP/2NiKOxWUriaqt6ZdbR8mNBCZnhsWgKhm6+B7EhGhT39CzXSg7JGvPJJlXpw7w9RedX1qJl+RtZj1R1r+AB+FcHJ+35kIOyUGKjsMwS15MLpS9YPqEca3hUcOrNUUw915GH/RgxbVkxGp8ZNHNkDO6wObzhRjj6oTcm8SloVyK5MhsC/BVfhvwMK1O965Y2aQ1C0kjzQ6eyp2NrGopzjWwHtntW1WKUyqZM2RtBsqnVmgtdWVGWSq5veB1wdmOom6z1USsMGEtbH7Eydd2m8+xiyl2IIOtvQpL7WLQZWfWjFOaVfVQGJ1RiVt+yK2tgCHRO3EK94uTUbyhMyYhxVCdbGgZTzfJfyCSi7NU2k0f/yqTjX7CkcNzqFy6+SjPLCZK2ZOKdZtja/QeXM3q5dA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(7416014)(1800799024)(376014)(11063799006)(6133799003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261026140227099003)(261102123227099003)(261009223027099003)(261021121427099003)(261026121527099003)(261022075727099003)(261021123027099003)(261022105027099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?YX6U9KCorzXgGleaAyejkLbdyiq1BugNlfl43ZkcQbavm/mSQDPfIeGpqufW?=
 =?us-ascii?Q?NAWqxISpLR29gGZIvmlLUKfIRNnhizkP0bnti4AOpGpM1FK8wG3t5dQqX2fU?=
 =?us-ascii?Q?uA1ESxmt+MYt2+B228Tc2eTvfYqTVwrpY4sxd1hjUOBjdoZ9Amb9jo77tfGC?=
 =?us-ascii?Q?2yOR1hJtaw8j3IM0h/YeDXkZmhooHUHXfJcImT7qED+5kPQwf0WaJ0WAUfMQ?=
 =?us-ascii?Q?BWk24OidRtx0fXCRpMN6+FxuknWyZg/zBlYa8GFXSw0Vhj/4frhpGwVVNEYH?=
 =?us-ascii?Q?3TeBp06WKdaJ5WlHOeZl+DKI4TQKWyFn0TD2u8d1augj73/q7myHbcrdF8Dc?=
 =?us-ascii?Q?axTFNu0LhY0TqSYqxJSEOZSrYTB2kIQOQ38At2c2s14dRqbQANoE/AaLoNAo?=
 =?us-ascii?Q?yOQdXZPSE4Pw9kH4wPkBmEqjk4gTlcDwhZdwi6kfi//UuSzPJqbfk2/5nIj4?=
 =?us-ascii?Q?nRsIzKeMQC6noiUtJJFijZsRDFYTHBzP6SW3UYoZ3hYYgGhIsATPnwCeZPpb?=
 =?us-ascii?Q?+1UPAIkgo2hATM6e7xbwLZF6v3KEOGzt2n1qqKA7ix+uAnuQQ0caQxH5wYuW?=
 =?us-ascii?Q?I66Dl/itThATOJ6JBz4wZg4TL+1XxR6RQSP+HduH/IWCOkvVdUr8HQnpZ0+k?=
 =?us-ascii?Q?kEE+MVOp2trv4ODE+Ie3SWwYe50HnQCnEwq3oJOjyxRa0lvYuJhhHmyrp8cY?=
 =?us-ascii?Q?Siv60x4vpIfqz0SvJYyL8L6d1sS0Npi0F2fbUM4KU/Jz+a4yEi98AIIB64W9?=
 =?us-ascii?Q?BZ9iDbM6sEte0swsq0c9+V3T4YZ+CuseBSyeXXvoymTyS2RDcWRdUTfqY8O9?=
 =?us-ascii?Q?oMWzAmBGeYoGuRUo9muBhyqhbiYCIcb+HmAxmlzD24Sy0FiS46bwPLDKo8l2?=
 =?us-ascii?Q?eJJPsuhxiilZvgQvqg1cNAM/r06dk1xdDJW5CcAJh3gQkLqJYWyki9Dj9AJM?=
 =?us-ascii?Q?nYFs5/QPzQjdxYnlJff4/bdCxlcIpCe9ed5rxK2LWOndfrAsz/amopQfAnW/?=
 =?us-ascii?Q?zhmRYDQ4zKm0PDd6X8ZzykeNIoQYIN1bfPjj2i90lnsOmO2TaLnYNQZ1lJ5L?=
 =?us-ascii?Q?6qsQEnx4FhJ3mXzDe2ScSkUK3hOG3bWTJbef0FSGlmO19/DUhSZrSOcI2Ybs?=
 =?us-ascii?Q?Se7n41Vx6CNJhm5NUEGO+Wr+dcmZPGJXyYgTrnC5uSFZOexhO+a2AsvJ72f3?=
 =?us-ascii?Q?gzgnTRL+O6LKzie3R3Lx3H3MJZ6Wfd+JuEjwLD0Cbm5jYhSBRlSJoa74fipx?=
 =?us-ascii?Q?IOhXqDXpeUA7uTo5XUTm3jODWcIWVRacSUYQZmPfbP1dG8iRzlQKieQygW6B?=
 =?us-ascii?Q?TlpwBmgrHaTuF5+yDidjxAIAju4Wd8aPPg+XcFLoOtWPAl03E6Ff3Af4z6UG?=
 =?us-ascii?Q?H0lJ84Q1O3GbeMBnSGiEowuF+n/IJZlksJEp7IGImeFyV3VmFjbD9tqvkcoU?=
 =?us-ascii?Q?5nZh0dzUaz7HblkJuPB44jVkKBufj76qKpTxYHwHX1TENUZvnYXPolvs/HHn?=
 =?us-ascii?Q?iesy8MmIsqAP/I1VClmaxGE+OxVMScDb/LJtL+21lVKHj/0CV7paOa8V+P+o?=
 =?us-ascii?Q?41EH0HCU3vN7MX/HdYCXfOFT1sKat5B2uvcpMQ+v9M9PZlEczDWfeSdkxFvj?=
 =?us-ascii?Q?Bkxyvsm+yY3XvUHoBHawehsm1ngSisBXI2Kd3QCXGMd2PUHYEl9huvX8vngc?=
 =?us-ascii?Q?0C55VJNoW3zxmPJPffP4CMXM6z5jY1K0f8j57ANal7Oyj34F?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f2a92be3-5fa7-4cc9-1e28-08df56b2bcc0
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 11:42:58.1895
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IRcn0VAnAgohT7Ch/eammHMFg/8c8UxlAyloMDVrqBlwrpMEKHlPRK4pcnhLg5L17nDwffCN4pH3S0rvOf9DdQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB5717

The four torture tests run for 300 seconds each, yet they do not
reliably reproduce the bugs they were added for. The control path loops
spawn an 'ip' process per command, so they only perform a few dozen
operations per second, and since the loops run concurrently most group
replacements fail because nexthop 100 was just deleted.

Instead, use a single 'ip' process in batch mode that replaces the group
twice and then deletes and re-adds one of its members. The second
replacement is needed since IPv4 only performs multipath selection when
the replaced group has more than one member. This increases the rate of
these operations to thousands per second and allows reducing the run
time of each test to 5 seconds.

Tested in a VM with 4 vCPUs (as in the netdev CI) by reintroducing the
bugs fixed by the following commits and counting the runs that crashed
the kernel. Both fixes are in common code, so it is enough for one
address family to reliably reproduce each bug.

1. commit 90f33bffa382 ("nexthops: don't modify published nexthop groups")
2. commit 563f23b00253 ("nexthop: Fix division by zero while replacing a resilient group")

  Bug  Test   Before (300s)   After (5s)
  1    IPv4   10/10           23/23
  1    IPv6   10/10           23/23
  2    IPv4    0/8            40/40
  2    IPv6    3/7            35/39

Signed-off-by: Ido Schimmel <idosch@nvidia.com>
---

Notes:
    Sashiko:
    
    [Severity: Medium]
    The torture tests ignore setup errors, so if creating the group or the
    routes fails (e.g., with ENOMEM), the tests pass without forwarding
    traffic through the group.
    
    Answer:
    
    Pre-existing and the likelihood of the initial setup commands failing is
    close to zero. The rest of the file handles setup errors the same way.

 tools/testing/selftests/net/fib_nexthops.sh | 118 +++++++-------------
 1 file changed, 42 insertions(+), 76 deletions(-)

diff --git a/tools/testing/selftests/net/fib_nexthops.sh b/tools/testing/selftests/net/fib_nexthops.sh
index adbec51917eb..eddffddeaf45 100755
--- a/tools/testing/selftests/net/fib_nexthops.sh
+++ b/tools/testing/selftests/net/fib_nexthops.sh
@@ -1423,19 +1423,15 @@ ipv6_large_res_grp()
 	$IP nexthop flush >/dev/null 2>&1
 }
 
-ipv6_del_add_loop1()
+ipv6_torture_loop()
 {
-	while :; do
-		$IP nexthop del id 100
-		$IP nexthop add id 100 via 2001:db8:91::2 dev veth1
-	done >/dev/null 2>&1
-}
+	local replace="nexthop replace id 102 group 100/101 $*"
+	local cmds
 
-ipv6_grp_replace_loop()
-{
-	while :; do
-		$IP nexthop replace id 102 group 100/101
-	done >/dev/null 2>&1
+	cmds="$replace"$'\n'"$replace"$'\n'
+	cmds+=$'nexthop del id 100\nnexthop add id 100 via 2001:db8:91::2 dev veth1'
+
+	exec $IP -force -batch <(yes "$cmds") >/dev/null 2>&1
 }
 
 ipv6_torture()
@@ -1444,7 +1440,6 @@ ipv6_torture()
 	local pid2
 	local pid3
 	local pid4
-	local pid5
 
 	echo
 	echo "IPv6 runtime torture"
@@ -1460,39 +1455,29 @@ ipv6_torture()
 	run_cmd "$IP route add 2001:db8:101::1 nhid 102"
 	run_cmd "$IP route add 2001:db8:101::2 nhid 102"
 
-	ipv6_del_add_loop1 &
+	ipv6_torture_loop &
 	pid1=$!
-	ipv6_grp_replace_loop &
-	pid2=$!
 	ip netns exec $me ping -f 2001:db8:101::1 >/dev/null 2>&1 &
-	pid3=$!
+	pid2=$!
 	ip netns exec $me ping -f 2001:db8:101::2 >/dev/null 2>&1 &
-	pid4=$!
+	pid3=$!
 	ip netns exec $me mausezahn -6 veth1 -B 2001:db8:101::2 -A 2001:db8:91::1 -c 0 -t tcp "dp=1-1023, flags=syn" >/dev/null 2>&1 &
-	pid5=$!
+	pid4=$!
 
-	sleep 300
-	kill -9 $pid1 $pid2 $pid3 $pid4 $pid5
-	wait $pid1 $pid2 $pid3 $pid4 $pid5 2>/dev/null
+	sleep 5
+	kill -9 $pid1 $pid2 $pid3 $pid4
+	wait $pid1 $pid2 $pid3 $pid4 2>/dev/null
 
 	# if we did not crash, success
 	log_test 0 0 "IPv6 torture test"
 }
 
-ipv6_res_grp_replace_loop()
-{
-	while :; do
-		$IP nexthop replace id 102 group 100/101 type resilient
-	done >/dev/null 2>&1
-}
-
 ipv6_res_torture()
 {
 	local pid1
 	local pid2
 	local pid3
 	local pid4
-	local pid5
 
 	echo
 	echo "IPv6 runtime resilient nexthop group torture"
@@ -1514,22 +1499,20 @@ ipv6_res_torture()
 	run_cmd "$IP route add 2001:db8:101::1 nhid 102"
 	run_cmd "$IP route add 2001:db8:101::2 nhid 102"
 
-	ipv6_del_add_loop1 &
+	ipv6_torture_loop type resilient &
 	pid1=$!
-	ipv6_res_grp_replace_loop &
-	pid2=$!
 	ip netns exec $me ping -f 2001:db8:101::1 >/dev/null 2>&1 &
-	pid3=$!
+	pid2=$!
 	ip netns exec $me ping -f 2001:db8:101::2 >/dev/null 2>&1 &
-	pid4=$!
+	pid3=$!
 	ip netns exec $me mausezahn -6 veth1 \
 			    -B 2001:db8:101::2 -A 2001:db8:91::1 -c 0 \
 			    -t tcp "dp=1-1023, flags=syn" >/dev/null 2>&1 &
-	pid5=$!
+	pid4=$!
 
-	sleep 300
-	kill -9 $pid1 $pid2 $pid3 $pid4 $pid5
-	wait $pid1 $pid2 $pid3 $pid4 $pid5 2>/dev/null
+	sleep 5
+	kill -9 $pid1 $pid2 $pid3 $pid4
+	wait $pid1 $pid2 $pid3 $pid4 2>/dev/null
 
 	# if we did not crash, success
 	log_test 0 0 "IPv6 resilient nexthop group torture test"
@@ -2213,19 +2196,15 @@ ipv4_compat_mode()
 	sysctl_nexthop_compat_mode_set 1 "IPv4"
 }
 
-ipv4_del_add_loop1()
+ipv4_torture_loop()
 {
-	while :; do
-		$IP nexthop del id 100
-		$IP nexthop add id 100 via 172.16.1.2 dev veth1
-	done >/dev/null 2>&1
-}
+	local replace="nexthop replace id 102 group 100/101 $*"
+	local cmds
 
-ipv4_grp_replace_loop()
-{
-	while :; do
-		$IP nexthop replace id 102 group 100/101
-	done >/dev/null 2>&1
+	cmds="$replace"$'\n'"$replace"$'\n'
+	cmds+=$'nexthop del id 100\nnexthop add id 100 via 172.16.1.2 dev veth1'
+
+	exec $IP -force -batch <(yes "$cmds") >/dev/null 2>&1
 }
 
 ipv4_torture()
@@ -2234,7 +2213,6 @@ ipv4_torture()
 	local pid2
 	local pid3
 	local pid4
-	local pid5
 
 	echo
 	echo "IPv4 runtime torture"
@@ -2250,39 +2228,29 @@ ipv4_torture()
 	run_cmd "$IP route add 172.16.101.1 nhid 102"
 	run_cmd "$IP route add 172.16.101.2 nhid 102"
 
-	ipv4_del_add_loop1 &
+	ipv4_torture_loop &
 	pid1=$!
-	ipv4_grp_replace_loop &
-	pid2=$!
 	ip netns exec $me ping -f 172.16.101.1 >/dev/null 2>&1 &
-	pid3=$!
+	pid2=$!
 	ip netns exec $me ping -f 172.16.101.2 >/dev/null 2>&1 &
-	pid4=$!
+	pid3=$!
 	ip netns exec $me mausezahn veth1 -B 172.16.101.2 -A 172.16.1.1 -c 0 -t tcp "dp=1-1023, flags=syn" >/dev/null 2>&1 &
-	pid5=$!
+	pid4=$!
 
-	sleep 300
-	kill -9 $pid1 $pid2 $pid3 $pid4 $pid5
-	wait $pid1 $pid2 $pid3 $pid4 $pid5 2>/dev/null
+	sleep 5
+	kill -9 $pid1 $pid2 $pid3 $pid4
+	wait $pid1 $pid2 $pid3 $pid4 2>/dev/null
 
 	# if we did not crash, success
 	log_test 0 0 "IPv4 torture test"
 }
 
-ipv4_res_grp_replace_loop()
-{
-	while :; do
-		$IP nexthop replace id 102 group 100/101 type resilient
-	done >/dev/null 2>&1
-}
-
 ipv4_res_torture()
 {
 	local pid1
 	local pid2
 	local pid3
 	local pid4
-	local pid5
 
 	echo
 	echo "IPv4 runtime resilient nexthop group torture"
@@ -2304,22 +2272,20 @@ ipv4_res_torture()
 	run_cmd "$IP route add 172.16.101.1 nhid 102"
 	run_cmd "$IP route add 172.16.101.2 nhid 102"
 
-	ipv4_del_add_loop1 &
+	ipv4_torture_loop type resilient &
 	pid1=$!
-	ipv4_res_grp_replace_loop &
-	pid2=$!
 	ip netns exec $me ping -f 172.16.101.1 >/dev/null 2>&1 &
-	pid3=$!
+	pid2=$!
 	ip netns exec $me ping -f 172.16.101.2 >/dev/null 2>&1 &
-	pid4=$!
+	pid3=$!
 	ip netns exec $me mausezahn veth1 \
 				-B 172.16.101.2 -A 172.16.1.1 -c 0 \
 				-t tcp "dp=1-1023, flags=syn" >/dev/null 2>&1 &
-	pid5=$!
+	pid4=$!
 
-	sleep 300
-	kill -9 $pid1 $pid2 $pid3 $pid4 $pid5
-	wait $pid1 $pid2 $pid3 $pid4 $pid5 2>/dev/null
+	sleep 5
+	kill -9 $pid1 $pid2 $pid3 $pid4
+	wait $pid1 $pid2 $pid3 $pid4 2>/dev/null
 
 	# if we did not crash, success
 	log_test 0 0 "IPv4 resilient nexthop group torture test"
-- 
2.56.1

