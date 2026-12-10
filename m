Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.184.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796892713;
	b=TybgHHKZhAypFumPCJFaykheHbD6fk6J5imCD7gcZ+qvmL8eRVIX2HNq5m33YqoVDeMJ
	 RjlEVRb6K0QZ76C1rBKug5Dd8Z7KYDU7gOSjgY8scQqfidTG2xnlRTVckbRDEZIZoEpXQ
	 1Q7quxq3gkMfH4LpszNeZClEmV6y3+S+74LTBJBfR/qylAa2lip76JJAQzNQh1URD0Deg
	 tVCD8W9mqTKSrE2oRxwQPuZZgSka9p9MuP6HjNcv/5LpQkuiLeVA0pSKZuWQj9ptxuCBh
	 aABDqD5CZl+QFYfBIsIJ0O1wHUyHQRbrMPPM755TthwamOg7tO3CCn06m7vJ638rFJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892713;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:Content-Type:Message-ID:Date:User-Agent:Subject:To:
	 Cc:References:Content-Language:From:In-Reply-To:X-ClientProxiedBy:
	 MIME-Version:X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:
	 client-request-id:request-id:X-MS-Office365-Filtering-Correlation-Id:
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
	 X-OrganizationHeadersPreserved:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID;
	bh=nM08D2VdgDFE3zEEsmzy9oK1+LI9ys4ZgZkerQgNy0c=;
	b=4I/dKRIlzr7fLlMU0F+9OwKEDr+R2amcp29YVjZMHQErf6uBhxJzmUpgc6fP7Y1IiP+9
	 GkQBN0PTT3J0bx1uWaiZ3dr2QLhpd5gIxaal4cspd5unV2wZ3GGzLIQa0BdOsScS+Z964
	 6K68PGE7Ztn+W+gcngCDFOwrto1rGiB/C2KuYk5UClwDIxg7O06MLzq4LkJdPkBMBaZUM
	 LauJE2CJuUw9ZYHYI4rhrQdhKPBGLG0gr5c0pGJPinYdNqUust+mhft2fh6gA3/MfN+z7
	 khhoH/OF0PfuWig1fwSlOZAlI8HJiyn/NBNiYWBzC6bsMxImu1oASKyiYc0xHWnFSrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=westermo.com;
	spf=pass smtp.mailfrom=westermo.com;
	dkim=pass header.d=westermo.com header.i=@westermo.com header.a=rsa-sha256 header.s=270620241 header.b=N99ypztb;
	dkim=pass header.d=beijerelectronicsab.onmicrosoft.com header.i=@beijerelectronicsab.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-beijerelectronicsab-onmicrosoft-com header.b=sJsV4nhb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.184.10
Received: from mx07-0057a101.pphosted.com (mx07-0057a101.pphosted.com [205.220.184.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52CD1606A31A;
	Thu, 10 Dec 2026 08:51:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52CD1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=westermo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=westermo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=westermo.com header.i=@westermo.com header.a=rsa-sha256 header.s=270620241 header.b=N99ypztb;
	dkim=pass (1024-bit key, unprotected) header.d=beijerelectronicsab.onmicrosoft.com header.i=@beijerelectronicsab.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-beijerelectronicsab-onmicrosoft-com header.b=sJsV4nhb
Received: from pps.filterd (m0214197.ppops.net [127.0.0.1])
	by mx07-0057a101.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6BA69sTq1006792;
	Thu, 10 Dec 2026 09:51:07 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=westermo.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=270620241; bh=nM08D2VdgDFE3zEEsmzy9oK1
	+LI9ys4ZgZkerQgNy0c=; b=N99ypztb2oTdm6GO3KhMBe0AIQ9jLazVXB6y3cuW
	QDkUImOXxI3f7UTLOfTwOIIevDuW9nr/lc/zQNDvf4GhPvfYwCJsfJUhLAY+kDUS
	LfuY2FXwxrW2KbMpzyUfom1/gmXg3FYVSG2u7sP9JClCR2dBO6FFiOPbq8a854BK
	maDa/SR3ugGZlmkyMgXmHDAnaxxchkKSv1dWDzOjl5z1qopkjFdOEcwgbWhJOYBO
	g1v6rfu76oIhnCMJnTr3O4Ro6bRuMtgkpjqMqLUbDn/NonEMm4o/1USwygzgkzso
	l4csS7MiLNy05WroFm2U33xOxsU7sB3M7eMp55shB46mRw==
Received: from osppr02cu001.outbound.protection.outlook.com (mail-norwayeastazon11023109.outbound.protection.outlook.com [40.107.159.109])
	by mx07-0057a101.pphosted.com (PPS) with ESMTPS id 4jeh2wtkuj-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT key_exchange=secp256r1);
	Thu, 10 Dec 2026 09:51:06 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NUZg+lzwiEObblONBN5RZCUbfJ/SiaVBifjNpQMfLjxRJ4HxoX2qPEQvjCGjYYN/ZfcW3nJlTU6Ct+9fRiRRDTivaq/3zsTmzB7j+ToGixXZGAS3HfljOc4Q4PFT8v6Pr719v4nLTNUdVrZxF2b47zd2jaVba+N6SJxKFyqdz0e1axvNU5QbYU+B2Im9R9y48EahcRuh0PY+0Pa5aIJ9lYwHJRnbmAcC1d4Pr5WzIZhmCNmvmJ0rh9q+37Jj5a+OqhI3bCqfVMyAzvyhGmKmTeG/GWWuW5x6M4P93u4hCTQ5Xq4Q3lnWH7itpNEz3bCMhPuFAdTkE2W717SYPKwf+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nM08D2VdgDFE3zEEsmzy9oK1+LI9ys4ZgZkerQgNy0c=;
 b=f/BfEZL/v5bLug4Vsu87VCLrFas64ioOt256Yw0rNy9Xi4JOzSUBPwtpJc0hmm36gXr/x9v1sUNwCJGkAq73LeRNO5f8q4U9ZOd/rugtxgQlj3l0dw+KsQbNt02hw/QQkY5UrJEgjLrCGf9J3LmwN69Eg0SejUuCchnfDPoh5QUAkv2lk8QuV7ev1ue6qberHkmb9xQBGYye6g7qQgczYJ7YBwjjlj1X3rzcibxWbmZxDqvXVHukn/bRXtH9sz2//vA/44pFXiTgvhn4dpDkeFUhYySX+REZyOpJP8edML5FZN+03hqEkc3RpwyXB3cq0SoBdDUcYMYHeyn8JSdvSA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=westermo.com; dmarc=pass action=none header.from=westermo.com;
 dkim=pass header.d=westermo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=beijerelectronicsab.onmicrosoft.com;
 s=selector1-beijerelectronicsab-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nM08D2VdgDFE3zEEsmzy9oK1+LI9ys4ZgZkerQgNy0c=;
 b=sJsV4nhbAP6t179Dn9m+2k+u1RnGhIGRDfUFTeResGgVh1IRXzsFLvBIlSuKLpoD3Ec0wnqSZ/3lwNzCEw96bSIAhH2LFavYPUhAaClpnPLYRmzOAJIdmwUXC131gIkvyoBa7SQfQmUwLh3bbRKEp3itNuwjmThkY+Y3aT5P2/8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=westermo.com;
Received: from AS8P192MB2043.EURP192.PROD.OUTLOOK.COM (2603:10a6:20b:5bf::11)
 by GV2P192MB3387.EURP192.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 10 Dec 2026
 08:51:00 +0000
Received: from AS8P192MB2043.EURP192.PROD.OUTLOOK.COM
 ([fe80::9f05:d0fe:f10:78e6]) by AS8P192MB2043.EURP192.PROD.OUTLOOK.COM
 ([fe80::9f05:d0fe:f10:78e6%6]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 08:51:00 +0000
Content-Type: multipart/mixed; boundary="------------06R5YYuf2Xb7dA4mBbDfvuXS"
Message-ID: <3d4721de-96a1-4f61-b06c-192059f4009a@westermo.com>
Date: Thu, 10 Dec 2026 09:50:59 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v9 5/5] selftests: net: extend l2_tos_ttl_inherit
 to cover ERSPAN and keyed ip6gretap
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
References: <20261208033824.215908-1-littlesmilingcloud@gmail.com>
 <20261208033824.215908-6-littlesmilingcloud@gmail.com>
Content-Language: en-US
From: Matthias May <matthias.may@westermo.com>
In-Reply-To: <20261208033824.215908-6-littlesmilingcloud@gmail.com>
X-ClientProxiedBy: GV0P278CA0036.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:710:28::23) To AS8P192MB2043.EURP192.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AS8P192MB2043:EE_|GV2P192MB3387:EE_
X-MS-PublicTrafficType: Email
client-request-id: 6b8cc18c-e139-4000-a5cd-06f49820e3d1
request-id: e7ebcfb7-14c9-411b-1377-08df569ab6f5
X-MS-Office365-Filtering-Correlation-Id: e7ebcfb7-14c9-411b-1377-08df569ab6f5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|6049299003|23010399003|366016|1800799024|376014|7416014|11063799006|5023799004|4143699003|18002099003|56012099006|6133799003|3023799007|4133799003|4013099003|4053099003|22082099003|261021121427099003|261021123027099003|261022075727099003|10067099003|261022115727099003|261022113327099003|261028144727099003|261026135527099003|261026140227099003|261022105027099003|261026121527099003|261026130827099003|261021135927099003|261021130227099003|261009223027099003|261021133027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	8xmcDi8l8Bj0XYTX4hVk8YzoUjREXpvZKXJTm8ZkVSZ1Y678LPcC9t8yBLHZmprxzFKioKee3QkDMyuwaBE9TrTzd2Ht0Vg/Ql6jk6hq+V08aDMVD1Xhu0PXuUzNRDKIRWF7ubL8PNpMQxrwcYrWayKbwnWAfa0XM0bEV3jftR1GHA/Ew3V8LuCBDgGf1TAhcpiMpAJh+sPLudOBDzwgclgZ1kYs8fxdtSOEUDRzz6GGengBSuh3rmdpMunxWmf2O1YxPXCHkkTfBIX3XjS8cPt7L9HWLA3mVyzhFhk/ud5FL3e/dDvN03fnJE2XXDpvZmgrcTMDGRCdhQ8biInVzPaezwG96DTVrNEPK7vVv/9EGKG0HIYBU823pj7RPS/ABaktomVaxcyfqHsJVtAZq4Yj69haZq81vHE2JVMBk6OGxqcfhQP3Fr/r06esyeogYtzSXwOpD4+1wZWKj6WOllTLtgpd1IizwijKdSNdJFW7iMJlYgD2v/t9hPIK8qzLNxzckwr5uoUyHQrlSj8B30pfbKW8mW0UyAK+gGZBAIKMsLChed+ostFYpm8XnBJM5xMb4bk0AkXJM2OrSINNmf7dYpMCzkmu9hPrvZi9EqTAAA7L/PBLn8Kc6jVf43i5
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(6049299003)(23010399003)(366016)(1800799024)(376014)(7416014)(11063799006)(5023799004)(4143699003)(18002099003)(56012099006)(6133799003)(3023799007)(4133799003)(4013099003)(4053099003)(22082099003)(261021121427099003)(261021123027099003)(261022075727099003)(10067099003)(261022115727099003)(261022113327099003)(261028144727099003)(261026135527099003)(261026140227099003)(261022105027099003)(261026121527099003)(261026130827099003)(261021135927099003)(261021130227099003)(261009223027099003)(261021133027099003)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SjR6Z1BhQXRPTXIySnFQOFJ6aWh5Vjh4d3VHUWUzMU5CTVNwdUUza3FYdUl3?=
 =?utf-8?B?eUVEcjVlUDRIL1M4S0hGa0NoZHJIa1VCSW04Z1ovUkxackgzOW93aTZTUGpX?=
 =?utf-8?B?RWFkOVlPb1lQQUV5dDVPc2pnYlJXTFZJVUFnMlp0TkxMUGI0K1RZamNUc21K?=
 =?utf-8?B?RUsxSjBLMk9MQ3JmUmdNUHE1WXZOWnpUVWVJK0dYZnhTQnlDZWxwdFNoWEQ2?=
 =?utf-8?B?ekRUOXZpQVYyRlhMOUJ4TTUrRGdHSFgwQjF4UlYvWmRXTHcvSUkrRmJuanQ2?=
 =?utf-8?B?UU40czB5NHpLUk1qV2RYMlhjVW1OUVpIRHlJRVRpb3BnVEVMZkVGTnk1T3lN?=
 =?utf-8?B?aTY1WGU4bEFaZlQvMUovUFB5RVNzUk5NWU9FVEhRVUdUY25UbFZmaGxTMkZh?=
 =?utf-8?B?OTFsQTlIMm5UUXFPQkhWY3ZmeWZ5Q3JWZGVHOWhBcU55YnBJY1FhQkVlMmcw?=
 =?utf-8?B?STR5MTRQN1h4ZmtIOG5Va1NhV09tY3dVVldlRndqSEZuZndvWjROMis1b0w3?=
 =?utf-8?B?VktoY1htZ3JCRk5FMnFvT0dGM0s3djBnbFlQaTFwdkVjTzJ0NlpHazNwQ0VN?=
 =?utf-8?B?TVdqOTIxUVdYclFwMGtyZ01LYVZwQ0pwOEs4Y3Q2dlR0ek9sTDV2cmJveGt1?=
 =?utf-8?B?MFMvVFhMamFta1g3WldkUHAyTFZWRGMzdlpJOHp4V0FGUGpTbWx6N1dBU2Y1?=
 =?utf-8?B?M1o3VXNQc3ZQT0FLb0lVbGhtdEZWR1lUd24zd2ZBWEkvTG1QY2JraXUvcE9I?=
 =?utf-8?B?ci9zOUV5bER3SzViZGhkenVDendKMWxOcnBwM3BJUGY2eG4zeHlCSWU3SkN4?=
 =?utf-8?B?VzdUTFczM1pCbmtQTG4zbGdZZTQxWEhxS3BYNWt0NnZ3dk9QNG9BOFZQUS9u?=
 =?utf-8?B?TDVLUnphUjBjd25xQlBWU29EdDhwek1FSWpvVmpaUFpVbEFLMk9uQ3FGdER5?=
 =?utf-8?B?b3k3bXNHc3Z1QWhNcUduY3FsVzRpQXQxcXU1dVgwalZJZitFdktRZ0IvNkcr?=
 =?utf-8?B?a3pFRzVUQ0FLRmM1RjFvcTF5K2poSDRPVXdhbFc1V0I3Z0FuQjg0dFB3VnZV?=
 =?utf-8?B?NUZuUlV4R3VEUUx0UUhNQXpxa1M5RGd1Q1VVSVQvc0hLSkRrVE0vVnc1Wjdj?=
 =?utf-8?B?NG9MQVJsOGhNYWxDdnVnWjVwL0IxUjNBeTJlYkFtd2YrSVNIN3F4MjlGcnU1?=
 =?utf-8?B?VWc5anVNZ0lGVlhLYzJ5ZHRPWTZHMFFVZjMrU0hSbWZPc0tXby9sRHNwL0FX?=
 =?utf-8?B?dzRDSUpBVW80dlhLNnA3dlNnaGMzMHUvNHdTSElzVDgyOG5IZjZyL1RuWWVR?=
 =?utf-8?B?UktlVFZIUWZmY2JFRWw0eWMvV2l1U0V1K1VhZ2dWRGl5anY4aHg4cUdPakdx?=
 =?utf-8?B?VnA2bHdxcmxUK2MwYXk1U1BJMUptWUZxWXBkbTlqcUFQTjZ0THk4TjNmSlho?=
 =?utf-8?B?cGM5Nmt4QTk1Qkx6a0pqSXRiemJubGxQUUROV3cyakppMWpVR2JjRGdDNHZH?=
 =?utf-8?B?MllUaE0xUFFnakgrVEhpeFVJQk54cmZZYnpuRlMrM2ZsSmFwWERYeWhrUmM2?=
 =?utf-8?B?NEFFL0JOdUlLS1lRVW13b2lwWmJQYmdJb1pUOGFBWWx3Q2pCQnkzeVBoVVdp?=
 =?utf-8?B?TWZyK0Fzai9RaFpRRTJtd2NNd1p1K3I5dUV4KzdITkltTHF6T2F4NWxZUlRU?=
 =?utf-8?B?b1lBWG5nWWhPMWZkNnRDeEpwRkVhQ3B6T2NCd2o5YlRQY2d2QmMxL2dCNy9F?=
 =?utf-8?B?YW5VT3pHYXNtS2swN3VwaXhlMC9sbTdFdFU1TFMvbmxRNnR1cmF0NEVoM25V?=
 =?utf-8?B?R1pLSHpLNjdBblVad0REUTRTL1JvdjVhOGlJYm5wdjROYnpGUGpaY3I5RG10?=
 =?utf-8?B?TVlzTmF1ZldDR3V0UXVaQnhWZ2t6a0xXdk5WcEUyVnRUU01mU01oRzNGK2xR?=
 =?utf-8?B?ZVBER3NwY1VuNzNsc3lyRmM1VmVORzZua05iK1grM3BvaWNwc254MDNQZTFT?=
 =?utf-8?B?dno1ODNLQTUydC9lN2c0OUJXMjBTUElMZDQ2ZEV3MVA1d01xdUlmQjNaanBw?=
 =?utf-8?B?Yjdkc1ZRbnpEUk1RN1VLeWVvT2dIZWdWcnIzMHYwckdtWjhJWUs0TVdtbEpm?=
 =?utf-8?B?R1BuU245Qk5tclNhYXI5RVZ5VC8vc0JBeHV6OTh0ZkxOQzZNUDZVcDhLV0Ra?=
 =?utf-8?B?dURIVmZNWURSRytUdWJYaVlHL1dZb1RRU1VWZ3JrQXE5WjlZVmd1SlJvVUE3?=
 =?utf-8?B?RWozSGxJSEFrMVhaTHZxQzFFaExzSmZhSVJMYmpCbTJod05jQ1pNRnI0d044?=
 =?utf-8?B?OTl6Y1N5eDk5aEhsUnFUMFgxMzIrLzNHSFFaMFVqdEdZQU9mUWs1Zz09?=
