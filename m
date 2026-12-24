Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798131379;
	b=WqW0tw0SEFSQwekSINfM1SoCzjNifmUodTQR9bn8wJ8lYyMmdrP/UAm1UFxs2zYgXOht
	 KEKG/40aZbPFb/OOh0hAkajVmb3RtigwgIXeSiavvTqFgCX1TpvlONqzoarQFW6XXq9PI
	 r9AYbYPZcuZeVfZOfpmzeH4knTvzGqv2ZPM05+omA/hhEguSb9hpKCZ/ly/4YJbCEWARt
	 zNtYDjhvDSoogpdGWa7ijbhizc7lUD2YngRCrQP8vmna1W6CsOp1u7TRB6SBH13ViwpSn
	 kpvopbymqKGoFU1ftLALGKLTPh8ZvtnC8enPG+iestdSajcjO7BQVQBezIbqBlpgwUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798131379;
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
	bh=h3lDFi1GSpxjVSNOVjCP76sfaAG51ayvxKqNgjzC6JM=;
	b=idZQUR2X0twGCJnrubMGlm8JQG1J+Cx5LJPxwpkWwH+OMcqLdJSDQrHa2WKP1xNXsHMN
	 6mS1KC7o6yjGjtEYBTbxwDb2Du6s1lD/KZrsl17OKbOceAiq/tIJZhov42B4JZxPnIRUU
	 cIWgSW739XC3sxv+0hlyBTs8//nMUySzhZQyvrsYxqHmZXcndruvUoN1h8f6vCi3/0xkW
	 N0FtMJJEfhqParacZ8cJM9QJMqDTJGaZ+H3bujI5QfJxD9ckQkf/VUO9SoyK4CvA+B4N8
	 7UA4qNh6PFh7XShX/jVd6SwNXEFb3VnA+oRvy1L1xh93mHrn6QDzDISSCnh9ReW/OSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Na8CUBxc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.48
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011048.outbound.protection.outlook.com [52.101.57.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0342606A31A;
	Thu, 24 Dec 2026 16:56:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0342606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Na8CUBxc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=O7wUIf53eRQLPRvxCJ///0p+3zkhZrZu9SpTtVEYaWGupRhDSwSkO1kLXfV66yMrZ+e1eWm+DXmtGSIpxdG4FlL5rjT7kzsVe0Odn/yRjf2dN+m5i9k/KOGcxS9rU0aK+rJzlNub//AmdD97UfRwSx1lDAsQiW9E3jU7oWB7W7+CRDf7aOuRRT2GBuos9/mWcUzQxT0Vf1UVVxC9Krnog9N81j9b9AA5/pD5RKyM526hZOSqdW13BWwq5VmLJkfg7DbYC7J/LHsQ97HlGlCNneTmL0nb0iiYap/ontXFK7tE8CRvQQVMEXVxUSdthcfAgqY3Wc6gl0tqpZGqkitpwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h3lDFi1GSpxjVSNOVjCP76sfaAG51ayvxKqNgjzC6JM=;
 b=V2Urqgf1Oh+PK6LxInY0QXxpHiQGIG5HZMPf0nIt+JQco5BLXX4IsXiLFHEm485tYQC2lWmFkItogx77LqXjscjPMrZEd6II5UnIddbjJBjkSXB0exily/Ed1EX5WJaZPrhjelmd/B9RmFc4rNYzUlN4AQT/gMnrCoFj3Jb95hdXC1Boc3xE+DMabU2k6UJ2NMIMBVyKASQHFHAuzTQqcHirZmJLkvJEwFu35KMV42QGsf0bSqv7ikIirgpYDM/Hhr798haLRci9w8elYAGqMTOxMqTpgNHyjL3LGskPAP+AbLZ5pgqb491UFCPNvLDc+W2hnYR7iGHIE58l9i7MQg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=h3lDFi1GSpxjVSNOVjCP76sfaAG51ayvxKqNgjzC6JM=;
 b=Na8CUBxctK0/6EaBblUxTSx4hn3HN67sd1/MtWB8F2uatZvk6Ey42/sJ+WhuAikk/prG/0D6WCzT7fhrseYbebg33z4qYu2RfekMy1wZr05kJTW7qMbOBIeUV0s6qFSrv2nSkBlYngWa56oe9ftr5p4xPJfLhXaC3S0UWSDxyb4alB/+Qh6S6MHYskM7OUsPbycF57FurMSWYQOdr8p6F5VBqP35cDKiH5u7/oKoXDOiuIIs8nWwU7cjnnziVeYLayCG3nibJEYeUzDobcsV+E1xDWB0bREkY247qRqEYi70lXVjL9g0lCBqytdrUJmxAfjLK02aeKg4VBOcXag65Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by CH3PR12MB9077.namprd12.prod.outlook.com (2603:10b6:610:1a2::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 16:56:11 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 16:56:11 +0000
Date: Thu, 24 Dec 2026 18:56:02 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: miaomingc@proton.me
Cc: David Ahern <dsahern@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>,
	David Ahern <dsahern@gmail.com>, netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net 2/2] selftests: net: check IPv6 prefix route
 selection in fib_tests.sh
Message-ID: <20261224165602.GB2673981@shredder>
References: <20261217-fix-ipv6-prefix-route-type-v1-0-069e2edcc502@proton.me>
 <20261217-fix-ipv6-prefix-route-type-v1-2-069e2edcc502@proton.me>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217-fix-ipv6-prefix-route-type-v1-2-069e2edcc502@proton.me>
X-ClientProxiedBy: TL2P290CA0022.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:3::6)
 To LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|CH3PR12MB9077:EE_
