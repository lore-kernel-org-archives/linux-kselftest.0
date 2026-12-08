Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796719996;
	b=bYbCxN3u9JV3rvjm1c8pa8lxnqnDFjUFDnn3qB6Ai129QcETBCDBYhApUevZsyr1rspJ
	 PowsdbQ8RBNdddj7ukQ+T09Tb4kkboKm7Q/geWvQ4+ZHjNCqIJ1WJz2ypYmza4/lo8i39
	 ++qTa0Q/20ZQbzkr68FRKw/5womwRvbDcgvc+LaNQEaj2+RfpQYXeEfCTwIpOAGgJfzB2
	 UTVBkgeTiSG1ucZgPH9ZwSTM5O6Fj+K3eIQkYm9dnO5WpuO42npOz2oxE+1aMVXzbx+5h
	 s8EPX+caK5uGPv8bejRd0InlRDrnpf8wcoYCA5Ih/yS7kJVM7lN77H7ksTumB1YGfGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719996;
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
	bh=P6ZcuRKw5kIrMXtFBAg8XALSeGXa73wUPaQKUL10rww=;
	b=CjvNb95BlpMeqbfpmMtJUK1Kq/UzX9e+x5B4Y8PFIzRtt9JW2b5g0NBUPtsKZd9496Ij
	 Lw2+iPyNL8o8McPWXy4ZEKSs6S/MwQx/Hbtz/OfDa9buQOCPSrYtif0J2smGFPsAsMYoT
	 UINfrKCaczcd1xu4a57BeDKoMcTjykj3w0RAR0TrcNspjduBPPyxbK6PxQMammUoyu2V/
	 MS502+w15srczI8HnWthtA/fYI00RlqE2aJdQ+7rWTGvdbylB1Se/4zi8QzvN6YcA4igI
	 XLw21sxI2jUDkdu2nkMHeaGfeoi45Du+7wUhrJjdFBbkeghvpcDE6ZQF4jQhTJ8osuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NMcjUp4m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.16
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010016.outbound.protection.outlook.com [52.101.46.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70F85606A32D;
	Tue,  8 Dec 2026 08:53:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70F85606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NMcjUp4m
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=P6ZpUFftSf56V7luqyJ8+Iz+5xbiV8wh87o6LDq5W6UYhyLz0smQ45Rf+R6u4BoteMrRlhcLCHcWBuE62k5M8KhwcqaYFFxRh/NWmjghffqzS1Q3UV6KAuTbMUx9k5szXijiENySXCl36zunRvVSgLhSF8fHPfQhoGOZuii9MivfOzuQurEOUsM3GOXr3+HZFlJao++FPRJ2uYTZzTJqh+adYeA700xN19HJK0EQpis0LHZlV45Simv+VWoD3BoO047XNe3w8S2zC0Shz3VUQXsByPMN6K9g0P7BtKNS8BNUpYHjaS4pSH/UGhmn9jl2AFYa6WMhwp69c2lFizE5UQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=P6ZcuRKw5kIrMXtFBAg8XALSeGXa73wUPaQKUL10rww=;
 b=zDVlohiVZlt9tYu5Py6XXcs5cGJy2+s0P+68ylVQubY3dLGvQiwEOA8m1aPg/ayNbCWuqF4D2KVjUBTteHCgPfxAF9MeyEM3MsKGDlV/kKnic09zw5ZluzxnHQ57p/hqEXyx/WY3UaM6BiYZOeNHNeOOklOGPNV+WN9wR1oDJecsCfZUnqwWLxOUEqIj/WYwSE1Fwf423TaAGwpFWhEpM0mZzenvW21srdnHRIinSIG3dVDUReAF/Qye+OdSgY8ra+eK3QkRMQK4fzF3uS4PYsBxHGHNchfM55R+Qnfjy3UPoFJ8EctFw1t+wmcKPg/eG+Ubqo1Tv+9bgOZDOI/b4Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=P6ZcuRKw5kIrMXtFBAg8XALSeGXa73wUPaQKUL10rww=;
 b=NMcjUp4m+NPo0JQkhSzTAHlbIex+0woERMrnU+V+Ea6whjqPoERBUx06OPSMZhW0rr+g9m/HdEYdjwpPg1kwig6eLG8kyiVCzlmC0tu0bY0f3P545XNmtuIwCGhqTIo70OvCqPAUO40mXCUMrnkFcfGz6JtiL2Ld0NRahglBvyw7wGP/FaO/IhAJQUwoE+0/HZYMJ1TusPjqN7ly4od3e+giMzzjjIhlTEGZ6v2ZXzC/73HjfBFR0HkUNikQpq42FaVKAlJWTnjC7UwprbcXwICQVa8Y/ndBYONyr7PO7o9i2KzOgFcNzAyMcZV0KYo76darP1iv9ioCHlI9Pt3tUw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by PH7PR12MB5655.namprd12.prod.outlook.com (2603:10b6:510:138::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 08:53:11 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 08:53:11 +0000
Date: Tue, 8 Dec 2026 10:53:03 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Vladimir Vdovin <deliran@verdict.gg>
Cc: David Ahern <dsahern@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>,
	netdev@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net-next v5 1/2] ipv6: Cache pmtu for all paths of a
 multipath route
Message-ID: <20261208085303.GA858879@shredder>
References: <20261202182545.19656-1-deliran@verdict.gg>
 <20261202182545.19656-2-deliran@verdict.gg>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202182545.19656-2-deliran@verdict.gg>
X-ClientProxiedBy: TL0P290CA0010.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::14) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|PH7PR12MB5655:EE_
X-MS-Office365-Filtering-Correlation-Id: 9fb67cf8-cefa-4923-c6b2-08df5508b033
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|23010399003|366016|1800799024|56012099006|10067099003|261021121427099003|261021123027099003|261022105027099003|261102123227099003|261009223027099003|261028144727099003|261022075727099003|261026121527099003|261026140227099003|22082099003|18002099003|4143699003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	C68FX+Io9w7GW10h3airgxBhCOrFTqQNovI5L8S5XjAmuw73apA/D+tKL2tAbpOpr67XGz6lbLvMpdlgbYKmVmVsfNT7LdYOGLMP+QldOALyvZq+gDS9hMz/wRgzRFrWlq+Ia/hZGak6lTcFoFpwLara0GBacvBFzBtSWPqFr8JC2/mRh5ty2/cTF2edVscMXGGk5Oyhp3Fz77/q4XpDMAMFEo+JGRgGgrrUicHJAYY/koyomGU5OQYJd3Bd75K/UdyFISxzU5kkanIgZSuWf/rhEwtgdI6qfeEiq6l/ejurGiYh/li/vX+ftFOwZOULQ4PEOgKubR0IRu1I0jGvBgu/3vgd6RjIcJ8D1fZ+EKKqdgDMVtQ/48iGvFt2Hxtq5W6+pYVALYiM/UPbKcVkrlj6FUbgVUw/cI1Z7v2vpP4MxkVHo9HqiCM+v/w1hRGW/TmoFDZX8HT8IYFtA2jN4YRGmJqaFoMP8DSPtlgf4HpmBXYRE8Upr+YvKYYxBzdXjMlNmIUJ87KDQDhoIxRmUTqHq0J1QGeyIv4VtqjMu3d3vPMRZTcshoaeio6Px/b0mP8lcRFLR0Ym+w5s9O+WfCpU6KVvoczGYSg3aDgC65ANBmoyzZJjAeg8z+UWps6Q9hc3cgYQCJJmUpch7yyn7tSPn4uOXr4BamkbEhge+hY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(366016)(1800799024)(56012099006)(10067099003)(261021121427099003)(261021123027099003)(261022105027099003)(261102123227099003)(261009223027099003)(261028144727099003)(261022075727099003)(261026121527099003)(261026140227099003)(22082099003)(18002099003)(4143699003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?3Ib4Pf8b5KjskuUlyOFLOFfQIdUrDb7WqjQBUWsGgyY8uhxkXlqcd9zDR5M3?=
 =?us-ascii?Q?QWeJkJCVuuDo9tjrFQlYYasUhURRNhAlH4oojCncAwsZ8yykgwO4IvlAhvZ3?=
 =?us-ascii?Q?vdjsjJJXxBOUUzfMD0cbTyLyKF3Ax0w32euj3nMhV8JyPuoD/2dJvd/s0GUx?=
 =?us-ascii?Q?2gOzy3zO/8h+btkYsQX/ZbxfKe5xpqHk5mwkjvfRsKP7klc0CA2QZVV8ow2x?=
 =?us-ascii?Q?k0UkS/SvLGFdnVeIwBcQ6L118MByIQOeqPobFdiUkLhqQSmB9ehJl+73lckC?=
 =?us-ascii?Q?P9xfJbreFJFgRzvSHDtdkZzSBKydxYNunQgglDhzZr28r2gXeL7ks5pBCfVU?=
 =?us-ascii?Q?ZqPx0Z81xBiswDPNJKdD4OyWHX/IZmRg2ZQw7Jr43rx+kUiTlgdAPjmqufpM?=
 =?us-ascii?Q?meB5v0yAEBSjZuk6R2f3DS8uRorCFJWiefvSeylSrHqVjE1+IZrXsutdgz2D?=
 =?us-ascii?Q?w28pL9KoLUZqkXTztK2HvXvi7a/53UbvA8ZXI17ENMidi2CklT3c2IZbitPn?=
 =?us-ascii?Q?dPabArA5fFW+R0mksZIXwN912ESApwfANo/UDDG/FLZR3jXuoIzJD+wbN4vj?=
 =?us-ascii?Q?zsegb8IUIUavUbqHz5uoPM8e4p6moLZwYWYrowvVbo3WR9V0IToma0+5H+Ly?=
 =?us-ascii?Q?om7oH1jNvit14+a9BJdJaRNShlxvVqeo/rdl4IDe1n8gA8UT1/qocMfy+8zP?=
 =?us-ascii?Q?LixT61PgbI7f8ie0EmqdUdvEfWx3wrmabrMN/Q5XkVQ2miOSTUnuFDD3KV3p?=
 =?us-ascii?Q?XffPiMb+F3XNqFvBXUIBipD7i0d+QCGyvJiqy8O/Vq9wpAO/3Bfc+M7Bh45L?=
 =?us-ascii?Q?EPnbVZCSAeyOSwQjXgPS/fhHo7bfnzZ2CaRG/EAgQ3styKqmPL3uUOxXggO/?=
 =?us-ascii?Q?PnS7T6gSAuW9fpZVr/3PhEyHHR+WRlofptkXyQeNlmyr3/jT1hpZFhVe7Pm6?=
 =?us-ascii?Q?KHx335HAcXn5oxxYRKmERDuIzJlq2fiI62kH37ris+LgdgkvWB/S/9A2N3ZR?=
 =?us-ascii?Q?ptzDVNSBCrVIJSPRC28vBvJM6eFLuCIKaEkKBnKlWBYR3F+dasfiEkkgHFvO?=
 =?us-ascii?Q?q49WyIFk7dM73CmLP0SyxGRdXc//I7I0nPZtjQ5vJidYVYrvOYCTph29+lY3?=
 =?us-ascii?Q?GPnQ9N2wb3K2DCt28wAV0y76EeahHUSkQnTZd6J+APlZzd77Lr/WVitF2o66?=
 =?us-ascii?Q?ha5oLuFn+Qjog+UgPN3ETVv7Uu16+/YghERLIFodwjchnebrJAqEst1V+BpE?=
 =?us-ascii?Q?trHLyisT3DMtJvNbPOhV1AgZ2foIDcveWmsDv1acZZQEFhMGgeIq/RsnBV2+?=
 =?us-ascii?Q?siwftLzdSO8FP9d7YLPtKtco/4Ufomlb3b/UzwvxcV5c2EHgLmfMPtZ7ljad?=
 =?us-ascii?Q?CVVF9fsxdOmQmvSwlmprcCMPNsiZwwcZfxKDLAAGer9wdaD+FBx+CmzC0hNz?=
 =?us-ascii?Q?maU8k7lZ2s2cGG3icOjog0p9K5+rxYIoZch/NSEl4sYdj4sKySEQvXl47zM+?=
 =?us-ascii?Q?8jeg6ZuNmv3nDouv49IbTTqdNteacFh8s2eqk0bR34IKTFRddsh07VLdhIQi?=
 =?us-ascii?Q?yy26PZp+JSNnTCNCfz2W0q8d24pq4009QyUy1B8BXQtPjmsEGnfK/NZt7bwz?=
 =?us-ascii?Q?wPl21L5KsUJ/w4AZcbkcsEdNtaG2e/x/z9bg3erf6zbyP9luRkRdI356cZBj?=
 =?us-ascii?Q?3QP6jtSptYjmw1j5oCeoiGKh9tR0kMO0TRf0ErN8Dh88VZzt?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9fb67cf8-cefa-4923-c6b2-08df5508b033
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 08:53:11.5446
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jU3OubNsBUwwLT8bdGUylc0cd7YxKi7KGxR9+0Gcc3IzyCcu71lb5h7pbjB9MzvDuK2UH5ore7ruFLAYNTkZBQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB5655

On Wed, Dec 02, 2026 at 09:25:44PM +0300, Vladimir Vdovin wrote:
> When IPv6 receives a Packet Too Big, the route lookup can select a
> different nexthop from the one the original packet used. The lookup can
> be constrained by the incoming interface. For an unbound socket, the
> lookup can hash the flow without its protocol or ports. If the exception
> lands on the wrong path, the sender keeps using the old PMTU and
> oversized packets continue to be dropped.
> 
> Update the PMTU on each path of the multipath route, as IPv4 does since
> commit 7d3f3b4367f3 ("net: ipv4: Cache pmtu for all packet paths if
> multipath enabled"). Compare the reported MTU with the MTU in use on
> each path. If it is lower, update the existing exception in place to
> preserve any gateway learned from a redirect, or create an exception if
> none exists. One Packet Too Big can thus create up to one exception per
> path.
> 
> For legacy multipath routes, skip siblings that are no longer in the
> FIB. For routes that use nexthop objects, check for a blackhole as each
> nexthop is visited. A concurrent replacement can install a blackhole
> after the route lookup.

The commit message should explain why the patch does not handle the case
where the PTB lookup resolves a dst entry on a different nexthop than
the nexthop via which the quoted packet egressed, and the MTU of that
dst entry is lower than or equal to the PMTU.

It's a very unlikely case. It requires either a non-standard
configuration (different nexthop MTUs, with the PMTU falling between
them) or that the exception on the other nexthop was flushed or evicted
while the one on the looked-up nexthop remained, which resolves once the
latter expires. The added complexity is not worth it and it's consistent
with IPv4.

> 
> Link: https://lore.kernel.org/netdev/ad29493c-9e48-4a94-b327-e47af3a9d137@kernel.org/
> Signed-off-by: Vladimir Vdovin <deliran@verdict.gg>
> ---
>  net/ipv6/route.c | 122 +++++++++++++++++++++++++++++++++--------------
>  1 file changed, 87 insertions(+), 35 deletions(-)
> 
> diff --git a/net/ipv6/route.c b/net/ipv6/route.c
> index df843178e5ec..cd3672287afe 100644
> --- a/net/ipv6/route.c
> +++ b/net/ipv6/route.c
> @@ -2917,12 +2917,63 @@ static bool rt6_cache_allowed_for_pmtu(const struct rt6_info *rt)
>  		(rt->rt6i_flags & RTF_PCPU || rcu_access_pointer(rt->from));
>  }
>  
> +struct rt6_pmtu_arg {
> +	struct fib6_result	res;
> +	const struct in6_addr	*daddr;
> +	const struct in6_addr	*saddr;
> +	u32			mtu;
> +};
> +
> +static int rt6_nh_update_pmtu(struct fib6_nh *nh, void *_arg)
> +{
> +	struct rt6_pmtu_arg *arg = _arg;
> +	struct fib6_result *res = &arg->res;
> +	struct rt6_info *rt;

Maintain reverse xmas tree ordering:

https://docs.kernel.org/next/process/maintainer-netdev.html#local-variable-ordering-reverse-xmas-tree-rcs

> +
> +	res->nh = nh;
> +	rt = rt6_find_cached_rt(res, arg->daddr, arg->saddr);
> +	if (rt) {
> +		/* Keep any gateway learned from a redirect. */
> +		if (arg->mtu < dst6_mtu(&rt->dst)) {
> +			rt6_do_update_pmtu(rt, arg->mtu);
> +			fib6_nh_update_exception(nh, res->f6i->fib6_src.plen,
> +						 rt);
> +		}
> +		return 0;
> +	}
> +
> +	if (arg->mtu >= fib6_mtu(res))
> +		return 0;
> +
> +	rt = ip6_rt_cache_alloc(res, arg->daddr, arg->saddr);
> +	if (rt) {
> +		rt6_do_update_pmtu(rt, arg->mtu);
> +		if (rt6_insert_exception(rt, res))
> +			dst_release_immediate(&rt->dst);
> +	}
> +
> +	return 0;
> +}
> +
> +/* A concurrent replace can install a blackhole after the route lookup.
> + * Check the nh_info supplied by the iterator before caching an exception.
> + */
> +static int rt6_nexthop_update_pmtu(struct fib6_nh *nh, void *_arg)
> +{
> +	if (container_of(nh, struct nh_info, fib6_nh)->reject_nh)
> +		return 0;
> +
> +	return rt6_nh_update_pmtu(nh, _arg);
> +}
> +
>  static void __ip6_rt_update_pmtu(struct dst_entry *dst, const struct sock *sk,
>  				 const struct ipv6hdr *iph, u32 mtu,
>  				 bool confirm_neigh)
>  {
> -	const struct in6_addr *daddr, *saddr;
> +	struct rt6_pmtu_arg arg = { .mtu = mtu };
>  	struct rt6_info *rt6 = dst_rt6_info(dst);
> +	const struct in6_addr *daddr, *saddr;
> +	struct fib6_info *f6i, *sibling;
>  
>  	/* Note: do *NOT* check dst_metric_locked(dst, RTAX_MTU)
>  	 * IPv6 pmtu discovery isn't optional, so 'mtu lock' cannot disable it.
> @@ -2945,6 +2996,7 @@ static void __ip6_rt_update_pmtu(struct dst_entry *dst, const struct sock *sk,
>  
>  	if (mtu < IPV6_MIN_MTU)
>  		return;
> +

Unnecessary change. Please drop the extra blank line.

pw-bot: cr

>  	if (mtu >= dst6_mtu(dst))
>  		return;
>  
> @@ -2953,47 +3005,47 @@ static void __ip6_rt_update_pmtu(struct dst_entry *dst, const struct sock *sk,
>  		/* update rt6_ex->stamp for cache */
>  		if (rt6->rt6i_flags & RTF_CACHE)
>  			rt6_update_exception_stamp_rt(rt6);
> -	} else if (daddr) {
> -		struct fib6_result res = {};
> -		struct rt6_info *nrt6;
> -
> -		rcu_read_lock();
> -		res.f6i = rcu_dereference(rt6->from);
> -		if (!res.f6i)
> -			goto out_unlock;
> +	}
>  
> -		res.fib6_flags = res.f6i->fib6_flags;
> -		res.fib6_type = res.f6i->fib6_type;
> +	/* The PTB lookup can select a different path from the original flow. */
> +	if (!daddr)
> +		return;
>  
> -		if (res.f6i->nh) {
> -			struct fib6_nh_match_arg arg = {
> -				.dev = dst_dev_rcu(dst),
> -				.gw = &rt6->rt6i_gateway,
> -			};
> +	rcu_read_lock();
> +	f6i = rcu_dereference(rt6->from);
> +	/* A route on its way out of the tree takes no exceptions */
> +	if (!f6i || !rcu_access_pointer(f6i->fib6_node))
> +		goto out;
>  
> -			nexthop_for_each_fib6_nh(res.f6i->nh,
> -						 fib6_nh_find_match, &arg);
> +	arg.daddr = daddr;
> +	arg.saddr = saddr;
> +	arg.res.f6i = f6i;
> +	arg.res.fib6_flags = f6i->fib6_flags;
> +	arg.res.fib6_type = f6i->fib6_type;
>  
> -			/* fib6_info uses a nexthop that does not have fib6_nh
> -			 * using the dst->dev + gw. Should be impossible.
> -			 */
> -			if (!arg.match)
> -				goto out_unlock;
> +	if (f6i->nh) {
> +		nexthop_for_each_fib6_nh(f6i->nh, rt6_nexthop_update_pmtu,
> +					 &arg);
> +		goto out;
> +	}
>  
> -			res.nh = arg.match;
> -		} else {
> -			res.nh = res.f6i->fib6_nh;
> -		}
> +	rt6_nh_update_pmtu(f6i->fib6_nh, &arg);
>  
> -		nrt6 = ip6_rt_cache_alloc(&res, daddr, saddr);
> -		if (nrt6) {
> -			rt6_do_update_pmtu(nrt6, mtu);
> -			if (rt6_insert_exception(nrt6, &res))
> -				dst_release_immediate(&nrt6->dst);
> -		}
> -out_unlock:
> -		rcu_read_unlock();
> +	/* Stop when f6i leaves the sibling list, the walk would never end.
> +	 * Skip a sibling not in the tree, being added or removed.
> +	 */
> +	list_for_each_entry_rcu(sibling, &f6i->fib6_siblings, fib6_siblings) {
> +		if (!READ_ONCE(f6i->fib6_nsiblings))
> +			break;
> +		if (!rcu_access_pointer(sibling->fib6_node))
> +			continue;
> +		arg.res.f6i = sibling;
> +		arg.res.fib6_flags = sibling->fib6_flags;
> +		arg.res.fib6_type = sibling->fib6_type;
> +		rt6_nh_update_pmtu(sibling->fib6_nh, &arg);
>  	}
> +out:
> +	rcu_read_unlock();
>  }
>  
>  static void ip6_rt_update_pmtu(struct dst_entry *dst, struct sock *sk,
> -- 
> 2.56.0
> 
