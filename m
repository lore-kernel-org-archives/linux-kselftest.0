Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797236959;
	b=HV0nO8/id+p6umhWZ2Rx0EXpVgwOylj5lkfwZ+TX9x7fZMkT/CTYR9aq0Z866oNISh5y
	 hwovPXwDXa3Ajgwjrewpb342EqPiem5TPoLrPk2JG3RPl7GMGXKMtvCfniO35NnS+yTuv
	 VqCPBjH8gF4UD5yb8AiF827yy3qfyM/S9zP3A3jmqQGk8WhuBJ+waoF0+HzMd0B9oxyx2
	 6jj0kqL7HXK/hnxKBNRXiiUaAMFhrNB5wqVBpiCoK9TRrnfHzY26z0omMUAlX6iWOEAvx
	 aeDV87RPnMsAp+K64fsjh7e2QABBjSNrDR8u2GuVF9RgrhjUvWKPSfMFIhA1SpdBWFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236959;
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
	bh=PXqDcS+bp9lCAmZXyU/rhd2+cFzKq0LcsHkrzhwB/cM=;
	b=1ch/1Y0et5xwgZDr1JoORzHpR3hh+fcotLRBtHtkevkYB2CpKftCfgKi8f5hTTbAkM+S
	 SL9P8wNX9OUGfS0bQiCbpcCpp0e9N929vxkHlJYOZB9Bt4t/x+T7ojVh6RjvbBct4VoP3
	 xb+i/Dh0Z6ltCWlvvJnzJx/9FRMKkpa21u2GpZyMAAK+CQMc5wWabY1QulXLTPuMNinU3
	 /0TWPiIBnnbLzKQCglxxcNDi8dnmPqZQsr8X4jwQ1u2LvV0wN3+t9ydM8IeJoicxbtCbu
	 09VDIjSZq0OuvY0JYpnWeQ1N58hbOyHNlgQZ396Fkv5CcPXDv9zet7K1zdjTO0RY0KA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=FRzyvewA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.68
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010068.outbound.protection.outlook.com [40.93.198.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C132606A32D;
	Mon, 14 Dec 2026 08:29:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C132606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=FRzyvewA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WxqapbPQSBpGflfpJV8hMyEf7aQNYRUfrB7lXTB6JYSkc34fJN9fPBGxl49Pdev9jb8+QdqY6LwcU8DL3adpibOXd5YGjgMg53GyePF0TPaYpyJ20vgPRnbg2G+2+sauiljUlz7ISEY6jdlGZhWbl5HxU5S9pBBwklGKGF8PiXWTeWom5MRir5mEXZYL6SUWqqFXoEQCNdzZbOzTxW/wcrUjckQ/ZUATXlF+7p+t5MpV/SLsje0q9Gqc/CIlhXfCezrWyLWNOOqEiAdx8eaXXatr/DE6fDBeBbCghPzR2XLhJE4Fe9zs7q2dIsxtwvt5LUkqIgxb+7ZftZyDIuYZ2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PXqDcS+bp9lCAmZXyU/rhd2+cFzKq0LcsHkrzhwB/cM=;
 b=y8XnGk7R5JwIDf03esgwGxM3n/VNBe5LADndT2dxm3DlHqMOIo4sWLA5T7WPn0OKGKK//X+XsSe5OgUs+ahc/lAJn3hFzqO0uFpEcMgpK75VvKWYF8oBxRMWVusd/X3wM5JJr4yyvMvXR99ndYYbPX3UoXs0sWn8FqF5s62Jt4ZMA9TJkJurwDWwjq3jmsYyCB7Iwm6HB+kaq5pYtJND/BWy0AWg5KbyjGAd/9uEv3HYB/Snukq6Z+PwRXHhXZ9lh8T+36VsF+8Y57y8pRt+YX82vzGH3FhqzoT9l+8W118wkvT/y3tlMERuvCgrAUNKeSWFOal+ZcSkNh830HrlWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PXqDcS+bp9lCAmZXyU/rhd2+cFzKq0LcsHkrzhwB/cM=;
 b=FRzyvewAXjObSm6SobWrxlODOdomcB0C/w7XfVhhfymnskCFt9mfV8TajpPgy9OzwnKh0vXLsA6H4JDI/gVHKIc98+MBWYmXuQm42pQO947mHdvPNiJnCm6hq4hW6qmwJV1ETEeXBy+kJQSrk9/9o62cwMXP7htne8S+Cj4tDZZss+tTqfKpP/b/sw2BQyV2IyUqXvBmJED2Cx3Htj9mVCCWugYTlJj6k9xy7Nv9NEtnHqeGgI9+vAVDBTFvr9vtxePttdS77SUm4FD51IGQBp0Thbszpye9fRsd/ig2n1rXogPSBxnAj+hU2KVhQ3ZnYuChWOn2OAO/OaGWKRmtLw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by MW3PR12MB4474.namprd12.prod.outlook.com (2603:10b6:303:2e::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.16; Mon, 14 Dec
 2026 08:29:13 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 08:29:12 +0000
Date: Mon, 14 Dec 2026 10:29:03 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: netdev@vger.kernel.org, Angus Peng <angus.peng@broadcom.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Hideaki YOSHIFUJI <yoshfuji@linux-ipv6.org>,
	David Ahern <dsahern@kernel.org>, Shuah Khan <shuah@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Maoyi Xie <maoyi.xie@ntu.edu.sg>,
	open list <linux-kernel@vger.kernel.org>,
	"open list:KERNEL SELFTEST FRAMEWORK" <linux-kselftest@vger.kernel.org>,
	bcm-kernel-feedback-list@broadcom.com
Subject: Re: [PATCH net-next v2 1/2] net: ipv6: add strict RFC 4861 6.3.6
 default router selection
Message-ID: <20261214082903.GA938435@shredder>
References: <cover.1796431651.git.florian.fainelli@broadcom.com>
 <4025f41d449c78f793a4c8b9e6d59b7de142414f.1796431651.git.florian.fainelli@broadcom.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4025f41d449c78f793a4c8b9e6d59b7de142414f.1796431651.git.florian.fainelli@broadcom.com>
X-ClientProxiedBy: TL2P290CA0021.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::15) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|MW3PR12MB4474:EE_
X-MS-Office365-Filtering-Correlation-Id: ae4a457f-8cd0-4916-03cc-08df59bc5506
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|7416014|376014|1800799024|11063799006|5023799004|4143699003|6133799003|261009223027099003|22082099003|18002099003|56012099006|261028144727099003|261026121527099003|261021121427099003|261102123227099003|261026140227099003|261022105027099003|261022075727099003|261022113327099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	xGbWoxNAnwbLeVI1V3ru5PPFOEGI5yIqsHehCFqqYaAgDhe/hFdLUtBn5rd1Xo6bKNMq+eGroRWHdO572qmpz13LOhGBvNYntxriG5/+hND8NFlng2+9609YwpAn0gRrMvIKRd2xeBkkfzzCUjChwA50b7f8Ce0Dpi0bq2WJZ6fhvqaQAHaxmTfqDmD7qZyO4Uq40rz6OThCp5JZ6JLbuFq3eH/OQY/YbzcKSp55Rfu6y1Mb5F4aGumUAkxXq/nQrZUWQg8YEf/Y+VO6J9b6/mYtxh4vNX0+LANFchfTo77ahee3k707/n0iDF3kzPXI/I1vr1UFR/VGJaomDVT96cDFN9F6MoQ1RIqkD2OvAGvdkrDRNZwE2+33WcekFTVb/9ZhCQiGzqGs2BIORagzxnzrZeKQbVELbCuFKoJqumqopjrDEa7BfhfhBz/FEyQ25KRooFLXx5xcYhwh22LcGb0L7lPnO4JdUU+7exEpXzHEG/akXN5h9gpPJQj/It8sf/wLWubGdnXzBa+4R9ZhkR6J4vgQhdlvTfBwalsoTjtvFEzHifipUbEP4OB0gYatGvBc2XcU4ERSw+0w7LUaxqAys1cbu//UAgvkDIe1VVQYLoLnjIGXmowj7GFhk1SRG0opDxhR5zCq5BgWcT6eVowFxwp+DSn1U025A2N765s=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(7416014)(376014)(1800799024)(11063799006)(5023799004)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(261028144727099003)(261026121527099003)(261021121427099003)(261102123227099003)(261026140227099003)(261022105027099003)(261022075727099003)(261022113327099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?cRDyPFRazvubONyd57ISzmvSJ4kDnYeURAwzpGsV1stAOER1XhNhC4ud5agY?=
 =?us-ascii?Q?Tfw3RCbJBmtOM3Y99b2j+GUcvC7TQ03yrnnzVQGMjOvNNB+dFmWN/YA0v6nN?=
 =?us-ascii?Q?D7WnVHXdMq8+OHsNEKBeStd896xw/7GmePtNMYu6TsRT7XsLreka/8a96rsA?=
 =?us-ascii?Q?AEypcB+bqNMQS4aGYajD87x4uIpFCh5JuU/r2+9xTV4eCNopuTujcyHc924G?=
 =?us-ascii?Q?T7UeKlKsBdGW3/rHp2VyvfXxKK5KhaZ+7CzT4v5yjW0EEmH7JxzxHFBCuiZi?=
 =?us-ascii?Q?C1rC51UAFeHZHnLFcfBbYRzmGtFdfHFQr9FnLS+DqMMFFJ+6wgHS2bSoVEPk?=
 =?us-ascii?Q?bLnUVF/xGkcZbrssjJt0JmWxwPcu9n+xvfCT8RYJgZvmwIOubbi2srq8RT2N?=
 =?us-ascii?Q?05EzpAx1h1RpVgybK1VDUR9epDAkDtBptA7cLlAGKzDqsau5m1Ns+l10n13x?=
 =?us-ascii?Q?6tmnD1DILXXFviEuKmiIls3ywFbAGsMRFm8KdVRxRBAKnjYH1UcEN94fBmuJ?=
 =?us-ascii?Q?riJDKxRYt4xyJmYEfXw5R+/u3uNXikSMgy7WkD3gjvYuaw/UW6cTqIyPIvAS?=
 =?us-ascii?Q?yxW6NheKayLduqL9IjgTBiEK2KSSN5XuMEA80c6Yr9jH1ZtOkxOXrGKCtQ8H?=
 =?us-ascii?Q?ywYAjSOe/W+sEb4e1mKDDgyTIhcZ/4DXMYrvKT6/JCvdQEkWiB6m44vrkJMf?=
 =?us-ascii?Q?7OVN2HvsUwZYT4EBc7BsBdYS4VlFKKjsRT3ahbpbgLJhn8sCkq0aPu+jx+DC?=
 =?us-ascii?Q?kJrSd9sTATtnLabcR+YA1JHfU7lH9RIZcGP762l+xR3I9s3u47rKXuevHvyk?=
 =?us-ascii?Q?MB/G76IP8uwAePxDt4LE3NExmye3/g/CajqGEMVlpgg6DqulEX5KWrsWXMxg?=
 =?us-ascii?Q?bxePxReJ/c3Sb2qNTPAERVZZjPGl6hPCofxCUEBwZ8F7/+wZiB87XqQTdffL?=
 =?us-ascii?Q?N9Tbm9XIyQ31ovAwTTRPC25hTd18UxrCLvPdzkljja4PvPUhqA09qo9M5xiR?=
 =?us-ascii?Q?wodqR50z4yVHeJpYcZNd7KCElNLrk6iBz+p3ZWflMupMFGJJ44SDmNhB9Z2w?=
 =?us-ascii?Q?ns+bnDlOJCVNMXoq62IpIDePaImOTHgehNSHPGXgBteqPeLOmQJ4ntVmlXol?=
 =?us-ascii?Q?+Wenn3nb0vLyNlQZVMFIl0CjS1aMSM/gvze1Uu8vB8vXHMDukqEP1XLeVDZN?=
 =?us-ascii?Q?R29T23nR8i/FnYzjf0pezpT7C5QeC6BLWXGZjJNk3UOYZB+1RIuXQF0r0+yh?=
 =?us-ascii?Q?lMcYogfZOJ0lVTZyknsUbIhA8jPKrsdui3flAo9KwXaRegoHG1/JWCll1cZ8?=
 =?us-ascii?Q?57BuwHh+KOyMA3ee0M8Tmr6+uzvTTJBsgZbfxNxRTHharGhENrSWh/O3iyn0?=
 =?us-ascii?Q?RDsnNot5csbTFML25lyuU9HGSbvR2lPcban6pHfD0VIWJoO+Zr4rk/fLBu4G?=
 =?us-ascii?Q?BM/YJ/ZKLhm3MsrnfsIisi9x2q9KxdIOmqg11WU3xcfNeWPJa3cR1iPQi39w?=
 =?us-ascii?Q?65AIajQ7CYrFJyOFjnMTOw608P/bx8pWBxSP61dqBl1AEF/eJLP5qKxl02uO?=
 =?us-ascii?Q?JjSHMld4Ac4BqEMmS/vEiPPkpWvTxIjMgZFfyVvWanocgXAy3sNta9zfopHw?=
 =?us-ascii?Q?vkZlMA+NsW2jeC6c5zCJxgYUGIycCdkqfrnoSsHbwqNQPuTjzVtMF+q5x+ii?=
 =?us-ascii?Q?bq2M0xvWbEQrTL28TH6tO5QcKjwgBqXBbjKzTspWL2b+xVOl?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ae4a457f-8cd0-4916-03cc-08df59bc5506
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 08:29:12.7144
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: G4RcNA2Z4EBg1yWzbWJc1o/M4kEwEHUbzE9QPgswelKcGTQOdXjoOZE2djtOUei8bMXxDwFYMjH8Tx9PA0hj4g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4474

On Tue, Dec 08, 2026 at 01:36:59PM -0800, Florian Fainelli wrote:
> From: Angus Peng <angus.peng@broadcom.com>
> 
> A CPE learns default routers from Router Advertisements on its WAN
> and must apply RFC 4861 section 6.3.6 default router selection there.

Is this motivated by an actual deployment or RFC conformance testing?
How many default routers are on the WAN link?

> Upstream does not, for three independent reasons:

I realize you're forward porting the patch, but I'm sure you know that
this kind of phrasing isn't acceptable in a commit message meant for
upstream.

More generally, v2 still has checkpatch errors (the Gerrit Change-Id,
the commit reference format) and the Cc list does not match
get_maintainer.pl on net-next. Reviewer time on netdev is limited, so
please cover these basics before posting. Please also run Sashiko
locally before posting the next version. The AI review of v2 still found
several issues that a local run would have caught:

https://github.com/sashiko-dev/sashiko#quick-start-local-patch-review

>  - ip6_pol_route() only sets RT6_LOOKUP_F_REACHABLE when forwarding is
>    disabled, so neighbor reachability is never consulted on a router;
>  - with CONFIG_IPV6_ROUTER_PREF enabled, a missing or unresolved
>    neighbor entry is scored as reachable, so every candidate ties and
>    the round-robin required by 6.3.6 rule 2 never triggers;
>  - RT6_NUD_SUCCEED adds nothing to the route score. On the forwarding
>    path ip6_pol_route_input() passes flowi6_iif into the parameter
>    rt6_score_route() knows as oif, so it never matches the nexthop
>    device and the device score is zero. With no preference bonus
>    either (CONFIG_IPV6_ROUTER_PREF=n), a reachable nexthop ties with
>    an unreachable one and FIB leaf order decides.
> 
> Add net.ipv6.route.strict_router_selection, default 0, which leaves
> the upstream paths bit-for-bit unchanged. When enabled,
> reachability-based selection also applies with forwarding on, and
> rt6_score_route() ranks candidates by neighbor state above the device
> and preference scores, so the RFC 4191 router preference only breaks
> ties between routers of equal reachability. The sysctl is sampled once
> per lookup in ip6_pol_route() and handed down as
> RT6_LOOKUP_F_STRICT_RTR, so all candidates of a lookup are scored on the
> same scale.
> 
> This is RFC 4861 host behavior with the RFC 4191 reachability
> assumptions turned off, and differs from the RFCs in a few places:
>  - RFC 4191 has a host without information about a router's
>    reachability assume it reachable, which 3630d40067a2 relies on. In
>    strict mode a router without a neighbor entry ranks below any
>    reachable one, whatever its preference.
>  - RFC 4861 6.3.6 rule 1 puts routers being resolved (INCOMPLETE) in the
>    same class as routers without a neighbor entry. They get a rank of
>    their own above it, so that a router is not rotated away while its
>    solicitations are in flight. Lookups racing with the creation of the
>    neighbor entry can still rotate, which is harmless since the first
>    router to become valid wins.
>  - RFC 4191 section 3.5 probing is suppressed: soliciting a router
>    that was not selected is indistinguishable from address resolution,
>    and a CONFIG_IPV6_ROUTER_PREF=n kernel does not probe at all.
>    Round-robin and traffic-driven resolution recover unreachable
>    routers while no router is reachable. A router that is unreachable
>    while another one is valid carries no traffic and is not solicited,
>    it is used again once it sends a Router Advertisement with a Source
>    Link-Layer Address option or a Neighbor Solicitation.
> 
> The ranking is not limited to default routes: it applies to every route
> with a gateway in the netns, including the siblings of legacy multipath
> routes, where fib6_select_path() skips a sibling whose score is
> negative, i.e. one that is unresolved or failed. Otherwise the flow
> hash decides among siblings, so neither the ranking of a router being
> resolved below a valid one nor the router preference applies to them.
> Routes without a gateway are not ranked and so rank below any gateway that is reachable
> or being resolved. This is documented in ip-sysctl.rst, the mode being
> meant for CPEs whose routers are learned from Router Advertisements.

I'm not following. The title of the patch is "add strict RFC 4861 6.3.6
default router selection" which talks about selecting a default router
from default routers learned via RAs. Why does the patch apply the new
behavior to every route, including ECMP ones? Note that routes learned
via RAs are not merged for ECMP.

> 
> rt6_check_neigh() is left untouched: strict mode bypasses it and
> derives both the verdict and the score from a single neighbor lookup,
> so the semantics do not depend on CONFIG_IPV6_ROUTER_PREF.
> 
> Signed-off-by: Angus Peng <angus.peng@broadcom.com>
> [florian: commit message, comments, forward porting]
> Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
> Change-Id: Iebfa11626f30ab6ccec5310cb5986a3588a0d750

pw-bot: cr
