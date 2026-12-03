Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.184.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796287119;
	b=W2+qi9sv8KsQXB1o4cOxXO0qEy4zxi0F2wltXzY/pUdg8P0XLDGOa3u1GdfuyUL7mlya
	 bCpxUoMckinqZACrYbmW4IzMrWQbg9g0kEqVs3me+yyPUc3bKuHMUWMtoNJaeWijLcbdL
	 dpTOxloVYBbjQhsLb+aj8jP6o1ZgKejYLHRh91WHt1cqJOqwPMQKBeoDe7kOFA9qWB7Sc
	 xozYt6B9Rrb62o6NC/YiaVZggoCmmt2ERO7D2b/xhG1gk+8JPXV/CqslCBkThgp3BV2Rr
	 ddYYYhHkpFtitG+w7yKBwHaQYMoeL6FuV0c4uzz3RL0kyVbINOoK1bLpXfaMNSyPOTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287119;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:Message-ID:Date:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-MS-Exchange-CrossPremises-AuthSource:
	 X-MS-Exchange-CrossPremises-AuthAs:
	 X-MS-Exchange-CrossPremises-AuthMechanism:
	 X-MS-Exchange-CrossPremises-Mapi-Admin-Submission:
	 X-MS-Exchange-CrossPremises-MessageSource:
	 X-MS-Exchange-CrossPremises-BCC:
	 X-MS-Exchange-CrossPremises-OriginalClientIPAddress:
	 X-MS-Exchange-CrossPremises-TransportTrafficType:
	 X-MS-Exchange-CrossPremises-TransportTrafficSubType:
	 X-MS-Exchange-CrossPremises-Antispam-ScanContext:
	 X-MS-Exchange-CrossPremises-SCL:
	 X-MS-Exchange-CrossPremises-Processed-By-Journaling:
	 X-OrganizationHeadersPreserved:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID;
	bh=Ldn+pl5Kc2Gr94XRYNj4fLU+dJz47H7xokToLJ3hPsg=;
	b=twI65O1had6XZ9N1jrAydHxsq7pFeK1SqzOA9QMF3TLCeoZGPyntaufgDBW97ROkeOcV
	 4wdcqiNcnHOjaZE9xBZlWwVHzjh+8nImqkUMI9OsMEcSL525yRJaiw0aLjR/yhaCNKlM9
	 NGutjhtIFlyJxEzTJL5n2VEHksRvk+pG4pKL4CXWMMAx6FHYQYGxvGLdqLo9NQL5do8iW
	 f5HLVQojEBe48nZqqHWQ05mob43ZwfNhKIlMrX1FHq1LFPEQXX2g97OuXOt8b9ob99kzl
	 HSVeJuZR7WiP5BfFcr/bXX4A3nDKq7y3Fg6fF4I0yLdhrAH+8OWGzKp2EsgYOKesSYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=westermo.com;
	spf=pass smtp.mailfrom=westermo.com;
	dkim=pass header.d=westermo.com header.i=@westermo.com header.a=rsa-sha256 header.s=270620241 header.b=iCqCIlL8;
	dkim=pass header.d=beijerelectronicsab.onmicrosoft.com header.i=@beijerelectronicsab.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-beijerelectronicsab-onmicrosoft-com header.b=zbELiskO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.184.10
