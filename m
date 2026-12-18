Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.191.76
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797630291;
	b=T9d1lHLOz8tcgHOt8cO8wIm0HgtZNg/c3xcNj2vBeTW/VEulxnCC57p8Z8OSzZ5CBw3b
	 vy8DQfpz4InOG8HozJV+F5v9OPOTGj6rHbjtMuVr8v3lHZRi34Eg05SZg7BQNmxn/RKvs
	 MC5gFYOloeWkUmvbW/+Z71xT9GCja+LFCyFzd4RO9jDws6DndIhBEcYv2KjCdgj4zhXdo
	 fmR4npfzpBG/S6M+5v1COvs/tnztcZZuynMOXrehX66k+xA/vqn6Ml3x4lvmo72HoSDWG
	 MO1kcFTgueTRkRyvfdtc/zRJboFWyR0OlUTlR+qknqbUL5BHwN6i/xxUcxKO00zInAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630291;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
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
	bh=m4HTFdz07ECDStKy54pjNjAYo39gHDTDQiYiew0lvpI=;
	b=I7TyBEk/bcm5jl7Rs0gUbBh7IyRNYhJ5oTyYbGNQ2sz7umixEFThO1xCemKtegKwkpsP
	 UY7rOlTK4xlz0VjL+zDB0EQzX3KugJtWVRzcAlaiDsbGHPrMg0Q7qfTLFLdfiv2NSZjU1
	 tFyo8e9OQz2cMNX/bPOv6H4bloLAhd+mAKtaHNLzbvJsqEwZ+qMm/P0ph6/WKYd/+JS9w
	 IvBK6Ss1h2drepl8McSQYmEqeld3WGjRsLuOYhMaN41y/oUMRFrhxuoR2HdmgUVewe4Y9
	 k+yXQhZ4n/nn8cjgwUV4oxgDqL5DAZ6Y6pmpI3zp2KHWUvtVHvY4n2xHziHadxX5lHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=Y9qXmDXd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.191.76
Received: from YQZPR01CU011.outbound.protection.outlook.com (mail-canadaeastazon11020076.outbound.protection.outlook.com [52.101.191.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FC80606A32E;
	Fri, 18 Dec 2026 21:44:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FC80606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=Y9qXmDXd
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=biHPY1W6JzqSsuBOcIUcjQZSzPIBosppont6tCg2RjCUb8chgxJo3Og6+aqR+tFK12oQsZ2I1uOisG+3xlv5N40CwWnh4Ty5R8ag48DA5e1MR83g/tTEg23CW/bTZKLIYyOnaU2p1TJcOfPUW+/gvxY3TVeV5nC9Yvo/rFmxlZsmu/sqdvrA1nEyhk6RJFiOwhmic5k9hByfxmPsM80+HkrbOClvNOr4NjHUNsQul57fKXHmK27rnHcHhg3Gs0SlGmsprTQEF0vZkyJsz1QrcqsXsFUQfD907jYDTsASjrO2ZKgue2MyCJzY/3U5dVo+vgCFgEmOolYnQlvQJRW0Mg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=m4HTFdz07ECDStKy54pjNjAYo39gHDTDQiYiew0lvpI=;
 b=Sh1ZBF1ESwbIlcELCtej8Y2m2TYey4oXfl2TElOLIWnHMCvVj/S5CVmFHsJ27u9DhoxfvSIazpIMQL2qoCDbMLL4IPXKJKPkEKPCH9jo+28jvgjhicXQyJvy1OaCpmWYg09tAUeFrYjnhrPyLwRoStb8wmuVnhQ0jNm8P8dKFBXDK+pGMFnjiIhyR514U3Wi88z9nDsRlEqL4u+unPfFNxqJXzCAfpFLGodgM4omCJQ3DTIIX0tuwwneKxRKN2prW4QGzO4cK6VXMLdh4X4mDVHTHyTL7bUhbY535a7I7KUnsNV91HmqVI3Jpyj4IwSSu1s9zHWLi8EOHjfwnu1mGw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=efficios.com; dmarc=pass action=none header.from=efficios.com;
 dkim=pass header.d=efficios.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=m4HTFdz07ECDStKy54pjNjAYo39gHDTDQiYiew0lvpI=;
 b=Y9qXmDXdr+9YeMH0FbIVtKroN87OBIs+9T7a/FWgGaQeFwEUIwE5wWWwLoqcpxHJEwbOxGmqAx5t5tH4RY4cfGxb/HYpGeIssG5PuJeJWnpoCwpGHUnUkaTt75kltnduT9V0a1TWkj51vWlr0T+cgWN3YGdgeki39KF41W8mtv24pxBbqwJP04uyOguQM3K18H2NWl9oBqs3Mfv9smtYWjf/xnHZFpEV2AHTK+JLGeCqQS9aLLmEqvyySLWZV14JNNN/M1GzgOCyMZSIIxCyAdZTj/LhGP2+q9XQq6iV7kvfG543heLzUl0pKpg7QgRYRuDXGGtNpg7VMEg1sUqRLg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=efficios.com;
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10) by YQ1PR01MB751192.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c00:111::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Fri, 18 Dec
 2026 21:44:46 +0000
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc]) by YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc%6]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 21:44:46 +0000
Message-ID: <1166c749-0420-4869-974d-31c1a3265735@efficios.com>
Date: Fri, 18 Dec 2026 16:44:45 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 5/8] selftests/futex: Test priority inheritance on PI
 futexes
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: peterz@infradead.org, tglx@kernel.org, mingo@redhat.com, will@kernel.org,
 boqun@kernel.org, longman@redhat.com, rostedt@goodmis.org,
 clrkwllms@kernel.org, dvhart@infradead.org, dave@stgolabs.net,
 andrealmeid@igalia.com, shuah@kernel.org, juri.lelli@redhat.com,
 linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev,
 linux-kselftest@vger.kernel.org
