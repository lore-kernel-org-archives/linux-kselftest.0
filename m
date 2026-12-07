Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.72.43
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796640239;
	b=nmFtYvcCqrcwIHu4lr6RPs9FjfUcvSDhnobjpkjk6j34peq2Ct6oGh6PZ0hEdWqoVJTh
	 3wR4dSEQ72zn5M3roZYyEbZeJMrRQ5CAiMLefxbG81I10GfM9wtPfQ/8gMjCgqRdT6pnn
	 ZniuNPTRCEfUqueQ0HyZI0+ZPQnGCLjyJlZXEGB7DzT/U78H53S4p1M+TNqfVDkQi6dyh
	 KkKxzEijoIT6qHBtuM1B49tMiPFW+6+8BCAnrryI44+mxXTNMUyvoYPhoQBllphTPycqZ
	 hw59kj8yCQ5qZ1J7jLoo/zUlEWBqy7mcCRYI6+iuPJ+d4JmfJ+0U73ts7opMpgXTQHw==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640239;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:
	 DKIM-Signature:Authentication-Results-Original:Received:Received:
	 Message-ID:Date:User-Agent:Cc:Subject:To:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 client-request-id:request-id:X-MS-Office365-Filtering-Correlation-Id:
	 x-checkrecipientrouted:NoDisclaimer:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam-Untrusted:
	 X-Microsoft-Antispam-Message-Info-Original:
	 X-Forefront-Antispam-Report-Untrusted:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-EOPAttributedMessage:
	 X-MS-Exchange-Transport-CrossTenantHeadersStripped:
	 X-MS-PublicTrafficType:X-MS-Office365-Filtering-Correlation-Id-Prvs:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=m8aq8Pc0EIZM2Bh1kobCVkMCYy80qs0/pfAOY6VXAYM=;
	b=q9k3lbdvH+vdq1fryI1AQD5EbMH5bpDuNVgoGYxBuL3N7vJwbG6uP3sWiPf7vrCPECzF
	 fza8iv9SmuaC7lgTiQ06oCi4bw16VvxRHInby/aDiomdNj5LyF43K5FGGirIINohC8aH9
	 1XlDZV6RVlPb7vSKhSGQ2giA4Oc8sfQueH4allU7efaC7+LGidcXrqxITM0VlDJKsm2gG
	 t95nA6+LZUhNaq7ENq8cREEmAcqd7h/yGVlLF+pUzOory2qBVuF7topjTFtbnLHl9MYi4
	 sygqkqaFe1UQGbIhFyCl8zRDCAO2uzYBERKmxjTHzaRMYv+mUSaY57xiV0Ao/ieEIfA==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=VcpN6vXR;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=VcpN6vXR;
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.72.43
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013043.outbound.protection.outlook.com [52.101.72.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30D24606A31D;
	Mon,  7 Dec 2026 10:43:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30D24606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=VcpN6vXR;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=VcpN6vXR
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=L8xnUAuPMvJWOgxsm6GMaMHQlxEtmI2FCL+pKFb/t3GVa4g2MZU5Lvqz/9WuJO4CzLqVL5xwJf//k06Iyg/eOV2y2PjSGGSjVHfxKgYhUDTstlvH+xhFOiA4gU9bcuBzgeXRO02luD6wU7UvFl6gZbpEoGXh/Fla+lGNAhq+cZFMrjkihdHM9MmEb1epL29srUn13v/KaztQSxHfDWfNigSXn+KIs8ZY6ZGWuWW7Jh2vFRZZjj/daPySCu7CaFe0OL24nohmCq0jTy6EKVjP0zxrXbsK/KDDxftjGZ6PUKLTKdPkIcIxCdZP61svI6SkSqes/rqlnc6qbU8sYbIQ/g==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=m8aq8Pc0EIZM2Bh1kobCVkMCYy80qs0/pfAOY6VXAYM=;
 b=bnu4Z2PVFTdRGV2rNhebDsZQ4MFJHRfox0Ok4vij0B2Cqgt76A/CuJgg10lnk+c2G7wsfPExo41jQA8Jh9UxPcb3FM2Gt0Fjm2M6RCmgDedCfcQb8k9oJJ3Ac/YWbQ+FIhzkjXKG7fkpQQL1xKtiJrN5MspAAICnX70nx9/wa/rwDcOw6SNVd4R5B2gue+2NxZu3/s2bChvfVpgkxmcYI6rJt2xoD0/UZ9oHnxTmbMGRv4O094TgsVr6zythMZq3kK/eXrIXka/Gc336bfKIldWVvStOFZpR2HR+c9lHnEt6gbhy+vSMgMGe+2Q4LRiKlpeI2zhxDRfRWEQm0rp4ng==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=amd.com smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=m8aq8Pc0EIZM2Bh1kobCVkMCYy80qs0/pfAOY6VXAYM=;
 b=VcpN6vXRrG5Dehij3NkM3sk8ZuN/pT6tyRJV3XdVkMPCeodg+NMaz8+IYeVpMerib5zf+x16KrLW8EJ3pQNlotuZtJGqccN8B9aQkjockDO/78j5GEy7ldC0cRb5K1gHPQWZOSXvq+1Xg9Lthpsav1mT8ah2yA80MXPKIbs64W8=
Received: from DUZP195CA0011.EURP195.PROD.OUTLOOK.COM (2603:10a6:10:5bb::31)
 by MI9PR08MB999928.eurprd08.prod.outlook.com (2603:10a6:290:cf::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:43:53 +0000
Received: from MAD0EPF000008B5.eurprd04.prod.outlook.com
 (2603:10a6:10:5bb:cafe::a7) by DUZP195CA0011.outlook.office365.com
 (2603:10a6:10:5bb::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:43:53 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 MAD0EPF000008B5.mail.protection.outlook.com (10.167.241.137) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Mon, 7 Dec 2026 10:43:52 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Tkzpvjp+K+7WjCWVs/npsekfE9Wz6/Eh8j3jXmwR31fFW9gR6VL1buraMSer+NRG35EvCNB+yfCK4gJK0Dr+90vrZ0Mg1jHvGZNlcDyoDEpa5lnzgz0PV2fqinQj8w//0aqw/pMcbBflOuuGQ0XhZTHE2Ld8aPVCqx7YA3V35W/dWpLPFZWrPn+kas2W08pe+s6eWkcCXjoheL3QjHVNne/8E1I8U3MxeIEnnCs6ix7XfBAWpvksVT0sGolwy7ZEByrVdBPfDmZh7sbEfho61ogFa6IpRMtw/FrpXsqy4U8UHnUoBNo4lA/sow+zqA3J/eyQqD+Gj8MzY5EDcgEAdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=m8aq8Pc0EIZM2Bh1kobCVkMCYy80qs0/pfAOY6VXAYM=;
 b=spyVYof6vqpWY/GWvS2614+O8uX71Mx7CJn/34ma1sbQY+0tTC1YDCjsjRH9Ce8+ENGzWGs0jH6ZPighHTGaadR8wgdGpA19cCUFyiBJYOnBDyEVBjK1I7JO1moeIYBU2WnrjM7/+o6yCLcjs4ptJOVxc8TXZFESSrsQ7WygHhRFFZohyvRyUCF/vu2Ww9aMdynv0mXuryhD8Js26e0Ai/kUgx2/QWhumUwxq25uZQDYpGvkiK+FckONSauTTXbsu8mXERc3JINtRVvymK1V3PlgrDoRunBJw4ls3ku+uX4FomS84qWdfQg71cJ8AlaPy6mzWNE5miwjr8xqvJWcsg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=m8aq8Pc0EIZM2Bh1kobCVkMCYy80qs0/pfAOY6VXAYM=;
 b=VcpN6vXRrG5Dehij3NkM3sk8ZuN/pT6tyRJV3XdVkMPCeodg+NMaz8+IYeVpMerib5zf+x16KrLW8EJ3pQNlotuZtJGqccN8B9aQkjockDO/78j5GEy7ldC0cRb5K1gHPQWZOSXvq+1Xg9Lthpsav1mT8ah2yA80MXPKIbs64W8=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from GV2PR08MB9229.eurprd08.prod.outlook.com (2603:10a6:150:d5::21)
 by AM8PR08MB6548.eurprd08.prod.outlook.com with HTTP via P2P; Mon, 7 Dec 2026
 10:43:17 +0000
Received: from GV2PR08MB9229.eurprd08.prod.outlook.com
 ([fe80::4dea:4c1:9d33:db7f]) by GV2PR08MB9229.eurprd08.prod.outlook.com
 ([fe80::4dea:4c1:9d33:db7f%7]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 10:43:16 +0000
Message-ID: <d58ed033-1165-45a1-970f-fc94a4724ebd@arm.com>
Date: Mon, 7 Dec 2026 10:43:14 +0000
User-Agent: Mozilla Thunderbird
Cc: usama.anjum@arm.com, "linux-mm@kvack.org" <linux-mm@kvack.org>,
 "linux-kselftest@vger.kernel.org" <linux-kselftest@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "nico.pache@linux.dev" <nico.pache@linux.dev>,
 "rppt@kernel.org" <rppt@kernel.org>, "shuah@kernel.org" <shuah@kernel.org>,
 "Rao, Bharata Bhasker" <bharata@amd.com>,
 "yintirui@gmail.com" <yintirui@gmail.com>,
 "vbabka@kernel.org" <vbabka@kernel.org>, "emmir@google.com"
 <emmir@google.com>, "danjwade95@gmail.com" <danjwade95@gmail.com>,
 "david@kernel.org" <david@kernel.org>,
 "akpm@linux-foundation.org" <akpm@linux-foundation.org>,
 "dev.jain@arm.com" <dev.jain@arm.com>,
 "pgofman@codeweavers.com" <pgofman@codeweavers.com>,
 "surenb@google.com" <surenb@google.com>,
 "peterx@redhat.com" <peterx@redhat.com>,
 "usama.arif@linux.dev" <usama.arif@linux.dev>,
 "kas@kernel.org" <kas@kernel.org>, "ziy@nvidia.com" <ziy@nvidia.com>,
 "ryan.roberts@arm.com" <ryan.roberts@arm.com>,
 "baohua@kernel.org" <baohua@kernel.org>,
 "liam@infradead.org" <liam@infradead.org>, "mhocko@suse.com"
 <mhocko@suse.com>, "ljs@kernel.org" <ljs@kernel.org>,
 "lance.yang@linux.dev" <lance.yang@linux.dev>,
 "baolin.wang@linux.alibaba.com" <baolin.wang@linux.alibaba.com>,
 "wine-devel@winehq.org" <wine-devel@winehq.org>,
 "avagin@gmail.com" <avagin@gmail.com>
Subject: Re: [PATCH 0/3] mm: fix soft-dirty false positives in mprotect() of
 large folios
To: "Garg, Shivank" <shivankg@amd.com>, Paul Gofman <pgofman@codeweavers.com>
References: <20261125-b4-mm-soft-dirty-fixes-v1-0-538e3cdb618c@amd.com>
 <380e029a-2d9a-43ee-9048-c4b490c11f41@kernel.org>
 <0308f0ef-9989-4a9b-aaa4-2a3169ac1f02@codeweavers.com>
 <8b1a6f9da685a0e0ef44c67e92e98e37f37bd42f.camel@amd.com>
From: Muhammad Usama Anjum <usama.anjum@arm.com>
Content-Language: en-US
In-Reply-To: <8b1a6f9da685a0e0ef44c67e92e98e37f37bd42f.camel@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: LO4P123CA0414.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:189::23) To GV2PR08MB9229.eurprd08.prod.outlook.com
 (2603:10a6:150:d5::21)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic:
	GV2PR08MB9229:EE_|AM8PR08MB6548:EE_|MAD0EPF000008B5:EE_|MI9PR08MB999928:EE_
client-request-id: 1b3a0857-21c8-4798-bf2e-af3ef708af6c
request-id: d7571ad2-075f-454c-96d7-08df544ee68a
X-MS-Office365-Filtering-Correlation-Id: a5c634ef-82e3-4e09-404e-08df544efc71
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|1800799024|366016|376014|7416014|23010399003|10067099003|56012099006|261026121527099003|22082099003|18002099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info-Original:
 WjwHYuYJXZPyH7XUjpV8DZEtLpCsnhIpP+kcb7311qgVMU2jjLLCFZzjJObdq7bX8UOeXe/78XhCwhYRcoGKYhZhtmEMLV9el0gW7fpeAqF0PeT3ewzINOWQWo6tyUKpEhWJiZ02/HWKo0uO0MYU7tXdMJBQI7CDj+wK29mBraUUaLg+3rP+2/p53WgKtZQn7YaWB95cQz0s4QIpw56bfhwL6UJ/JAHCj7eLhIDuQqkZIipJTXu65WYTs7yaCmomo4vrQRtRv13mhVpjMVazPDCfMK6O09MQzum5H/VCBEaOLIH+pZebgpT9941YIcN+qsHm2IkLCKuTmOSlfIPIk77S+s1I4a1K9qJYFDYejv5AhR1TvsatD4ru6P0AJAJkZGE/OpwMt+evKKBI2N7ig7BGU3BSgbbagpNjEFy6dJQiEGgb0jksplhFiOoKpXwxfBMbEuuUIFfw+ssn/JMuDl6rEWDJofP60iVXA8MqoMo/psS/dpwo5qlzW5/HAH96bEqvD4UV3rkClNC17SEaNTh1E+zoKwCyAY70KTlTOl95kdPomvSHZpI81reWrsaV8/y500qQzLMEdsfhYxNSbOxcKftMM12Xuy67xKXoqGzm0Ko27FldCzB/7Ct3PAO0JEsTpQz9Ju4IedcaLO/OfPKtmO/YF1YeclcEElhZntg=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(23010399003)(10067099003)(56012099006)(261026121527099003)(22082099003)(18002099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-Exchange-RoutingPolicyChecked:
 CtzEwoe6DOhico1ryXhMctTT/jqWepffsPRrMt6VmFoeP8RlF8JhqQFYOHKJTGL24nDyjEZ0xd8p9Be/eSucjmoiBGqeBHx0+8BXhf9yJ9AKISZFuNVw5PfjOp8DRiyJeH4HBp0GvybsQMSx+EOgfSM8+7PMyGBONucctAqva54oW8B3VAirgxJ4I0PURTxetrEUzTqsrs8uueuYd5Atu9UGC0f9wxV+APRhiGx4UzkMSxY0p7b9LOtDtxlGgeayi1Y8fdttU5UQMnDPE0w2ErpZ3/TmlB2fumjZetAXT86prOlID38seMAD4J1+CoOS21IPJHprbbSCHNNMCOt2wQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR08MB6548
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 MAD0EPF000008B5.eurprd04.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	d7571ad2-075f-454c-96d7-08df544ee68a
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|14060799003|35042699022|36860700016|82310400026|376014|7416014|23010399003|18002099003|22082099003|10067099003|56012099006|261026121527099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	OYN9DlQh72vziNecO5rxepm0r88sf9rCCUaP8R54TrPwBONPc2wym7NHMkXosXH6rQIf8Cocqsq+pFJNSA+TeViG1Ckh8m5V+V/p26ZjP3JBUhSkrYu7HfMfdOLvp4NnAQyKHmqRlnVxVZ8vcHDjq41jYvLEQCsfocy/ToMZfUGvreSokjKRerTqInQCW0PPCXqUoNmDRKDLq6NZP+a3HV/ibuBDtNZhD2poiXjXB0g5KP5vNNKhXCpfE1+XhMoTm1epiKI+VVsBBDVYLRAjTNiI8QlTvDStwfMoFY+s0MbD9CFLqT024tnM9M+GQER+9165XVMDhAmHVs4lfnQ3RTg3dgOHsjKXwHeGFdgkrYbAYcv72DqZJz28djFWcfOK9yQafZN7pGntUdZYsjsyi5dgrKDxsb7AbfyRQ7qn27CZaUFyszIXmKdsD6kq9HzbH8wd6Vkwd8nZ2tegeDKWzY6QLWHhSP97GgTdxnjQRvTN+QgYzszJQjzDJYABTi0egbZ5JguhV9AHRQKk1+Ki29Nlal7M80991J8Y0wQvjsP9hvCvZ6+Qz1oPjcQOs3ZSUgebpDgimG6UwhzqkkR9crctLC1s4N0snbguORGeZJhz7ddALSni32PVgcQ2Il1mOC8ZFzeoO6WAuVNTrtISYlsuKFOp+1b/IOInAILKhdJQl1NHtoASnDWBCmU3xkMUW2HXINXOaBhABYdu6NqnXQ==
X-Forefront-Antispam-Report:
	CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(14060799003)(35042699022)(36860700016)(82310400026)(376014)(7416014)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	McK0szLmsR9ylElek71+6hB5qxA1cHtlAzTSKbLjawDbENsqyus5WVserKR9DA5A2ggO+yUYhAo9USyKx0122L4dqGuD3ejjKWJ3IfAsHpFyFPRXhe3CWl9oyb62UrMwNzMdC43fqek6u2Qj3a8kfsLj58T8OaCBayTi8hNHtTzFW006A9hzy2/10RxdflloVfiisGVxiYrSlxB6/DCtYY4VJBviUmDwBx7JZNgsah+PdPmMymBwqJILT9qw+ofa8D7lg9V2bFUHIfF1MSGPqe7wBvvvUq0Iactzvam/7Acvpz7B62FbHniokquZIoyekEXrLdnPrUONMDy3mC3SGI5/u+GfQfVZi0Ep12iAisk3U+jsgP3K9V7J8pi/HB3zTqT5LneEx4GEXDMWaI8sILprZV7arb9m43xP9DRgJP6YYSVKB6hDqO4CpHbdZB+D
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:43:52.7755
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a5c634ef-82e3-4e09-404e-08df544efc71
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MAD0EPF000008B5.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI9PR08MB999928

On 25/11/2026 4:11 pm, Garg, Shivank wrote:
> On Wed, 2026-11-25 at 09:42 -0600, Paul Gofman wrote:
>> On 11/25/26 07:43, David Hildenbrand (Arm) wrote:
>>> On 11/25/26 14:32, Shivank Garg wrote:
>>>> mprotect() handles the PTEs of a large folio as one batch, and marks the
>>>> whole batch dirty with pte_mkdirty() if any of its PTEs is dirty.  On
>>>> x86, powerpc, riscv and s390, pte_mkdirty() also sets the soft-dirty
>>>> bit, so after clear_refs, mprotect() marks unwritten pages soft-dirty.
>>>> With 64K mTHP on x86-64, all 240 unwritten pages of a 1MiB region are
>>>> reported soft-dirty; with my fix, none are.
>>> Why do we care? Just over-indicate soft-dirty. It's valid, and the whole feature
>>> is full of holes and buggy as hell.
>>>
>> Do I understand correctly that these issues only affect the old soft 
>> dirty feature and not UFFD WP async (UFFD_FEATURE_WP_ASYNC)? 
>> Over-indicating written pages with the newer UFFD support is not 
>> expected and Wine usage of the feature requires that. But I guess it is 
>> not what is concerned here?
> 
> Yes, right. This only affect the soft-dirty bit, and not uffd-wp feature.

Soft-dirty bit has this excess reporting quirk inherently. (For example, VMA
merging etc also makes the non soft-dirty pages, soft-dirty) That's why
WP_ASYNC was added as precise tracking alternative.

-- 
Thanks,
Usama