Received: from mx07-0057a101.pphosted.com (mx07-0057a101.pphosted.com [205.220.184.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0E95606A32C;
	Thu,  3 Dec 2026 08:38:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0E95606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=westermo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=westermo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=westermo.com header.i=@westermo.com header.a=rsa-sha256 header.s=270620241 header.b=iCqCIlL8;
	dkim=pass (1024-bit key, unprotected) header.d=beijerelectronicsab.onmicrosoft.com header.i=@beijerelectronicsab.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-beijerelectronicsab-onmicrosoft-com header.b=zbELiskO
Received: from pps.filterd (m0214197.ppops.net [127.0.0.1])
	by mx07-0057a101.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6B36BCqF730987;
	Thu, 3 Dec 2026 09:37:55 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=westermo.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=270620241; bh=
	Ldn+pl5Kc2Gr94XRYNj4fLU+dJz47H7xokToLJ3hPsg=; b=iCqCIlL8yeotfV9r
	MEi6GRUxOg8VnjUbbiORjOmhdwC1GIwXt6dXn3Fh84yzESD/TeNYVUPbmMvVLJ67
	N+r8W1IUCp6JrACelPt1T8xo4Uni82cjznkIxN2vDIyLZUfFkAwDoH7JvCSOPvkz
	thaqSwQfu87btCVCAJbMLIIuhvDYMlXZ+B4zGfqX2fdJCSHaJk+ETGHeDT2fnfrg
	gZpqgm4j+W4VC+wdbbsiGkuy7yrRC/TXWAJaGIlmSFjM5wg42oklRTLuNWMzvHDf
	eiR8Ejhlte0mjHo6CKZ+9Vv8Li9wNqHLmpz1YyzzqHKwwnGzDulFAlQfcDiRyafz
	WL+yIg==
Received: from osppr02cu001.outbound.protection.outlook.com (mail-norwayeastazon11023089.outbound.protection.outlook.com [40.107.159.89])
	by mx07-0057a101.pphosted.com (PPS) with ESMTPS id 4jaubf8hrp-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT key_exchange=secp256r1);
	Thu, 03 Dec 2026 09:37:54 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bBY0F1kQUwXU+zQHCkCDyUtbRkCitzy3RxVxZxy51SoA7p6LPKH4t0Tn+oURQq/gXOk/wl23/7kJ9Z6wQ4BTV0AmHqBCZJA2Oushz3XE9JqC4dGpcdl33XxijDCQZC8LkKJz29c5ava5Fz9HVRekbsXkTUb4gYwPBpWl9HiUpfl22WsxE2jNaFMkrhw2JAK8C0ScXOzHAas4djge9j5CDdDZgBoEDZwNeUJDCajavEYrUFZaegS7ZgJzXSe3h0YbyfK7f1jOhEKu0AhFEwquHNr+TJJOI/jONGWimNmDadDuEDjTIz8U0uMyZdQ5HJMQnCqHm8H/kM3sg2gmF5r5Pw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ldn+pl5Kc2Gr94XRYNj4fLU+dJz47H7xokToLJ3hPsg=;
 b=TZB9fU+e+5AkMS8FU5icpEkKV8Ixq4jPXY6Gbffbjwfmz7hyeXz7+y8AMGallI6C25trqCkwvZoFjgTaFoHtMrfbnXgB4zmYy2UgjAaVOisncA8HRn352Z2ej+9P2eRhmdWrqABpewtVPnlCebjJlrzwN+d0L7teu3Q+rUIOmEaUknD6MKWDY9ofWHdYdDZtxiKcjKCiLG959u3bK6+hmupqXk62s4G7mZDJg7OYWmnnE6Evbx69r0WQXpC10g7WhyZcq+t0eJ3+TOnnzIdQkSPpGzdgwYKBoTviyhuhwxYitRkHmS1p5EEjxiW5RKDRGo54kiGS4cPWxaMecweyRA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=westermo.com; dmarc=pass action=none header.from=westermo.com;
 dkim=pass header.d=westermo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=beijerelectronicsab.onmicrosoft.com;
 s=selector1-beijerelectronicsab-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ldn+pl5Kc2Gr94XRYNj4fLU+dJz47H7xokToLJ3hPsg=;
 b=zbELiskO5tv7+eJB2xBZq88EbzAKrP8PSFcdKpIEVPsw+eUsy3oT6f14uM7sBIwXcjE5aGz4IjHutw84f0DLfcquXyFqir7GBXd9zaTDbr/VRe6ZNVV64FtSN/IyJUn+fEpg8CP6Va9MaBpB1LAIhPHLuq5zqvsk7Nxb8PeNNlI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=westermo.com;
Received: from AS8P192MB2043.EURP192.PROD.OUTLOOK.COM (2603:10a6:20b:5bf::11)
 by DU7PPF380E4A36F.EURP192.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 3 Dec
 2026 08:37:53 +0000
Received: from AS8P192MB2043.EURP192.PROD.OUTLOOK.COM
 ([fe80::9f05:d0fe:f10:78e6]) by AS8P192MB2043.EURP192.PROD.OUTLOOK.COM
 ([fe80::9f05:d0fe:f10:78e6%6]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 08:37:53 +0000
Message-ID: <10c07f01-a7dc-452b-be1c-025a8ba28936@westermo.com>
Date: Thu, 3 Dec 2026 09:37:51 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v7 5/5] selftests: net: add a test for ip6gretap
 and ip6erspan with VLAN tags
To: Anton Danilov <littlesmilingcloud@gmail.com>, netdev@vger.kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        "David S. Miller" <davem@davemloft.net>,
        Simon Horman <horms@kernel.org>, David Ahern <dsahern@kernel.org>,
        Willem de Bruijn <willemb@google.com>,
        Ido Schimmel <idosch@nvidia.com>, Florian Westphal <fw@strlen.de>,
        William Tu <u9012063@gmail.com>, Meenakshi Vohra <mvohra@vmware.com>,
        Mazin Al Haddad <mazin@getstate.dev>, Shuah Khan <shuah@kernel.org>,
        linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261201005941.1536429-1-littlesmilingcloud@gmail.com>
 <20261201005941.1536429-6-littlesmilingcloud@gmail.com>
Content-Language: en-US
From: Matthias May <matthias.may@westermo.com>
In-Reply-To: <20261201005941.1536429-6-littlesmilingcloud@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ZR2P278CA0027.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:46::19) To AS8P192MB2043.EURP192.PROD.OUTLOOK.COM
 (2603:10a6:20b:5bf::11)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS8P192MB2043:EE_|DU7PPF380E4A36F:EE_
