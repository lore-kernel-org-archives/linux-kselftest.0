Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796926009;
	b=pjDzDEbDKWtQslKqC+rGiKpbYxNTAOW2p/oZh7oz9hqhK6GW2d6u9BmMQQHPNG89kyku
	 f/uNPgz4AsqYwkWXc04RiaP0GjOYYru2OJxAVZ86By50RAFNA4Ct2gAanPHUL3m+k1iAO
	 KNjO3izJwY0YZs6P5JSF0D5vdyZVEAFShD2RAvLKgyiOVbaRCwfLKXo70aui/d3tBwWt1
	 IHzZa/fY8K32Q55xgO1zxEQ0hezpklX/hI4tWD20P0euCaXi9/O8FmbLkpwa/trGyzpRl
	 jf4BjL1NdcWzMy3DW4eqJmt7n155niVvT18BDN1AqW9TDILOGV9uDCM1o1xSHAlMB8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926009;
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
	bh=P8b/YOfCO8Iik0yhP5m/xQ3TMCEIQmWkVrsEMwU/IwI=;
	b=EKEXuNFLvlWDZWsWus8m7RCts2O32CpPUctK3F5nzJVdMDlUpv3N5QTDrQdgWTnxqSiv
	 QMkOKONpfzb6XLjjdjzXwHPerUNATkogdK9cpmio8yL8BiweNIdCbaInK+tnsAUA8BM9S
	 OshI+v5UJgisQm/efWapVEMUcvZixdB+ort70uZuNebmnhqbfcDM7rYhK+PWS9aUlRXgY
	 qv2jWMftTeZ+1DvGl5MoaeBh7fuvci+3dDjfM8LpwCVCf8PLlGi2TD3Xx0RnSZam5NPGi
	 +WpTnCHEsSiVml2C3xtdfy8QQGjywqnKYvcB0hSrQcFcyaCKAHVQe50UV1Gxg7c/PYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=on1Djmym;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.27
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012027.outbound.protection.outlook.com [40.93.195.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 229F1606A32D;
	Thu, 10 Dec 2026 18:06:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 229F1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=on1Djmym
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JqpvSGxsyZs/RP5XkVdNzkf7WqTwiuutq4JcRU6NswhfYylMymCTDF2sUBfgXf9fPXeUoOyTm7v29QRXptJ3Nuy0Cb42a48/zMUg9OFmiWvjpEI5/IjS2EI2uA55Zjv/N4mPlZk9o2TLI8uVbAwGagc7ksqLv6bbYSRlQSZEx95khPtI7R76YxBE6+NqOM5Z+H6L/y/10JXFKv+cvX2nfcBBEcFhDYFoJHTTYdXe+4Tb4vRQoaU0cyLXIyCS7fwcuXfdTCpWgE2/ruv6cMEiodkZn+TboJwDBUZoyNJ8YQ0G8zk9jo39eNnn3MrlKCt3HnD5dacqi5YLJhI+klzPmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=P8b/YOfCO8Iik0yhP5m/xQ3TMCEIQmWkVrsEMwU/IwI=;
 b=v2e2/dZoB1Puza+g/bi/Wbt+2O1GsHshNPVoJS5VT0hrIYXdXS5z7V7Wk/Fo7to+AKzmPGUXmWHTk7OXiQBh/GlltF0Mw/6R5iYmXEi4EJf5xfQbV7yGBKtFpp8mqgajwkFnWSN5xhcX8c2fqA0YlTOk0ECY0L0CPadwS8jPpNNpjiqdn1eX/fyWhvod8zTuRa6gKax55Q9pTNJt6LMNzvx7N7BiA16hUiWs4Jepz6dX3Uod5Cu4sjTyYW0nioSO5AlCLttQF62KnOr5xW2H6NleKeqz1i8oSSXP5X3cjShDm5elE68DrLKXZJYVmo1WzsAdrQ69RmAggMDiN91/zw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=P8b/YOfCO8Iik0yhP5m/xQ3TMCEIQmWkVrsEMwU/IwI=;
 b=on1Djmym6whvBeJy4IuWZp6H9Dx8I2Fj/UK4XvAaoF+241h3/4E5uCp/ZGs9s41Rk8j8x9ZSDRUmxZRs984CntpsTu+3LPuO2ncjwiJWHxWqHgzsL0pTZCyszrIw+S+AFrty3+YTYCC9dHS6+2K7k6tUs5nIfDMazfXeQndZBH4B6iL7vDjHQwvgyxrFXUj/YTx9LCbohgLoKjGltzsyAtnZIWdzM3iz3/qps+dei2Tr47mBhA+eeNfOm7gPIqDXKjwjD4a7pCAJuOib1+u2kYfJWtTQR3df7ySZ+ooLNCSnkgmpMMlTddnNhgEPvjUn8SPuovRpp6/yxxOldEbiog==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by LY0PR12MB250945.namprd12.prod.outlook.com (2603:10b6:404:214::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 18:06:46 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 18:06:46 +0000
Date: Thu, 10 Dec 2026 20:06:36 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: liamsmith827 <liamsmith827@grapheneos.org>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	David Ahern <dsahern@kernel.org>, linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Liam Smith <liamsmith827@proton.me>
Subject: Re: [PATCH net-next 1/2] ipv4: add net.ipv4.fib_output_require_lookup
Message-ID: <20261210180636.GA2338134@shredder>
References: <20261209233331.76979-1-liamsmith827@grapheneos.org>
 <20261209233331.76979-2-liamsmith827@grapheneos.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209233331.76979-2-liamsmith827@grapheneos.org>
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|LY0PR12MB250945:EE_
X-MS-Office365-Filtering-Correlation-Id: 47edd4d5-d701-4b27-2560-08df56e85a41
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|7416014|23010399003|1800799024|376014|4143699003|11063799006|261009223027099003|261021121427099003|261021135927099003|3023799007|22082099003|18002099003|261102130727099003|261102123227099003|56012099006|261022105027099003|261026140227099003|261028144727099003|261026121527099003|261022075727099003|261022113327099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	7W+7r+el34c+ij8qrlOIwCrjBvxU7eNxqErSeQ1Yk8tj8sUHsyhaRcdy+LTzBE0hVV7mQE5bjw/EIb7pD9b+L8matyBFvP+ht9r93/o1cSHuhk4uezHi/HPYqHoJs9Uu/m3YytxXANesu+HBa7PVsObLLB8MTKjuf8h4GoR6FiDfTmm/EFTwzG3zqlO2+C9wLRatqWtF4mD/06ECJZzRduA1Ucp2osRc/hDjw0OA1vL6V/GnsWyUsAljc7hAaYl8HyHgCgyxBiS228DcQzTtr/LI4ibMUWd2OXhUwz1qaoEWF/A1gAYOMKmPt+H+//xmKFCGv+eor1USIMnIegdIQlhrc5S4SKfQUutnpcY2xPv9hP9mZnsfFisEi7rhXWZ7NcBDaVNiBxBqExG9AcJbWKdAjjqyfMJazQvALvnG5XPJM25VewNr+RnZmf7lSntA/fRrL+nP4kZ8YfCA2zBjJuvc3PsS6X4VsUsUXHYslxhsWye1YTSxkQb3mH0zmtOgTfcl0954G0edn8d0cEYh7NEIu1L0qGZcNzY3Xrf8I49/PSakzpwvK6F9PcSWnPJqi/ocUs+59Wwl5hc+AgWKRQJHS7eAwRMNJzpUdF6kMqPQK4E6XF+Uv2IYAWpVAuyy11sMikPXugdCd3VkdcCUvqiA2BFCh8f4P1c2di2A/U0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(23010399003)(1800799024)(376014)(4143699003)(11063799006)(261009223027099003)(261021121427099003)(261021135927099003)(3023799007)(22082099003)(18002099003)(261102130727099003)(261102123227099003)(56012099006)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022075727099003)(261022113327099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?iUBOrpKRGR7c34dEPgf1Pa+VFHAMAdGd651DvH6XZ5CRzkgV4O5ikTq3Py0T?=
 =?us-ascii?Q?sP+H1LSbksY9ISyY9Fy2Mo7+Arpg7P60eD2M4j4TAPGFu0/nbKkjgt3Q3vpt?=
 =?us-ascii?Q?Cwff93xL7qjBvacwNSPU3PTeBimK162PkxLS336GlNFky5gluCXEW4MwW9oH?=
 =?us-ascii?Q?gOGCbDab0JKQIxUpq6IL6erkdH8QmBNEP9BnXkX0t2jBr2q6pOShlCm3wBXx?=
 =?us-ascii?Q?0tWq5gx7TEn2pFil5G/v6gpL+Ovo4bIYEU5Xx+YY2EQETMF56Uw6ilcDVowM?=
 =?us-ascii?Q?TXelNik2YLrExbyv058Z16O3Xt6DY6bnRfW+JmSwUOUHg/eOWlzrPtejlfzf?=
 =?us-ascii?Q?DwKygYZog298JhyMP6kCc7Vh1ZjkoWe7zS4Z4tjiAV36RUEU2Ziw6gU59hxU?=
 =?us-ascii?Q?eyA/8JbmNyjiScZFnhVdocl0RGW6eHwnuhdR74xl0PyXZxMRqf0y6xk3WsG+?=
 =?us-ascii?Q?o7Auc2fUHatdjXcRkvYxw+mHvbxiVgKSeEY7qgNC/Jl/XF0D0VqjMW9Rhcmk?=
 =?us-ascii?Q?QM963c1kS/aFumGi8mtdOJIssrC7bwpLi5btz36bMzht3UP4QyFjHwayeGYG?=
 =?us-ascii?Q?npWNYnnDnI/sta2AzvSTCCIyCI+tZVeJs07rUR7SQF8efwjIYtSGFJ7pKIi2?=
 =?us-ascii?Q?bmZw6/u+6xtd3JTUiqZ76P8bl4nyA90gLXbRX8m4zuKsZKy73sQf43SV3WqA?=
 =?us-ascii?Q?6UxohxemDZxE93lwoSrw/eBOa8cAhvqlc3mBZ/DEG+jtu144AZqWLa1D2Fba?=
 =?us-ascii?Q?u3be+jrelRg/0NqVAEVrPvPS6dbGvXWUlFGjvaRV+xXhceQNiUYO19Qb1lwq?=
 =?us-ascii?Q?ojEGMpbNvpRD+tHQK+IDNRQL7oZVJQMsqRdU35A/VsAwJzvwjPA3P3znBpWu?=
 =?us-ascii?Q?LkxABFlx1fjOkQsvWd/jVMGaw0LxePRVHu+JF0dBPdL+eGFu2e9+u8v6oYhS?=
 =?us-ascii?Q?lLsaoQVCMaa8055p0o1cQBK1YP6fSgpa0ztw/qj3rfhHjCnzqNqDkpH4WyP4?=
 =?us-ascii?Q?GGaNMq29dv64umiruP+4pb+yeoryRNqmtuUBw5C/c6v3ecuteALHvFAxFOV8?=
 =?us-ascii?Q?VEMcqsFRPCC/9FZbRUCmbl5rVHbVVgoHoPlXmAsCCt0ZFKKk7l/dPM+0YWci?=
 =?us-ascii?Q?BnGC2lhvzo/k8vFcbbIenXeVXlEJPGRC1qET3VUdosGDntJ08QZHROYho0Eu?=
 =?us-ascii?Q?Ltbccr4Cx2PI0F/0MfpLWuKr8a53USszNnnWbl17CWLRHzNmLTVTqhV/GYGg?=
 =?us-ascii?Q?gvp3r2Kaanm+w05o1ce7xFDneERNEmKGKmUfrIbNTnAPF1lpySvUT4EZuuuZ?=
 =?us-ascii?Q?SbWp+ffw4rS6xinst8cqfbEoDNWwlezbcE3p9WJejiGw8wZakZDSxsC9tSgw?=
 =?us-ascii?Q?2srenxc/GNRPZyJG82J8K6MQ/Lgi+JjWTOQtuGJWjEOiyzAFUcZzY4yeeDrV?=
 =?us-ascii?Q?vgLzTwCe//XW9zs9nFo1Ykfz8IQ9xvtANtodK5wf7N9fKRhhL0fyy0pn4RIP?=
 =?us-ascii?Q?0jTEwXp1hH0a3u/GK80hGhapolJraCkyGVacEvzTxdyrucfDDIoR85391q6v?=
 =?us-ascii?Q?7wR3BsARuNp/MDtTq5JqiNARHca6PKioh0MCjOvc0qsTtBbKtXJT0atu1hv6?=
 =?us-ascii?Q?NdRIxxf7XilqObH5COR59hWHmuUsSQIpxTPXx3C7oEktyXgxai+KKVSc3XWO?=
 =?us-ascii?Q?KcjsxsozQdXl+eIMzFJEOkHevDnRRV5KVeK7er2CS45mQck8?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 47edd4d5-d701-4b27-2560-08df56e85a41
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 18:06:45.9197
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qalJd7e30gBFEVWyQuHuRbPcswly4w94v0Cbg7LYk7SBnvLhkA1XKqoWdstdaDOxazJJP9SY+lfNuySotueBDg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR12MB250945

On Wed, Dec 09, 2026 at 11:33:30PM +0000, liamsmith827 wrote:
> diff --git a/include/net/netns/ipv4.h b/include/net/netns/ipv4.h
> index 3efbc7f4b4f7..84937ed066d4 100644
> --- a/include/net/netns/ipv4.h
> +++ b/include/net/netns/ipv4.h
> @@ -175,6 +175,8 @@ struct netns_ipv4 {
>  
>  	u8 sysctl_nexthop_compat_mode;
>  
> +	u8 sysctl_fib_output_require_lookup;
> +

There is a hole after fib_offload_disabled, in the cache line with
rules_ops, fib_main and fib_has_custom_rules that fib_lookup() already
reads. Please put it there and move the net_cachelines entry
accordingly.

>  	u8 sysctl_fwmark_reflect;
>  	u8 sysctl_tcp_fwmark_accept;
>  	u8 sysctl_tcp_mtu_probing;
> diff --git a/net/ipv4/route.c b/net/ipv4/route.c
> index 02f043e67b71..fcea627000c0 100644
> --- a/net/ipv4/route.c
> +++ b/net/ipv4/route.c
> @@ -2772,6 +2772,10 @@ struct rtable *ip_route_output_key_hash_rcu(struct net *net, struct flowi4 *fl4,
>  	unsigned int flags = 0;
>  	struct rtable *rth;
>  	int err;
> +	bool require_lookup = false;

Nit: reverse xmas tree ordering

https://docs.kernel.org/next/process/maintainer-netdev.html#local-variable-ordering-reverse-xmas-tree-rcs

> +
> +	if (ipv4_is_multicast(fl4->daddr) || ipv4_is_lbcast(fl4->daddr))
> +		require_lookup = READ_ONCE(net->ipv4.sysctl_fib_output_require_lookup);

The new sysctl only needs to be read in a few multicast and limited
broadcast cases. No need to add these checks in the unicast path.
Please try something like [1].

Note that with it the saddr case is handled as if the oif was specified,
so it also checks that the device is up and exempts IGMP. Please adjust
the documentation and the commit message accordingly.

[...]

> diff --git a/net/ipv4/sysctl_net_ipv4.c b/net/ipv4/sysctl_net_ipv4.c
> index fb0f3124836d..9963ca748fab 100644
> --- a/net/ipv4/sysctl_net_ipv4.c
> +++ b/net/ipv4/sysctl_net_ipv4.c
> @@ -1657,6 +1657,15 @@ static const struct ctl_table ipv4_net_table[] = {
>  		.extra1		= SYSCTL_ONE_THOUSAND,
>  		.extra2		= &tcp_rto_max_max,
>  	},
> +	{
> +		.procname	= "fib_output_require_lookup",
> +		.data		= &init_net.ipv4.sysctl_fib_output_require_lookup,
> +		.maxlen		= sizeof(u8),
> +		.mode		= 0644,
> +		.proc_handler	= proc_dou8vec_minmax,

Need to flush the routing cache like the forwarding sysctl, otherwise
sockets that already cached a dst entry can keep bypassing the routing
layer.

Please wait for the AI feedback before sending v2:

https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209233331.76979-1-liamsmith827%40grapheneos.org

pw-bot: cr

> +		.extra1		= SYSCTL_ZERO,
> +		.extra2		= SYSCTL_ONE,
> +	},
>  };
>  
>  static const struct ctl_table *ipv4_net_table_dup(struct net *net)
> -- 
> 2.47.3
> 

[1]
diff --git a/net/ipv4/route.c b/net/ipv4/route.c
index 02f043e67b71..ecccde2fdcc8 100644
--- a/net/ipv4/route.c
+++ b/net/ipv4/route.c
@@ -2763,6 +2763,11 @@ struct rtable *ip_route_output_key_hash(struct net *net, struct flowi4 *fl4,
 }
 EXPORT_SYMBOL_GPL(ip_route_output_key_hash);
 
+static bool ip_route_output_require_lookup(const struct net *net)
+{
+	return READ_ONCE(net->ipv4.sysctl_fib_output_require_lookup);
+}
+
 struct rtable *ip_route_output_key_hash_rcu(struct net *net, struct flowi4 *fl4,
 					    struct fib_result *res,
 					    const struct sk_buff *skb)
@@ -2814,7 +2819,8 @@ struct rtable *ip_route_output_key_hash_rcu(struct net *net, struct flowi4 *fl4,
 			 */
 
 			fl4->flowi4_oif = dev_out->ifindex;
-			goto make_route;
+			if (!ip_route_output_require_lookup(net))
+				goto make_route;
 		}
 
 		if (!(fl4->flowi4_flags & FLOWI_FLAG_ANYSRC)) {
@@ -2842,7 +2848,9 @@ struct rtable *ip_route_output_key_hash_rcu(struct net *net, struct flowi4 *fl4,
 			if (!fl4->saddr)
 				fl4->saddr = inet_select_addr(dev_out, 0,
 							      RT_SCOPE_LINK);
-			goto make_route;
+			if (fl4->flowi4_proto == IPPROTO_IGMP ||
+			    !ip_route_output_require_lookup(net))
+				goto make_route;
 		}
 		if (!fl4->saddr) {
 			if (ipv4_is_multicast(fl4->daddr))
@@ -2870,7 +2878,8 @@ struct rtable *ip_route_output_key_hash_rcu(struct net *net, struct flowi4 *fl4,
 		res->fi = NULL;
 		res->table = NULL;
 		if (fl4->flowi4_oif &&
-		    (ipv4_is_multicast(fl4->daddr) ||
+		    ((ipv4_is_multicast(fl4->daddr) &&
+		      !ip_route_output_require_lookup(net)) ||
 		     (!fl4->flowi4_l3mdev && err == -ESRCH))) {
 			/* When oif is specified, fib_lookup() is called
 			 * primarily to determine if the destination is
@@ -2879,10 +2888,11 @@ struct rtable *ip_route_output_key_hash_rcu(struct net *net, struct flowi4 *fl4,
 			 * (blackhole, prohibit, unreachable), or if there's a
 			 * routing lookup miss.
 			 *
-			 * Multicast is sent regardless of restriction or miss.
-			 * Non-vrf unicast honors restrictions but allows
-			 * oif-bound sends even when oif has no routes. In both
-			 * cases the destination is assumed on-link.
+			 * Unless fib_output_require_lookup is set, multicast is
+			 * sent regardless of restriction or miss. Other non-vrf
+			 * traffic honors restrictions but allows oif-bound sends
+			 * even when oif has no routes. In both cases the
+			 * destination is assumed on-link.
 			 */
 			if (fl4->saddr == 0)
 				fl4->saddr = inet_select_addr(dev_out, 0,
