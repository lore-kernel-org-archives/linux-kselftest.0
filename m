Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.192.100
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797630233;
	b=4jzCGFHImGbSofDGtpT4k0ucDvkMQLU2j9lj0YdMBcIzdMudD/s256jJKWr2QiMq4CrH
	 JE09v6BIoGLSR4xt2e7STQD0Er3jxIiIeliwZ8l2J67H8NFZonmYEo7sL7wHIxngRcBPA
	 Nd9KOMpgXtucM1cKz3EuKgFQdjC8eZ+eD3WpH1dHV5eViu669qYiqFb0HDfK82oQ4CSpm
	 E+/GzATiaLNp3DYi9z2ECSuFshVYaklyvhBCaCQjIzWEgMQXO+EE8wbqmcCuh6V2Ptqaz
	 2TEjdA/r+H7sLERzLB+Nn28Q+F+/ly3wzQ2F3EJIDTkx5WoeekMspJyedgyuMan4gTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630233;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=hCP0I35ZIp2e73mn8k/WBaLfIWowJnZE0EWkt78jUok=;
	b=YYWLyQmHeXXCmVqiXX5e17dw9JdgV2x3xcSnzXmWt/XRzupHdRPU+xI7ak+IVKkMVQ88
	 IKzaYrz5pFKZPXPXMka+ewhKXvRwrQQgjpIodLB72RgUlzE07BALVCe5vK61cfDaZv/ok
	 34rPuAHizg9CnJHWIpCPDFa7ccaIKGzdYNQVk8kK1YJC47DzDLo2eQQqWIpA0znE9le6F
	 T1B/04gCwZb4KpzKV8eg+yKsE4z6GvG0HZp0e6X92uBUPFSMraejfGeFgc3vEFOePTbT/
	 LSflEIPL7CB1iVFwo5q2TlclLFPupQakQNfdUrCgKcV54M7Rcp4nypHLAhbgnnrIIJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=RtLV4ov5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.192.100
Received: from YT5PR01CU002.outbound.protection.outlook.com (mail-canadacentralazon11021100.outbound.protection.outlook.com [40.107.192.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6151E606A32D;
	Fri, 18 Dec 2026 21:43:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6151E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=RtLV4ov5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mfquMHw0cfzIkdUa1+8rUraW+p/gtohHNd1+3ajxfNX2kBYompE8waiJ9k6+guk4yN0AjNYOI7T8nVARng/0YrdSIwj50pvskcdnoSY8SIv1fTG5O1AzkKdoApj9yuS/KujwwGXoEX5v9seP8pHjJx0g3Kh4YNnZl4RuPWoYHSlcGoAoHseDSzAYgmu/b5XruGBF61yyBpjo3965fuUNWIaBqngBiHnmyTZ/1c8UtGWyz+4gNEKAt3jKLxbmjbockR0n9Kc0BQZWoR403iROZDLhEKh3MAiBuCgIGOysMSUWkwPotHP1S3+bG7xKeoJnN9dG8cDGcFZuYpmCkpZSvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hCP0I35ZIp2e73mn8k/WBaLfIWowJnZE0EWkt78jUok=;
 b=DnKq+N4zQrgauIj6FVHLLUZv3hPbrnhajbR6rO5yt15u652H8BXuyMPtQisXL8skf1Hoe7VHbFXpqZHcllOT+FWd8ZSkBkLzsRCPIeaNrW+d+tsE83D8DyhZF4KLIJYl7PZasIZ0QEQvA4/htsVGDmGf2K1vJeKYiIDvTjMTBsJ1kPZTnVQ34+ES+MWbe27UAtMSQm7WIPz5vIU4M1oowpviBtiJluvXhcaBbMYQi65tRoVOqNzkFQe4JUle/lTX7E3OKtHJllGw8aggKtj+RKFyoCtWVfxwiFU6bBE/FmYpsHjlCGEmr6t3jN/ssomjK6pPhRhtMGONMIZFKKk5VA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=efficios.com; dmarc=pass action=none header.from=efficios.com;
 dkim=pass header.d=efficios.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hCP0I35ZIp2e73mn8k/WBaLfIWowJnZE0EWkt78jUok=;
 b=RtLV4ov5QaJf7bOxjMnllOllKKN3qfCaBaRER0ZFlZMptolxdClW/q+S4dXWfj1n4qi0//ZweiaEmcPzYZIoViSdKv8WU4AdXcImhCcFpJjZFZ6dgfXr9EWD/xtucLMWn8ORXu8x30x9K9zRdwoC1UYPPBQKwr/VUUjZ9P0rOHFyHMl90GwhjGMzNG8ZMfKo9+CjKPKA7ojoj9oDUboB8fjXxbrCi5nFKyxlCG243aGkfSqCtIulqW5udUvE8c6jOrYcEaH6ndsNrPPtjTRSvVbBVQven4OdOcL6rn6CDOvGrNh/W43rKTiE8IT/4sHmvlyKPfYtxVoNiJXWZB/yUw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=efficios.com;
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10) by YT2PR01MB8150.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:b1::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 21:43:47 +0000
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc]) by YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc%6]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 21:43:47 +0000
Message-ID: <d0743337-1839-49d3-a536-9cfeb271a91a@efficios.com>
Date: Fri, 18 Dec 2026 16:43:46 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/8] locking/rtmutex: Stop spinning on the owner when
 the waiter is woken
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: peterz@infradead.org, tglx@kernel.org, mingo@redhat.com, will@kernel.org,
 boqun@kernel.org, longman@redhat.com, rostedt@goodmis.org,
 clrkwllms@kernel.org, dvhart@infradead.org, dave@stgolabs.net,
 andrealmeid@igalia.com, shuah@kernel.org, juri.lelli@redhat.com,
 linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev,
 linux-kselftest@vger.kernel.org