X-MS-PublicTrafficType: Email
client-request-id: 26e57e1d-249d-4e8d-b93f-26ba0150366d
request-id: e691ef50-1159-43a4-7f83-08df5118b8a1
X-MS-Office365-Filtering-Correlation-Id: e691ef50-1159-43a4-7f83-08df5118b8a1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|366016|1800799024|11063799006|4143699003|22082099003|18002099003|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	yozVgNVGjl4sLWysaS9P0WlqGAA07zb1lfxZ7GKU6F8lHjTXM1OgjCisALKU+1oL70xQzuaDdfzO2G+JOn9FlapwPac2a1MD9bSacB41hmeV7Czc5dgD7X/5N97TfLGBVf4J0UQYHEi9e82QazUP2q9w2Y5vg8iOfBWvOaLQvRv2e8NhTsEX2b52mn1FtOlKqWVjFIl7uJ22kR8dNeqUONQwoWNAF7r0PGeXu4jeOjzhb3ZaqjF511/EGNqZ6fjE2ltOaqnN8vPHshRDNBQJ7x8qxHYxtL0eScCC4TT9LkqDvTjVeP9viNQrB9rmIH9fJVTyBbvWgwqDBrNoSSXaHJOoAbGB3740eYYZfN1KC00y/JzSupx1qRsZvFxiqxXQToFpXefFYLIziOLeTAMYzgahlq9TdAaBXnZQjcn1HHweWCfv90gcYpochoq4Xi4HkM7Ab65cy8z9sRexF9VguxUKVFkdYPDYZXJHkNwgY8Fmo6j/lOmA4a7vwRT9IwaItS9Jf/NJhmH72dAILwY8Z96GZfHVgkrEtqs3Hxv7HezIUB935FrJ8vIxvtloL2VndGU/hwwHgiMM/45AbZRt3ptPuGvbd7ixdSlJThT99zZ26v2RN2uC/N/aR04zp4zneMhopxpim+ee8I0U8TKeJJZCfPMw3bHCJ+YuAhfe3eo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dlhJZkI2S1g3SnJ2bTBhUzJWamhwY3JqWm1VTGRYVTFpaWQwcGM0cld0Y0tC?=
 =?utf-8?B?Vm9EZ0hDN3JNcUhVY3d1Y1lLeXlZNTdDMU1LaldPWWlWYlVRNUxCWmE1NEVL?=
 =?utf-8?B?VVdtUlVXdFJNUWx0K1pOM2ZvTEVwdUVsSzZ1YWtJanc1MzN4MmFSWlYzVExC?=
 =?utf-8?B?UVJza1Jhb0UwUW5lYmgzcDJCT2J1d3hXcUFDeTIxUmwwbDNTNWcrNVJwNEhk?=
 =?utf-8?B?b2dIMkxXVUhDL3VYTGRHaE16dm80cy9XdWlQckZLOGpsL2Y0Wnd0VURoQUI1?=
 =?utf-8?B?UmZGQlY2OGNMaEtnQjUvTExjUVRlZVlBMWhFSEZ4MXdudHoydS9vTnFZY1Rp?=
 =?utf-8?B?NGV2ZXN4eVlhMVF3eUdrd3dRQ0RXekFzSGs0Y0JmbnBXUUFPTnk2NFRXemcz?=
 =?utf-8?B?aVJsTWs3R25USWxTbkdBU2pzakRuWitTeXNCRDBLa1ZTS20yOThiR0xubytv?=
 =?utf-8?B?SkhqMXFxQXdEL21pOGFUVVRWZ1FlbnA1aTVDVTd3YzYwRkNnY3V3V3c3aFZ1?=
 =?utf-8?B?eTZGcExLWmNCOWZYRGtndTE5cHBtcHFjSW5WMnFoRTIzQWVxSEFwZjJsNnJD?=
 =?utf-8?B?eU1YL0FIVndERDE5QkFscThsSTQ1UndOdU8wM25BQVhZMnJiZlE5TkVlMXpC?=
 =?utf-8?B?QmFHeXZLd2hqNlBkQkZxSlpiQmdHYmtvbFhnU2hVMk5MN2thNFFEVlpwcFM4?=
 =?utf-8?B?YzhaWDZXdVM4Q20wV3RJb2MvWDZadkNxVXlkajhZSmR3R0IzU2Era1ZzWEtQ?=
 =?utf-8?B?Wlh6ZGFMZXlRdDN1SXBtRXdGZEhIdnVXbjZQVTA4T2pSTkZndklZZXZqZ0F5?=
 =?utf-8?B?c0dRM0lhU0xLZW1KS05qQTBoaFhiTmZpeVMyTjZ1TTRUdWw5QzdHdkJmWFJM?=
 =?utf-8?B?dkxpdG92ZVUrTXdnSFhncHlZRDlpUjRFcTg5anp0bzJIZHZ6MTFJVU5MWVFx?=
 =?utf-8?B?V2UxbnhabHJWQ24wNWJJU2lLZXR1TkJiS0RVeGdhaWpMSTFzM2tSK01YU3NU?=
 =?utf-8?B?VmQ4bW54TXpYZldtVVRPL2VzbEZ1RkpCejY1Y0JFVm5saWFwU0Z2aEpXNGNs?=
 =?utf-8?B?Um5DTjhQeDdSa1dobWRNS2pmYkxNSWl4UXdCUzN0RDVHbkFXVndES3Q4aE1T?=
 =?utf-8?B?aDJERE90NUdYRllZTXlJaWhPVWdFZnFZSDdYajI5cmJ3aGNxU2NpOEIrVWhL?=
 =?utf-8?B?VENsdjREYWx0bzRHYWk1SVdaeVRYc3NFaDVLanNBdU1pT3VvR3B6ZUhHL3VG?=
 =?utf-8?B?WWF2SWUyU2NmeGlLVm9Ua2ZPOGlEQnUxdlExQmxvTDV5TkY1Q0NIMHlIN0Q0?=
 =?utf-8?B?NXJWdmFVVFJGQ3haeGJ5ck5Jb0VYM1ViVXJsYVZKTHV4TUxOREpHOVlleDBw?=
 =?utf-8?B?bnpMLzI4eXF3MjRObkEvdUl3cDFVNUFrdWJFdFR0cUJKakowblRLS1RjMDYx?=
 =?utf-8?B?a0VXVXZVY0hVaHdJRWtaL3gxZ0pHd0I3N0tqandhMG96K1lCUGQ5VWpNZlhF?=
 =?utf-8?B?eGdHQ3BKbjlpMWdqRmIxSjhDMVluUnA3U0c3UUd0Q0JYbm1ZOGRwSnpXUW96?=
 =?utf-8?B?NXRRY2g1enM2bVgyaWwxMFJPM1I3TDFsWTlLOFZFRllaMFVEeUtWNlJFVWgr?=
 =?utf-8?B?Ykhsa1BYRExXT280ZWZ3U3JndVBWaXFQaDhxWUlMMW9lcGl5aURKdThNRjJy?=
 =?utf-8?B?dVQvbW9HdkpycU1uank3S0VwR08rNVdXYWNuK0hrckZkSm1acTdoNkE1R0hE?=
 =?utf-8?B?cWdIUFRKZlZDZFVtNXFPUU1JQlpGUCtua3dLRS9lNzdYcjZlQnBLWUo2cGJh?=
 =?utf-8?B?bG5Ndy9CaTc0SHg2Vkh2THBoZCsydklRbW5ZRDlFekJyb3lEK0ZnT00ySno2?=
 =?utf-8?B?ZFBsTUpVMy9hQXZtd0U5VlNNZlMzc25Da3MzYzVUcEVjN214b3laWHZZN2pu?=
 =?utf-8?B?bWxQTHJWVnFwWXV4dFhUalBYampqTmhYalBIMHMyUFFzcUVTMzNjS0ZNelhi?=
 =?utf-8?B?Skg4dEEzeEE4SGdJNUt3YW53N1RTeW5UdmE2WGRZREZaSy9vMVJQOEdYZTlH?=
 =?utf-8?B?UFF0QzN4NDhrR1ZRVUl3UGU3TjdZaWlDL1pGTjBMaTRWdlFDL0RFdzFBVmVy?=
 =?utf-8?B?UllhUSs4RFNXMFVYalV1VGpyMnpDMm5YaWR1NEd1cWp2S0pQcjhCYTRMamha?=
 =?utf-8?B?TVdvcmkycVMxNUk5R0MwbW54R2hRaXhKM1dhZkJtNTMxL2pTaTVYRlhoWU4v?=
 =?utf-8?B?L3VKelk4OTBJdTJXY2x5RUhhNzVyUzZiOExTWEU2UWVTQWZzUFgzN3B1aEQw?=
 =?utf-8?B?cFphSGJSaE44bjYvMndObWhhWC9nd2Z1MWI2cThqaldaUENaRFVYdz09?=