References: <20261217184253.949709-1-mathieu.desnoyers@efficios.com>
 <20261217184253.949709-6-mathieu.desnoyers@efficios.com>
 <20261218152028.Jp2ziiWo@linutronix.de>
Content-Language: en-US
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
In-Reply-To: <20261218152028.Jp2ziiWo@linutronix.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YT4PR01CA0388.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:108::29) To YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: YT6PR01MB491026:EE_|YQ1PR01MB751192:EE_
X-MS-Office365-Filtering-Correlation-Id: b89c7449-ac1a-4af1-891c-08df5d502238
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|22082099003|18002099003|261026121527099003|10067099003|261022105027099003|261022075727099003|261021121427099003|261021135927099003|261009223027099003|261102123227099003|261026140227099003|261028144727099003|6133799003|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	/QO/Rnuvl2sRD7ZD9i2lWAo/7T4kSOKgPOOTTLflLzwzVWMYjlrO8p2UPXXBwmCpTbWasPvCu/4o1xCJFEgcceTTSGvLzhbmXXiOEc2+exJ1suFWetZ/K8WObXZ/ZLK0I8XFfKbcbrkPrp4hwOlJ6bhADwwtJRRq38jdC2eyWb3xfKMGUkzCL68SiYx0j9bTQG0riTXqhxbjICEKBCn3gQVpKgZWYBboVowgxe5a+9EP0wvN0qXf78zKz4WquK4Xnk3SGw3HwRJnPiAf65nT5L8WxjEvnfiUEGJnT3lTm8gjx4kvnHwVT9NJtJkIUm0a51mMh3X8B+lnxKEnVzqSyqtE1po5t3y7WOTqyUHAvSpggCcSUMNUX9/Jg98PgkaJRknWBVM1jxixnk2fTD80q6ZLluOgw7X3b3FeyiYxZvZcTGKYpyFHQPdng367OeZwdFKWZ9l4VKObPZNaSVjX3kUUcCXFFMGo7lrwVEOVlkLYNmLnR6VIrssPJuoXITeGOx/dPQ7O0drNTUKvoA+skOoVwR+miCBUMduY6oIP4g6KylzlqT9Yr+N09Tv+wC/3IFqX+6U2cuXystnU8sCfh2RLcq66xjFXFEWbPD3d1go=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(22082099003)(18002099003)(261026121527099003)(10067099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021135927099003)(261009223027099003)(261102123227099003)(261026140227099003)(261028144727099003)(6133799003)(4143699003)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?a01NYVFDcy9CK2NUKzBSRmJPckVoZlJuK3lHUnd5aGZZMDZvZ3ZOeGw2RzFO?=
 =?utf-8?B?dEV0MkdWVFN4QkJjTS8vSS9NcndJc0s4WXo4RFR4UUMyY2J2UUdTaWU2UG1w?=
 =?utf-8?B?NnJ5NTdpS29TV2dFK1ppajNtdzJqNzAzQ1IzL24vNVlvcGdjZHJzcXlKWWpn?=
 =?utf-8?B?bjdtMU16KzViRGUwODdzUjFxUXBORng1ejQvMXNSS1JFNXo5TldtRCtvQXZu?=
 =?utf-8?B?Y2tDREtNelBpWm5yeUFJS1h1RlFYOU1SQlE5aUZaQmdVbmZlKzJPZnBaV0hp?=
 =?utf-8?B?MzFYUjczYVhHcHc2WFRUSGZCMzc3WDF2enJ1Z1cvcllzdS9hYWExMTF3anN5?=
 =?utf-8?B?LzVId3lUcWN0MjRMVHhWWWpkSzRZTlVhMnlGNUdYU0czZ0J1ejI5azVVMWtF?=
 =?utf-8?B?ZTFwWXl2Y2pzNDBYUlRraGhYTmEzdnRLVzQ3cWVYUlFLSEhENnV1cDhYL3JB?=
 =?utf-8?B?OFk2a0VGejlhT1Y3MXJvMHc3SlJRWVMrYWFscXY4eTBqVmVUWmROVEhqMnVm?=
 =?utf-8?B?QnF0N3ZDU2NsSWhvNldWU2NwMjVNMFp2N1l0SENOcEoyZnhGV1N6MkRyQjB0?=
 =?utf-8?B?UVBiL1ZoUWJSZEM1Qm1BZmR6NWt1bzRGVDl5QWJMWk1HdG1xaDA5aFBsbzVi?=
 =?utf-8?B?TGE1UG9pU2dEbkFib0wrR09pcUtUZXpZRENsK1VhQktZOFNyS2MvYmNVS2dJ?=
 =?utf-8?B?eFR3T3lQUDFiOGwxM2JLUVVTOEV1NUVLRnluekhLT21VYmp6VkV6MnArb1hJ?=
 =?utf-8?B?UnhJQzNpUWlhYTVVVXJHWXZ1VG9TNmo5akIvU0NOUytMZzRJay9GRnlaUUlN?=
 =?utf-8?B?SVVUNk1oalFJR1UrYWdRbFprWFc3SHlLRmVMUXV0VDVId0NaNkc3Q25lc0h3?=
 =?utf-8?B?bm5iS1E0V05nOFJpVVR2T1VaT2JxRWtVeTl5TUlKeHFncmVBZ2hvVU15YndL?=
 =?utf-8?B?NUQ1MFRFRUFNMnBsNmduRUdoWHlNQjkzMGkzZUpRRVJESmk4NzJUSjdkV1Vp?=
 =?utf-8?B?bFM4aGZ6R0dmLzVlbHpDSVpTVGs4cThLd2xXZFlxTCtkWFNiU3kybVRlZHZT?=
 =?utf-8?B?T25oRll1WXA4dS9iM1N5eUJXZjc1LytTTm53UlBPTHlTdFVTQVJXamtOTnpx?=
 =?utf-8?B?YnNoQUQxUXBjeWJEMG5VWlpmTEZNeEs0SzloVlBub0FHRE0xQlhmdzRqNnh5?=
 =?utf-8?B?K29ZbUdLR1hDbFJDN2Z3ZmhnbXNZMTl2NjF1MytNNzVHTXdUQVZ6KzFLYTlr?=
 =?utf-8?B?YzRWRytWTkJHSEFTWTNtSjZwQm5waDJzdzFBMVhLV2pFMjY3S1V3WVgyY0tU?=
 =?utf-8?B?Q0tvODJUTmtKeG5xdUw0T1ZtVE13VDZIaFZxY3JpSHlVNmhIMGFrZWFKU1VX?=
 =?utf-8?B?STdPU0p3cWpsWklacnB4Y0RUWnkyVmtjNjdrYVpDaFhFNFArNkdzMnk3dG0v?=
 =?utf-8?B?dW5CWHcvVE5ISW9PTk9qWTJDNGVyTi9zRXdrTFJkbjVWdExVc2F2RzBIQzh0?=
 =?utf-8?B?aFVXOGhiSXkzV2VsamR1T1RxRDR2UTUwbnorTHVaOVZMMDE3cEJ1MHlBeUF5?=
 =?utf-8?B?Mk1TbFVLaUZyb2Yzak1LVnZta2xlbzgvMThhRlFqc1FTVGVFQmxlZmR2MWlm?=
 =?utf-8?B?dnFXVFpzVW9tQXVRZjRoQUF4bVltem5TNFo5OXNOblVhaTlVRmZWRjhRL1FU?=
 =?utf-8?B?VXRBU0YycWx0MTVaa25BaDQxcUoxTWUxaWRTUHc5eW5mSll0OE53Yk9JKzQx?=
 =?utf-8?B?Ukl3Tk5FSk9OODlNNzhINldYNVBSWkozekQyeEVacytySGVDK0RRN29iRHdZ?=
 =?utf-8?B?WHRsNEpzTFZwZUVHWlpjVzZIcElRMVBQY3l6dnJTK0VHaVhSVzJIbG1JTi9i?=
 =?utf-8?B?bS9USE1tK3FpcXEvRDBaOHlUWFEzbzFHVkNzZ3NMTU1lZGMyTG9VZVg5MEE0?=
 =?utf-8?B?cHN2L0N5QzdycUJ3TnJNUGFoVHF2TVhHRGM1TE5EWTJuQ3J3Z3h0c2RiaENC?=
 =?utf-8?B?Y2UyVE1ENDlvQ0xrK3Bxb2l6cjZxTHZTYzhUZGlqT1ZXdkluS2xiTWxtN2JQ?=
 =?utf-8?B?YWZhQS9CN09JbDlLYUZmays0M0NEQ1hsYnl6ekpNL1RUMGwxUVpyeDdYQjR2?=
 =?utf-8?B?ei9Xb0ZhM3BnMVBhc2NMS0k0UWYvd0FoVnFSL1BtZFB2Nm9ZZkRCL3hBV0ww?=
 =?utf-8?B?VzR3VnN0VUQ0S0FnSnBoTy9LbnFaNHNLck5rTHVLTDBXTTR5L0xRTW1lT096?=
 =?utf-8?B?WmIvc1piNUx1c085Szh0S2dFNjAzTWtPUTJlcDZrQ1pwYXY0R2NiZTZHbUdX?=
 =?utf-8?B?RkJaMzVjUzBRWGpHM3EzZEtnbkdHYXV1OVlFNk1lTnd2R0RUMWNySithcW05?=
 =?utf-8?Q?lunLgttZNg0qQmJs=3D?=
