Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796720021;
	b=vfQe4Az4CXYmc6/kLvctKpNageBAVVl0CxnLRa/VRhLkDINKCuc1vYWoI1od5D0ONZym
	 kiQ/FIYdhJkg0XJQAcIeaTgYUIgADUkduJqz7JaaSktdgnllkVVVsiPneG/KKUvFvA+De
	 vGn+Ptz89BkbmxSFSk5VgDjOvXmlMvMlnsffCzm1/fF4NrTuM+AenxsfEOCVGViSYe1j7
	 +T60PFnwqVjmBak1ve13SOJYrhF8M8gdIn2RN0w/1Jt4iBe8QEp7hGlwa8UFrVuaq77wt
	 1Q4XaB05cyhQ+1XxQi6FMiDH0Xom/hbRW0JJXnt783oxUdzpRQCFdmyDUnTy+Kq+79Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720021;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-ClientProxiedBy:MIME-Version:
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
	bh=y5Ae7Hnvuk3jaDrLCwxLES9CoyA3KnKphaqhtEQYgcA=;
	b=aC1K6L7L1YkFexsd5yPViRNISsluREDDkwc36MiN8p4P+fYwZnHnmdHo+b+bYgdCoVZK
	 z7VNyLhJAQzC3SAFu3BFkN1dZTZaT8daLTqbqXYN+gQfRIVMKyCsT6m7qkCHOy/ILYWec
	 j8NzQfhk9I3TldV0OHdI9Jeg/eh2xVEZT8rlIziALxl+kSXzdnwxLtcX7uyfRvrnDO7Wj
	 0vmEYgtW4jWIBz9RuZKQpLKFRkwfW6AZ8TZCyDo00NV3/yJXJIEcCTffZMemBK9vCkQlI
	 SOY1IwyuKGOFse0xbdpc/gN7s/QxmTMzaodKgUsnnfEnZWewqoBdO/ZOvuL/Z1soLWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=jlLz2qmW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.15
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013015.outbound.protection.outlook.com [40.107.201.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 154D3606A32F;
	Tue,  8 Dec 2026 08:53:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 154D3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=jlLz2qmW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CJz+8UghaU9PhwOEj9HEK6FF69b5r9FAu5wSqkskH9zUXsGNg46xZ2MYNOegjyt4ByphXUyPPEDVymem4pmajYesxnNON4+hYGeieABcxgix+b7W+8V8gSCHWw8v8H5UjaVOUzAUVzHUqyx6JlEyIKy3BFqJBePnepTsGIrfJXgLzbfIXrenK6z39QuYTh+gHmUBArunSsZxPahCuIluMsua10mq487urxxZ3zwE0xspwCaYQAazarC6uAVgFb3jeOOPn3O/eiYkP6TdPLarQmOsfkQhmOWiDakYqRTDg44bjiVdF+7QpoD1vTzE0wqzkIZHVT7C0cm50/+Jrb3/Rw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=y5Ae7Hnvuk3jaDrLCwxLES9CoyA3KnKphaqhtEQYgcA=;
 b=sYkkG5Khs2cRh+VN+GKdzqeVawKlFCV3K8/4jMUMwh1tjwmcqcjSpuLaj8FrR+B3GesovoC7rWR90g5451u25iBDcJ8+643N5E7M3EmP990kHpSRjP3M9MIle88UX95pZdsxJBUecXQgVZqSk/evFUIzvR0f7+ggwA0LyrdSix6gaIK1WRwFyaOl36vwq8y/vZ3wXGheI41z+hiy5FzOCZyvBWM+iTbZnFqM74J7lsNMeVQ5pNUhZQ71bh978Hs4GD1tXbMPEny109mDtEjTNUqNI3qLJywRgkYIQl0Qxk1fu2OMw1eoPiifo5TTfL7XTAUhc8lqQpo2Gktl8NKXCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=y5Ae7Hnvuk3jaDrLCwxLES9CoyA3KnKphaqhtEQYgcA=;
 b=jlLz2qmWuOIt4xR5rG+igEcrCsxoNw0PrWSnZU/F7A+453LM+seMF5Xlkb8AYTkyI8Nkl4scuDslk0DYCZjYULrsyaGViR/rd8ntC6VN+lFHRZh9+13mjv50wBqKUjAjuaOnBad383cN9uELLzorvS304bgbDJFQW8oBuVWm8svvFL7FDHdZ4hVmVFxE3VjtIIzRGL7MN8LUfpm0sIZVfIpjwhX2Y+FTRwer5xH7e9q8VYBzBjdZBvbWFjPAIaSYzHrASSuhM3Y7+hwcM51TcMMpCljcj0MSkbzhsJ0D9k/hzmxut4s/pCJfW2gxaJyrefEpElLhoEu+AcCH69z3mQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by PH7PR12MB5655.namprd12.prod.outlook.com (2603:10b6:510:138::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 08:53:36 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 08:53:36 +0000
Date: Tue, 8 Dec 2026 10:53:27 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: netdev-bot+sashiko@kernel.org
Cc: deliran@verdict.gg, dsahern@kernel.org, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	willemb@google.com, horms@kernel.org, shuah@kernel.org,
	netdev@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net-next v5 1/2] ipv6: Cache pmtu for all paths of a
 multipath route
Message-ID: <20261208085327.GB858879@shredder>
References: <20261202182545.19656-2-deliran@verdict.gg>
 <179632450109.3146.11168142309643609135@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179632450109.3146.11168142309643609135@kernel.org>
X-ClientProxiedBy: TL2P290CA0017.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:3::7)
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|PH7PR12MB5655:EE_
X-MS-Office365-Filtering-Correlation-Id: 6f27b01e-7937-42e0-9b6e-08df5508becf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|23010399003|366016|1800799024|56012099006|10067099003|261022105027099003|261009223027099003|261028144727099003|261026121527099003|261026140227099003|22082099003|18002099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	68iuPxy0MPNQE9RTDS7MuvbBqQ7gozeV2PGJjb1T6x6kYzz+IAJGIKrbwDqgHoAX+wr8Qk2Gau54fkRbhtj0qHYaTdCYvavwlBWUK357iNhR50UdwCFbBU4ZQPmGXvCDpkDKzq3ZRDEYBDVJFRUbwfBj90aOjes6Kx+pU7JCoGA1mBZGHXMXMd8BhTMN+jorKgClAj5tggzX56M9YAxYTza/aSl3ry0BkDA9dHGYl5ihwJ8bxwaxnPQ9C8xoo5Ju/d1MeLGhbivWC8R8GRsa4fR7eJMNvC1A9Sm2t5sPAmk4DSJ0h/1jjisf1CyHMpMgDwhmhCX/mqPszgX+UWbOn8GXeAaMSlmvDX06Loct2E76RMWLv4tOC4DifgBYMel2UUEVeOdMTShEIb8ShFBLW7bN0ncvddOrMSRybGnkCVZ1MFV19W3knDHQR4EUvJYhCY4J4R1mTN9SGz2QYAu9fEWqt8L0ZdLxIRiluBV5r9kvcLUF3ov/yP+3nQJvjxsEhA30DkXF4rfEQttZeAgynAA2TBvRzZXxYxsd8M0w2Q4mpbeBJoTxw9UrUtiNNJ+y+7eYC0YvjOY7i08Xc4hqNdTQkeC4Qfbi6ooDtcE5TWctrFnZu55PTUpw9G8RFzVxInHETT8a2XwZdodXSsftZRFhfzvpjMIPJP7FArZyCOo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(366016)(1800799024)(56012099006)(10067099003)(261022105027099003)(261009223027099003)(261028144727099003)(261026121527099003)(261026140227099003)(22082099003)(18002099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UGtRNTlmZ3lHTCtwdGVES2doNXJxc2NXNlIrR28zb0RhazVWWmw3VnZKUHpo?=
 =?utf-8?B?bXk5elEyd3NCdE5FSW5TTlBSTm83K3hZYjBZdzJXaEtmS290WlJ3RUhDTTdl?=
 =?utf-8?B?YzRud2Z5VGZ5OWRIdXpuN1JBV0RQc3I0TzFxZjdQak8wOG5TSkszWEVCMnRj?=
 =?utf-8?B?MWw4QmJRNFlYZnhhOWZsWUtuUktqZGlLNlVITDJlK0hzVGdZcTJtNitCYVhr?=
 =?utf-8?B?QkNGcE1Sa202aVpEMlZ3YVY3SmdIcWl6UExudmdneW00S0VyeFpPbmlMVm12?=
 =?utf-8?B?d1U1cVJjRFlFdTFGcW95a2tvMXV1TENGK3V2Qld0NXcyTCtwNnFGNWNuVUtW?=
 =?utf-8?B?eTA2MnRnckJDYS9HQkU2UnVnTkg2ejhmRmtOb3gzRGlEUStDL0duWk1Pd2t3?=
 =?utf-8?B?Z2hDTnFWbk9PYlg2SWQ2alB5R0dZbFJGRDRmSExUY2padEJlMUlyRkh0Ykw3?=
 =?utf-8?B?OVFVWEFGZDA3WlZrbGI3b21jU0hORG92dDB3Zk1wbWw1Z1JTVjdoSmdFa0R6?=
 =?utf-8?B?Y3NoeVluemoya2l6U2VqVlA3Nmhya0kwRStEV3ErN3JhYkdFMGxaSlN1Vk5N?=
 =?utf-8?B?blFUUmszeWF0ZGpTTC9wU3UvQmU0MGhkNUg3RXEyaGh2UmlPVXNoaUQzSEVK?=
 =?utf-8?B?ZW5GYUx0N2dYV1lNaU41L3g5VXpXWFFTWUtaV0x1eU1VOWFtekh2UURSZnhZ?=
 =?utf-8?B?S3djak1RMTJ4aDJsRkxpbG5yenMvVUd5T1cwM1hnMjZCdjlEZlh5b0tiNll1?=
 =?utf-8?B?TnRFZzQ2K2MrNU50ZnUyc0NKQ2k0MVB1U250RzgyN1JvRmQxeHJFREY3ZGh2?=
 =?utf-8?B?a29TMGNpTDR1THFVRCsxV1h4bEphRFFWMDY4MVJFZnM1RUVwTzBvRnptM0Qr?=
 =?utf-8?B?N2xhRm1hc1gyQkNJTkZoUXUxcGEyMGZTSVVhay9WdWlDOHZJRVVCdDd4WHBV?=
 =?utf-8?B?VDdaNk0yTXhFVjJqMnowei9FTWQrWXM5bkhIQURiVitOVWw2V0NVek93eExr?=
 =?utf-8?B?dGZmQ3dJRjJiTVFSd1NNMXFLemN0Uld0UEY3UDlqSFV5TlZ4eWdDdmhLc2lP?=
 =?utf-8?B?SXJTUGUrTEMyam1qY0ZjRjBaTS90MW9PRC9Vd2pES2xoc2ZIOGdORFJYUW5D?=
 =?utf-8?B?ZEEwT1hsZnUxaXFSWGNzUVBsTVlTYXZ3aTArTy9WVjRDbVpSeERMbFBhSWU2?=
 =?utf-8?B?SGFZS1Z5ZlFZOU1jenBXdlE3cHZmWXM3ZGtQbVAyZzNGSUo1bUZZUGVFcEJX?=
 =?utf-8?B?ZjZGWFdXTE54ZHhHTGlOMGJMb0duL0VnVjNES01rVFBnd2lUTm9wb2YxSlNE?=
 =?utf-8?B?NHJhQ05WWm9MV0owN1V2aHFjbnpGWXliN005cHV4QWJZcnNac1VBaVpKZGFk?=
 =?utf-8?B?VFBkcWcyclgvRkZUd2RReUFBNlN2bzBBZjZuNHYzN2kwcjhkS3hUcjJNa0hQ?=
 =?utf-8?B?Tmh1UTBNdzhJZlcxaW82L3lNTjByc2pZUWprT3YvMGZWclhTTzkzTlJWVVhZ?=
 =?utf-8?B?bjZYUEk5NTUxcU8rT05EQ0F2TEhySUtwQXZ6dDE3YjlvbHMvdlZFYW1obTZp?=
 =?utf-8?B?VUlaVytocnpIa0YySjdxNitzSXNUcitIVGMvK2E5OFMzdklWSURTUzExTzdK?=
 =?utf-8?B?cTRQU2FnZTBVMUFqclJQYW54Q2NSdmp3M0hkS2wxdjJTMmlBNHQ3TnJoOFRh?=
 =?utf-8?B?ZmgzckFwNVNraEw2cnhFNEZXVFBONWZuUzNxc2pOK0dackJjYURkTUJ5Y0ta?=
 =?utf-8?B?ZnV1dzJZa28rK1ByQmEvaTRzZUpxSE1DQXlySktKRFhJT0ovdkVEOVBJV0tC?=
 =?utf-8?B?S09xLzBmeGpFdlVaWU9ESFBRc2FVSWxjT3pFU3pnM2NrNzJSWDkvT1lUVWoz?=
 =?utf-8?B?Qlh2U3JiZGYrY1IxMmpsOVd2Tzk0VTNsdkxUSTFjd3c4YXB6ZStOZmRpamhr?=
 =?utf-8?B?MTE1TGE5VEp2UisxSk1vWTBjSjhBMWRDLzMzWDNKV1dOYkx5bGdFNmUrRGQ3?=
 =?utf-8?B?L3c4Ym84Tjk0dUdqZi9UaWdCb0pIOC9mRTdmbmpab0lNZ0FIV010djh4K3dT?=
 =?utf-8?B?ZWJSK0hjT1RlU0ltTkpuSG1ZKzFqOGp4RUFpcUpMUlROYzNEb3VjUXBrZjlv?=
 =?utf-8?B?cnZXWkxBSXVCQklLWndTWVFtQnp5TGk3Q1BJSVN6MktPVGsvL2VVcVpNWEhI?=
 =?utf-8?B?b25Na0diOVp3Y2h0TWoweGl4RGFhUzZ2UE4wajMxdnVtbkZFdVpCa2pVWE1J?=
 =?utf-8?B?S05oVWYzakx4TFVyWFZ6Mjg1WW9Cc1FTLytlbjdabTZQdURqd1F5Z3hlTTc0?=
 =?utf-8?Q?faVrYpEZF7dg3Q7d+y?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6f27b01e-7937-42e0-9b6e-08df5508becf
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 08:53:36.0417
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 95/ysmMmtxcGYOlur3hBhXMEGkpA2Kt0lt2Ryz6kRda0iMoQ5FFZmdf7Pbxgdj/3fNuzkeHJooBEhdFhZg9ppg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB5655

On Thu, Dec 03, 2026 at 07:01:41PM +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 1 · Medium: 1 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [High] The new walk over every path of a multipath route in
>   __ip6_rt_update_pmtu() (net/ipv6/route.c) still sits behind the…
> - [Medium] rt6_nh_update_pmtu() adds a check-then-write on exception
>   routes that holds no lock.

It's up to the author to reply to AI review (just like any other
review).