X-Exchange-RoutingPolicyChecked:
	NpdR020aqCLm9wXKF564higBwiw1dac71EVjv2MkAqPohJqJWMY5rJZoDvV0rJ5g3NBNOx8RDIpIY2DpcNiFXy0IXXvC5jiLhgvEczWaaYidBGo59skA3xgKuNdM02ANt1Q0FtgOHLR8UXIZfWKZ8YeHM+QEVU2cjlq6MAW9HConZ2vp5iGNME+04L/KD389VbaXdaqrz8vQs6W+3dbXTpeHERoatT67SHN8H96n1pFu19tT2JoSOjPVS1cgdqfi3vnDyrncCw7gGeeJxRhj88C86D48pCsLjTMIpf6akUJb/NSKI6wslEvGqNezI4IEUr2kaKDMkXYOxD7ad3CDAA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	FSiRw8G9cWHVSq8cZNXbTfaX5K3OQBbC9ts/vDoP6PfMvHt25aoj58MUbr8lirSpbbbnfbzIQE2Mpvr73ZrrfuLpIRSY7txnzd2oYMmukUx61dTV2d2qSiFGh0iZv40GdiwJMRDlbnEqix4JyKnQ9KXaSMGM9edb2Y8fgXwCbqvG27SxyRoblGdrCmfUvK8x/oxuzsbiFKpQ/D28l3LJmj2mAIm1tQNrV0WVvvpjfByq/MbWvH6Skkaw0b7bdh8y0t6wCcxIZmfotkD310PxB+a8ttChBr+nTp4tKOTuwVkXrxMDBKK9EMCU5nybRCOCxR5ZzG5UMvqTO71tzgmYawwDBupsfyOGMF+RfAuD2ReRHc/X2kxohs5lGBkii+V+m1fXcrN/A1eju8PGfAZWbSJlh4CKE0BIxPhMaMIlkzHYR3KgSQcDYq4JVZ12UZpzwyrp4PmDQXM9Z/ccTFEFFNRV3mMtsfcsoXzf97wk0Gc5L69Uq5H9BL/sxrAwqTlfPvCuNs9eN05LzgY4njbTG1jg0KyW0hkvEeAHUdg+Ww+GV0PxakeceGBeuaK5Y3qcYqrgr/3TTm5lwC1ahTHO6P77hLZyztVg76V9pe/hCc6UVeu46vhKoA5bzmXAsOMY