X-Exchange-RoutingPolicyChecked:
	UPzyq7uDuNlWtYqEWtGXqdlk6u0xNXnE9IAQ1oIybyrGgLXopGuHg8QdoKD8aw3HDWHLgYhkkzqugsIPEJOWD/n08CzJBhwTOPCn8wwwG/28+EBiqRlKUQfITUOQlj/Hw8/nBIxWTfJ/vgGAPagoGYs/9Uhyb0oRPMKExgBhKDYAkYezg0SvuGZJdK2fA3+BEhww/OUJoN1iWTESjhPcDxdSzGRFd0BNO1qI5Nl/b+9dFQUZ/rXwbB90T2JSDR/99qurZ+LAMVivd7wcewVAshCvvtozUZ9xZoKzNjFxkAoniKQUnz5IGYXw22zRrUFkqTrjmMxdSfMHCu/FpsFv6g==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	dN40Ts4FQL1n8qdUgI7Bs5GvlKPoQEn48K1gWPlKW5ZrDljuL1feyl4NJWoG54Xbcq3NkwocIY8pQOTYqZqG0MRoCIOpQihM1sb0nkYQTugbsGO9FEQO2aQx7pm7HTIg5S9nFCpP/lm50oa7XfO9vFKVlIGdVW4rGWUpiwRR8+OvtlnYdf6lgSlm+DL5R6eHFHgziUGniEuJf26skg0Z6OP8rJ+Rr6iw7XBwLndocXXmz+LfCfQ86uZzogvjHknp324/BM0agY+mXLfiCV26iGpmPACyq6MkRTeUbBVd3A8DvdfvNExsQCTKflRe79tuIO3eIaMITfNOuDiQ7thPBNPlFfi05WeoO1nspl6GmE4dkxJ8QQfg2DFRIhLnZffrvHnKZuPeENnMjwI5QsShAJW3J948+iUtJeOsOQc1Ab18qvFVII/lt4aT76AovwMFo1NydE0YcczDwTMjB4ZW6g0GOwKoBGylVkaaX+cQktmGjmqo+hh2hOQQvEhrHRmEo5pKOo9f1+sYm9QGzp973NE4fOQNQwTPb14SNg2ucabSC4AP6BioQhVtvU6nX6QcIy9sgfEo/wAT4ncypmDo0GHhsN5El7ETW0gSVPUMAOwz3DwJTZB2NPo6AXKnNJ68
X-OriginatorOrg: westermo.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e7ebcfb7-14c9-411b-1377-08df569ab6f5
X-MS-Exchange-CrossTenant-AuthSource: AS8P192MB2043.EURP192.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 08:51:00.6310
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4b2e9b91-de77-4ca7-8130-c80faee67059
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: u12Pl9e4Ru0NLhsHigfkUSDZ2tVIKiMY3ENdxR+b4nS473YvpsxDqtQt22m+yAN9sYNQqdkTsUJHNJKQFACRgw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2P192MB3387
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
X-OrganizationHeadersPreserved: GV2P192MB3387.EURP192.PROD.OUTLOOK.COM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzNCBTYWx0ZWRfX1uhHL/d0MEnJ
 Bi4vU5SuGuKgjmno8HSGlCaPCOW1960AGTXQRqRbDhUXaFR8Geproykr56wRJLYYDGe31B21iVh
 WbPUH1nxjWcfzv9m7uKk+QrRhvcyIvg=
X-Proofpoint-GUID: e1jgFAHhJz5Hwb9KQ1BkpM6gAa39fAne
X-Authority-Analysis: v=2.4 cv=Vsq2kO2n c=1 sm=1 tr=0 ts=6b1a67fa cx=c_pps
 a=RC8jkn0ZMB72lZm0khYBRA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=8gLI3H-aZtYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tr3XZvuDWTETL0Uaxejn:22 a=8ys4xmT3Mru1TjC2zVq1:22
 a=VwQbUJbxAAAA:8 a=N9GNhs4bAAAA:8 a=pGLkceISAAAA:8 a=Wf40ge9EjUplH2-XACwA:9
 a=eZHgSls0K9ofCXrG:21 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=nAixG7sZBxUSs6QXM4MA:9 a=SHFaSzYlCMBDarcd:21 a=E-yladNfQNEA:10
 a=PZhj9NlD-CKO8hVp7yCs:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzNCBTYWx0ZWRfX+3peJ6W1AK4i
 KMIe0bL0gMn+bKMtRp+AOIpCRYTHd37sek9rbyVofqsr2Ti1Un+hvEMkD+EI4gzVZeAAIoN73lF
 GbK2xq/UeLVImhMfiN7q7tJO/XVsnGSwuIK1w259b9hVGG1CO1LnBSmi2HiQXkvEy8rUt+/BeGJ
 pU7Oab0EmPJXzShHrEODoW6XX8bgAXYrA3KDOFq5bbfXS5paOsqkYOl7HVfyQvSS4KQLigUIfVN
 MHnUo4IdU/Z7+EJbdVXfRAKiD4YQXFs7jQFJjRE1JKd6ZhRhBuEm701U7bidN9WqEGHcrXY3dXr
 PPdPbUF+HnJc1UNkhGgbKmP11vY0lgmN0Qyk7eBPowuqDWQdyLHQPmMndQ+awyM6IbiQwAy7vMN
 KJXkT2v+FWbbM/9fQvcAhuoSVNi2DJDpz7HGk21cFuHu4z84+uAsJYksWATzRXbaoD9gdBmZR78
 jh2YJrO4FChTbbsTX+g==
X-Proofpoint-ORIG-GUID: e1jgFAHhJz5Hwb9KQ1BkpM6gAa39fAne

--------------06R5YYuf2Xb7dA4mBbDfvuXS
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Anton

This seems like a lot of (some non-functional) changes for the sake of 
the change.
The table output of the new checks seems broken.

Attached a version which is a bit less intrusive.
It currently does not assert the correctness of the COS field in erspan.
I'll see if a find a bit time to add an assert on that as well.

Since you explicitly omitted IPv4, the new failures there are expected.
I did not expect a failure when sending "other" frames in IPv6 as outer 
with fixed values.

BR
Matthias

