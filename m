Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.191.116
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796997584;
	b=x3BvQmSs770Hotj1h5psmnqXNu6ONnGxL1/hd/JW/jPDjDqa8dqDx/gMd1Gbr54p3loD
	 Hptuoyb/KWoqHo2stPGf482o9syGqxmWc2dZ+kOJ1TgCwcp3ipkqzlHQpQ3om8w5R3SES
	 C3bD+rhK2ajjvLMmmh4V8hchq0kMhsHRB5O4nZVYGc89I277GzJtfZAu6xJqz0FdT5Wa/
	 Foy2pAfndz7mL/YOIHftTM6UKNt0/VJinQ159DLselxwgr0v/jxSdCr5qTwqAoIgvwfnw
	 RVwFDc9MjqqnlkAHV8AyPIE8C5Wfb+PJvlAalMg31aGrf0vn/PreSic+IPxiP8O4q/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997584;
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
	bh=mLOUrd5ukAUvT0bIx0SNhlOe0H3ehsWtKYd00rWYXB0=;
	b=ve4/wAnIrGMHQG4uerSf8eCPwYJF94P1t9KE5qa4Kl2E80P87HJJcPn0KROLasvKCKE9
	 RX87xSVMt3yRsLC3RnBgL+5o4CVnWNrcYriC1HGR/6JkpMcO5rpIOT/Mx8NCPz/f21ym8
	 wfZ/LS8hXaU0WiPjnukFgVpUFkZ8wWJj1euJm3IRJBRLTKpScLDDhDHeYl1vmv/cT+F3C
	 41fv07RBPoJTzmFgDOvYvzQAJ77vTakexc3fyDMenVkCt+YqD56EUFzg+ISfrJX6MsOb8
	 9SVGpIe9EvqNn4Ym0oM5qdWi6AZpZ0s7z4xJ6gOUrbHnVmofpLrNFi+Rao0CYvh1wBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=NPSSTAhU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.191.116
Received: from YQZPR01CU011.outbound.protection.outlook.com (mail-canadaeastazon11020116.outbound.protection.outlook.com [52.101.191.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3252606A31D;
	Fri, 11 Dec 2026 13:59:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3252606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=NPSSTAhU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cA6fahhWtHZ8ipZPqQ4ShyWNDlvt22qpw4ZAtij4nYBtKvbej3SC1/nwxIHeHjNB/3u6cAAHf4cMjB/x+/JtsPfMREZZm3EtDMSuXBteZzLyGFmkZvo9AWc+BUM2Pmn3+X50CVbc+J/TKDxB3tUGBtDQQ9cbrVm/vtjpbZwfu0+wFD4k2uRMG1T65Y++42dUUKqem7FObkt40Y/n/APbjBTPhSnYIeuykAuLdz4jfXalNTk02AgqmIYZPCTv4Y7uWYRKSQx96+FfHAeZOcY8py2gW3O7/UhzaGElMTxaJZZFZwLAgCiobiYWdvI5R3Fla+Uw+UVfOH0Scxy4d0Z0xw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mLOUrd5ukAUvT0bIx0SNhlOe0H3ehsWtKYd00rWYXB0=;
 b=nU1BaJkhj0G4Rcic59LBqX3H2elFDQ4MFxBS9xO1gQdoCROIPUKsCn2swnzY5c+8nK3E04xR1xiCB5XsxXFUx35Kmi7rMZh+yh0ei4l6Taexipcfrd5xuaeqd8J5mnV3/ztGhQypQ2ZrIfUrwuncfey6oSd+6uX82SuK6Cn7B+5a7O2H67ZydGQ+W5i6kiD3K2y1MnTBKsSgnJ7bQ0bAkbwdccb7SuqupIahGu8BNFFx5rC4gMhZepM3yjvwRY27ly3+rmUgTigGeE8zbCwZwb/jazj8PE+jWMbzK+OkNe1kOmQhMOkii37Yj0WZka0R6iO/XDcRyHrBJo8lwjcnlg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=efficios.com; dmarc=pass action=none header.from=efficios.com;
 dkim=pass header.d=efficios.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mLOUrd5ukAUvT0bIx0SNhlOe0H3ehsWtKYd00rWYXB0=;
 b=NPSSTAhUGylJo8DSSzDftX/MouiXlHVcZWV9BdMiHSyO1ThYjRmJ1II8Ywo5Yq7HS+bL3ju6lDpwZrgZxqY1EKn2lW1Hq2SjdUJ3JvkG7lRH0B4hRrTViJwqiwqz/z2vPnnt7mhfDsRw/WWUvwOkGFaKKQjRLO6WOIdpVFcGAoR+bLiZ60GlDUTWcCy2JPNVXtzOVyMzLPtPozWlkOXUduGQX1jIRhgVNZbfj6p1HBUWeKDQ46FgLwAhLxeR7gHXzvsPXaLXU4Y+h6/ew0X8PeaLeXKOjvXGtVq5pw2qWPlslbjuzNHYrxPI52kUQUNV9rBBnVtnJkms70wRWk0hcQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=efficios.com;
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10) by YQBPR01MB10859.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:8f::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 13:59:42 +0000
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc]) by YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc%6]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 13:59:42 +0000
Message-ID: <e5a1f51c-0ea6-451f-aefa-7236703757c5@efficios.com>
Date: Fri, 11 Dec 2026 08:59:41 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 5/8] selftests/futex: Test priority inheritance on PI
 futexes
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: peterz@infradead.org, tglx@kernel.org, mingo@redhat.com, will@kernel.org,
 boqun@kernel.org, longman@redhat.com, rostedt@goodmis.org,
 clrkwllms@kernel.org, dvhart@infradead.org, dave@stgolabs.net,
 andrealmeid@igalia.com, shuah@kernel.org, juri.lelli@redhat.com,
 linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev,
 linux-kselftest@vger.kernel.org