References: <20261217184253.949709-1-mathieu.desnoyers@efficios.com>
 <20261217184253.949709-2-mathieu.desnoyers@efficios.com>
 <20261218150249.jBh7NvQt@linutronix.de>
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Content-Language: en-US
In-Reply-To: <20261218150249.jBh7NvQt@linutronix.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YT4PR01CA0391.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:108::9) To YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10)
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
X-MS-TrafficTypeDiagnostic: YT6PR01MB491026:EE_|YT2PR01MB8150:EE_
X-MS-Office365-Filtering-Correlation-Id: 167d5d8a-c9a9-4aba-672e-08df5d4ffeeb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|18002099003|22082099003|10067099003|261102123227099003|261021121427099003|261028144727099003|261026140227099003|261022105027099003|261009223027099003|4143699003|56012099006|5023799004;
X-Microsoft-Antispam-Message-Info:
	uhq7Ey20DY/oF4XyQauzgAYmUG8c4qIsQwkg4hIajlACDFrA5ehHRtHcHzQ2AdVNDaZPfMkJtXdFOGunq9VSvoU91paPx9j4JpLq6lYpDU1YXhRkJyraR7HFDZkwotbqznjY9hGcwyR6TLNfN6y7LcRxMTayXvy/HvdadvQhnaIqxWtFXcwQZYjCzrRirecJ0q/H8NWx4ZffiziWSFxe9A4pAQdtiTyTwL9agLbmLGvRjqTo7LNF+D3utLWXQiMaYuMbt1wNewSC7l+fmmfKFdLx2SmdgERO7ZTfjfn6xFuBCjmX/XU4llj56w0byAZBAbedp2Gf+sZdpUTUQCKT355I8f58TqeSrzqpJ+iG8umPKLydH1j1p0zsnH82+YN8JGm93MkP3gZngkXmZIFaq0spzrJa7enTVQ6i5faA++UjiiBSJQvvdY2hucCE1mF9Mk88JXPV5T78UW+sosy5Ur96NAEds/i9KyXmh9cDto/KdWw/qe3u233NZwu79xtoNtZORACaYu3J00wVhlUXxlZfZWgubeXhjYxjxiImZPHsHr8b2gd6xncNBrCVDmd0dPwhFyo8czgKBXp9IP1LFwhxG9T83/pkyFgoKn5eq28=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(18002099003)(22082099003)(10067099003)(261102123227099003)(261021121427099003)(261028144727099003)(261026140227099003)(261022105027099003)(261009223027099003)(4143699003)(56012099006)(5023799004);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?L0hxVTMzaDFIbE1IZEhkZERYT1JneGduNzA1UW05amZLRXRZTkNvS05qT2l1?=
 =?utf-8?B?WWRTaFFmNThMRklXRGJubTBtNEx0OW5PaU9SdVdSYUd6NGx4Vm1DUHV6SjYx?=
 =?utf-8?B?Sy92QU9hekRvQjNTWEdVVFdYTEg1YUtRSEZEbjBIaTdNbUFkaVZCbXNqVkxi?=
 =?utf-8?B?UzloM1cxcG42SzVCYUZNaHRyMmZFS2Y4emdDdXl2bGxuSVBhT1ZIblhSeklS?=
 =?utf-8?B?VkJUVEsva2JMVjhYSGhBQUVkZXNxd1llaE45U3B2OUQxMzBUUkVWdGJwcUxG?=
 =?utf-8?B?VzYzbXZVZGtaQzUvQzkreW5VNG5aa1VSNDFwNjk0NjU1OEtqMVFtOW1jeEFv?=
 =?utf-8?B?SnJ5SjJPOGFXYi9IY0w0NlRta1g3Q0ZtQXk0MFZpRDdtMitNSng0bjdxV1ZJ?=
 =?utf-8?B?ekRqaURmWWZzcG1kZ2JUOEFtZTNJMW85aEVUb3ZvR2lIY3hIVVZqVWhibThI?=
 =?utf-8?B?TkNPMUxzQ1VZZGtyTUV1aDZKYmQrNzdmUzJ6NitJTWw5MVhIU2FaRnRFaDdk?=
 =?utf-8?B?ZldFdEFJTVd3dUVQNURsRUovMUZUQ21UTEhDSmh6QmdQZzR4SjFDcFN6YzBH?=
 =?utf-8?B?T0xlK0xIa2Q4Y3JNbEprZGp0NWFHSThDVGxHUnM2dzFzS1pYQ1F2V0RWNEhH?=
 =?utf-8?B?RXI0ODZhMFE4aDBrd2k4RHVTbHF1NkRaWmZEdHQ2NGsxem11RDVxc0hOQXZ2?=
 =?utf-8?B?MFA4REhMcDhqVlRxeHNIN3BlNW1zWGp3MkFHWm8zYTdlUEpTSnZSamMvZlY2?=
 =?utf-8?B?TEVhVnZZSEhpczR3aTZaNFhzeTVZMSsyZEtlaHBpL29jV050THBtbVJad3pY?=
 =?utf-8?B?YXhyQjBLbldNNjlrbmwrZGpJYzRPYWUydHFhR2ptOVU4REhrSFU5bzExcnlO?=
 =?utf-8?B?a25IcWdpVUh3bUdFc21ueVBGT3RIRlFJV0dsTkFFRlJtRVVlWkFTSGRybmlR?=
 =?utf-8?B?TFVyMTNJbnE1cUNseXlwM2Vad3dUT0EyUnBSZ1hoMWdEK3l6TnBiUGxVSGdP?=
 =?utf-8?B?eWJ3eHFuM0ZtWFkyeU82d2F4VGZReWxsNys5QnFJMFRjcVpBUFNabFRLRWY0?=
 =?utf-8?B?bjFJalQ1QWFiUFVqaVFUZ2ZFNGRCVmpxRDR1R29CNkJIYUVJTjBpVTZVeGkr?=
 =?utf-8?B?a290MUFwV3pPNHVyZjNtK1lPckpVcUdSY21iY09SWXduQkNTYjM1b3cveVZZ?=
 =?utf-8?B?TEJMNFNHSlJ0VTJscHBrUXkvbThGNDNlV3g5TlF6QlNPeGljU29TN2svd1hX?=
 =?utf-8?B?L3JrKzkwUmxHK3d1U05KVm1DUUlGc0dtYmxuVGlpZ3ZNanI4WGhEYTZqUm1n?=
 =?utf-8?B?Y2dRaU9Gbm1aMEc4TzVBSlZBWEd6ZEdVY09DQXJ1NVdnQjZnUGJrOXhtNlBH?=
 =?utf-8?B?c0t4Y2x1a1ArUmZQNjR6Y2dIcXlUQzVkaGZyQnNaQlhQWC9qZ3VmbjJNTGxF?=
 =?utf-8?B?ZXlCbm9OWWFwYW85QWdISkFPWDQvN1FUZGZUMnJFUjJqeittckVKNzFWRGN3?=
 =?utf-8?B?NGpUZGVaS3hodEs3SUxvTFVMTGh1ZmRJNG9sS3hkQjdEN2NXWXNlMUZsRTVY?=
 =?utf-8?B?QnR5dUZtQ3R1VmN4UmFSWUpBdmt4L0grRlJiZWVZcGo0NCtFNmhwZ2pTVkNT?=
 =?utf-8?B?Yk9uSEtkbGF4Z2R6dDIvYkV3VnRmNThFQzNwRnlleG5LUUltcVlkWkE0T0x2?=
 =?utf-8?B?YWQ3U1Z3WDNBSlpuM25waDVOZ1d6WVAvenFyTWlzL3lCRlNRbXVvRmRyRFVJ?=
 =?utf-8?B?ZHQ0NlNiSUs0M21yVmxaRFFxaHRvRnphdFZwcmVXUk1hZmhPNVdtNmRJUjVa?=
 =?utf-8?B?ZFhUL2hGVEtNZkh3K2tPOVo4aDN4WWhQNFEvRHpGWld0N2hzOGN0dnMrclE2?=
 =?utf-8?B?QWY4T0tESXZNUHFZbytGdVA2UkRodVJnNWpYOGllUWFLSDh3blRFL2RQb254?=
 =?utf-8?B?MVQwZHREZTJ0TW1tRzdRZURPeTh6UWZkY2VCNHRUbHp5R1AzdU9VaFM3YndG?=
 =?utf-8?B?ekNwcmdLMmk2cEpaWThxNVdIZDZBeC8xZThhNzZONVVHWXdBSm1DN0k0MU1m?=
 =?utf-8?B?WVl3aWFnQ3NETHRZMWFKSHJtd200dldueUpsN2ZpdGJjSEVSV3Y2RjBJVkQ0?=
 =?utf-8?B?Y1Z1dkYvSkgvRitoK3ZWNjM2WWkvUXlJWThIUlJHV2d5eFZMTEVNQkZBY09E?=
 =?utf-8?B?Vi9nVXNTeDJUeUtpVCtzQ1EzUGtHVHVHRDhzajRUejR2dFc2OStJYlIrRnF5?=
 =?utf-8?B?UnRkZWlBU2ZVU1pXRXlUMlFpOUREL1haR0N2ZThiQ0MxYmV2czM2NnRYckgx?=
 =?utf-8?B?R3V6Ti9RWnBNSHczN1lscThyTmNCOStFSEoyQzNPa2lEcC9WOXN4MERJZzNL?=
 =?utf-8?Q?DDNirbYcakvjTKqs=3D?=