On 08/12/2026 04:38, Anton Danilov wrote:
> Exercise ip6gretap with a key and both ERSPAN header versions over
> IPv4 and IPv6. Send IPv4 and IPv6 Echo Requests directly over each
> tunnel and through a VLAN device on top. Use TTL 33 and DS field 0xb8
> so the inherited outer fields and the expected ERSPAN COS of 5 are
> distinguishable from their defaults. For IPv4 ERSPAN, configure a
> different outer TOS (0x20) and check the COS of the mirrored frame.
>
> Build the capture filter from the headers present in each test case.
> Bound the wait for an Echo Request or ARP request and check COS and
> outer header inheritance independently on the same captured packet.
>
> The existing 72 cases passed on the tested base (3a3cf3118f1f) and
> with v8. On that base the new cases reported two inheritance failures
> on keyed ip6gretap, four inheritance failures on ip6erspan, and four
> COS failures for each outer family when the inner family differed. All
> 28 new checks passed with v8. On net-next d61ae230f2f0, the
> base passed 86/100 and the full v9 series passed 100/100.
>
> Link: https://urldefense.com/v3/__https://lore.kernel.org/netdev/10c07f01-a7dc-452b-be1c-025a8ba28936@westermo.com/__;!!I9LPvj3b!ExR8YwzshP8edFbSGxIEv50rlBQDpDbksE5KuzDepx3w93xH0lU22UbMaIsj63Wm6IqaQz6twO1mCucEbMX4vVyIMPBTsJQ$
> Signed-off-by: Anton Danilov <littlesmilingcloud@gmail.com>
> ---
>   .../selftests/net/l2_tos_ttl_inherit.sh       | 438 ++++++++++--------
>   1 file changed, 234 insertions(+), 204 deletions(-)
>
> diff --git a/tools/testing/selftests/net/l2_tos_ttl_inherit.sh b/tools/testing/selftests/net/l2_tos_ttl_inherit.sh
> index f11756e7df2f..64afc9153115 100755
> --- a/tools/testing/selftests/net/l2_tos_ttl_inherit.sh
> +++ b/tools/testing/selftests/net/l2_tos_ttl_inherit.sh
> @@ -5,8 +5,8 @@
>   #
>   # This script evaluates ip tunnels that are capable of carrying L2 traffic
>   # if they inherit or set the inheritable fields.
> -# Namely these tunnels are: 'gretap', 'vxlan' and 'geneve'.
> -# Checked inheritable fields are: TOS and TTL.
> +# The tunnel types are gretap, vxlan, geneve and erspan.
> +# Check outer TOS and TTL, and the COS in the ERSPAN header.
>   # The outer tunnel protocol of 'IPv4' or 'IPv6' is verified-
>   # As payload frames of type 'IPv4', 'IPv6' and 'other'(ARP) are verified.
>   # In addition this script also checks if forcing a specific field in the
> @@ -27,9 +27,12 @@ fi
>   expected_tos="0x00"
>   expected_ttl="0"
>   failed=false
> +tested=false
> +ping_pid=""
>   
> -readonly NS0=$(mktemp -u ns0-XXXXXXXX)
> -readonly NS1=$(mktemp -u ns1-XXXXXXXX)
> +NS0=$(mktemp -u ns0-XXXXXXXX)
> +NS1=$(mktemp -u ns1-XXXXXXXX)
> +readonly NS0 NS1
>   
>   RUN_NS0="ip netns exec ${NS0}"
>   
> @@ -61,6 +64,14 @@ get_field() {
>   	done
>   	echo "0"
>   }
> +add_tunnel()
> +{
> +	local ns=$1 dev=$2 kind=$3 src=$4 dst=$5
> +	shift 5
> +	[ "$kind" = geneve ] || set -- "$@" local "$src"
> +	LC_ALL=C ip -n "$ns" link add "$dev" type "$kind" remote "$dst" "$@"
> +}
> +
>   setup() {
>   	local type="$1"
>   	local outer="$2"
> @@ -70,32 +81,38 @@ setup() {
>   	local test_tos="0x00"
>   	local test_ttl="0"
>   
> -	# We don't want a test-tos of 0x00,
> -	# because this is the value that we get when no tos is set.
> -	expected_tos="$(get_random_tos)"
> -	while [ "$expected_tos" = "0x00" ]; do
> +	case "$type" in
> +	gre|vxlan|geneve)
> +		# Use a non-default TOS and TTL to distinguish inheritance.
>   		expected_tos="$(get_random_tos)"
> -	done
> -	if [ "$tos_ttl" = "random" ]; then
> -		test_tos="$expected_tos"
> -		tos="fixed $test_tos"
> -	elif [ "$tos_ttl" = "inherit" ]; then
> -		test_tos="$tos_ttl"
> -		tos="inherit $expected_tos"
> -	fi
> -
> -	# We don't want a test-ttl of 64 or 0,
> -	# because 64 is when no ttl is set and 0 is not a valid ttl.
> -	expected_ttl="$(get_random_ttl)"
> -	while [ "$expected_ttl" = "64" ] || [ "$expected_ttl" = "0" ]; do
> +		while [ "$expected_tos" = "0x00" ]; do
> +			expected_tos="$(get_random_tos)"
> +		done
>   		expected_ttl="$(get_random_ttl)"
> -	done
> -
> -	if [ "$tos_ttl" = "random" ]; then
> -		test_ttl="$expected_ttl"
> -		ttl="fixed $test_ttl"
> -	elif [ "$tos_ttl" = "inherit" ]; then
> -		test_ttl="$tos_ttl"
> +		while [ "$expected_ttl" = 64 ] || [ "$expected_ttl" = 0 ]; do
> +			expected_ttl="$(get_random_ttl)"
> +		done
> +		;;
> +	*)
> +		expected_tos=0xb8	# EF gives ERSPAN COS 5
> +		expected_ttl=33
> +		;;
> +	esac
> +	if [ "$tos_ttl" = "inherit" ]; then
> +		test_tos=inherit
> +		test_ttl=inherit
> +	else
> +		test_tos=$expected_tos
> +		test_ttl=$expected_ttl
> +	fi
> +	if [ "$tos_ttl" = "cos" ]; then
> +		# The COS must follow the inner DS field even with fixed outer TOS.
> +		test_tos=0x20
> +		test_ttl=64
> +	fi
> +	local tos="fixed $test_tos" ttl="fixed $test_ttl"
> +	if [ "$tos_ttl" = "inherit" ]; then
> +		tos="inherit $expected_tos"
>   		ttl="inherit $expected_ttl"
>   	fi
>   	printf "│%7s │%6s │%6s │%13s │%13s │%6s │" \
> @@ -104,6 +121,7 @@ setup() {
>   	# Create netns NS0 and NS1 and connect them with a veth pair
>   	ip netns add "${NS0}"
>   	ip netns add "${NS1}"
> +	ERR=1
>   	ip link add name veth0 netns "${NS0}" type veth \
>   		peer name veth1 netns "${NS1}"
>   	ip -netns "${NS0}" link set dev veth0 up
> @@ -111,53 +129,57 @@ setup() {
>   	ip -netns "${NS0}" address flush dev veth0
>   	ip -netns "${NS1}" address flush dev veth1
>   
> -	local local_addr1=""
> -	local local_addr2=""
> -	if [ "$type" = "gre" ] || [ "$type" = "vxlan" ]; then
> -		if [ "$outer" = "4" ]; then
> -			local_addr1="local 198.18.0.1"
> -			local_addr2="local 198.18.0.2"
> -		elif [ "$outer" = "6" ]; then
> -			local_addr1="local fdd1:ced0:5d88:3fce::1"
> -			local_addr2="local fdd1:ced0:5d88:3fce::2"
> -		fi
> -	fi
> -	local vxlan=""
> -	if [ "$type" = "vxlan" ]; then
> -		vxlan="vni 100 dstport 4789"
> -	fi
> -	local geneve=""
> -	if [ "$type" = "geneve" ]; then
> -		geneve="vni 100"
> +	local addr1 addr2 kind error
> +	if [ "$outer" = 4 ]; then
> +		addr1=198.18.0.1
> +		addr2=198.18.0.2
> +		ip -n "$NS0" addr add "$addr1/24" dev veth0
> +		ip -n "$NS1" addr add "$addr2/24" dev veth1
> +	else
> +		addr1=fdd1:ced0:5d88:3fce::1
> +		addr2=fdd1:ced0:5d88:3fce::2
> +		ip -n "$NS0" addr add "$addr1/64" dev veth0 nodad
> +		ip -n "$NS1" addr add "$addr2/64" dev veth1 nodad
>   	fi
> -	# Create tunnel and assign outer IPv4/IPv6 addresses
> -	if [ "$outer" = "4" ]; then
> -		if [ "$type" = "gre" ]; then
> -			type="gretap"
> +	set -- tos "$test_tos" ttl "$test_ttl"
> +	case "$type" in
> +	gre|gre-key)
> +		kind=gretap
> +		[ "$outer" = 4 ] || kind=ip6gretap
> +		[ "$type" = gre ] || set -- "$@" key 1 encaplimit none
> +		;;
> +	erspan1|erspan2)
> +		kind=erspan
> +		if [ "$type" = erspan1 ]; then
> +			set -- "$@" seq key 1 erspan_ver 1 erspan 1
> +		else
> +			set -- "$@" seq key 1 erspan_ver 2 erspan_dir ingress erspan_hwid 1
>   		fi
> -		ip -netns "${NS0}" address add 198.18.0.1/24 dev veth0
> -		ip -netns "${NS1}" address add 198.18.0.2/24 dev veth1
> -		ip -netns "${NS0}" link add name tep0 type $type $local_addr1 \
> -			remote 198.18.0.2 tos $test_tos ttl $test_ttl         \
> -			$vxlan $geneve
> -		ip -netns "${NS1}" link add name tep1 type $type $local_addr2 \
> -			remote 198.18.0.1 tos $test_tos ttl $test_ttl         \
> -			$vxlan $geneve
> -	elif [ "$outer" = "6" ]; then
> -		if [ "$type" = "gre" ]; then
> -			type="ip6gretap"
> +		if [ "$outer" = 6 ]; then
> +			kind=ip6erspan
> +			set -- "$@" encaplimit none
>   		fi
> -		ip -netns "${NS0}" address add fdd1:ced0:5d88:3fce::1/64 \
> -			dev veth0 nodad
> -		ip -netns "${NS1}" address add fdd1:ced0:5d88:3fce::2/64 \
> -			dev veth1 nodad
> -		ip -netns "${NS0}" link add name tep0 type $type $local_addr1 \
> -			remote fdd1:ced0:5d88:3fce::2 tos $test_tos           \
> -			ttl $test_ttl $vxlan $geneve
> -		ip -netns "${NS1}" link add name tep1 type $type $local_addr2 \
> -			remote fdd1:ced0:5d88:3fce::1 tos $test_tos           \
> -			ttl $test_ttl $vxlan $geneve
> +		;;
> +	vxlan) kind=vxlan; set -- "$@" vni 100 dstport 4789 ;;
> +	geneve) kind=geneve; set -- "$@" vni 100 ;;
> +	esac
> +
> +	if ! error=$(add_tunnel "$NS0" tep0 "$kind" "$addr1" "$addr2" "$@" 2>&1); then
> +		case "$type" in
> +		gre-key|erspan1|erspan2)
> +			case "$error" in
> +			*"not supported"*|*"Unknown device type"*|*"is unknown"*)
> +				skip_variant=true
> +				printf '   SKIP │ %s\n' "$error"
> +				return
> +				;;
> +			esac
> +			;;
> +		esac
> +		echo "$error" >&2
> +		exit 1
>   	fi
> +	add_tunnel "$NS1" tep1 "$kind" "$addr2" "$addr1" "$@"
>   
>   	# Bring L2-tunnel link up and create VLAN on top
>   	ip -netns "${NS0}" link set tep0 up
> @@ -189,6 +211,91 @@ setup() {
>   		ip -netns "${NS1}" address add fdd4:96cf:4eae:443b::2/64 \
>   			dev ${parent}1 nodad
>   	fi
> +	case "$type" in
> +	gre-key|erspan1|erspan2)
> +		local dst=198.19.0.2
> +		[ "$inner" = 4 ] || dst=fdd4:96cf:4eae:443b::2
> +		ip -n "$NS0" neigh replace "$dst" lladdr 00:00:5e:00:53:01 \
> +			nud permanent dev "${parent}0"
> +		;;
> +	esac
> +}
> +
> +# Offsets are relative to the outer IP header on the veth underlay.
> +capture_filter()
> +{
> +	local outer=$1 inner=$2 vlan=$3 ip hlen proto_at proto l2 etype
> +	if [ "$outer" = 4 ]; then
> +		ip=ip hlen=20 proto_at=9
> +	else
> +		ip=ip6 hlen=40 proto_at=6
> +	fi
> +	case "$type" in
> +	gre)
> +		# The original IPv6 GRE cases have an eight-byte encap limit option.
> +		if [ "$outer" = 6 ]; then
> +			hlen=48
> +			proto_at=40
> +		fi
> +		proto=47 l2=$((hlen + 4))
> +		;;
> +	gre-key) proto=47 l2=$((hlen + 8)) ;;
> +	erspan1) proto=47 l2=$((hlen + 8 + 8)) ;;
> +	erspan2) proto=47 l2=$((hlen + 8 + 12)) ;;
> +	vxlan|geneve) proto=17 l2=$((hlen + 8 + 8)) ;;
> +	esac
> +	local filter="${ip}[$proto_at] = $proto"
> +	case "$type" in
> +	gre|gre-key) filter="$filter and ${ip}[$((hlen + 2)):2] = 0x6558" ;;
> +	erspan1) filter="$filter and ${ip}[$((hlen + 2)):2] = 0x88be" ;;
> +	erspan2) filter="$filter and ${ip}[$((hlen + 2)):2] = 0x22eb" ;;
> +	esac
> +	etype=$((l2 + 12))
> +	if $vlan; then
> +		filter="$filter and ${ip}[$etype:2] = 0x8100"
> +		etype=$((etype + 4))
> +	fi
> +	local nh=$((etype + 2))
> +	case "$inner" in
> +	4)
> +		echo "$filter and ${ip}[$etype:2] = 0x0800 and
> +		      ${ip}[$((nh + 9))] = 1 and ${ip}[$((nh + 20))] = 8"
> +		;;
> +	6)
> +		echo "$filter and ${ip}[$etype:2] = 0x86dd and
> +		      ${ip}[$((nh + 6))] = 58 and ${ip}[$((nh + 40))] = 128"
> +		;;
> +	other)
> +		echo "$filter and ${ip}[$etype:2] = 0x0806 and
> +		      ${ip}[$((nh + 6)):2] = 1"
> +		;;
> +	esac
> +}
> +
> +# Query the same captured request even when its COS differs from the expected one.
> +check_cos()
> +{
> +	local outer=$1 ip=ip offset=30 cos match
> +	if [ "$outer" = 6 ]; then
> +		ip=ip6
> +		offset=50
> +	fi
> +	# Outer IP (20 or 40), GRE with sequence (8), third ERSPAN byte.
> +	# Try the expected value first; decode other values for the failure message.
> +	for cos in 5 0 1 2 3 4 6 7; do
> +		match=$(tcpdump -nr "$pcap" "${ip}[$offset] >> 5 = $cos" 2>/dev/null)
> +		if [ -n "$match" ]; then
> +			if [ "$cos" = 5 ]; then
> +				echo "  COS 5 OK"
> +			else
> +				echo "  COS FAIL: expected 5, got $cos"
> +				failed=true
> +			fi
> +			return
> +		fi
> +	done
> +	echo "  COS FAIL: missing ERSPAN header"
> +	failed=true
>   }
>   
>   verify() {
> @@ -197,7 +304,7 @@ verify() {
>   	local tos_ttl="$3"
>   	local vlan="$4"
>   
> -	local ping_pid out captured_tos captured_ttl result
> +	local out captured_tos captured_ttl result
>   
>   	local ping_dst
>   	if [ "$inner" = "4" ]; then
> @@ -207,143 +314,34 @@ verify() {
>   	elif [ "$inner" = "other" ]; then
>   		ping_dst="198.19.0.3" # Generates ARPs which are not IPv4/IPv6
>   	fi
> -	if [ "$tos_ttl" = "inherit" ]; then
> +	if [ "$tos_ttl" != "random" ]; then
>   		${RUN_NS0} ping -i 0.1 $ping_dst -Q "$expected_tos"          \
>   			 -t "$expected_ttl" 2>/dev/null 1>&2 & ping_pid="$!"
>   	else
>   		${RUN_NS0} ping -i 0.1 $ping_dst 2>/dev/null 1>&2 & ping_pid="$!"
>   	fi
> -	local tunnel_type_offset tunnel_type_proto req_proto_offset req_offset
> -	if [ "$type" = "gre" ]; then
> -		tunnel_type_proto="0x2f"
> -	elif [ "$type" = "vxlan" ] || [ "$type" = "geneve" ]; then
> -		tunnel_type_proto="0x11"
> +	tested=true
> +	local captured=true filter
> +	filter=$(capture_filter "$outer" "$inner" "$vlan")
> +	timeout 5 ip netns exec "$NS0" tcpdump --immediate-mode -p -c 1 -n -i veth0 \
> +		-w - "$filter" > "$pcap" 2>/dev/null || captured=false
> +	kill "$ping_pid" 2>/dev/null || true
> +	wait "$ping_pid" 2>/dev/null || true
> +	ping_pid=""
> +	if ! $captured; then
> +		echo "   FAIL │ no matching capture"
> +		failed=true
> +		return
>   	fi
> -	if [ "$outer" = "4" ]; then
> -		tunnel_type_offset="9"
> -		if [ "$inner" = "4" ]; then
> -			req_proto_offset="47"
> -			req_offset="58"
> -			if [ "$type" = "vxlan" ] || [ "$type" = "geneve" ]; then
> -				req_proto_offset="$((req_proto_offset + 12))"
> -				req_offset="$((req_offset + 12))"
> -			fi
> -			if $vlan; then
> -				req_proto_offset="$((req_proto_offset + 4))"
> -				req_offset="$((req_offset + 4))"
> -			fi
> -			out="$(${RUN_NS0} tcpdump --immediate-mode -p -c 1 -v \
> -				-i veth0 -n                                   \
> -				ip[$tunnel_type_offset] = $tunnel_type_proto and \
> -				ip[$req_proto_offset] = 0x01 and              \
> -				ip[$req_offset] = 0x08 2>/dev/null            \
> -				| head -n 1)"
> -		elif [ "$inner" = "6" ]; then
> -			req_proto_offset="44"
> -			req_offset="78"
> -			if [ "$type" = "vxlan" ] || [ "$type" = "geneve" ]; then
> -				req_proto_offset="$((req_proto_offset + 12))"
> -				req_offset="$((req_offset + 12))"
> -			fi
> -			if $vlan; then
> -				req_proto_offset="$((req_proto_offset + 4))"
> -				req_offset="$((req_offset + 4))"
> -			fi
> -			out="$(${RUN_NS0} tcpdump --immediate-mode -p -c 1 -v \
> -				-i veth0 -n                                   \
> -				ip[$tunnel_type_offset] = $tunnel_type_proto and \
> -				ip[$req_proto_offset] = 0x3a and              \
> -				ip[$req_offset] = 0x80 2>/dev/null            \
> -				| head -n 1)"
> -		elif [ "$inner" = "other" ]; then
> -			req_proto_offset="36"
> -			req_offset="45"
> -			if [ "$type" = "vxlan" ] || [ "$type" = "geneve" ]; then
> -				req_proto_offset="$((req_proto_offset + 12))"
> -				req_offset="$((req_offset + 12))"
> -			fi
> -			if $vlan; then
> -				req_proto_offset="$((req_proto_offset + 4))"
> -				req_offset="$((req_offset + 4))"
> -			fi
> -			if [ "$tos_ttl" = "inherit" ]; then
> -				expected_tos="0x00"
> -				expected_ttl="64"
> -			fi
> -			out="$(${RUN_NS0} tcpdump --immediate-mode -p -c 1 -v \
> -				-i veth0 -n                                   \
> -				ip[$tunnel_type_offset] = $tunnel_type_proto and \
> -				ip[$req_proto_offset] = 0x08 and              \
> -				ip[$((req_proto_offset + 1))] = 0x06 and      \
> -				ip[$req_offset] = 0x01 2>/dev/null            \
> -				| head -n 1)"
> -		fi
> -	elif [ "$outer" = "6" ]; then
> -		if [ "$type" = "gre" ]; then
> -			tunnel_type_offset="40"
> -		elif [ "$type" = "vxlan" ] || [ "$type" = "geneve" ]; then
> -			tunnel_type_offset="6"
> -		fi
> -		if [ "$inner" = "4" ]; then
> -			local req_proto_offset="75"
> -			local req_offset="86"
> -			if [ "$type" = "vxlan" ] || [ "$type" = "geneve" ]; then
> -				req_proto_offset="$((req_proto_offset + 4))"
> -				req_offset="$((req_offset + 4))"
> -			fi
> -			if $vlan; then
> -				req_proto_offset="$((req_proto_offset + 4))"
> -				req_offset="$((req_offset + 4))"
> -			fi
> -			out="$(${RUN_NS0} tcpdump --immediate-mode -p -c 1 -v \
> -				-i veth0 -n                                   \
> -				ip6[$tunnel_type_offset] = $tunnel_type_proto and \
> -				ip6[$req_proto_offset] = 0x01 and             \
> -				ip6[$req_offset] = 0x08 2>/dev/null           \
> -				| head -n 1)"
> -		elif [ "$inner" = "6" ]; then
> -			local req_proto_offset="72"
> -			local req_offset="106"
> -			if [ "$type" = "vxlan" ] || [ "$type" = "geneve" ]; then
> -				req_proto_offset="$((req_proto_offset + 4))"
> -				req_offset="$((req_offset + 4))"
> -			fi
> -			if $vlan; then
> -				req_proto_offset="$((req_proto_offset + 4))"
> -				req_offset="$((req_offset + 4))"
> -			fi
> -			out="$(${RUN_NS0} tcpdump --immediate-mode -p -c 1 -v \
> -				-i veth0 -n                                   \
> -				ip6[$tunnel_type_offset] = $tunnel_type_proto and \
> -				ip6[$req_proto_offset] = 0x3a and             \
> -				ip6[$req_offset] = 0x80 2>/dev/null           \
> -				| head -n 1)"
> -		elif [ "$inner" = "other" ]; then
> -			local req_proto_offset="64"
> -			local req_offset="73"
> -			if [ "$type" = "vxlan" ] || [ "$type" = "geneve" ]; then
> -				req_proto_offset="$((req_proto_offset + 4))"
> -				req_offset="$((req_offset + 4))"
> -			fi
> -			if $vlan; then
> -				req_proto_offset="$((req_proto_offset + 4))"
> -				req_offset="$((req_offset + 4))"
> -			fi
> -			if [ "$tos_ttl" = "inherit" ]; then
> -				expected_tos="0x00"
> -				expected_ttl="64"
> -			fi
> -			out="$(${RUN_NS0} tcpdump --immediate-mode -p -c 1 -v \
> -				-i veth0 -n                                   \
> -				ip6[$tunnel_type_offset] = $tunnel_type_proto and \
> -				ip6[$req_proto_offset] = 0x08 and             \
> -				ip6[$((req_proto_offset + 1))] = 0x06 and     \
> -				ip6[$req_offset] = 0x01 2>/dev/null           \
> -				| head -n 1)"
> -		fi
> +	if [ "$tos_ttl" = cos ]; then
> +		check_cos "$outer"
> +		return
> +	fi
> +	out=$(tcpdump -n -v -r "$pcap" 2>/dev/null | head -n 1)
> +	if [ "$inner" = other ] && [ "$tos_ttl" = inherit ]; then
> +		expected_tos=0x00
> +		expected_ttl=64
>   	fi
> -	kill -9 $ping_pid
> -	wait $ping_pid 2>/dev/null || true
>   	result="FAIL"
>   	if [ "$outer" = "4" ]; then
>   		captured_ttl="$(get_field "ttl" "$out")"
> @@ -376,6 +374,9 @@ verify() {
>   		fi
>   		printf "│%71s│\n" " "
>   	fi
> +	case "$type" in
> +	erspan1|erspan2) check_cos "$outer" ;;
> +	esac
>   }
>   
>   cleanup() {
> @@ -391,7 +392,12 @@ exit_handler() {
>   	# correct error code.
>   	set +e
>   
> +	if [ -n "$ping_pid" ]; then
> +		kill "$ping_pid" 2>/dev/null
> +		wait "$ping_pid" 2>/dev/null
> +	fi
>   	cleanup
> +	rm -f "$pcap"
>   
>   	exit $ERR
>   }
> @@ -405,13 +411,14 @@ interrupted() {
>   }
>   
>   set -e
> +pcap=$(mktemp)
>   trap exit_handler EXIT
>   trap interrupted INT
>   
>   printf "┌────────┬───────┬───────┬──────────────┬"
>   printf "──────────────┬───────┬────────┐\n"
>   for type in gre vxlan geneve; do
> -	if ! $(modprobe "$type" 2>/dev/null); then
> +	if ! modprobe "$type" 2>/dev/null; then
>   		continue
>   	fi
>   	for outer in 4 6; do
> @@ -434,6 +441,27 @@ for type in gre vxlan geneve; do
>   		done
>   	done
>   done
> +for type in gre-key erspan1 erspan2; do
> +	for outer in 4 6; do
> +		if [ "$type" = gre-key ] && [ "$outer" = 4 ]; then
> +			continue
> +		fi
> +		tos_ttl=inherit
> +		[ "$outer" = 6 ] || tos_ttl=cos
> +		skip_variant=false
> +		for inner in 4 6; do
> +			for vlan in false true; do
> +				setup "$type" "$outer" "$inner" "$tos_ttl" "$vlan"
> +				if $skip_variant; then
> +					cleanup
> +					break 2
> +				fi
> +				verify "$outer" "$inner" "$tos_ttl" "$vlan"
> +				cleanup
> +			done
> +		done
> +	done
> +done
>   printf "└────────┴───────┴───────┴──────────────┴"
>   printf "──────────────┴───────┴────────┘\n"
>   
> @@ -441,6 +469,8 @@ printf "──────────────┴───────┴─
>   # Set ERR appropriately: it will be returned by the exit handler.
>   if $failed; then
>   	ERR=1
> -else
> +elif $tested; then
>   	ERR=0
> +else
> +	ERR=4
>   fi
--------------06R5YYuf2Xb7dA4mBbDfvuXS
Content-Type: application/x-shellscript;
 name="l2_tos_ttl_inherit-extend_with_erspan.sh"
Content-Disposition: attachment;
 filename="l2_tos_ttl_inherit-extend_with_erspan.sh"
Content-Transfer-Encoding: base64

IyEvYmluL3NoCiMgU1BEWC1MaWNlbnNlLUlkZW50aWZpZXI6IEdQTC0yLjAKCiMgQXV0aG9yOiBN
YXR0aGlhcyBNYXkgPG1hdHRoaWFzLm1heUB3ZXN0ZXJtby5jb20+CiMKIyBUaGlzIHNjcmlwdCBl
dmFsdWF0ZXMgaXAgdHVubmVscyB0aGF0IGFyZSBjYXBhYmxlIG9mIGNhcnJ5aW5nIEwyIHRyYWZm
aWMKIyBpZiB0aGV5IGluaGVyaXQgb3Igc2V0IHRoZSBpbmhlcml0YWJsZSBmaWVsZHMuCiMgTmFt
ZWx5IHRoZXNlIHR1bm5lbHMgYXJlOiAnZ3JldGFwJywgJ3Z4bGFuJyBhbmQgJ2dlbmV2ZScuCiMg
Q2hlY2tlZCBpbmhlcml0YWJsZSBmaWVsZHMgYXJlOiBUT1MgYW5kIFRUTC4KIyBUaGUgb3V0ZXIg
dHVubmVsIHByb3RvY29sIG9mICdJUHY0JyBvciAnSVB2NicgaXMgdmVyaWZpZWQtCiMgQXMgcGF5
bG9hZCBmcmFtZXMgb2YgdHlwZSAnSVB2NCcsICdJUHY2JyBhbmQgJ290aGVyJyhBUlApIGFyZSB2
ZXJpZmllZC4KIyBJbiBhZGRpdGlvbiB0aGlzIHNjcmlwdCBhbHNvIGNoZWNrcyBpZiBmb3JjaW5n
IGEgc3BlY2lmaWMgZmllbGQgaW4gdGhlCiMgb3V0ZXIgaGVhZGVyIGlzIHdvcmtpbmcuCgojIFJl
dHVybiA0IGJ5IGRlZmF1bHQgKEtzZWxmdGVzdCBTS0lQIGNvZGUpCkVSUj00CgppZiBbICIkKGlk
IC11KSIgIT0gIjAiIF07IHRoZW4KCWVjaG8gIlBsZWFzZSBydW4gYXMgcm9vdC4iCglleGl0ICRF
UlIKZmkKaWYgISB3aGljaCB0Y3BkdW1wID4gL2Rldi9udWxsIDI+JjE7IHRoZW4KCWVjaG8gIk5v
IHRjcGR1bXAgZm91bmQuIFJlcXVpcmVkIGZvciB0aGlzIHRlc3QuIgoJZXhpdCAkRVJSCmZpCgpl
eHBlY3RlZF90b3M9IjB4MDAiCmV4cGVjdGVkX3R0bD0iMCIKZmFpbGVkPWZhbHNlCgpyZWFkb25s
eSBOUzA9JChta3RlbXAgLXUgbnMwLVhYWFhYWFhYKQpyZWFkb25seSBOUzE9JChta3RlbXAgLXUg
bnMxLVhYWFhYWFhYKQoKUlVOX05TMD0iaXAgbmV0bnMgZXhlYyAke05TMH0iCgpnZXRfcmFuZG9t
X3RvcygpIHsKCSMgR2V0IGEgcmFuZG9tIGhleCB0b3MgdmFsdWUgYmV0d2VlbiAweDAwIGFuZCAw
eGZjLCBhIG11bHRpcGxlIG9mIDQKCWVjaG8gIjB4JCh0ciAtZGMgJzAtOWEtZicgPCAvZGV2L3Vy
YW5kb20gfCBoZWFkIC1jIDEpXAokKHRyIC1kYyAnMDQ4YycgPCAvZGV2L3VyYW5kb20gfCBoZWFk
IC1jIDEpIgp9CmdldF9yYW5kb21fdHRsKCkgewoJIyBHZXQgYSByYW5kb20gZGVjIHZhbHVlIGJl
dHdlZW4gMCBhbmQgMjU1CglwcmludGYgIiVkIiAiMHgkKHRyIC1kYyAnMC05YS1mJyA8IC9kZXYv
dXJhbmRvbSB8IGhlYWQgLWMgMikiCn0KZ2V0X2ZpZWxkKCkgewoJIyBFeHBlY3RzIHRvIGdldCB0
aGUgJ2hlYWQgLW4gMScgb2YgYSBjYXB0dXJlZCBmcmFtZSBieSB0Y3BkdW1wLgoJIyBQYXJzZXMg
dGhpcyBmaXJzdCBsaW5lIGFuZCByZXR1cm5zIHRoZSBzcGVjaWZpZWQgZmllbGQuCglsb2NhbCBm
aWVsZD0iJDEiCglsb2NhbCBpbnB1dD0iJDIiCglsb2NhbCBmb3VuZD1mYWxzZQoJaW5wdXQ9IiQo
ZWNobyAiJGlucHV0IiB8IHRyIC1kICcoKSwnKSIKCWZvciBpbnB1dF9maWVsZCBpbiAkaW5wdXQ7
IGRvCgkJaWYgJGZvdW5kOyB0aGVuCgkJCWVjaG8gIiRpbnB1dF9maWVsZCIKCQkJcmV0dXJuCgkJ
ZmkKCQkjIFRoZSBuZXh0IGZpZWxkIHRoYXQgd2UgaXRlcmF0ZSBvdmVyIGlzIHRoZSBsb29rZWQg
Zm9yIHZhbHVlCgkJaWYgWyAiJGlucHV0X2ZpZWxkIiA9ICIkZmllbGQiIF07IHRoZW4KCQkJZm91
bmQ9dHJ1ZQoJCWZpCglkb25lCgllY2hvICIwIgp9CnNldHVwKCkgewoJbG9jYWwgdHlwZT0iJDEi
Cglsb2NhbCBvdXRlcj0iJDIiCglsb2NhbCBpbm5lcj0iJDMiCglsb2NhbCB0b3NfdHRsPSIkNCIK
CWxvY2FsIHZsYW49IiQ1IgoJbG9jYWwga2V5PSIkNiIKCWxvY2FsIHZlcnNpb249IiQ3IgoJbG9j
YWwgdGVzdF90b3M9IjB4MDAiCglsb2NhbCB0ZXN0X3R0bD0iMCIKCgkjIFdlIGRvbid0IHdhbnQg
YSB0ZXN0LXRvcyBvZiAweDAwLAoJIyBiZWNhdXNlIHRoaXMgaXMgdGhlIHZhbHVlIHRoYXQgd2Ug
Z2V0IHdoZW4gbm8gdG9zIGlzIHNldC4KCWV4cGVjdGVkX3Rvcz0iJChnZXRfcmFuZG9tX3Rvcyki
Cgl3aGlsZSBbICIkZXhwZWN0ZWRfdG9zIiA9ICIweDAwIiBdOyBkbwoJCWV4cGVjdGVkX3Rvcz0i
JChnZXRfcmFuZG9tX3RvcykiCglkb25lCglpZiBbICIkdG9zX3R0bCIgPSAicmFuZG9tIiBdOyB0
aGVuCgkJdGVzdF90b3M9IiRleHBlY3RlZF90b3MiCgkJdG9zPSJmaXhlZCAkdGVzdF90b3MiCgll
bGlmIFsgIiR0b3NfdHRsIiA9ICJpbmhlcml0IiBdOyB0aGVuCgkJdGVzdF90b3M9IiR0b3NfdHRs
IgoJCXRvcz0iaW5oZXJpdCAkZXhwZWN0ZWRfdG9zIgoJZmkKCgkjIFdlIGRvbid0IHdhbnQgYSB0
ZXN0LXR0bCBvZiA2NCBvciAwLAoJIyBiZWNhdXNlIDY0IGlzIHdoZW4gbm8gdHRsIGlzIHNldCBh
bmQgMCBpcyBub3QgYSB2YWxpZCB0dGwuCglleHBlY3RlZF90dGw9IiQoZ2V0X3JhbmRvbV90dGwp
IgoJd2hpbGUgWyAiJGV4cGVjdGVkX3R0bCIgPSAiNjQiIF0gfHwgWyAiJGV4cGVjdGVkX3R0bCIg
PSAiMCIgXTsgZG8KCQlleHBlY3RlZF90dGw9IiQoZ2V0X3JhbmRvbV90dGwpIgoJZG9uZQoKCWlm
IFsgIiR0b3NfdHRsIiA9ICJyYW5kb20iIF07IHRoZW4KCQl0ZXN0X3R0bD0iJGV4cGVjdGVkX3R0
bCIKCQl0dGw9ImZpeGVkICR0ZXN0X3R0bCIKCWVsaWYgWyAiJHRvc190dGwiID0gImluaGVyaXQi
IF07IHRoZW4KCQl0ZXN0X3R0bD0iJHRvc190dGwiCgkJdHRsPSJpbmhlcml0ICRleHBlY3RlZF90
dGwiCglmaQoJcHJpbnRmICLilIIlN3Mg4pSCJTZzIOKUgiU2cyDilIIlMTNzIOKUgiUxM3Mg4pSC
JTZzIOKUgiU2cyDilIIlMnMg4pSCIiBcCgkiJHR5cGUiICIkb3V0ZXIiICIkaW5uZXIiICIkdG9z
IiAiJHR0bCIgIiR2bGFuIiAiJGtleSIgIiR2ZXJzaW9uIgoKCSMgQ3JlYXRlIG5ldG5zIE5TMCBh
bmQgTlMxIGFuZCBjb25uZWN0IHRoZW0gd2l0aCBhIHZldGggcGFpcgoJaXAgbmV0bnMgYWRkICIk
e05TMH0iCglpcCBuZXRucyBhZGQgIiR7TlMxfSIKCWlwIGxpbmsgYWRkIG5hbWUgdmV0aDAgbmV0
bnMgIiR7TlMwfSIgdHlwZSB2ZXRoIFwKCQlwZWVyIG5hbWUgdmV0aDEgbmV0bnMgIiR7TlMxfSIK
CWlwIC1uZXRucyAiJHtOUzB9IiBsaW5rIHNldCBkZXYgdmV0aDAgdXAKCWlwIC1uZXRucyAiJHtO
UzF9IiBsaW5rIHNldCBkZXYgdmV0aDEgdXAKCWlwIC1uZXRucyAiJHtOUzB9IiBhZGRyZXNzIGZs
dXNoIGRldiB2ZXRoMAoJaXAgLW5ldG5zICIke05TMX0iIGFkZHJlc3MgZmx1c2ggZGV2IHZldGgx
CgoJbG9jYWwgbG9jYWxfYWRkcjE9IiIKCWxvY2FsIGxvY2FsX2FkZHIyPSIiCglpZiBbICIkdHlw
ZSIgPSAiZ3JlIiBdIHx8IFsgIiR0eXBlIiA9ICJlcnNwYW4iIF0gfHwKCSAgIFsgIiR0eXBlIiA9
ICJ2eGxhbiIgXTsgdGhlbgoJCWlmIFsgIiRvdXRlciIgPSAiNCIgXTsgdGhlbgoJCQlsb2NhbF9h
ZGRyMT0ibG9jYWwgMTk4LjE4LjAuMSIKCQkJbG9jYWxfYWRkcjI9ImxvY2FsIDE5OC4xOC4wLjIi
CgkJZWxpZiBbICIkb3V0ZXIiID0gIjYiIF07IHRoZW4KCQkJbG9jYWxfYWRkcjE9ImxvY2FsIGZk
ZDE6Y2VkMDo1ZDg4OjNmY2U6OjEiCgkJCWxvY2FsX2FkZHIyPSJsb2NhbCBmZGQxOmNlZDA6NWQ4
ODozZmNlOjoyIgoJCWZpCglmaQoJbG9jYWwgZ3JlPSIiCglpZiBbIC1uICIka2V5IiBdICYmICRr
ZXk7IHRoZW4KCQlncmU9ImtleSAxMDAiCglmaQoJbG9jYWwgZXJzcGFuPSIiCglpZiBbICIkdHlw
ZSIgPSAiZXJzcGFuIiBdOyB0aGVuCgkJZXJzcGFuPSJzZXEga2V5IDIwMCBlcnNwYW5fdmVyICR2
ZXJzaW9uIgoJCWlmIFsgIiR2ZXJzaW9uIiA9ICIxIiBdOyB0aGVuCgkJCWVyc3Bhbj0iJGVyc3Bh
biBlcnNwYW4gMzAwIgoJCWVsaWYgWyAiJHZlcnNpb24iID0gIjIiIF07IHRoZW4KCQkJZXJzcGFu
PSIkZXJzcGFuIGVyc3Bhbl9kaXIgaW5ncmVzcyBlcnNwYW5faHdpZCA3IgoJCWZpCglmaQoJbG9j
YWwgdnhsYW49IiIKCWlmIFsgIiR0eXBlIiA9ICJ2eGxhbiIgXTsgdGhlbgoJCXZ4bGFuPSJ2bmkg
MTAwIGRzdHBvcnQgNDc4OSIKCWZpCglsb2NhbCBnZW5ldmU9IiIKCWlmIFsgIiR0eXBlIiA9ICJn
ZW5ldmUiIF07IHRoZW4KCQlnZW5ldmU9InZuaSAxMDAiCglmaQoJIyBDcmVhdGUgdHVubmVsIGFu
ZCBhc3NpZ24gb3V0ZXIgSVB2NC9JUHY2IGFkZHJlc3NlcwoJaWYgWyAiJG91dGVyIiA9ICI0IiBd
OyB0aGVuCgkJaWYgWyAiJHR5cGUiID0gImdyZSIgXTsgdGhlbgoJCQl0eXBlPSJncmV0YXAiCgkJ
ZmkKCQlpcCAtbmV0bnMgIiR7TlMwfSIgYWRkcmVzcyBhZGQgMTk4LjE4LjAuMS8yNCBkZXYgdmV0
aDAKCQlpcCAtbmV0bnMgIiR7TlMxfSIgYWRkcmVzcyBhZGQgMTk4LjE4LjAuMi8yNCBkZXYgdmV0
aDEKCQlpcCAtbmV0bnMgIiR7TlMwfSIgbGluayBhZGQgbmFtZSB0ZXAwIHR5cGUgJHR5cGUgJGxv
Y2FsX2FkZHIxIFwKCQkJcmVtb3RlIDE5OC4xOC4wLjIgdG9zICR0ZXN0X3RvcyB0dGwgJHRlc3Rf
dHRsICAgICAgICAgXAoJCQkkdnhsYW4gJGdlbmV2ZSAkZ3JlICRlcnNwYW4KCQlpcCAtbmV0bnMg
IiR7TlMxfSIgbGluayBhZGQgbmFtZSB0ZXAxIHR5cGUgJHR5cGUgJGxvY2FsX2FkZHIyIFwKCQkJ
cmVtb3RlIDE5OC4xOC4wLjEgdG9zICR0ZXN0X3RvcyB0dGwgJHRlc3RfdHRsICAgICAgICAgXAoJ
CQkkdnhsYW4gJGdlbmV2ZSAkZ3JlICRlcnNwYW4KCWVsaWYgWyAiJG91dGVyIiA9ICI2IiBdOyB0
aGVuCgkJaWYgWyAiJHR5cGUiID0gImdyZSIgXTsgdGhlbgoJCQl0eXBlPSJpcDZncmV0YXAiCgkJ
ZmkKCQlpZiBbICIkdHlwZSIgPSAiZXJzcGFuIiBdOyB0aGVuCgkJCXR5cGU9ImlwNmVyc3BhbiIK
CQlmaQoJCWlwIC1uZXRucyAiJHtOUzB9IiBhZGRyZXNzIGFkZCBmZGQxOmNlZDA6NWQ4ODozZmNl
OjoxLzY0IFwKCQkJZGV2IHZldGgwIG5vZGFkCgkJaXAgLW5ldG5zICIke05TMX0iIGFkZHJlc3Mg
YWRkIGZkZDE6Y2VkMDo1ZDg4OjNmY2U6OjIvNjQgXAoJCQlkZXYgdmV0aDEgbm9kYWQKCQlpcCAt
bmV0bnMgIiR7TlMwfSIgbGluayBhZGQgbmFtZSB0ZXAwIHR5cGUgJHR5cGUgJGxvY2FsX2FkZHIx
IFwKCQkJcmVtb3RlIGZkZDE6Y2VkMDo1ZDg4OjNmY2U6OjIgdG9zICR0ZXN0X3RvcyAgICAgICAg
ICAgXAoJCQl0dGwgJHRlc3RfdHRsICR2eGxhbiAkZ2VuZXZlICRncmUgJGVyc3BhbgoJCWlwIC1u
ZXRucyAiJHtOUzF9IiBsaW5rIGFkZCBuYW1lIHRlcDEgdHlwZSAkdHlwZSAkbG9jYWxfYWRkcjIg
XAoJCQlyZW1vdGUgZmRkMTpjZWQwOjVkODg6M2ZjZTo6MSB0b3MgJHRlc3RfdG9zICAgICAgICAg
ICBcCgkJCXR0bCAkdGVzdF90dGwgJHZ4bGFuICRnZW5ldmUgJGdyZSAkZXJzcGFuCglmaQoKCSMg
QnJpbmcgTDItdHVubmVsIGxpbmsgdXAgYW5kIGNyZWF0ZSBWTEFOIG9uIHRvcAoJaXAgLW5ldG5z
ICIke05TMH0iIGxpbmsgc2V0IHRlcDAgdXAKCWlwIC1uZXRucyAiJHtOUzF9IiBsaW5rIHNldCB0
ZXAxIHVwCglpcCAtbmV0bnMgIiR7TlMwfSIgYWRkcmVzcyBmbHVzaCBkZXYgdGVwMAoJaXAgLW5l
dG5zICIke05TMX0iIGFkZHJlc3MgZmx1c2ggZGV2IHRlcDEKCWxvY2FsIHBhcmVudAoJaWYgJHZs
YW47IHRoZW4KCQlwYXJlbnQ9InZsYW45OS0iCgkJaXAgLW5ldG5zICIke05TMH0iIGxpbmsgYWRk
IGxpbmsgdGVwMCBuYW1lICR7cGFyZW50fTAgXAoJCQl0eXBlIHZsYW4gaWQgOTkKCQlpcCAtbmV0
bnMgIiR7TlMxfSIgbGluayBhZGQgbGluayB0ZXAxIG5hbWUgJHtwYXJlbnR9MSBcCgkJCXR5cGUg
dmxhbiBpZCA5OQoJCWlwIC1uZXRucyAiJHtOUzB9IiBsaW5rIHNldCBkZXYgJHtwYXJlbnR9MCB1
cAoJCWlwIC1uZXRucyAiJHtOUzF9IiBsaW5rIHNldCBkZXYgJHtwYXJlbnR9MSB1cAoJCWlwIC1u
ZXRucyAiJHtOUzB9IiBhZGRyZXNzIGZsdXNoIGRldiAke3BhcmVudH0wCgkJaXAgLW5ldG5zICIk
e05TMX0iIGFkZHJlc3MgZmx1c2ggZGV2ICR7cGFyZW50fTEKCWVsc2UKCQlwYXJlbnQ9InRlcCIK
CWZpCgoJIyBBc3NpZ24gaW5uZXIgSVB2NC9JUHY2IGFkZHJlc3NlcwoJaWYgWyAiJGlubmVyIiA9
ICI0IiBdIHx8IFsgIiRpbm5lciIgPSAib3RoZXIiIF07IHRoZW4KCQlpcCAtbmV0bnMgIiR7TlMw
fSIgYWRkcmVzcyBhZGQgMTk4LjE5LjAuMS8yNCBicmQgKyBkZXYgJHtwYXJlbnR9MAoJCWlwIC1u
ZXRucyAiJHtOUzF9IiBhZGRyZXNzIGFkZCAxOTguMTkuMC4yLzI0IGJyZCArIGRldiAke3BhcmVu
dH0xCgllbGlmIFsgIiRpbm5lciIgPSAiNiIgXTsgdGhlbgoJCWlwIC1uZXRucyAiJHtOUzB9IiBh
ZGRyZXNzIGFkZCBmZGQ0Ojk2Y2Y6NGVhZTo0NDNiOjoxLzY0IFwKCQkJZGV2ICR7cGFyZW50fTAg
bm9kYWQKCQlpcCAtbmV0bnMgIiR7TlMxfSIgYWRkcmVzcyBhZGQgZmRkNDo5NmNmOjRlYWU6NDQz
Yjo6Mi82NCBcCgkJCWRldiAke3BhcmVudH0xIG5vZGFkCglmaQp9Cgp2ZXJpZnkoKSB7Cglsb2Nh
bCBvdXRlcj0iJDEiCglsb2NhbCBpbm5lcj0iJDIiCglsb2NhbCB0b3NfdHRsPSIkMyIKCWxvY2Fs
IHZsYW49IiQ0IgoJbG9jYWwga2V5PSIkNSIKCWxvY2FsIHZlcnNpb249IiQ2IgoKCWxvY2FsIHBp
bmdfcGlkIG91dCBjYXB0dXJlZF90b3MgY2FwdHVyZWRfdHRsIHJlc3VsdAoKCWxvY2FsIHBpbmdf
ZHN0CglpZiBbICIkaW5uZXIiID0gIjQiIF07IHRoZW4KCQlwaW5nX2RzdD0iMTk4LjE5LjAuMiIK
CWVsaWYgWyAiJGlubmVyIiA9ICI2IiBdOyB0aGVuCgkJcGluZ19kc3Q9ImZkZDQ6OTZjZjo0ZWFl
OjQ0M2I6OjIiCgllbGlmIFsgIiRpbm5lciIgPSAib3RoZXIiIF07IHRoZW4KCQlwaW5nX2RzdD0i
MTk4LjE5LjAuMyIgIyBHZW5lcmF0ZXMgQVJQcyB3aGljaCBhcmUgbm90IElQdjQvSVB2NgoJZmkK
CWlmIFsgIiR0b3NfdHRsIiA9ICJpbmhlcml0IiBdOyB0aGVuCgkJJHtSVU5fTlMwfSBwaW5nIC1p
IDAuMSAkcGluZ19kc3QgLVEgIiRleHBlY3RlZF90b3MiICAgICAgICAgIFwKCQkJIC10ICIkZXhw
ZWN0ZWRfdHRsIiAyPi9kZXYvbnVsbCAxPiYyICYgcGluZ19waWQ9IiQhIgoJZWxzZQoJCSR7UlVO
X05TMH0gcGluZyAtaSAwLjEgJHBpbmdfZHN0IDI+L2Rldi9udWxsIDE+JjIgJiBwaW5nX3BpZD0i
JCEiCglmaQoJbG9jYWwgdHVubmVsX3R5cGVfb2Zmc2V0IHR1bm5lbF90eXBlX3Byb3RvIHJlcV9w
cm90b19vZmZzZXQgcmVxX29mZnNldAoJaWYgWyAiJHR5cGUiID0gImdyZSIgXSB8fCBbICIkdHlw
ZSIgPSAiZXJzcGFuIiBdOyB0aGVuCgkJdHVubmVsX3R5cGVfcHJvdG89IjB4MmYiCgllbGlmIFsg
IiR0eXBlIiA9ICJ2eGxhbiIgXSB8fCBbICIkdHlwZSIgPSAiZ2VuZXZlIiBdOyB0aGVuCgkJdHVu
bmVsX3R5cGVfcHJvdG89IjB4MTEiCglmaQoJaWYgWyAiJG91dGVyIiA9ICI0IiBdOyB0aGVuCgkJ
dHVubmVsX3R5cGVfb2Zmc2V0PSI5IgoJCWlmIFsgIiRpbm5lciIgPSAiNCIgXTsgdGhlbgoJCQly
ZXFfcHJvdG9fb2Zmc2V0PSI0NyIKCQkJcmVxX29mZnNldD0iNTgiCgkJCWlmIFsgIiR0eXBlIiA9
ICJlcnNwYW4iIF07IHRoZW4KCQkJCWlmIFsgIiR2ZXJzaW9uIiA9ICIxIiBdOyB0aGVuCgkJCQkJ
cmVxX3Byb3RvX29mZnNldD0iJCgocmVxX3Byb3RvX29mZnNldCArIDEyKSkiCgkJCQkJcmVxX29m
ZnNldD0iJCgocmVxX29mZnNldCArIDEyKSkiCgkJCQllbGlmIFsgIiR2ZXJzaW9uIiA9ICIyIiBd
OyB0aGVuCgkJCQkJcmVxX3Byb3RvX29mZnNldD0iJCgocmVxX3Byb3RvX29mZnNldCArIDE2KSki
CgkJCQkJcmVxX29mZnNldD0iJCgocmVxX29mZnNldCArIDE2KSkiCgkJCQlmaQoJCQlmaQoJCQlp
ZiBbICIkdHlwZSIgPSAidnhsYW4iIF0gfHwgWyAiJHR5cGUiID0gImdlbmV2ZSIgXTsgdGhlbgoJ
CQkJcmVxX3Byb3RvX29mZnNldD0iJCgocmVxX3Byb3RvX29mZnNldCArIDEyKSkiCgkJCQlyZXFf
b2Zmc2V0PSIkKChyZXFfb2Zmc2V0ICsgMTIpKSIKCQkJZmkKCQkJaWYgJHZsYW47IHRoZW4KCQkJ
CXJlcV9wcm90b19vZmZzZXQ9IiQoKHJlcV9wcm90b19vZmZzZXQgKyA0KSkiCgkJCQlyZXFfb2Zm
c2V0PSIkKChyZXFfb2Zmc2V0ICsgNCkpIgoJCQlmaQoJCQlpZiBbIC1uICIka2V5IiBdICYmICRr
ZXk7IHRoZW4KCQkJCXJlcV9wcm90b19vZmZzZXQ9IiQoKHJlcV9wcm90b19vZmZzZXQgKyA0KSki
CgkJCQlyZXFfb2Zmc2V0PSIkKChyZXFfb2Zmc2V0ICsgNCkpIgoJCQlmaQoJCQlvdXQ9IiQoJHtS
VU5fTlMwfSB0Y3BkdW1wIC0taW1tZWRpYXRlLW1vZGUgLXAgLWMgMSAtdiBcCgkJCQktaSB2ZXRo
MCAtbiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgXAoJCQkJaXBbJHR1bm5lbF90
eXBlX29mZnNldF0gPSAkdHVubmVsX3R5cGVfcHJvdG8gYW5kIFwKCQkJCWlwWyRyZXFfcHJvdG9f
b2Zmc2V0XSA9IDB4MDEgYW5kICAgICAgICAgICAgICBcCgkJCQlpcFskcmVxX29mZnNldF0gPSAw
eDA4IDI+L2Rldi9udWxsICAgICAgICAgICAgXAoJCQkJfCBoZWFkIC1uIDEpIgoJCWVsaWYgWyAi
JGlubmVyIiA9ICI2IiBdOyB0aGVuCgkJCXJlcV9wcm90b19vZmZzZXQ9IjQ0IgoJCQlyZXFfb2Zm
c2V0PSI3OCIKCQkJaWYgWyAiJHR5cGUiID0gImVyc3BhbiIgXTsgdGhlbgoJCQkJaWYgWyAiJHZl
cnNpb24iID0gIjEiIF07IHRoZW4KCQkJCQlyZXFfcHJvdG9fb2Zmc2V0PSIkKChyZXFfcHJvdG9f
b2Zmc2V0ICsgMTIpKSIKCQkJCQlyZXFfb2Zmc2V0PSIkKChyZXFfb2Zmc2V0ICsgMTIpKSIKCQkJ
CWVsaWYgWyAiJHZlcnNpb24iID0gIjIiIF07IHRoZW4KCQkJCQlyZXFfcHJvdG9fb2Zmc2V0PSIk
KChyZXFfcHJvdG9fb2Zmc2V0ICsgMTYpKSIKCQkJCQlyZXFfb2Zmc2V0PSIkKChyZXFfb2Zmc2V0
ICsgMTYpKSIKCQkJCWZpCgkJCWZpCgkJCWlmIFsgIiR0eXBlIiA9ICJ2eGxhbiIgXSB8fCBbICIk
dHlwZSIgPSAiZ2VuZXZlIiBdOyB0aGVuCgkJCQlyZXFfcHJvdG9fb2Zmc2V0PSIkKChyZXFfcHJv
dG9fb2Zmc2V0ICsgMTIpKSIKCQkJCXJlcV9vZmZzZXQ9IiQoKHJlcV9vZmZzZXQgKyAxMikpIgoJ
CQlmaQoJCQlpZiAkdmxhbjsgdGhlbgoJCQkJcmVxX3Byb3RvX29mZnNldD0iJCgocmVxX3Byb3Rv
X29mZnNldCArIDQpKSIKCQkJCXJlcV9vZmZzZXQ9IiQoKHJlcV9vZmZzZXQgKyA0KSkiCgkJCWZp
CgkJCWlmIFsgLW4gIiRrZXkiIF0gJiYgJGtleTsgdGhlbgoJCQkJcmVxX3Byb3RvX29mZnNldD0i
JCgocmVxX3Byb3RvX29mZnNldCArIDQpKSIKCQkJCXJlcV9vZmZzZXQ9IiQoKHJlcV9vZmZzZXQg
KyA0KSkiCgkJCWZpCgkJCW91dD0iJCgke1JVTl9OUzB9IHRjcGR1bXAgLS1pbW1lZGlhdGUtbW9k
ZSAtcCAtYyAxIC12IFwKCQkJCS1pIHZldGgwIC1uICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICBcCgkJCQlpcFskdHVubmVsX3R5cGVfb2Zmc2V0XSA9ICR0dW5uZWxfdHlwZV9wcm90
byBhbmQgXAoJCQkJaXBbJHJlcV9wcm90b19vZmZzZXRdID0gMHgzYSBhbmQgICAgICAgICAgICAg
IFwKCQkJCWlwWyRyZXFfb2Zmc2V0XSA9IDB4ODAgMj4vZGV2L251bGwgICAgICAgICAgICBcCgkJ
CQl8IGhlYWQgLW4gMSkiCgkJZWxpZiBbICIkaW5uZXIiID0gIm90aGVyIiBdOyB0aGVuCgkJCXJl
cV9wcm90b19vZmZzZXQ9IjM2IgoJCQlyZXFfb2Zmc2V0PSI0NSIKCQkJaWYgWyAiJHR5cGUiID0g
ImVyc3BhbiIgXTsgdGhlbgoJCQkJaWYgWyAiJHZlcnNpb24iID0gIjEiIF07IHRoZW4KCQkJCQly
ZXFfcHJvdG9fb2Zmc2V0PSIkKChyZXFfcHJvdG9fb2Zmc2V0ICsgMTIpKSIKCQkJCQlyZXFfb2Zm
c2V0PSIkKChyZXFfb2Zmc2V0ICsgMTIpKSIKCQkJCWVsaWYgWyAiJHZlcnNpb24iID0gIjIiIF07
IHRoZW4KCQkJCQlyZXFfcHJvdG9fb2Zmc2V0PSIkKChyZXFfcHJvdG9fb2Zmc2V0ICsgMTYpKSIK
CQkJCQlyZXFfb2Zmc2V0PSIkKChyZXFfb2Zmc2V0ICsgMTYpKSIKCQkJCWZpCgkJCWZpCgkJCWlm
IFsgIiR0eXBlIiA9ICJ2eGxhbiIgXSB8fCBbICIkdHlwZSIgPSAiZ2VuZXZlIiBdOyB0aGVuCgkJ
CQlyZXFfcHJvdG9fb2Zmc2V0PSIkKChyZXFfcHJvdG9fb2Zmc2V0ICsgMTIpKSIKCQkJCXJlcV9v
ZmZzZXQ9IiQoKHJlcV9vZmZzZXQgKyAxMikpIgoJCQlmaQoJCQlpZiAkdmxhbjsgdGhlbgoJCQkJ
cmVxX3Byb3RvX29mZnNldD0iJCgocmVxX3Byb3RvX29mZnNldCArIDQpKSIKCQkJCXJlcV9vZmZz
ZXQ9IiQoKHJlcV9vZmZzZXQgKyA0KSkiCgkJCWZpCgkJCWlmIFsgLW4gIiRrZXkiIF0gJiYgJGtl
eTsgdGhlbgoJCQkJcmVxX3Byb3RvX29mZnNldD0iJCgocmVxX3Byb3RvX29mZnNldCArIDQpKSIK
CQkJCXJlcV9vZmZzZXQ9IiQoKHJlcV9vZmZzZXQgKyA0KSkiCgkJCWZpCgkJCWlmIFsgIiR0b3Nf
dHRsIiA9ICJpbmhlcml0IiBdOyB0aGVuCgkJCQlleHBlY3RlZF90b3M9IjB4MDAiCgkJCQlleHBl
Y3RlZF90dGw9IjY0IgoJCQlmaQoJCQlvdXQ9IiQoJHtSVU5fTlMwfSB0Y3BkdW1wIC0taW1tZWRp
YXRlLW1vZGUgLXAgLWMgMSAtdiBcCgkJCQktaSB2ZXRoMCAtbiAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgXAoJCQkJaXBbJHR1bm5lbF90eXBlX29mZnNldF0gPSAkdHVubmVsX3R5
cGVfcHJvdG8gYW5kIFwKCQkJCWlwWyRyZXFfcHJvdG9fb2Zmc2V0XSA9IDB4MDggYW5kICAgICAg
ICAgICAgICBcCgkJCQlpcFskKChyZXFfcHJvdG9fb2Zmc2V0ICsgMSkpXSA9IDB4MDYgYW5kICAg
ICAgXAoJCQkJaXBbJHJlcV9vZmZzZXRdID0gMHgwMSAyPi9kZXYvbnVsbCAgICAgICAgICAgIFwK
CQkJCXwgaGVhZCAtbiAxKSIKCQlmaQoJZWxpZiBbICIkb3V0ZXIiID0gIjYiIF07IHRoZW4KCQlp
ZiBbICIkdHlwZSIgPSAiZ3JlIiBdIHx8IFsgIiR0eXBlIiA9ICJlcnNwYW4iIF07IHRoZW4KCQkJ
dHVubmVsX3R5cGVfb2Zmc2V0PSI0MCIKCQllbGlmIFsgIiR0eXBlIiA9ICJ2eGxhbiIgXSB8fCBb
ICIkdHlwZSIgPSAiZ2VuZXZlIiBdOyB0aGVuCgkJCXR1bm5lbF90eXBlX29mZnNldD0iNiIKCQlm
aQoJCWlmIFsgIiRpbm5lciIgPSAiNCIgXTsgdGhlbgoJCQlsb2NhbCByZXFfcHJvdG9fb2Zmc2V0
PSI3NSIKCQkJbG9jYWwgcmVxX29mZnNldD0iODYiCgkJCWlmIFsgIiR0eXBlIiA9ICJlcnNwYW4i
IF07IHRoZW4KCQkJCWlmIFsgIiR2ZXJzaW9uIiA9ICIxIiBdOyB0aGVuCgkJCQkJcmVxX3Byb3Rv
X29mZnNldD0iJCgocmVxX3Byb3RvX29mZnNldCArIDEyKSkiCgkJCQkJcmVxX29mZnNldD0iJCgo
cmVxX29mZnNldCArIDEyKSkiCgkJCQllbGlmIFsgIiR2ZXJzaW9uIiA9ICIyIiBdOyB0aGVuCgkJ
CQkJcmVxX3Byb3RvX29mZnNldD0iJCgocmVxX3Byb3RvX29mZnNldCArIDE2KSkiCgkJCQkJcmVx
X29mZnNldD0iJCgocmVxX29mZnNldCArIDE2KSkiCgkJCQlmaQoJCQlmaQoJCQlpZiBbICIkdHlw
ZSIgPSAidnhsYW4iIF0gfHwgWyAiJHR5cGUiID0gImdlbmV2ZSIgXTsgdGhlbgoJCQkJcmVxX3By
b3RvX29mZnNldD0iJCgocmVxX3Byb3RvX29mZnNldCArIDQpKSIKCQkJCXJlcV9vZmZzZXQ9IiQo
KHJlcV9vZmZzZXQgKyA0KSkiCgkJCWZpCgkJCWlmICR2bGFuOyB0aGVuCgkJCQlyZXFfcHJvdG9f
b2Zmc2V0PSIkKChyZXFfcHJvdG9fb2Zmc2V0ICsgNCkpIgoJCQkJcmVxX29mZnNldD0iJCgocmVx
X29mZnNldCArIDQpKSIKCQkJZmkKCQkJaWYgWyAtbiAiJGtleSIgXSAmJiAka2V5OyB0aGVuCgkJ
CQlyZXFfcHJvdG9fb2Zmc2V0PSIkKChyZXFfcHJvdG9fb2Zmc2V0ICsgNCkpIgoJCQkJcmVxX29m
ZnNldD0iJCgocmVxX29mZnNldCArIDQpKSIKCQkJZmkKCQkJb3V0PSIkKCR7UlVOX05TMH0gdGNw
ZHVtcCAtLWltbWVkaWF0ZS1tb2RlIC1wIC1jIDEgLXYgXAoJCQkJLWkgdmV0aDAgLW4gICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgIFwKCQkJCWlwNlskdHVubmVsX3R5cGVfb2Zmc2V0
XSA9ICR0dW5uZWxfdHlwZV9wcm90byBhbmQgXAoJCQkJaXA2WyRyZXFfcHJvdG9fb2Zmc2V0XSA9
IDB4MDEgYW5kICAgICAgICAgICAgIFwKCQkJCWlwNlskcmVxX29mZnNldF0gPSAweDA4IDI+L2Rl
di9udWxsICAgICAgICAgICBcCgkJCQl8IGhlYWQgLW4gMSkiCgkJZWxpZiBbICIkaW5uZXIiID0g
IjYiIF07IHRoZW4KCQkJbG9jYWwgcmVxX3Byb3RvX29mZnNldD0iNzIiCgkJCWxvY2FsIHJlcV9v
ZmZzZXQ9IjEwNiIKCQkJaWYgWyAiJHR5cGUiID0gImVyc3BhbiIgXTsgdGhlbgoJCQkJaWYgWyAi
JHZlcnNpb24iID0gIjEiIF07IHRoZW4KCQkJCQlyZXFfcHJvdG9fb2Zmc2V0PSIkKChyZXFfcHJv
dG9fb2Zmc2V0ICsgMTIpKSIKCQkJCQlyZXFfb2Zmc2V0PSIkKChyZXFfb2Zmc2V0ICsgMTIpKSIK
CQkJCWVsaWYgWyAiJHZlcnNpb24iID0gIjIiIF07IHRoZW4KCQkJCQlyZXFfcHJvdG9fb2Zmc2V0
PSIkKChyZXFfcHJvdG9fb2Zmc2V0ICsgMTYpKSIKCQkJCQlyZXFfb2Zmc2V0PSIkKChyZXFfb2Zm
c2V0ICsgMTYpKSIKCQkJCWZpCgkJCWZpCgkJCWlmIFsgIiR0eXBlIiA9ICJ2eGxhbiIgXSB8fCBb
ICIkdHlwZSIgPSAiZ2VuZXZlIiBdOyB0aGVuCgkJCQlyZXFfcHJvdG9fb2Zmc2V0PSIkKChyZXFf
cHJvdG9fb2Zmc2V0ICsgNCkpIgoJCQkJcmVxX29mZnNldD0iJCgocmVxX29mZnNldCArIDQpKSIK
CQkJZmkKCQkJaWYgJHZsYW47IHRoZW4KCQkJCXJlcV9wcm90b19vZmZzZXQ9IiQoKHJlcV9wcm90
b19vZmZzZXQgKyA0KSkiCgkJCQlyZXFfb2Zmc2V0PSIkKChyZXFfb2Zmc2V0ICsgNCkpIgoJCQlm
aQoJCQlpZiBbIC1uICIka2V5IiBdICYmICRrZXk7IHRoZW4KCQkJCXJlcV9wcm90b19vZmZzZXQ9
IiQoKHJlcV9wcm90b19vZmZzZXQgKyA0KSkiCgkJCQlyZXFfb2Zmc2V0PSIkKChyZXFfb2Zmc2V0
ICsgNCkpIgoJCQlmaQoJCQlvdXQ9IiQoJHtSVU5fTlMwfSB0Y3BkdW1wIC0taW1tZWRpYXRlLW1v
ZGUgLXAgLWMgMSAtdiBcCgkJCQktaSB2ZXRoMCAtbiAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgXAoJCQkJaXA2WyR0dW5uZWxfdHlwZV9vZmZzZXRdID0gJHR1bm5lbF90eXBlX3By
b3RvIGFuZCBcCgkJCQlpcDZbJHJlcV9wcm90b19vZmZzZXRdID0gMHgzYSBhbmQgICAgICAgICAg
ICAgXAoJCQkJaXA2WyRyZXFfb2Zmc2V0XSA9IDB4ODAgMj4vZGV2L251bGwgICAgICAgICAgIFwK
CQkJCXwgaGVhZCAtbiAxKSIKCQllbGlmIFsgIiRpbm5lciIgPSAib3RoZXIiIF07IHRoZW4KCQkJ
bG9jYWwgcmVxX3Byb3RvX29mZnNldD0iNjQiCgkJCWxvY2FsIHJlcV9vZmZzZXQ9IjczIgoJCQlp
ZiBbICIkdHlwZSIgPSAiZXJzcGFuIiBdOyB0aGVuCgkJCQl0dW5uZWxfdHlwZV9vZmZzZXQ9IjYi
CgkJCQlpZiBbICIkdmVyc2lvbiIgPSAiMSIgXTsgdGhlbgoJCQkJCXJlcV9wcm90b19vZmZzZXQ9
IiQoKHJlcV9wcm90b19vZmZzZXQgKyA0KSkiCgkJCQkJcmVxX29mZnNldD0iJCgocmVxX29mZnNl
dCArIDQpKSIKCQkJCWVsaWYgWyAiJHZlcnNpb24iID0gIjIiIF07IHRoZW4KCQkJCQlyZXFfcHJv
dG9fb2Zmc2V0PSIkKChyZXFfcHJvdG9fb2Zmc2V0ICsgOCkpIgoJCQkJCXJlcV9vZmZzZXQ9IiQo
KHJlcV9vZmZzZXQgKyA4KSkiCgkJCQlmaQoJCQlmaQoJCQlpZiBbICIkdHlwZSIgPSAidnhsYW4i
IF0gfHwgWyAiJHR5cGUiID0gImdlbmV2ZSIgXTsgdGhlbgoJCQkJcmVxX3Byb3RvX29mZnNldD0i
JCgocmVxX3Byb3RvX29mZnNldCArIDQpKSIKCQkJCXJlcV9vZmZzZXQ9IiQoKHJlcV9vZmZzZXQg
KyA0KSkiCgkJCWZpCgkJCWlmICR2bGFuOyB0aGVuCgkJCQlyZXFfcHJvdG9fb2Zmc2V0PSIkKChy
ZXFfcHJvdG9fb2Zmc2V0ICsgNCkpIgoJCQkJcmVxX29mZnNldD0iJCgocmVxX29mZnNldCArIDQp
KSIKCQkJZmkKCQkJaWYgWyAtbiAiJGtleSIgXSAmJiAka2V5OyB0aGVuCgkJCQlyZXFfcHJvdG9f
b2Zmc2V0PSIkKChyZXFfcHJvdG9fb2Zmc2V0ICsgNCkpIgoJCQkJcmVxX29mZnNldD0iJCgocmVx
X29mZnNldCArIDQpKSIKCQkJZmkKCQkJaWYgWyAiJHRvc190dGwiID0gImluaGVyaXQiIF07IHRo
ZW4KCQkJCWV4cGVjdGVkX3Rvcz0iMHgwMCIKCQkJCWV4cGVjdGVkX3R0bD0iNjQiCgkJCWZpCgkJ
CW91dD0iJCgke1JVTl9OUzB9IHRjcGR1bXAgLS1pbW1lZGlhdGUtbW9kZSAtcCAtYyAxIC12IFwK
CQkJCS1pIHZldGgwIC1uICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBcCgkJCQlp
cDZbJHR1bm5lbF90eXBlX29mZnNldF0gPSAkdHVubmVsX3R5cGVfcHJvdG8gYW5kIFwKCQkJCWlw
NlskcmVxX3Byb3RvX29mZnNldF0gPSAweDA4IGFuZCAgICAgICAgICAgICBcCgkJCQlpcDZbJCgo
cmVxX3Byb3RvX29mZnNldCArIDEpKV0gPSAweDA2IGFuZCAgICAgXAoJCQkJaXA2WyRyZXFfb2Zm
c2V0XSA9IDB4MDEgMj4vZGV2L251bGwgICAgICAgICAgIFwKCQkJCXwgaGVhZCAtbiAxKSIKCQlm
aQoJZmkKCWtpbGwgLTkgJHBpbmdfcGlkCgl3YWl0ICRwaW5nX3BpZCAyPi9kZXYvbnVsbCB8fCB0
cnVlCglyZXN1bHQ9IkZBSUwiCglpZiBbICIkb3V0ZXIiID0gIjQiIF07IHRoZW4KCQljYXB0dXJl
ZF90dGw9IiQoZ2V0X2ZpZWxkICJ0dGwiICIkb3V0IikiCgkJY2FwdHVyZWRfdG9zPSIkKHByaW50
ZiAiMHglMDJ4IiAiJChnZXRfZmllbGQgInRvcyIgIiRvdXQiKSIpIgoJCWlmIFsgIiRjYXB0dXJl
ZF90b3MiID0gIiRleHBlY3RlZF90b3MiIF0gJiYKCQkgICBbICIkY2FwdHVyZWRfdHRsIiA9ICIk
ZXhwZWN0ZWRfdHRsIiBdOyB0aGVuCgkJCXJlc3VsdD0iT0siCgkJZmkKCWVsaWYgWyAiJG91dGVy
IiA9ICI2IiBdOyB0aGVuCgkJY2FwdHVyZWRfdHRsPSIkKGdldF9maWVsZCAiaGxpbSIgIiRvdXQi
KSIKCQljYXB0dXJlZF90b3M9IiQocHJpbnRmICIweCUwMngiICIkKGdldF9maWVsZCAiY2xhc3Mi
ICIkb3V0IikiKSIKCQlpZiBbICIkY2FwdHVyZWRfdG9zIiA9ICIkZXhwZWN0ZWRfdG9zIiBdICYm
CgkJICAgWyAiJGNhcHR1cmVkX3R0bCIgPSAiJGV4cGVjdGVkX3R0bCIgXTsgdGhlbgoJCQlyZXN1
bHQ9Ik9LIgoJCWZpCglmaQoKCXByaW50ZiAiJTdzIOKUglxuIiAiJHJlc3VsdCIKCWlmIFsgIiRy
ZXN1bHQiID0gIkZBSUwiIF07IHRoZW4KCQlmYWlsZWQ9dHJ1ZQoJCWlmIFsgIiRjYXB0dXJlZF90
b3MiICE9ICIkZXhwZWN0ZWRfdG9zIiBdOyB0aGVuCgkJCXByaW50ZiAi4pSCJTQ5cyUzM3Mg4pSC
XG4iIFwKCQkJIkV4cGVjdGVkIFRPUyB2YWx1ZTogJGV4cGVjdGVkX3RvcyIgXAoJCQkiQ2FwdHVy
ZWQgVE9TIHZhbHVlOiAkY2FwdHVyZWRfdG9zIgoJCWZpCgkJaWYgWyAiJGNhcHR1cmVkX3R0bCIg
IT0gIiRleHBlY3RlZF90dGwiIF07IHRoZW4KCQkJcHJpbnRmICLilIIlNDlzJTMzcyDilIJcbiIg
XAoJCQkiRXhwZWN0ZWQgVFRMIHZhbHVlOiAkZXhwZWN0ZWRfdHRsIiBcCgkJCSJDYXB0dXJlZCBU
VEwgdmFsdWU6ICRjYXB0dXJlZF90dGwiCgkJZmkKCQlwcmludGYgIuKUgiU4M3PilIJcbiIgIiAi
CglmaQp9CgpjbGVhbnVwKCkgewoJaXAgbmV0bnMgZGVsICIke05TMH0iIDI+L2Rldi9udWxsCglp
cCBuZXRucyBkZWwgIiR7TlMxfSIgMj4vZGV2L251bGwKfQoKZXhpdF9oYW5kbGVyKCkgewoJIyBE
b24ndCBleGl0IGltbWVkaWF0ZWx5IGlmIG9uZSBvZiB0aGUgaW50ZXJtZWRpYXRlIGNvbW1hbmRz
IGZhaWxzLgoJIyBXZSBtaWdodCBiZSBjYWxsZWQgYXQgdGhlIGVuZCBvZiB0aGUgc2NyaXB0LCB3
aGVuIHRoZSBuZXR3b3JrCgkjIG5hbWVzcGFjZXMgaGF2ZSBhbHJlYWR5IGJlZW4gZGVsZXRlZC4g
U28gY2xlYW51cCgpIG1heSBmYWlsLCBidXQgd2UKCSMgc3RpbGwgbmVlZCB0byBydW4gdW50aWwg
J2V4aXQgJEVSUicgb3IgdGhlIHNjcmlwdCB3b24ndCByZXR1cm4gdGhlCgkjIGNvcnJlY3QgZXJy
b3IgY29kZS4KCXNldCArZQoKCWNsZWFudXAKCglleGl0ICRFUlIKfQoKIyBSZXN0b3JlIHRoZSBk
ZWZhdWx0IFNJR0lOVCBoYW5kbGVyIChqdXN0IGluIGNhc2UpIGFuZCBleGl0LgojIFRoZSBleGl0
IGhhbmRsZXIgd2lsbCB0YWtlIGNhcmUgb2YgY2xlYW5pbmcgZXZlcnl0aGluZyB1cC4KaW50ZXJy
dXB0ZWQoKSB7Cgl0cmFwIC0gSU5UCgoJZXhpdCAkRVJSCn0KCnNldCAtZQp0cmFwIGV4aXRfaGFu
ZGxlciBFWElUCnRyYXAgaW50ZXJydXB0ZWQgSU5UCgpwcmludGYgIuKUjOKUgOKUgOKUgOKUgOKU
gOKUgOKUgOKUgOKUrOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUrOKUgOKUgOKUgOKUgOKUgOKUgOKU
gOKUrOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUrCIKcHJpbnRm
ICLilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilKzilIDilIDilIDi
lIDilIDilIDilIDilKzilIDilIDilIDilIDilIDilIDilIDilKzilIDilIDilIDilKzilIDilIDi
lIDilIDilIDilIDilIDilIDilJBcbiIKZm9yIHR5cGUgaW4gZ3JlIGVyc3BhbiB2eGxhbiBnZW5l
dmU7IGRvCgltb2Rwcm9iZV90eXBlPSIkdHlwZSIKCVsgIiR0eXBlIiA9ICJlcnNwYW4iIF0gJiYg
bW9kcHJvYmVfdHlwZT0iZ3JlIgoJaWYgISAkKG1vZHByb2JlICIkbW9kcHJvYmVfdHlwZSIgMj4v
ZGV2L251bGwpOyB0aGVuCgkJY29udGludWUKCWZpCglmb3Igb3V0ZXIgaW4gNCA2OyBkbwoJCXBy
aW50ZiAi4pSc4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pS84pSA4pSA4pSA4pSA4pSA4pSA4pSA
4pS84pSA4pSA4pSA4pSA4pSA4pSA4pSA4pS84pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA
4pSA4pSA4pSA4pSA4pS8IgoJCXByaW50ZiAi4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA
4pSA4pSA4pSA4pSA4pS84pSA4pSA4pSA4pSA4pSA4pSA4pSA4pS84pSA4pSA4pSA4pSA4pSA4pSA
4pSA4pS84pSA4pSA4pSA4pS84pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSkXG4iCgkJcHJpbnRm
ICLilIIgIFR5cGUgIOKUgiBvdXRlciB8IGlubmVyIOKUgiAgICAgdG9zICAgICAg4pSCIgoJCXBy
aW50ZiAiICAgICAgdHRsICAgICDilIIgIHZsYW4g4pSCICAga2V5IOKUgiB2IOKUgiByZXN1bHQg
4pSCXG4iCgkJZm9yIGlubmVyIGluIDQgNiBvdGhlcjsgZG8KCQkJcHJpbnRmICLilJzilIDilIDi
lIDilIDilIDilIDilIDilIDilLzilIDilIDilIDilIDilIDilIDilIDilLzilIDilIDilIDilIDi
lIDilIDilIDilLzilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilLwi
CgkJCXByaW50ZiAi4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pS8
4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pS84pSA4pSA4pSA4pSA4pSA4pSA4pSA4pS84pSA4pSA4pSA
4pS84pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSkXG4iCgkJCWZvciB0b3NfdHRsIGluIGluaGVy
aXQgcmFuZG9tOyBkbwoJCQkJZm9yIHZsYW4gaW4gZmFsc2UgdHJ1ZTsgZG8KCQkJCQlpZiBbICIk
dHlwZSIgPSAiZ3JlIiBdOyB0aGVuCgkJCQkJCWZvciBrZXkgaW4gZmFsc2UgdHJ1ZTsgZG8KCQkJ
CQkJCXNldHVwICIkdHlwZSIgIiRvdXRlciIgXAoJCQkJCQkJIiRpbm5lciIgIiR0b3NfdHRsIiBc
CgkJCQkJCQkiJHZsYW4iICIka2V5IgoJCQkJCQkJdmVyaWZ5ICIkb3V0ZXIiIFwKCQkJCQkJCSIk
aW5uZXIiICIkdG9zX3R0bCIgXAoJCQkJCQkJIiR2bGFuIiAiJGtleSIKCQkJCQkJCWNsZWFudXAK
CQkJCQkJZG9uZQoJCQkJCWVsaWYgWyAiJHR5cGUiID0gImVyc3BhbiIgXTsgdGhlbgoJCQkJCQlm
b3IgdmVyc2lvbiBpbiAxIDI7IGRvCgkJCQkJCQlzZXR1cCAiJHR5cGUiICIkb3V0ZXIiIFwKCQkJ
CQkJCSIkaW5uZXIiICIkdG9zX3R0bCIgXAoJCQkJCQkJIiR2bGFuIiAiIiAiJHZlcnNpb24iCgkJ
CQkJCQl2ZXJpZnkgIiRvdXRlciIgXAoJCQkJCQkJIiRpbm5lciIgIiR0b3NfdHRsIiBcCgkJCQkJ
CQkiJHZsYW4iICIiICIkdmVyc2lvbiIKCQkJCQkJCWNsZWFudXAKCQkJCQkJZG9uZQoJCQkJCWVs
c2UgICMgdnhsYW4gYW5kIGdlbmV2ZQoJCQkJCQlzZXR1cCAiJHR5cGUiICIkb3V0ZXIiICIkaW5u
ZXIiIFwKCQkJCQkJIiR0b3NfdHRsIiAiJHZsYW4iCgkJCQkJCXZlcmlmeSAiJG91dGVyIiAiJGlu
bmVyIiAiJHRvc190dGwiIFwKCQkJCQkJIiR2bGFuIgoJCQkJCQljbGVhbnVwCgkJCQkJZmkKCQkJ
CWRvbmUKCQkJZG9uZQoJCWRvbmUKCWRvbmUKZG9uZQpwcmludGYgIuKUlOKUgOKUgOKUgOKUgOKU
gOKUgOKUgOKUgOKUtOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUtOKUgOKUgOKUgOKUgOKUgOKUgOKU
gOKUtOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUtCIKcHJpbnRm
ICLilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilLTilIDilIDilIDi
lIDilIDilIDilIDilLTilIDilIDilIDilIDilIDilIDilIDilLTilIDilIDilIDilLTilIDilIDi
lIDilIDilIDilIDilIDilIDilJhcbiIKCiMgQWxsIHRlc3RzIGRvbmUuCiMgU2V0IEVSUiBhcHBy
b3ByaWF0ZWx5OiBpdCB3aWxsIGJlIHJldHVybmVkIGJ5IHRoZSBleGl0IGhhbmRsZXIuCmlmICRm
YWlsZWQ7IHRoZW4KCUVSUj0xCmVsc2UKCUVSUj0wCmZpCg==

--------------06R5YYuf2Xb7dA4mBbDfvuXS--