References: <20261209165638.570115-1-mathieu.desnoyers@efficios.com>
 <20261209165638.570115-6-mathieu.desnoyers@efficios.com>
 <20261210182950.2H4S6EtB@linutronix.de>
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Content-Language: en-US
In-Reply-To: <20261210182950.2H4S6EtB@linutronix.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: YT1PR01CA0088.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:2d::27) To YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: YT6PR01MB491026:EE_|YQBPR01MB10859:EE_
X-MS-Office365-Filtering-Correlation-Id: 62326d7d-cb2d-4d30-e414-08df578f0124
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|7416014|18002099003|22082099003|261021135927099003|10067099003|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
	fOtmcSWiO75VJwpzIrj2pNI/1S5bw33C1d3tbwIYnAabTuDCDa3RNugM7WuE//x/zH939JUDZOeKO+P5dTXBXeEJEGfnqYUr/wfckj6Glx5T6Wgvept3Gd7DnKhumT8LADFKDhKjN6+4jwu5sQIWUUgfrojG3/929kB0x/NyFDQ7oJcJflbk8kt9zLRi6XFFsPycPiTtGk0iUbfWGfpzK44j0WfMg2+NsWihMDiCiCdUZPD3OPWrkVWCWJ1yk+I1fcZ9Af/xbAXorgUYQ9azTK9tzyatG/0U7Zudv8qHc3YaFrtSK6q1RuFQvH2HN5MaMQltqM57Bv6gnOfzCz+a7QYByipiT6Motays7/+MMTGnpmzmonHuhn3ANxrP9D99lb8h1gpkTCs9DCCUK5qH5TZfYWBg7NrQis8vZCAbVMGcNwxOi8krXYUrQoh7ZQIsnVetpBdmy5CHhB8IOYG0ejqDQpqEg4Q8dYkMXa8iztorw9vCKwMzHWCS/aJkKQkZMZvJyUhixowL9Ec7KsGlik/3xt8X+45EJVagdnq9/uBduVWTPNPMW5K3ZGqPLuln1LkC5vQQO4ngkSsAVE1IkkztB3TnkXLGmx9CYc5JisY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(7416014)(18002099003)(22082099003)(261021135927099003)(10067099003)(56012099006)(4143699003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MENhdkE5SU1JRDg0K05abWlnb0tGRDNCMDcwSXlQRnlwTTRvZk9iUlZYZUpG?=
 =?utf-8?B?V2NFbVZmVU9rblJ5bFpLZWpFNFBVdzUrd2dYeENoRjNadXBreURnVDNrSVlp?=
 =?utf-8?B?c3NsWFpxMHVLS0QrQkJQNU9FbjZrODBzWEhjV05aL0pDWUc4NldiUjNvSHU0?=
 =?utf-8?B?Y3BldEZ6U3FTTTM3TXBHbkhzVlQxbTNzb2dFbXZIdExKQm9vcGhMOUJqUlVK?=
 =?utf-8?B?VVVoeGxGZUJ6NVBPdWFLZkZhSVllNGhCL2VjbG1VVWF3cy9ON1BnLzdKNE5X?=
 =?utf-8?B?N3VxTUJjWEFiUUduQ2k4SFRCbUdrWDgwY1Y0SlRQYjMvL01YQ0YzUDdYRzVF?=
 =?utf-8?B?MnFGMEpMR0VCSTB3dXFsZVJDNUFoM2pzL0VhWWZNSU85T1ZuWU1PNVpydldX?=
 =?utf-8?B?R2ZqWHYzOGVVQ2hqM3lCeld0WTRYcytXdm9qNzdXNXpoNm4xYzA0TUVPdWZq?=
 =?utf-8?B?OVlJdFg3YkV1SFVYbTZLR0xOekcyQXlPUmtNczdTajVGN3JvZGVCQUVwQjVn?=
 =?utf-8?B?SjlMbmdMS2E3QVVqSzFDNXJTajdxVmd0Ry9IMWFUVTFmdHA2R0ZEcFBrU3dG?=
 =?utf-8?B?dVJWSjBVaVNWTGtINFRzMDY2RnUvRkkyNnl3QjU2UTRrTDM5VzBicVpRNHRs?=
 =?utf-8?B?UElHaTBJbjFIMjI3TnorWnBja1ZiMmJVaFVzZzk0WEVhMWt5MU12cXlKS21l?=
 =?utf-8?B?eHBOQlVZZzZHR0ZNMThoTHFNOTdkNm9DMm0zQ3htS1JKUXA5bXhlaXlvMExE?=
 =?utf-8?B?Q0t6OUZHYUgzYUpBMUxLQ0VsaW1MVjZmMTBNeGFnY29iT2VhL3A0WjJQUHpE?=
 =?utf-8?B?a09Ca3ZaVVZvUlA1RUtqaWxMRTgyUUppUTJoN2tybmlpMTM3ZWsyU285dkZz?=
 =?utf-8?B?Vi96OGN1OWZGc2ZzRTcrNDVoNTBCQlVYT0I4UUVwTXR1ZFBqeC9pNjNaYWVB?=
 =?utf-8?B?ZFh0bFEyM3VoMGxKUzRqM0JVeGxkdCtMMVlnNjlyZEg4TXZJVUFKKzBwOU9J?=
 =?utf-8?B?Vm1JeUJQZFlMQlArRUZxY05UUFYxQUc1UlNmZUJBTytzY1NYeVFDZWhHL3po?=
 =?utf-8?B?OW1IUnFXTmRWckc0WkIvUE1rc0xscVduOGlITEZuN2lXNStYYmo1U3BlNURr?=
 =?utf-8?B?ZTN6QUx6QW1RK2x0ejJURSt5UjUyc0M2SEFBR24xRUlad1gvejhFSmFCNXdW?=
 =?utf-8?B?TTMraURDVkh2RFFJQnhEZnZtaGxlU1JWL0ZiRFl3dVJiTzN6VUJQZlRVUXk4?=
 =?utf-8?B?Z3kzeTk3M295TVQ0cGVycEdoM0k1TEswRklnNEwyMlp3VW9RZkpEVmkzVHU2?=
 =?utf-8?B?a042ZTM2Tko2UC9DYkJBSFNyaG0zREZsZHdOK0lPK0dKeUVpblU2ekRjdTlt?=
 =?utf-8?B?L2M2RUlLdnpPQ0I2SCtSSDVZYnN6SXFxTUd3alYwK3N5OThUZ0JOK25XUVow?=
 =?utf-8?B?WStvUnFvcGkvS1JVcXlmQlNMTXVBaFExSklLNHVxaUtjYkpTbnZ0SGJWcXI3?=
 =?utf-8?B?SFV3QkE3VDJKbUt6YjEwYVRCT3ZLdVNKYU8vZ3dhZGVVbkptR2p0QnBRaXoz?=
 =?utf-8?B?UHBKNEtwWGFCb2JsbElyNmxDSHBvbFdpRzgyWnZYaUY1QlpBNVdYZXhGVFdC?=
 =?utf-8?B?T2VlMDV6a2F4bjQ4U3dDM0p2ZEl2UmMrcTBacFM5Q2VKZnNpYjZidGZSZkx5?=
 =?utf-8?B?RE14Q2N3WWZIcVVpVEtEWTZUcE1GZkVjOGt3RnNUWDlKdkZSMHJoVHE0cDJR?=
 =?utf-8?B?Zm9qNVFMMThod1dlU2MyZmtqSDNPT0lCdUxva2pMd3JNS05UUG1ERnE2UlRH?=
 =?utf-8?B?TmI1Sm84ZVNhTXladUppajZlRTRGS1JBRC9uOW4vSlJrbmIrbXhycHo3UU5Y?=
 =?utf-8?B?TnErY1A0cGNBei9haWJGdmZhZUNES0cxUklFdTkrYkVRazBWWFRWYkhYSU8w?=
 =?utf-8?B?aTk4K0ZNOXNiOG8xY2VvYW9uZThNUUlZNUVZUExWalhBQ204VWJaZHRVcVhp?=
 =?utf-8?B?VTBieS9pTmdFb0h6WThUTDZQN2ZlcXQ1V1ZFa0xSKzV5YzdvZDByanl2WHF6?=
 =?utf-8?B?YVBnNzc1aGNXeklnSjVYbFJlampROXJWMlR4RkxWUzZLOXFyY3RTMzFQOEU2?=
 =?utf-8?B?K0lKV3FrRk9iZUQwQ0phdHg4eUVBZHlCaEJiWWZXQk9lamMxUFNMdFZzc1N3?=
 =?utf-8?B?bE95bTlMalZIa2xhL3NHVFZDL2JybUErZjdESHFNbG9scWR2QjA3S2pnVzJR?=
 =?utf-8?B?Ulo5T2lpYVRVT0lBUkNrN2s5UEhEWVBJUVNiaHBHYUxXUEtZOS9yM1J3RWgr?=
 =?utf-8?B?QTRyYWt6YTFtY2ZrZ2FGZncwajZFWW9JVDhtSXlPV1ZqT1FrWmhMTFQ1OEpB?=
 =?utf-8?Q?7xD1w+nJCe2EU/hI=3D?=
X-OriginatorOrg: efficios.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 62326d7d-cb2d-4d30-e414-08df578f0124
X-MS-Exchange-CrossTenant-AuthSource: YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 13:59:42.1834
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f278736-4ab6-415c-957e-1f55336bd31e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pZIYj7yvBSUgvkVbLDGNWHOSSA/39mDmmsCp0wM64Z2NN2Gj8TtB+RkMgmDjMyhi19YJz/OJOPPxUtkTZFVnzIuDHk25AHhRqKq6MEv52GM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YQBPR01MB10859

On 2026-12-10 13:29, Sebastian Andrzej Siewior wrote:
> On 2026-12-09 11:56:34 [-0500], Mathieu Desnoyers wrote:
[...]
> The nice thing is that you used the same "thread|task" names in your
> description of the patch and in your test. So I added
[...]
> 	pthread_setname_np(t->thread, name);
[...]
> So that I better follow the threads while tracing them… This also
> matched with my drawing :)

Good idea. The next version will take it. start_pi_thread() will take
a name. Each case will name its threads after their variables, as you
did: "o", "w" and so on.

Thanks,

Mathieu

-- 
Mathieu Desnoyers
EfficiOS Inc.
https://www.efficios.com