> 
> --
> 
> ipv6: Cache pmtu for all paths of a multipath route
> 
> When a Packet Too Big is received, __ip6_rt_update_pmtu() now walks
> every path of a multipath route. This covers both legacy siblings and
> nexthop objects. On each path it updates an existing exception in place,
> or creates one if the reported MTU is lower than that path's MTU,
> following what IPv4 does since commit 7d3f3b4367f3.
> 
> Link: https://lore.kernel.org/netdev/ad29493c-9e48-4a94-b327-e47af3a9d137@kernel.org/
> 
> > diff --git a/net/ipv6/route.c b/net/ipv6/route.c
> > index df843178e5ecc..cd3672287afed 100644
> > --- a/net/ipv6/route.c
> > +++ b/net/ipv6/route.c
> > @@ -2917,12 +2917,63 @@ static bool rt6_cache_allowed_for_pmtu(const struct rt6_info *rt)
> 
> [ ... ]
> 
> > +static int rt6_nh_update_pmtu(struct fib6_nh *nh, void *_arg)
> > +{
> > +	struct rt6_pmtu_arg *arg = _arg;
> > +	struct fib6_result *res = &arg->res;
> > +	struct rt6_info *rt;
> > +
> > +	res->nh = nh;
> > +	rt = rt6_find_cached_rt(res, arg->daddr, arg->saddr);
> > +	if (rt) {
> > +		/* Keep any gateway learned from a redirect. */
> > +		if (arg->mtu < dst6_mtu(&rt->dst)) {
> > +			rt6_do_update_pmtu(rt, arg->mtu);
> 
> [Severity: Medium]
> Can this in-place update race with a device MTU decrease?

Yes. It's unlikely, pre-existing and consistent with IPv4.

[...]

> [Severity: High]
> Does this early return still block the per-path walk in the case the
> commit message describes?

Yes. Addressed in my feedback. It should be stated explicitly in the
commit message.
