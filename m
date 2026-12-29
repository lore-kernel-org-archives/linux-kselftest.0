Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798548767;
	b=BKhPZT1zf+yeMp95w5lovzKSCcBEhi5Shfz3/+zwE5TU6v6PxgaYdbZrNxPtJ8vqtNd4
	 vIkLjR5hig0RPh+uXg4XO3MXp9sAVDo1FJndP31XQuKTX9zqGJ80lnJwU5qBkf7RjchVx
	 ekSc4YZPUR6tgZUv1XqyTaaJezz++/6s+U8c0XuW3fCHMLsWUoLfX9Tj7wRFjqSzGwu5t
	 2dxpdNfy4lbeJEJWhsUpn+eHgZycnx9FZQHWXLlre9QNZ8JoXH6gf7sry0KSQ0RfwjAkx
	 JYvi7Vk/qkbwPxkltlIcLHDjQ0UfdOidDky9BoX/E4EqOoDAfRnDQ5b1NJ4mQ9GlyWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548767;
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
	bh=Zmxt7yU6UUfF9hT5tbOfOf7bkN9gUToArd2pJ711K58=;
	b=Ho+kb0x2YeLd3ipUIafOzYFwfLSk9fmsOUIwNzicrl9OFgghSf6gobnBg0tKAaAw4BCI
	 fInMlJbZ/OWiBjZh8OvpjS2DkgPdy/k6OBhzjpkeQcVtTHX6KyntstqdJv+eRFulaawRZ
	 xI4F8egk7herCPj+ve0bkIwM2tOcjo6+Gb102e6YIkZWWqwACz8kA/I/5IEIVJ6bbqJIr
	 xRU3Ee9cytonBrcz7BVwazQUHwnqAhlONhmkEimHvxRWocQy+PvdQCWTOs9DcpXXd5SsK
	 RJF9+Q9hIW7r5Oly6nzjFKspcDIHnCB54bt06UqetmsivS1uGHOToHxqpJzVOw0QdRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NcqsMR3Z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.54
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013054.outbound.protection.outlook.com [40.107.201.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20DCB606A31F;
	Tue, 29 Dec 2026 12:52:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20DCB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NcqsMR3Z
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eIUEN2ii6kPgClnL5UqIrRw50Gp+nP27ZDV4G3stkOjAB3Es5gheJucfDT3TcUv6WHlMiilMQUtLIHzEpK0arTPkwpUa9gwpxa3CyShAE06089Ovrsp6nuvTSt7NSGSR7CN98wC18M1qNw0+sgIQtYVVke3zwHmlP23MmN4o/6uHR3xwoJUqHXEnj7XednGgVezppquUHauZFROWpHZbs0Eiu/OmgnPCBqezKH3o+ktrLPpBLBcwf2A9+I7oDgcZmw01swj4YBib9Ob07HxMtfRwJ1DcCZzZqM/EWD5p/dxeEGo/o3I94zUj7QVLYW3FjExx2Nu9EF78Vc1Qywze2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Zmxt7yU6UUfF9hT5tbOfOf7bkN9gUToArd2pJ711K58=;
 b=rG5tf9S1bcL1RlgFATeOL2KKMH2FLa/b72YA2MJDCi0gRZDmooUiW9IU5XcjM2/5XW6Y56MVDvxdWP5+aqBPDdlRHn/eHTHsLcer6I/FlPvLy3NAKp1MXQTy23RLHcbiBuudGb5rgE83ZFoJIGprt0KGkLRPScLxgXukhIPHHDn3sSUmhws9DmKnOQh0M+/468qJ8JIznn+10J6R/jSZVJ+uTnNCEPkOkZpRCY3Ma0HX6beKgGxD4ZWcAD81+Qf/nCdTIdLpIeJPt1HZWUCy+0VPmF89lwkHmDm34i23W4YxE/V1c8aPhAtoZ2lTtDJlZzsMVvAioTtX+KzmqQOPMA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Zmxt7yU6UUfF9hT5tbOfOf7bkN9gUToArd2pJ711K58=;
 b=NcqsMR3Zfhznje2MoMdFDkv651fboVeO501FPJ+mviIn7otkQUPgF6VfyoLeS5k0WlbBjDyvSgn2md4bnoJbJFKLT62dntVGEpnquJb59GmDKJo4/+g+AJsv4II5q1u/hf7GZs3odPRHSSqSpf5TgB/lvwCWJWo8YLOBBsF6HojDHy8x8oniTj91CAHp3innk5AxIwMTSy2WBIgMQU8fPGU39n+gAeeHRSGbOMxsI+UxrPnc9pk4yRBPi+7DsI7G11+Lh6Pqy6dEUHsydOqqwR2oIzT6YOH8w9BoIdo8WAQhblPcwceZCT5YbWAuJ5ZG2AHp+HCOb3pGViC2C2jabQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by LV3PR12MB9331.namprd12.prod.outlook.com (2603:10b6:408:219::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 12:52:41 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 12:52:40 +0000
Date: Tue, 29 Dec 2026 14:52:33 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
Cc: David Ahern <dsahern@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	"Hans J. Schultz" <netdev@kapio-technology.com>,
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net-next] selftests: forwarding: Flush neighbours in the
 locked port MAB test
Message-ID: <20261229125233.GA795744@shredder>
References: <20261229042603.4184895-1-eva.kurchatova@virtuozzo.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261229042603.4184895-1-eva.kurchatova@virtuozzo.com>
X-ClientProxiedBy: TLZP290CA0014.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::13) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|LV3PR12MB9331:EE_
X-MS-Office365-Filtering-Correlation-Id: 1d517654-2cb2-467d-26b2-08df65aa9fa5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|376014|7416014|366016|23010399003|1800799024|11063799006|56012099006|261009223027099003|6133799003|22082099003|18002099003|261026140227099003|261022105027099003|261028144727099003|261026121527099003|261021121427099003|261021123027099003|10067099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	FIFMI3oY0LOehg6wlBhv3gqMx8RCeLZBCqunvKt0fE7bG5hBkJ0tswKRx0RmXBXC0OV9ISoXsN4Rtsg74w+FlcruzXcxCg72JDmV6Ys+qdfqzXTpqrVTD8LNrB7nTaqyc/IRGOjpT1Q/9e4oQVYY4lrO5N4EufefiUTA1fIltuAvt2u/mNVLmF1CRbuFWK4raGO8JreJcbGSJktsJCmetcpliHAhqRO8/ZsFeac9iL/ykSg5sOIeBBtalMwdJ49ZfIBLcQul6yaTatD2hyqAS97w7poBA9uzo+bdm7VQEeWnCTPyUVrLyiejRQF+0lRcsI+WK6ZVa4rHONqjUSQsfY9Bz42cETaaZ9yB+UBgsFnNFxnuNC8QiCpp8nxSVCr/D91oX31JdId3u+E0tCFDfL4Bq7RxQXy5zkTGY6Dx8kSokM1bT6wzJTyNos++pzhehP+mlMFjq0frhXddMfctbXQwyRF4t54iwVm5hBINhJy0YUEU0V9BgNkXnOLY3yVw2pEDIF63u+J1E0P+q4DVvyoPiR2AVTNItMxz91XFfg+OskWzYhum52dW68YQHeVSZm+OX4glYl3UhnTHloA0u48USxzQ7UTLLvnwpu4pa+QNk1ikuiip7n6rtSwXFvG1XIntOhC0AxWqLC8dnYeOOO/tsb7QEM9+Iv4ZsCTWk3E=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(376014)(7416014)(366016)(23010399003)(1800799024)(11063799006)(56012099006)(261009223027099003)(6133799003)(22082099003)(18002099003)(261026140227099003)(261022105027099003)(261028144727099003)(261026121527099003)(261021121427099003)(261021123027099003)(10067099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Em/XxPlnisnuWCJWf3DUfFYXuhrIBPjwuTMFLxVNcR+JJpMw0J4amC4fycBj?=
 =?us-ascii?Q?TMECJMaguiWofw9/aJrIe3YXS+ce1BV6+z8Bfu6eXXiq6zIB02tviGgwf7nN?=
 =?us-ascii?Q?sZ5eOiF62md0hgeqRTEkVcaUaiCT5SsHmGU7J6Fsb2z6vT++Cp9Q2Y87BG85?=
 =?us-ascii?Q?yJiThcGzAPJYsfPEIH+0SrOr4/HCXG1ipSAhxbZXg9xtWiJzGhF3XdKLCKkZ?=
 =?us-ascii?Q?JnPNrrpgOr8du3eO8cW8sUjyr7bgo9G/o564FXAQK9clGihSwHV9cKBDWY6F?=
 =?us-ascii?Q?ibeoG0RGbZ06LrRHdMR1+VA4WRBoR3XsjTgUFXh0JWbKO4SG/9uTNBKOeoxJ?=
 =?us-ascii?Q?8KL8DK18KU9eBl0nHO2E4rINpoPkQXPVEOKcONpt9LrWvnLKKxEcuiVQCVOW?=
 =?us-ascii?Q?BMIk1v95F0kqjaN8jli6AUzYzKzsIsIxyhSZAZzmez+Ivat9aRX1iLPyeC3V?=
 =?us-ascii?Q?TzhJbyDFzCnC/FKPis4WRADyBeI2g+w6SaY572GO4kdqWfYngTjiVIA/joiF?=
 =?us-ascii?Q?N4SPeSiYLypYEy+cFaFrm+eeoKd7+/j/4fNGI5SfEQvAbim3O5PsQdi3H223?=
 =?us-ascii?Q?Ks424v303+tp7oujB8rgjfN3aGVzCDfMuMXv7SWfC31Dpk0x2CbsO7aUKWNL?=
 =?us-ascii?Q?c2DDiO3SZNi7B3pS/+VO0F2rRfcjyMLZMHABe8jERrZiePugR2KKemofEXPl?=
 =?us-ascii?Q?fpkubtL8SofGHmWvrwTHX8XJ0UyAA4YxSjCOjCB2KMNJ4wzREDMw4NqoC5YU?=
 =?us-ascii?Q?Q7YbtngKRkHRFiPJScU5aD4oeqgmf50BssoAjciBexaFNwFedYm2NMR5dyjg?=
 =?us-ascii?Q?zo12hrp9cYiqni4WRxeBuAVakThON4u+3NAEYzxbZ6g4mmSbFAxclEMMaQQd?=
 =?us-ascii?Q?k60b8/jMJ2C0F6UkNwXIqmSWB4Vq/7FSDFslat4rH8gm2czw+gUCptPKjJIw?=
 =?us-ascii?Q?7YDjyqQIvDDS/uMUcdtUzeZQEVi8mI+tUk3YEw8S2uoJzOn31GBrsFH5kJNO?=
 =?us-ascii?Q?Edl43OVK8m3aDPqnQjXcS4hEaMdArqsWZbfmGu0DLoEl5XZEQ2ozxpLz7XPc?=
 =?us-ascii?Q?jmKw96mbdG0OH2x4aXYS+HJ9rsWQqY10lo6arAjT/YXrgnKO1rrIfeeTYvSM?=
 =?us-ascii?Q?q4feAUbgrS8I8Zbzlh6UGU/8mNFCdA9O856vvQu8vdbe35WYT9Lw3ykOiqwo?=
 =?us-ascii?Q?DApdrern64DNJJQwfIeALq4Qfs56HfiD9/7AmDtm5kDy7lT+6h/byX38s/vQ?=
 =?us-ascii?Q?OwroBmvm7h6OMvDQgSRcP/yvQtHJikOsM+35T4rCqVjBlqo/rgKqBuRkIntg?=
 =?us-ascii?Q?4E4AvWXyvISuVwp7c6brfEOPubpzgoauqVZbKvnmSqj9zJ9lv2408FRv/s9K?=
 =?us-ascii?Q?Fj7+EI+tHi1THl6SHX1ryZAjRddpF2Gs5K+yVuj9fHA0EM8kCuqwE5FHEHiW?=
 =?us-ascii?Q?7NRcqkhP/q6NK9GHdBkPSzJuDutoxcKDjivqjPi4DgIFbFqK9KaL7u6vYqXY?=
 =?us-ascii?Q?B3nMqu18N+g4hV9PFYGg6ogHRemMndKQWDedU8NU4nLQNHkUs9HaaR/Zfaig?=
 =?us-ascii?Q?3soKM9CU0k8sUGy2Gd598WOJq8jfRE2jE0u/vrGCdrokJOmHBYkVCJgpv9aP?=
 =?us-ascii?Q?v8/+QZZ1fOvmg+hxPXSsFoS7knlVb+eQPWUuAFosVqthzHHDtxG4hRl4AJqe?=
 =?us-ascii?Q?LEoX9mrI+oJ+w4vmoIBmkl6VqnSl/EVPUPZgF9g8nscqi2Vk?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1d517654-2cb2-467d-26b2-08df65aa9fa5
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 12:52:40.8082
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 08UKsdGNVGczhC7OZnfQF+RmA94IqukPOPf3BBaQBE99kkJtf2y6R+mDeqY+IDnaM7iyRYbvs0SACwN7DTs1Dg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR12MB9331

On Tue, Dec 29, 2026 at 06:25:56AM +0200, Eva Kurchatova wrote:
> locked_port_mab starts with the neighbour entry for 192.0.2.2 that
> locked_port_ipv4 left behind, and the locked bridge port then drops
> h1's traffic for two pings, long enough for that entry to time out.
> The locked ping starts a broadcast resolution, which the port drops as
> well. When it fails after the FDB entry is replaced, the next ping has
> already queued its first packet and gets "Destination Host
> Unreachable", and since ping runs with a deadline, it stops at that
> error. The check "Ping did not work after replacing FDB entry" then
> fails.

I never saw this failure and it seems stable in the netdev CI. Are you
running with a non-default net.ipv4.icmp_ratelimit? Please mention this
in the commit message.

> Flush h1's neighbours after replacing the FDB entry, so that the ping
> starts a fresh resolution.

Seems arbitrary. It's better to simply configure permanent neighbours
(like other tests are doing) and keep neighbour resolution out of this
test as that's not the point of the test. Please try [1].

> Fixes: 4a331d346996 ("selftests: forwarding: Add MAC Authentication Bypass (MAB) test cases")

Please drop the Fixes tag and wait with v2 until net-next reopens:

https://netdev.bots.linux.dev/net-next.html

pw-bot: cr

[1]
--- a/tools/testing/selftests/net/forwarding/bridge_locked_port.sh
+++ b/tools/testing/selftests/net/forwarding/bridge_locked_port.sh
@@ -40,6 +40,34 @@ h2_destroy()
 	simple_if_fini $h2 192.0.2.2/24 2001:db8:1::2/64
 }
 