X-OriginatorOrg: efficios.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b89c7449-ac1a-4af1-891c-08df5d502238
X-MS-Exchange-CrossTenant-AuthSource: YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 21:44:46.3505
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f278736-4ab6-415c-957e-1f55336bd31e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GA6nXtPMwGVqJDkRY4OZHvVPC/ZC/REaRgs9TW3Yp9NJrQRA5NmD78eXgNJgonVmWdkDGmdMZCMFZFizsMvtTBSNU/JXs40DKTgq3RWhAJE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YQ1PR01MB751192

On 2026-12-18 10:20, Sebastian Andrzej Siewior wrote:
> On 2026-12-17 13:42:48 [-0500], Mathieu Desnoyers wrote:
>> +/* Return false if the kernel has no PI futexes (CONFIG_FUTEX_PI=n). */
>> +static bool pi_supported(void)
[...]
> I don't think you get a kernel without FUTEX_PI these days. It _was_
> possible in the past due to lack of cmpxchg() but this is no longer the
> case.
> You can disable SYS_FUTEX (with EXPERT) entirely but then not only
> FUTEX_PI is missing but all of FUTEX. I don't see how you can disable
> RT_MUTEX only which would disable on FUTEX_PI.

Thanks for the explanation. The next version will drop
pi_supported() and the skips that use it, here and in 8/8.
The diff below is over this patch.

