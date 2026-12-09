Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796837169;
	b=Dk5QYhmbvR/t0E/KuXhMPAIVwz6klkxWWWk1NnkUN4RZ18Q9PKIZXRF9ANmIFw65bMoa
	 /RQBDb4mI3F+aUCLFHdv13WVjD8k4Velh5AF1R+zpKv86P0GxdsDcHmqwi3gwkA9ZBUnf
	 MQvv6UCAntvSYnpb7cLPIy2g9P73BQbZ4cHBYrt3BD0D+RtIdtI/16CLtIm8hZndeCVzv
	 oXJKkZ6QHBlwP8e2PIWBEuIxJEZpX/9+9Voc7S9yrOe56wwpbsktRLqJhilTWGJ8PpGEj
	 Yk3Cn9Wc5j4jHixb1307nXth1gZErxq8BBZfSwCKKQh6IOoF/yNxswFg8t/vFgNyYyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837169;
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
	bh=mitbEJPRZsJbSxdYP7Wawtj66tx6uatLGpMGiQCRNvk=;
	b=2n4e8+bZMcaCoRijumiYTGFrWDa+tEINXdbKBFvBwaF7PPPCk5ZE1bWkyPPJOOEQfMOx
	 ctoUM/Z2jjXDJkqutowk2+1KiJOHUpeNXiwl4v+w/wncpAp+fSxS5ITtebcLrBcR3RHFj
	 gcGgSH9L9R+z+PpoRvlP1R1IraRob4rsFIztJsQHPercagGN4lXBY5o7C63/mY0KynnGA
	 534nA98Pto+I61tt6dMoeCntP32B2vc96+aDJLF0j7zs3Au/ga+1Hnx+smOVRf82hT5LH
	 CkBTz9PzGfw4TMZjoh67yeu7tg/v03TnFPuja1gRgrnz1JHm0ZWvui7eGUIm+Lb2vLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=CVxQI2tl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.60
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012060.outbound.protection.outlook.com [40.93.195.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C82E1606A31D;
	Wed,  9 Dec 2026 17:26:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C82E1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=CVxQI2tl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bvjm5RqYobcQB3NlFCEomeM6Hfoz148qW6+0pmFjqodXiTmX29HM4Tn6AKWU8L5h9UPjIa5j2QoFbc2KFINUrWIsMTi9G93+vMnDB18+slPVsRFT0M4s4Hh1W8fQUiJrLQkb/mTnzRZunoS/XLXldDelQj5ZkK7sE8lLowiGsM93bx+l7PdiKsKIl7tYXgtE69vekZsURfMV15mWExRJtoNPWzmn3rBIdiS4FklKtIc5M7WBZUyrc+aZVeVBgtrTCsXqiBVWJJk+tjGkyMaQjd47DFe+qOudFM1D9xjeRfuo1ENjE1Z/Hk2I/a1xg42zud0UmPxApfKbLCfyBA5o0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mitbEJPRZsJbSxdYP7Wawtj66tx6uatLGpMGiQCRNvk=;
 b=tGu3Pre0k2y0GgvxnTpJ13+SqUK0aBFPXmckF3i5QcuHMBd814O6RtZygB6lLtLsZogzxoI3Av3RSwcge0xwereyz0ALCWpXInRdwGD9PeNMBFBXIugLvZX3C1SBe7IXgQ9jfCD/yUEdHOqNy43kFw/X5kjJS4f+sK8urf+rcE4BYXYT9+DVKXzQ/mYsgkhPE8DuVvYgrgnMxNwPJlWrVDfC7J6BfiRVST4K3KrqVg+hw1OqSJmuNhr9jD2u6A32TkrjSrprJmoESIgN/JdyNWISR8GqvkFirnl7KhKHvGyN19Zjaj9/vXiO+CNkc7wQrvXgkPb1xwzmYFQv9/kVNQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mitbEJPRZsJbSxdYP7Wawtj66tx6uatLGpMGiQCRNvk=;
 b=CVxQI2tlHpNBw1pR+D/rnwrdns6cXuy2DCkt//KPznftVRCoRxL/tqW9av+ho5znam1/2KFsvwlpplfRC+qBwHgMC6XI/gRahrOmbf4rNeiuTpuv/DoVhLxousGkNFCdYIASc0zvDbIoS9cqDrhI+1gjj8VSw7n9qI+i8G86m0zD4iBCruEgeCnuDVcj6OU5OmrKOeKPHBH12tI6OudUJOVWjpjuoh50mLOF7HPIi01/ojV/6CqDCSY7Ft/3b9AcJ8rqo0mA1GiCK1n5/m8taAQ/1xPkQGQJqGo2Gi0dPkR2zqNadN8kooUwViLCcItmlSZpU79Eo68e/sdry+qOVg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by PH7PR12MB8124.namprd12.prod.outlook.com (2603:10b6:510:2ba::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 17:26:02 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 17:26:01 +0000
Date: Wed, 9 Dec 2026 19:25:53 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Yuyang Huang <yuyanghuang@google.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	David Ahern <dsahern@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>, Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	linux-kselftest@vger.kernel.org, netdev@vger.kernel.org
Subject: Re: [PATCH net-next 1/2] net: do not skip addresses when the dumped
 device is gone
Message-ID: <20261209172553.GA1798420@shredder>
References: <20261209072757.564319-1-yuyanghuang@google.com>
 <20261209072757.564319-2-yuyanghuang@google.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209072757.564319-2-yuyanghuang@google.com>
X-ClientProxiedBy: TL2P290CA0009.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::10) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|PH7PR12MB8124:EE_
X-MS-Office365-Filtering-Correlation-Id: 69fc9e6b-7ac9-4352-ce10-08df56197e8d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|23010399003|366016|1800799024|11063799006|4143699003|6133799003|261021123027099003|261021135927099003|261021121427099003|18002099003|22082099003|56012099006|261102123227099003|261022105027099003|261022075727099003|261026140227099003|261026121527099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	REFVDx9G1cv+nh0vdTpfhl3cjVYqTaImMqNaixB6VwUXkNj5XR401AMt4utgEDCBHVV1mcDR/yXH8/+Lsl5nfS+Nnpf2BPdrlUrvdV8Tes9UFlX5QKKB5y5sXG4DA8n/CQpbyPV2FkvxGRNlmcZyMfc/5CHvW50Pc31Wm5ZFcHCy33OIJ+lhfHFSOa7KcIJ8517Up004mwn0nYQjkbojWkQ/u4aAg5xQkOhobgV2w5QizKC+7BU3TkmkdPCE0gv2EGvdIiGLqVEVteVVoos6J0Y/8rxaypL/pvYleTfd4aFR/uNSVACIx16jFfBOffiPugxBFNX9WLGtyf6O3akAgmv+ptNUxPPBlLZ0+5kVGHdWNBSsh3ZuBfj8nebnNQOGNI1t1OOK3HYxY89/KuJOVLz1zM2uv69nwZH7nBya9BCMJzdBEyofD6adz+geMvJ/CBqWO5PENalwefvGOJOAbEbGgSt882C4izAJaKcEn1WZ2GALPjDoKLCx5r0vnqIY+PoZVX2DphPY5X6IV/XH/WEwjq0vg9Uc+T2e0+JqQpqc2NQsHJXH/yRDqwBL8gj1kDFhXWSuhOc86I1qMMxrI6UcuiAg2L+PcRRbIwc0O5EA5NAr4LGowkFizuOFP/byh3D9BOpFa9d86AHb3TIthCIOZ+YpZlU3fAqXgQh5PeQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(6133799003)(261021123027099003)(261021135927099003)(261021121427099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261022105027099003)(261022075727099003)(261026140227099003)(261026121527099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?mcBNhN6dG1gMO3QaslNVAP3pHU51F3EP/PWkkNhutrI27p2PsJXKnxrQGsXJ?=
 =?us-ascii?Q?xlSIoXMjXM+5Z4Lp7OMDOdQrV8CS6cX6t0pMg+ojY3o6tEGZd1n7wcjaTD82?=
 =?us-ascii?Q?gSY5QT0AgDjZ8QVVmYEos2f1dvPhQ5dTTzn46isKpxuUjMVb67ZKPdW3Dcl2?=
 =?us-ascii?Q?Ff0FTsyWSmOSjrAHDMcj55TGhgk4NFy5pgHKncWN44B8GxBi8ilAPKTmcT0l?=
 =?us-ascii?Q?KdtXDS/JL3QLZD6qbJ2MNrpMIR2Q8/oNMQlVCGFwf28b7z9ClmNCYPE8qXQD?=
 =?us-ascii?Q?pul6wqwA1XZAA8AUTBX8unvP2ye3VCR9bm4sXR5gb81TL+qtgZ+lvLUWrqcs?=
 =?us-ascii?Q?osagFk3oAtKpxORCuS13xo5ARl4e6v0D2GNJ9UjSAymoJ7IFx6l4OV+hKEHr?=
 =?us-ascii?Q?B8Voo4ksQXvGLpGbEovC0NhZ4/R5CmRlGN9Iwvm4dGawo7XqK8R13tQG8Q9Q?=
 =?us-ascii?Q?xhSdZLKWdGOum1iB+xhSFyD6IrjjWwd9HKdZRkpfxHxtKZQOnaMf3n/ySYYr?=
 =?us-ascii?Q?eFXvW0fJbvYFXZByMqdMJeiSlHaKvy7yC7/4A8OcZgeWOfSXS73Ake2FMH0r?=
 =?us-ascii?Q?+tx23X0SszJY036wHecyjoRJZo0/PjkuMBCTcliV4bi1ptv5USlUxYJzMHJQ?=
 =?us-ascii?Q?3yszW5HEkI/C9S7NxKePms78xzaGCG4w3vPyy976LLLRJ7dQOO+AwWrCIfZG?=
 =?us-ascii?Q?hXkxOp8g8pgLY5l0Cc94/taY4VIcGXgwF3N//OibhOqEZRENB29+xK7i92W2?=
 =?us-ascii?Q?hJsFG2z7RN1FxuvKmsssB9pzjOMk0Cup7EN4hgvJ+XSlIxZ/5S+/bgrXoYN7?=
 =?us-ascii?Q?ar97/QSFGymGvD08ynN/4b1TJgdYAjhDD6SbXRHW0xGH0uHkkmNlQ9/f4y0/?=
 =?us-ascii?Q?Zb49tGn4Az9rIWaeWAdkSL8dNh1f4o+VDSKD9f1zPHMvFHoE9lVopJwNm1n5?=
 =?us-ascii?Q?rEIoHWHY8HAiD8xuWWiWweLiTCn2rr/oUNqhrJy4LE963v+uiS8mKd/mIqqt?=
 =?us-ascii?Q?sDrzxcsgSbpeluvsn1NQodgZTizA19h3tRx01Wy9w5yvC8UyLI36ZKbh7krT?=
 =?us-ascii?Q?bi34UUwo9H8lCIaOUpX+izbkDFnC2eOdAwVtAVhqZ0180oGY2UPpNQWFSCvX?=
 =?us-ascii?Q?kmFATVE63iuZKwyVI3yUljkHm5h9tIwSOU+Zp+fzm1WmU0v9Ci1CTZNmFbmt?=
 =?us-ascii?Q?yGCC1jRnW8QvzdnsUgFrN4qEXfm2Tbwp8atnExp93AIGPKSwxpLyUhvNt8CD?=
 =?us-ascii?Q?1GShR96Rv6WB+ur4s73GN7ntz9IWHlVmd27pT98ZOzxVn06dO9R0moSJFUbe?=
 =?us-ascii?Q?dBnqDzfZBqwwcufB+kswatjDNjQ+h4B9UwuIYBvj1P/9CktZ+XCCaaCDhBWn?=
 =?us-ascii?Q?qD8ZZz59P/yjeENh57mDXWII0a5Iiu2oUyWic3TgmG9EMVrNMlRHozZf/c52?=
 =?us-ascii?Q?RsGu+YayAjqSTktem11SXh2mDAx7A73T/ThmcZiLgVZMESCmSh3zbwCNki68?=
 =?us-ascii?Q?4DgyVkti1M4glxdL52omVK4Zo4CuWlc/s9+E7lgKZylr1qWC85LUdA38fxhI?=
 =?us-ascii?Q?jG0EXi2DOOdwW2ve/tfs5GdWu2Zdq3JX+nyKo3t12FMdG/tE+NZUCTi1NGh1?=
 =?us-ascii?Q?YSeBqx+nOw5rTZggqAzqWeRq0hJL307znCDI0aliqyA9CoHShYAyhfyhTy3e?=
 =?us-ascii?Q?iBOelTnydRDa6nQOEfWIfXizE2FzGJD/TFzugbGkG7aX8XLX?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 69fc9e6b-7ac9-4352-ce10-08df56197e8d
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 17:26:00.9262
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lnN4cqNKNiw7ySjzInazX+4Wt4lQCmOQ4MLeg6sP/yxexwZ7SI+naSWAmKBzZtl0IdDDob2uBuxQapsk6meOYA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB8124

On Wed, Dec 09, 2026 at 04:27:56PM +0900, Yuyang Huang wrote:
> inet_dump_addr() and inet6_dump_addr() resume multi-part dumps from
> ctx->ifindex and ctx->ip_idx, the entry index on that device. If a
> round ends mid-device and that device is unregistered before the next
> recvmsg(), for_each_netdev_dump() moves to the next device. Because
> ctx->ip_idx is kept, the dump skips the first ip_idx entries of that
> unrelated device. If that device has ip_idx entries or fewer, the dump
> skips all of them.
> 
> This affects RTM_GETADDR and RTM_GETMULTICAST for IPv4 and IPv6, and
> IPv6 RTM_GETANYCAST. The dump is flagged with NLM_F_DUMP_INTR except
> for IPv6 RTM_GETMULTICAST and RTM_GETANYCAST, where the loss is silent.
> 
> When the loop reaches a device other than the one the dump stopped at,
> reset ctx->ip_idx. This mirrors dev_mc_dump() in commit ebff14be20c3
> ("net: add AF_PACKET multicast dumps").
> 
> Sashiko AI review found this pattern in the AF_PACKET multicast dump.
> Code inspection then found it here. Reproduced in virtme-ng: device A
> had 2000 IPv4 addresses. Deleting A after the first round of an
> RTM_GETADDR dump made the next device return 0 of 3 addresses. With
> IPv6 RTM_GETMULTICAST, it returned 0 of 2 groups without
> NLM_F_DUMP_INTR. With this patch, all entries are returned.
> 
> Link: https://lore.kernel.org/netdev/178901169340.219967.5720246601361596190@kernel.org/
> Signed-off-by: Yuyang Huang <yuyanghuang@google.com>

Technically this is a regression so it can be merged with Fixes tags
(don't respin). Previously there were cases where the ip_idx was
correctly reset.

Fixes: cdb2f80f1c10 ("inet: use xa_array iterator to implement inet_dump_ifaddr()")
Fixes: 9cc4cc329d30 ("ipv6: use xa_array iterator to implement inet6_dump_addr()")
Reviewed-by: Ido Schimmel <idosch@nvidia.com>

BTW, this pattern exists in other multi-index dumps, are you going to
handle those as well?