+neigh_create()
+{
+	ip neigh add 192.0.2.2 lladdr "$(mac_get "$h2")" nud permanent \
+		dev "$h1"
+	ip neigh add 2001:db8:1::2 lladdr "$(mac_get "$h2")" nud permanent \
+		dev "$h1"
+	ip neigh add 198.51.100.2 lladdr "$(mac_get "$h2.100")" nud permanent \
+		dev "$h1.100"
+
+	ip neigh add 192.0.2.1 lladdr "$(mac_get "$h1")" nud permanent \
+		dev "$h2"
+	ip neigh add 2001:db8:1::1 lladdr "$(mac_get "$h1")" nud permanent \
+		dev "$h2"
+	ip neigh add 198.51.100.1 lladdr "$(mac_get "$h1.100")" nud permanent \
+		dev "$h2.100"
+}
+
+neigh_destroy()
+{
+	ip neigh del 198.51.100.1 dev "$h2.100"
+	ip neigh del 2001:db8:1::1 dev "$h2"
+	ip neigh del 192.0.2.1 dev "$h2"
+
+	ip neigh del 198.51.100.2 dev "$h1.100"
+	ip neigh del 2001:db8:1::2 dev "$h1"
+	ip neigh del 192.0.2.2 dev "$h1"
+}
+
 switch_create()
 {
 	ip link add dev br0 type bridge vlan_filtering 1
@@ -74,6 +102,7 @@ setup_prepare()
 
 	h1_create
 	h2_create
+	neigh_create
 
 	switch_create
 }
@@ -84,6 +113,7 @@ cleanup()
 
 	switch_destroy
 
+	neigh_destroy
 	h2_destroy
 	h1_destroy
 
