Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796888929;
	b=wvJV/LhvACfV4zazxNlUWHnj8+oiCwvVIZWFtUgLAvuIoNXpzVPy3+mzTHkkDoUE1TFm
	 TZ04utlUioEkZhBOdBiwVlBhosMqlhqaOrHt1FbFsbEcu9v0iZOfqiXopbvTl92n4DkAc
	 pZirf+Hxg8+GgQ8qUBlmdNoUlooSPe0uDWdW0GbbgfTL5hNwUGUeXK3hZClh0hIh5Fb0N
	 CFMVRIruQO2MekMr8RqwFuXnIOof196RPwdFVBWM3PuoPKlUqagpaOuQX8Cm1W3KT/kKG
	 wjcgRGyBqd0+U9ozyR1ild+HecJGFl0v2BtSlTq/GBL4OBJAJCkhc7McySRHB42owjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888929;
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
	bh=bD8jDyiOnzyfHsvZ/N8l4WlcQvixBS3VPfoXhn5RvBA=;
	b=iD4yqU6tzzwMowRkRjAt3swwJCAWs3Ajwo+VuKQMXQZ88SUqAnmlhPcsWkyti9KWloQ2
	 sQqfGD/XogJ0kBVvxCc3YHBzLh3tr7ORPeevrps/A7Mvw9MkrkiI8mPJEXUzu5zFOu2Ke
	 HsGyImOZjslMeSNWHA2OfAc4nUgE9nBTUm8+mKVCs+5420QrxerPoeluQ4N3jBzV/zRFn
	 0THF/wTcI7d7/kRjKtf01qY0ozb4HYr3Hx6dmfI6dGOEnnBkto4N8DURcvMLlRyfjNFS1
	 ep3ZBb4ZybH1e7GhD9Fk5m5LQeIU3QbUxZR5woNfER0RXp3u2jrydOkanAC/Je/2OOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Snr8ZJfu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.24
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012024.outbound.protection.outlook.com [52.101.48.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4315F606A31A;
	Thu, 10 Dec 2026 07:48:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4315F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Snr8ZJfu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EgsCooAJDEgaQNnc8d/3okXMLNrdX8HpIzPO62h56qcG2aklXix47ApWnkjRfatRf3qxOb73RBxVDUQMXdr1rAxVSu+9hXNx0mzf9KmvI3HjMWOnKpgrc+XY35u1GdFak77VTSMRgJfD4+wxYbEQnDNm2XAWVUWzOPb12PDyQQm/XTzAcrBONxlkutfrtdHLq6VTFmyxApw9EsRmIqiodNPc/YmGOhrAsJwzcrPqRbIOkwoM6l5CReoR1E+U9IsfE+htVoBmkFpwN2T4i9t3+4388eZQMzIpruejh2L1+/ImnrfS3+8lyZ2+njq6w4UD/n00qisHRda1NelNKYec7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bD8jDyiOnzyfHsvZ/N8l4WlcQvixBS3VPfoXhn5RvBA=;
 b=iD7Qy5VwXKO80mGoq291gWan7eQv8r8X3CnlrgKqPpl4zJh9IOeTK2Tf5GCt+Jfxfy/PK3HQUe9qpA6Xop5oTZ1cJtgMDasc45SzS82C2c9nfwlWA9fh7j3/xnW1x9aFrEubXY/unJW9PiDhJLSIw2eAvOIWD1BCavK86jtHyfSfAT6r2qaX999ZTisKfotaQ7lQjvlKbgmAr+S/Ushow0uCGz25OangYIHq41TlwA+ZqoQb42IjR32i8B3tZObTsaKqsTh4U67Lsj9Rv9aRwF0Dlep8KBBH7+MvhNO0yOfgd5aa8KTOmDlrEIzkylHYQ1S3TJmgJ4umaNggx0HiJQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bD8jDyiOnzyfHsvZ/N8l4WlcQvixBS3VPfoXhn5RvBA=;
 b=Snr8ZJfujhSnDHV9nChU47JUO1WS6/JmlD06nk9EO+ZeMjvooOnW7Q3g+uCh9DWK3LAwOhv1kLNPzlfqoe0IUUcdLy9kgZS+K5OCGeZC+0Wqboxu2uUNjUPipNX9vleGtY4iyRVcPVplRr+d4dgLp6pu4c+7BhvP7riTknD3mjvp85lZN/B4pp6aa2ffh150hwf2RMtzlC2g3k/E6CLv9VfoNouSi8eB9O2xNbU1lr0+KPDwEU6u8qkDBi4UsoHUx8DYCVVkyqMupi305i6kdlOowXU3QN7gkoMDVUkIZp0UIXWngCnKvR3u0M6HvKkA3ykM4uGVk5DYaOQtwIvnpg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by SJ2PR12MB9138.namprd12.prod.outlook.com (2603:10b6:a03:565::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 07:48:44 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 07:48:44 +0000
Date: Thu, 10 Dec 2026 09:48:34 +0200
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
Message-ID: <20261210074834.GA1914706@shredder>
References: <20261209072757.564319-1-yuyanghuang@google.com>
 <20261209072757.564319-2-yuyanghuang@google.com>
 <20261209172553.GA1798420@shredder>
 <CADXeF1GJ4RGR9LNvPyZ7G+eW183NMjqv0JuTEPfbfcGR7Z6gLA@mail.gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CADXeF1GJ4RGR9LNvPyZ7G+eW183NMjqv0JuTEPfbfcGR7Z6gLA@mail.gmail.com>
X-ClientProxiedBy: TL2P290CA0010.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:2::8)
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|SJ2PR12MB9138:EE_
X-MS-Office365-Filtering-Correlation-Id: 2ffe4a40-c6e0-4497-a04d-08df569203a9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|23010399003|1800799024|366016|4143699003|11063799006|22082099003|18002099003|56012099006|261022075727099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	aJ1YOIp0g0gCP+imh98RBiZeiAnBAkEGGPno4aKZnVsqFNHC9NXl4SBJhCshFWAgAeO3/hD5q3Yzrl068/1aKeI18tP86hIF0ETF6I7u0M18qqVprDxmyLvPoNa+PzNk0wewk3tEWHl5/zlXIGFARN7Dw41SzxvI37tXz84EsHfdlXZTUcC1vRo8+LWQUuxfmpbXJgSHi/bAO/YfHQgW7uR8nvoEvp5zlzN06v/4IicflAobiYV9A8TkVxloLEkZE+MSSznoG/mPjWXK0cJsBJJ+boicjZpSc3H6k1l8To1xUtCme7SuoTsbi9TBm/dQkHuoxgDXOpLondO8EmuHdD4uq5lx9n0frQluPsK8O6b2MFqsZcWlYmIS+mjbvchH70x6S9fC/caV8FKrXMRLm3zRDAngg0FZHjxE+gh783ljXSiR2xqn9BHo1Naqi/O3azFizVshS1NxXHgeuuO8taHMb/zdOoYPXaO81sCRu5ZJUl8Jxx6+6A7bcxKHPo60uXfFQy7JKgRf+98dCWVqTwcfMv3QgmT7bMNIE1Tz+wZC1arvpz3G0IYNBXVfgXK26iapwfgQDmWFRwAHyTxhaGX83erStx/x7TL1YkvMkVRXCzkh3Pkn2k1F/rNKuNe+KZhaIob8z80VyODBqG42AoomBpVI1QJJfyNDkCBpyoo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(1800799024)(366016)(4143699003)(11063799006)(22082099003)(18002099003)(56012099006)(261022075727099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?H6QMLMzfun6pQfkrjUbNFeYQ5ebdTynkic/o827gbdBhwG/hZhsXpLJVFNsx?=
 =?us-ascii?Q?cyk+QGNmKCWL6v5yO/xnpMIIZPRamf8bneqxJkqVIUOFmQf7RHqiy6UJGFPo?=
 =?us-ascii?Q?dzbAV7whCDJWFWi4CJBeo+zD9gfT0d06Ist7gU769vNuRN7VVygEsdLCeY18?=
 =?us-ascii?Q?H5fqe0si2QXo85jjeD4T238GpsyAbqWI2Te9MWG/igrsGwYevHzx0sRiaxjr?=
 =?us-ascii?Q?SX93ZjRrh4WLlYMAfFbI00HwqYHjX/dbl+FcNDm0DcT+vjekerpubdWLK+cT?=
 =?us-ascii?Q?3USavtmflwevTYTnZDxi2Uaw3BR9sb2mPKhNwbGNfRw+q/2Y8DemL1GanYmB?=
 =?us-ascii?Q?Z40n/V3xiGEDCmdQ6/ibjWA7P/w3CCTv3HMq11SGORmylCezVwLqfiIbCbVu?=
 =?us-ascii?Q?lLtT4oojnLgPZRBvOjJz+VTM/NqmSOaUnniTSDGSczgIzkqJn17NWfWeFNC4?=
 =?us-ascii?Q?hkQy1qMqdF5GCH/XtlkKNcCoeDypDJKFtA2W3kBhNXQ7MyYaFp31/B93S18b?=
 =?us-ascii?Q?pog5IGpPw8AbAliaNlZkBqGs3zzlcJwjwpgK5pcgSetpC3hTmnHqyFOGsegM?=
 =?us-ascii?Q?0E947KGhfn1vk5V+edeO+qdLDrAsp+3uL+ucG2BowjhnBtOvUbJxLUH4JrSc?=
 =?us-ascii?Q?V8qvnzoUsVWJSUaffJx/dK1AAf5RPKuWiYCu2y26CboduxwvovUDUxqra4AP?=
 =?us-ascii?Q?a0MTbmlpxllVkRoJYaP7GSYFCvtp7jr7wVGPkgU8ztQK+h9CREURItMK6ZKM?=
 =?us-ascii?Q?mHkZs6S9iqaPT7OL/5GDwGfBCqa3qcK40SerA40owkRXTczIxuuf+boG0jAD?=
 =?us-ascii?Q?bJEGGb21Wn46zoTKcZD0bULrF/lfn8CCfNKVcxabIgJ2iRQCnBdLY4ESyAni?=
 =?us-ascii?Q?vm7d8ln9RZbzW5Xl+35VMy6dH+ZLA6EGpxvUKihu7VgrHskv+PST2kfVCy+V?=
 =?us-ascii?Q?f2c8FhDrhDqk60AkUxjB2m3zjx53r3snqfzNlonpoFpkvXj+g3QNdbXUiJoz?=
 =?us-ascii?Q?ggLeaq2Fc5TmNGxOA0D5dkJXKrY9errOsOvOMo/nQjgJBoJLVJY145nwf1hd?=
 =?us-ascii?Q?9fnb59ka7/u3gEJllIxE1TuBf9ZEZUqkSLSQ70ZcVh32L309TAcjLqrCbSVy?=
 =?us-ascii?Q?XPI3AQIfdbcdp1A7OMCDEqQFQuNRfTKdl6/nBcm1yhqzgyjVM40WrNAAgeSm?=
 =?us-ascii?Q?wjTWNLoRKGxsM2P50QAsQCs0biy1bqxOO5tVgSiUKne1lmEISKuk4X9vI0mV?=
 =?us-ascii?Q?+OQCBxReTJL81IqN+4xhiSSZJ0NCtRdzYwpoHFqwWPprwtXkDqrshuNfGMkB?=
 =?us-ascii?Q?k1FAI7I9yPSrbWjcTF4fDX53xuKjsA9Qa8DVVljyz6JQOrshHwpb4Xr+PuQU?=
 =?us-ascii?Q?SjU+zz+MMIS+koN2rfVHccAfJfMrGPu4J+BUXMvVAvWM2DqtHCuRb5tOOtt0?=
 =?us-ascii?Q?64AjkO3d6EDOLqzVKtUqHlGvrjkQ1u+4SR/8OiWGAhIpRWYqasj5RWpLaAwX?=
 =?us-ascii?Q?E9Ry+VcN+akAcKl9uwk/bEhaxRQxcKoa8LGFY2Pqe7CZ0nNOE6qe5mN7sGlz?=
 =?us-ascii?Q?1s+KCLtGcLBJWP4P9d8N3/IF2zpLjCSVCJavehKoIqZoYXyLbkQOkIv3M+iM?=
 =?us-ascii?Q?pjM00MgqknigkqrDoPT9+unT/SAyfWvb0WjUCUFMPd+OW8lY76x/PDk+2SaW?=
 =?us-ascii?Q?qeYrIiGvU1bekMvUda/vKXKkkBylz8FAfAUnknOYRkO49iAR?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2ffe4a40-c6e0-4497-a04d-08df569203a9
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 07:48:43.8031
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rhPG2Lr8l1UhcEFx0sIrZ0Okaze/U5fojNIeJd9o08AWUXqKDrBfxTsD0hQQcpresxS1ynI4vzZX4Tf27wVcLw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB9138

On Thu, Dec 10, 2026 at 09:58:41AM +0900, Yuyang Huang wrote:
> After a quick search of the codebase, many similar issues indeed exist.
> I will try to reproduce each one and then send fixes.
> 
> I plan to target net-next like this series, since these do not look
> like critical fixes that need to go to net. Let me know if you prefer
> net.

net-next is fine by me.

Thanks