--- a/tools/testing/selftests/futex/functional/futex_lock_pi_inherit.c
+++ b/tools/testing/selftests/futex/functional/futex_lock_pi_inherit.c
@@ -18,7 +18,6 @@
  * SCHED_OTHER, and -1 - n for SCHED_FIFO n.
  *
  * Requirements:
- * - PI futexes (CONFIG_FUTEX_PI): each test skips without them;
  * - the priority tests need CAP_SYS_NICE for SCHED_FIFO, and skip
  *   without it;
  * - the depth test starts max_lock_depth + 2 threads, 1026 by default;
@@ -163,17 +162,6 @@
 	return true;
 }
 
-/* Return false if the kernel has no PI futexes (CONFIG_FUTEX_PI=n). */
-static bool pi_supported(void)
-{
-	futex_t f = FUTEX_INITIALIZER;
-
-	if (futex_lock_pi(&f, NULL, 0, FUTEX_PRIVATE_FLAG))
-		return errno != ENOSYS;
-	futex_unlock_pi(&f, FUTEX_PRIVATE_FLAG);
-	return true;
-}
-
 /*
  * A test thread. It takes the locks in @hold, then blocks on @wait. Without
  * @wait, it sleeps until release_all(). A @timeout_ns other than 0 limits
@@ -330,8 +318,6 @@
 	futex_t l = FUTEX_INITIALIZER;
 	struct pi_thread o, w;
 
-	if (!pi_supported())
-		SKIP(return, "PI futexes not supported");
 	if (!can_fifo())
 		SKIP(return, "SCHED_FIFO not permitted: %s", strerror(errno));
 	release_word = 0;
@@ -353,8 +339,6 @@
 	futex_t l = FUTEX_INITIALIZER;
 	struct pi_thread o, w;
 
-	if (!pi_supported())
-		SKIP(return, "PI futexes not supported");
 	if (!can_fifo())
 		SKIP(return, "SCHED_FIFO not permitted: %s", strerror(errno));
 	release_word = 0;
@@ -397,8 +381,6 @@
 	futex_t l1 = FUTEX_INITIALIZER, l2 = FUTEX_INITIALIZER;
 	struct pi_thread o, w1, w2, w3;
 
-	if (!pi_supported())
-		SKIP(return, "PI futexes not supported");
 	if (!can_fifo())
 		SKIP(return, "SCHED_FIFO not permitted: %s", strerror(errno));
 	release_word = 0;
@@ -505,8 +487,6 @@
 
 TEST(chain_timeout)
 {
-	if (!pi_supported())
-		SKIP(return, "PI futexes not supported");
 	if (!can_fifo())
 		SKIP(return, "SCHED_FIFO not permitted: %s", strerror(errno));
 	chain(_metadata, true);
@@ -514,8 +494,6 @@
 
 TEST(chain_priority_change_and_signal)
 {
-	if (!pi_supported())
-		SKIP(return, "PI futexes not supported");
 	if (!can_fifo())
 		SKIP(return, "SCHED_FIFO not permitted: %s", strerror(errno));
 	chain(_metadata, false);
@@ -530,8 +508,6 @@
 
 	struct timespec ts;
 
-	if (!pi_supported())
-		SKIP(return, "PI futexes not supported");
 	release_word = 0;
 	pi_thread_init(&a, &l1, NULL, &l2, 0, 2 * NSEC_PER_SEC);
 	ASSERT_EQ(futex_lock_pi(&l2, NULL, 0, FUTEX_PRIVATE_FLAG), 0);
@@ -570,8 +546,6 @@
 	ssize_t len;
 	int fd;
 
-	if (!pi_supported())
-		SKIP(return, "PI futexes not supported");
 	fd = open("/proc/sys/kernel/max_lock_depth", O_RDONLY);
 	len = fd < 0 ? -1 : read(fd, buf, sizeof(buf) - 1);
 	if (fd >= 0)
@@ -728,8 +702,6 @@
 	int cpu[2], i, ret;
 	pthread_t o;
 
-	if (!pi_supported())
-		SKIP(return, "PI futexes not supported");
 	if (!pick_cpus(cpu, 2))
 		SKIP(return, "two CPUs needed");
 	ASSERT_EQ(pin(cpu[1]), 0);
@@ -813,8 +785,6 @@
 	bool blocked = true;
 	pthread_t o, w;
 
-	if (!pi_supported())
-		SKIP(return, "PI futexes not supported");
 	if (!pick_cpus(cpu, 3))
 		SKIP(return, "three CPUs needed");
 	ASSERT_EQ(sigaction(SIGUSR1, &sa, NULL), 0);

Thanks,

Mathieu

-- 
Mathieu Desnoyers
EfficiOS Inc.
https://www.efficios.com