X-OriginatorOrg: westermo.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e691ef50-1159-43a4-7f83-08df5118b8a1
X-MS-Exchange-CrossTenant-AuthSource: AS8P192MB2043.EURP192.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 08:37:53.0601
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4b2e9b91-de77-4ca7-8130-c80faee67059
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jYTDSe8QP5X+9z5WWB914RficibK1EEYXqUk8Q/o0XBIXkFH2Sb+o541ZOVKCVnKpNTHUN/bjLIxQbWMmiUY3g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU7PPF380E4A36F
X-MS-Exchange-CrossPremises-AuthSource: AS8P192MB2043.EURP192.PROD.OUTLOOK.COM
X-MS-Exchange-CrossPremises-AuthAs: Internal
X-MS-Exchange-CrossPremises-AuthMechanism: 14
X-MS-Exchange-CrossPremises-Mapi-Admin-Submission:
X-MS-Exchange-CrossPremises-MessageSource: StoreDriver
X-MS-Exchange-CrossPremises-BCC:
X-MS-Exchange-CrossPremises-OriginalClientIPAddress: 164.128.168.26
X-MS-Exchange-CrossPremises-TransportTrafficType: Email
X-MS-Exchange-CrossPremises-TransportTrafficSubType:
X-MS-Exchange-CrossPremises-Antispam-ScanContext:
	DIR:Originating;SFV:NSPM;SKIP:0;