X-MS-Office365-Filtering-Correlation-Id: 913a79f5-8ae9-4f01-82ac-08df61ded06a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|261223233116899003|23010399003|366016|376014|1800799024|18002099003|22082099003|261022075727099003|261026140227099003|10067099003|261026121527099003|261022105027099003|261021121427099003|261021135927099003|261021123027099003|261028144727099003|261102123227099003|261009223027099003|11063799006|4143699003|56012099006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	Noj7ffYm0XjWW4rkI3idIDMo7wYw9i/DbzLbhN+huUlZY0g/9wkeDaAxB81QMrM9hQUfM3tPkxfLgPhRs86jwhokFRI3o/U3fwkiTC5mO/wrf7dLusxknDjG3ezoO4sXowaBGMZzmJjbZ8eX9iwRmj+5NihIX8of5LnJ6NjtBMeme9y2ocDKruwIhsjpwNyNbt8lYcn1oTdl6K7Puinw2Z7+vUnSNQ/q+xSQZZYYIfEEaI7we3VDwFBZp33hzeE8GZaBcjT+H4MkISYkKJRkpZFHsWndlNrYatQMgYynNBWcNHWvfC3FO5UjvP+jL9dZ+RmMVatVI/RfV+YZFzUywyv0IEyH4zsZh/vCUkMGPMj8arIarxZHNmHt47ymS3N6GaXvbpMPdxapgnQ7KYCCjbYCrTFGozV+RexpfLB52H+lg8fz5/DyGa8eqjKtUvgSoM0k8NLsmYJWCViW4QwmSb4jVAEYhN6nxVpUZshMJ3EHN4oX3vuJBskrj3Lv6m093EzNdgvAsU4WltcPwrrUuJwZn2XmUVIEMpLcyZIe5iOgbJVWTL06T3J2Ige2pQU4wY7apg/FmELyaQv8haXVJj4dhHbBMqNHkvN4J+kc45y9HbJ/wH9A++ezFwofG0kJLJE1RnWyfBvD1NGZwpPDOfxgG1rh1KlODFwSforuZg4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(261223233116899003)(23010399003)(366016)(376014)(1800799024)(18002099003)(22082099003)(261022075727099003)(261026140227099003)(10067099003)(261026121527099003)(261022105027099003)(261021121427099003)(261021135927099003)(261021123027099003)(261028144727099003)(261102123227099003)(261009223027099003)(11063799006)(4143699003)(56012099006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Z0Z5etkqncQOghCXgVgoVXb7jGh0h6uOhIMRZQybi8hWXVRo1X3vU9BzMHHb?=
 =?us-ascii?Q?p0/cvBPs8zCVnf8PgEv3kUCfE6cwVwOc8X9bafWqs4ZDbmFcC9N7zEbpSenF?=
 =?us-ascii?Q?vARat2s9TsX9G5lYqFoK1ZBxlGiwxQOaxKkhZVnIjHOTl1FaSXJzt2pcqLpz?=
 =?us-ascii?Q?EEXJjuOf+Kaj+CqPNGitbQf7cVpVuLzvLxgJZce5GA1l2ATQqm+f5oO6+d0O?=
 =?us-ascii?Q?Klho9mzyOyDcwVlY7Wdz9bafqiHanmbAHdjBXSwHZmn7POnaXxlIiblQzgz6?=
 =?us-ascii?Q?r41B9i+tyMkAJHDZEXLHIXL67uqOyPL99BrvtBVIKhAQMFC7ta15/NkdZnTi?=
 =?us-ascii?Q?ksDOGXzMuyYE3GsZZewMha8M9CZ7C9XGmQ/tO2mwg/zYQS+csxci+0k8XNa8?=
 =?us-ascii?Q?S3n+ZiV9SihzaEpfvb3JOYWU6tkdEuKgiqFZcC+JQWkJLadSYRpYv/jgKrw8?=
 =?us-ascii?Q?UKhIyC57KsaYJvOGYn+OU0RO7zaTIZw+N6rT2v4tz4c76PzFra0pYBGwwovz?=
 =?us-ascii?Q?dApYrz0DNqu6ad8HhATBTOBSk5xF91mn8ES8kqrYijd3R4SnaZLaLoBXDdVF?=
 =?us-ascii?Q?xFAlvGpWL2d6nBA949kdRqXhYxzqmtoABn5E9Z3nkwoKIsUy9cqTvr7rtIGy?=
 =?us-ascii?Q?i3ugYkB0IUxGIsKGDM4peootngyuS5wOfBTgoFKas3S3gY9kgCMsO8qMU6kk?=
 =?us-ascii?Q?ZMOYJ1BBvGW+oXkyTG9ExE4/r9BTPoX0QCYCve1auINMrjUd1t0Lun2rzbRm?=
 =?us-ascii?Q?EIsVUlAa9Gh0F9Q4g8VguSP7j72KYCZkoREy9DsunddxPE+C2TAD/vi3UK7u?=
 =?us-ascii?Q?J7FNH8N3D3ioV6Qptxqx+cIoQqxchGDNYtCvehvUYOyAw1g3a2j2TyE1x9eL?=
 =?us-ascii?Q?18oruGX1zDguf1bDdCzwcJzoTMl0cNxHdTCDuB3p13bYQ80pYrkZ3ix7SCYZ?=
 =?us-ascii?Q?Nn9AoAPmYTBrW24j2IYTQO2Ykwypiqy8QvHOlRrnumN8Xh+5fqF0ad0Mq+TV?=
 =?us-ascii?Q?QavHGqanhUxyf0r6Hztb3s+Viyu7VnhzEny2cRsHP21tee1YCmMhbQbBG1hV?=
 =?us-ascii?Q?hPr/Q6dzK9MOr/VyGwjEh/fKj3LRoHV9clFVJCS7SxCfztTqiA22OwHQnSUC?=
 =?us-ascii?Q?vElo5KnbLiq2lZUW7ns5F46be0b7BrqL0sbC9KvG5PZDypLAnz12fxFefIkw?=
 =?us-ascii?Q?hx1Rmv8hj+DStx2Nry8Do6+YEyJwT8Ga8dQDYT37Xnm4bMWiXHgCMnQYbAcO?=
 =?us-ascii?Q?b1mmUfggX6Vil35YMwozoq/GQr7znwOmjRFidRQPYkinJ9PPEIv4qqpPqTPP?=
 =?us-ascii?Q?jKE8lAXIkM2AVujACSi2TtxcrLWcUkznpwrl3MLzESZxmE8mOLL602soOi2J?=
 =?us-ascii?Q?+zqXeskQbUPFinR7C+xqJJpvy2HmzifVjNNNmWTJBXbkITb4EhQ0aaWW8FkD?=
 =?us-ascii?Q?kJXjxEJLrzwzX9GvrU5jrIqdb8ikAUHVBE2TuyIse6kl8MXESLZLNrbdUvTm?=
 =?us-ascii?Q?LQOkVMZQevs+iu601wLtF+j1mnxarztH+x92awkv+gzfck47AxSSvrCB2Eb6?=
 =?us-ascii?Q?wxlrTBlaSBw+rWUfxJosDlk/1OVKHk8WTWnsal6jRHuk1tjwQUnvTVfEgRdf?=
 =?us-ascii?Q?W1KSHrLYHRIZIaJheUd7ahXjCYgcc+PUdHrgIhSOJLSh/MSxPTtpKx3Ugoou?=
 =?us-ascii?Q?d01cHZiOjCeDQ11rmkKrtpfvkfnWrqQhuiiCDv+bhNSeSZVg?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 913a79f5-8ae9-4f01-82ac-08df61ded06a
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 16:56:11.7888
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Xp5Vi/Azv8e5Yhto32b65NkARGWh2/tf+G52x9DA5OWlyNy8x89FpCwhtxunctu6xKAX+kFwiFQSib25P+8zyg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9077

On Thu, Dec 17, 2026 at 01:36:35AM +0800, MiaoMing Chen via B4 Relay wrote:
> From: MiaoMing Chen <miaomingc@proton.me>
> 
> Check that replacing a /128 preserves local delivery and that setting
> noprefixroute removes only the unicast route. Also delete a peer
> whose address matches a subnet-router anycast address and check that
> the anycast route survives while the peer route disappears.
> 
> Run on a dummy device and, when available, a device in a VRF so the
> routes share a table even on kernels with multiple IPv6 tables.

The test is expected to run on a kernel configured with
tools/testing/selftests/net/config, which has CONFIG_NET_VRF=y. So, you
don't need to check for VRF support and there's no point in testing w/o
a VRF since CONFIG_IPV6_MULTIPLE_TABLES is enabled.

> 
> Before the fix, five checks failed on both the single-table kernel
> and the VRF device. All six checks passed in each of the three
> setups after the fix. Codex assisted with writing and running the test.
> 
> Signed-off-by: MiaoMing Chen <miaomingc@proton.me>
> ---
>  tools/testing/selftests/net/fib_tests.sh | 77 ++++++++++++++++++++++++++++++--
>  1 file changed, 74 insertions(+), 3 deletions(-)

[...]

> +ipv6_prefix_route_check()

Given we're only going to test with VRF, fold this function into
ipv6_prefix_route_test().

> +{
> +	local dev=$1
> +	local addr=2001:db8:101::1
> +	local peer=2001:db8:102::
> +	local routes="$IP -6 route show table all dev $dev"
> +	local out
> +
> +	set -e
> +	$IP -6 addr add $addr/128 dev $dev nodad
> +	$routes type local exact $addr/128 | grep -q .

Please use busywait + log_test for the route checks here and below, like
Sashiko suggests (you're expected to reply to AI review yourself).
'set -e / set +e' should only cover the setup commands.

pw-bot: cr

> +	$routes type unicast exact $addr/128 | grep -q .
> +	$IP -6 addr replace $addr/128 dev $dev nodad
> +	set +e
> +
> +	$routes type local exact $addr/128 | grep -q .
> +	log_test $? 0 "$dev: replace preserves the local route"
> +	$routes type unicast exact $addr/128 | grep -q .
> +	log_test $? 0 "$dev: replace preserves the prefix route"
> +
> +	addr=2001:db8:101::2
> +	set -e
> +	$IP -6 addr add $addr/128 dev $dev nodad
> +	$routes type local exact $addr/128 | grep -q .
> +	$routes type unicast exact $addr/128 | grep -q .
> +	$IP -6 addr replace $addr/128 dev $dev nodad noprefixroute
> +	set +e
> +
> +	$routes type local exact $addr/128 | grep -q .
> +	log_test $? 0 "$dev: noprefixroute preserves the local route"
> +	out=$($routes type unicast exact $addr/128) && [ -z "$out" ]
> +	log_test $? 0 "$dev: noprefixroute removes the prefix route"
> +
> +	# Forwarding is enabled by setup(). Adding a /64 creates a
> +	# subnet-router anycast route that can coincide with a peer route.
> +	set -e
> +	$IP -6 addr add 2001:db8:102::1/64 dev $dev nodad
> +	$IP -6 addr add 2001:db8:103::1 peer $peer/128 dev $dev nodad
> +	$routes type anycast exact $peer/128 | grep -q .
> +	$routes type unicast exact $peer/128 | grep -q .
> +	$IP -6 addr del 2001:db8:103::1 peer $peer/128 dev $dev
> +	set +e
> +
> +	$routes type anycast exact $peer/128 | grep -q .
> +	log_test $? 0 "$dev: deleting a peer preserves the anycast route"
> +	out=$($routes type unicast exact $peer/128) && [ -z "$out" ]
> +	log_test $? 0 "$dev: deleting a peer removes the unicast route"
> +}
> +
> +ipv6_prefix_route_test()
> +{
> +	echo
> +	echo "IPv6 prefix route type tests"
> +
> +	setup
> +	ipv6_prefix_route_check dummy0
> +
> +	# A VRF puts host and prefix routes in the same table even with
> +	# CONFIG_IPV6_MULTIPLE_TABLES enabled.
> +	if $IP link add red up type vrf table 101 2>/dev/null; then
> +		set -e
> +		$IP link add dummy1 up master red type dummy
> +		set +e
> +		ipv6_prefix_route_check dummy1
> +	else
> +		echo "SKIP: Could not add a VRF device."
> +	fi
> +	cleanup
> +}
> +
>  ipv6_route_metrics_test()
>  {
>  	local rc
> @@ -3343,6 +3413,7 @@ do
>  	ipv6_route_test|ipv6_rt)	ipv6_route_test;;
>  	ipv4_route_test|ipv4_rt)	ipv4_route_test;;
>  	ipv6_addr_metric)		ipv6_addr_metric_test;;
> +	ipv6_prefix_route)		ipv6_prefix_route_test;;
>  	ipv4_addr_metric)		ipv4_addr_metric_test;;
>  	ipv4_del_addr)			ipv4_del_addr_test;;
>  	ipv6_del_addr)			ipv6_del_addr_test;;
> 
> -- 
> 2.56.1
> 
> 