X-OriginatorOrg: efficios.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 167d5d8a-c9a9-4aba-672e-08df5d4ffeeb
X-MS-Exchange-CrossTenant-AuthSource: YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 21:43:47.1292
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f278736-4ab6-415c-957e-1f55336bd31e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +QWS5T4yD+xe+h1bKKEaNdM1MWhcHoAPlrAG7J9hbAsjRGn6i0K/Z3qh5+SIGXUNFiF1BVjW0I3DMw31oaPc6NetIPvWU9VkB7o2AarD5/k=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YT2PR01MB8150

On 2026-12-18 10:02, Sebastian Andrzej Siewior wrote:
> On 2026-12-17 13:42:44 [-0500], Mathieu Desnoyers wrote:
>> +            /* If became running, trylock again or abort (signal/
>> +             * timeout)
>> +             */
>
> If you are going to repost it, you could think about making it a single
> line or a proper multi line comment.

The next version will put your comment on a single line:

--- a/kernel/locking/rtmutex.c
+++ b/kernel/locking/rtmutex.c
@@ -1511,9 +1511,7 @@
                 * the rcu_read_lock() ensures the memory stays valid.
                 */
                barrier();
-               /* If became running, trylock again or abort (signal/
-                * timeout)
-                */
+               /* If became running, trylock again or abort (signal/timeout) */
                if (check_wakeup && task_is_running(current))
                        break;
                /*

Thanks,

Mathieu


-- 
Mathieu Desnoyers
EfficiOS Inc.
https://www.efficios.com