X-MS-Exchange-CrossPremises-SCL: 1
X-MS-Exchange-CrossPremises-Processed-By-Journaling: Journal Agent
X-OrganizationHeadersPreserved: DU7PPF380E4A36F.EURP192.PROD.OUTLOOK.COM
X-Authority-Analysis: v=2.4 cv=Q4xHcI2a c=1 sm=1 tr=0 ts=6b112a62 cx=c_pps
 a=z0tbH4EwQbV32YnaesDv8w==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=8gLI3H-aZtYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tr3XZvuDWTETL0Uaxejn:22 a=8ys4xmT3Mru1TjC2zVq1:22
 a=1JJ3q4uq0uWbcCHSbhcA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: yLdP-ZOnKDMveMM5i7PcmxpHrl3vciM5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzNCBTYWx0ZWRfX7Bq4hQvzSf9T
 KpBnl6Gd26CiF16ATCmxkW2rneA77/Q5sKmi7WjNB4boh76TxrH1nTdnb9kDdAqpr8fQD+Q62oe
 yPC5iPgk3DI5Lukz32xQINEu/VVbChM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzNCBTYWx0ZWRfX4gEkbLMEinoa
 OAAL+xJFt9VRnNWsWhxZmr/eKNesEZmCSrpxvmbBxPFwxZiRADIHG8igpXNEPrKjL5jk16OP1/C
 4++lmU35j3GNGV/vbuJr74Pu+Y6IH1f9MnMQqN+E2mwat7gmPdt4MGAL83zItOozOh4Y2pVyplY
 NCMs7WnxMmBLazsT/AN7+iLMoL5DXg7a4W9S8pmQKRurc77YcmEpLnCmQwcEZSdUZHjIz4hSIx1
 qAFG3IKH62HfDT/s5tankGKsWcUuT/gwARRKuxjpgi7Ae/ypyNCWi/tqeoiFj+PxV3TWp+59sVo
 GlfWbUiwuGS6N3O58naad3dLg2NngFZfzYGrnrf/zQScTZvO/cgGU3eUIkmwwWkjmPI9gCWkWJv
 nmP0s7yJbKmnJGyoUc/ChuJtaSR2NrIMV1hTodE02bSSvX62Ghn+5Emt/urHWp+ifLvmYchoPKw
 g3f1qNug7+jRZq1+xig==
X-Proofpoint-ORIG-GUID: yLdP-ZOnKDMveMM5i7PcmxpHrl3vciM5

On 01/12/2026 01:59, Anton Danilov wrote:
> Add ip6_gre_vlan_inherit.sh. It sends IPv4 and IPv6 packets with a
> given TTL and TOS through ip6gretap, with and without a key, and
> through ip6erspan v1 and v2, directly and through a VLAN device on top
> of the tunnel, and checks on the receiving side that
>
>   - the outer hop limit and traffic class are those of the inner
>     packet, with a VLAN tag in front of it or without;
>   - on ip6erspan, the COS field of the ERSPAN header is the one that the
>     inner TOS asks for, for IPv4 and for IPv6.
>
> The outer header is matched with tc flower and the COS field with tc
> u32, and the packets are counted.
>
> Without the previous patches of this series 10 of the 24 checks fail:
> the hop limit behind a tag on ip6gretap with a key, the hop limit and
> traffic class behind a tag on ip6erspan, and the COS of IPv4 packets on
> ip6erspan.
> *SNIP

Hi Anton

This looks to me like a functional copy of the l2_tos_ttl_inherit.sh 
selftest.
This test already asserts that TTL and TOS are correctly inherited for 
gretap and ip6gretap.
It does not test anything for ip6erspan, but could be extended to 
include it.
Since you're adding a test for ip6erspan, would not the same be needed 
for erspan?

BR
Matthias


