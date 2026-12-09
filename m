Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796818970;
	b=lOhwQvNbc8JDjjHktar8PNzhKYbzRqdyE6psm1mxUHQ4lwB8cFbbh7uD9N6Jy4GxasEQ
	 HRWdrRyKtVXcPS3Sp1ZWG55UZTfhniN7iqNkOLZEV6ZXntdSdgCeU36PivPNlkxcwQh1u
	 ydFu3gJV40Sb13mwin5YJ92cueMZD+nIcyZKt0mViYMkxdmqrkzmUFoebmE5DnN5zvQz9
	 IhjlrAeblHKsepSdMJ89op0LCH8u0b4Tp4dCkozmtD4219oDAaZIDHzA2u8+EqBCziLXs
	 UO+HjKi9xg4pODa1TjSeYlIvU1PUYVIkoQfwy2o7m98XweEP3DmxYu7bW8oK0E4a3cQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818970;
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
	bh=vQN8BntcvHXbc2IfALGF5rrjTXRY6TkZTB46xUA5pig=;
	b=y9QGaaB8xA3MBsmgDsbci/2ltkPIA81J+ur/cZqcj3+xSHR7hlPEA0DAIjVgIM65Y/IX
	 iU/WknUqNSCRjt+kgJ4HZwQPbXeiAe8ozWO+Tsa7+lMtkzyaopqQZt38Zucf+5bf6FN6B
	 OUq/bA1lirkUVCF/GSoC1JLltv41mEWRWSmcbW1L8VZ6lJVAa710ZZlNKwYkWYhQyiVEp
	 tVCcQ+3bKj8lfkXBaQhiCRWk4lViHzryA7BmEa98Y8bXho/VMy8gs4xz9VzZf5tnrN6au
	 6PuaNWDeqLtWtY7A50cJTjU64Fa+p9oH83yNaevclYavimr1Fn8YLNzVIPpO2LrPaBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=V86QWrSt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.49
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013049.outbound.protection.outlook.com [40.107.201.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B26CE606A31D;
	Wed,  9 Dec 2026 12:22:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B26CE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=V86QWrSt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ys+2bfGE4kFETsZqk+TorSIzFQsl2GxhUdhBJ0IMLvZpfBYgbrJBVL6acGIyQYSfZNpMZ9KKVDifnwMebxEal2S1hx8Erfmtu7/Kc6liEEPn9PlB8gJqxHcYnHOd7Vg9tERER6x6MRHaQ65Gfw5GuKW51yNQiwty6ycU3AQn5YPoU4vvQkVUtk2i1JjRb3KHijh3ukMHCtSTBwGCar1gvQmuF7N1jzJYWJrTJsQRiha8IPffutznyvFSr31Bjy8zzZzkC82lvzspQQikY4XhUeHO35sViD0ZHjOeqMr2EtX5nmOuQi5YzUTJCKKejwPdS2Fhm/PeYVPlHtlpkY+ERA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vQN8BntcvHXbc2IfALGF5rrjTXRY6TkZTB46xUA5pig=;
 b=aNTcWBLG42UmKZ6EB74nQsyjhf8TDcpg4Lt+obgwN3Ys6Nf95nO4WFhplL+uuXZ5Vz8v6QA9MKLdK7cJvNl62h+8j3kRJf2aOgNjGUJ3A210knfLO1xiQaB30B5F9Z0/1CnzaJmwSrw0Ju7GlWBGACd1YZBycmWdNWE3ZEmo4HstFjq7D2S2yEPN9/Az/JxLBn5AmfWMHMWT7gTl4K3rJ7fV8aU72rRRIS6zj1v5Q4WopDHxQu5u+lzgy7yqlaP9qwmLklaXPOPjrf4fjXoDjR5Ujf8Q3QNDtrRNM5yAtMiAa6cpDAbJeuyHRS9hWrN3mOaUMXyCUr7i1k7WMyr8LQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vQN8BntcvHXbc2IfALGF5rrjTXRY6TkZTB46xUA5pig=;
 b=V86QWrStXlyePY+7RTgY9CIFRzY01X1n/ZDSUKSsWq1pfBrjBhq59oXPGu+p3H7TYrDjK3BkMbIx0yalmuZO37MY8XMXernLWJ8YcAJWSqcy8bHqAAgz7w7+DPvL263Eo0WqIUwCx+J2npmQW3HcUAcj74MV5hELGPpdAv9hhOuzO/482yCo+5jRSImUiIig1W2L6wikhSnGbkJSdPT7aL+soApamWIQ/IaAaMnzrRoxa6icu+JMGxqu0BbqiBtTlFk5iNfOt0u1AQ/VlTzJD+4fPExkyIhRSGPiOnCNxy7T73MQacw74rn+8sNusC0D9r6VGE5m0N7H0XTh5wXZEw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::22) by LV0PR12MB852390.namprd12.prod.outlook.com
 (2603:10b6:408:60d::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 12:22:14 +0000
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205]) by CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205%5]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 12:22:14 +0000
Message-ID: <713a87a8-7028-49a1-8aa9-010b6df35cf0@nvidia.com>
Date: Wed, 9 Dec 2026 13:22:08 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v5 5/6] net: propagate busy status on memory
 provider uninstall
To: Mina Almasry <almasrymina@google.com>, netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>,
 linux-kselftest@vger.kernel.org, Stanislav Fomichev <sdf.kernel@gmail.com>,
 Bobby Eshleman <bobbyeshleman@meta.com>,
 Nikolay Aleksandrov <razor@blackwall.org>,
 Daniel Borkmann <daniel@iogearbox.net>, David Wei <dw@davidwei.uk>,
 Pavel Begunkov <asml.silence@gmail.com>, Jens Axboe <axboe@kernel.dk>,
 Weiming Shi <bestswngs@gmail.com>, io-uring@vger.kernel.org,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
References: <20261204231030.3815575-1-almasrymina@google.com>
 <20261204231030.3815575-6-almasrymina@google.com>
Content-Language: en-US
From: Dragos Tatulea <dtatulea@nvidia.com>
In-Reply-To: <20261204231030.3815575-6-almasrymina@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR3P281CA0131.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:94::14) To CHAPR12MB999248.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::22)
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
X-MS-TrafficTypeDiagnostic: CHAPR12MB999248:EE_|LV0PR12MB852390:EE_
X-MS-Office365-Filtering-Correlation-Id: 1aa84aa2-716a-40d0-94a6-08df55ef0eb3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|7416014|376014|18002099003|22082099003|10067099003|56012099006|261102123227099003|261022105027099003|261028144727099003|261026140227099003|261021121427099003|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	6wN2ELFUwNWzH3BNuqeWKn8q+zi612sUWjag3zPUOB/fOb4/bsDnPxrKw+DHOZXzXdQ3OJvfFUt7AiYXteQzLjYAvKsriQbblk/gsekTd8g5qwwXaYTBMyINhr8Mq2NGlEYV5/AvprORwB17Cssntu9oF6U45Lx8e4p6izVn1/AK3zkpss8qtYcL3eu1aaqn2hozm9GZWxInbIbDOiNpif0xgTl4I4UXOEgx0wBlxNPoXCdWPBbP37DoFEPt2MhtnIhD7CRJzyxzIIjvYC9+PQi+vAtLu6ozqsD2roXHFxJbXA0cbinPIwvkpjL1AGgtc0x6a0DL+JbYsbPF6UjHcIN0eQbIAKQhYuJuMxTf5a1fDuAYc8AU9zYrO7TwPCPnyfFbQgPVs8Iz+jn2M2Uv/VRd2GO2zkEdY2HDkKZCbp74WA/3bE/LYugpxWPSr7acSoy6GOoeeOc3JPclGf5MStU09pE0G/eb5jaab/eQheaWzrzkFGcMamgjDKqRq6NGr8+/YDzc+TT9l+fvjTEMY+0fctxZFraw5JfRZ1793ibnw3cPuW0/pejz7/XpT0CyQV2VZwc7wc1A0RvG8WH1M2BUuujS6A2CK3hnAVw27lrXDHNmk54XPQmYCj9mboR2Jb7Vz+LzsiNpMgufwqIzgN78DaOVMSPqOfja/4rvhtk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHAPR12MB999248.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(7416014)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261028144727099003)(261026140227099003)(261021121427099003)(261009223027099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NW5lSk9Vb1gvVUgrbHVvY1BsRCtVeDZnaG42T1d3SVdvL29lY3h5S20xKzZL?=
 =?utf-8?B?bUdtWkM4TVBJdU9iaFlWeWhGSWxQN2dkVW52SGxKbEY4N05BL3pRMG96b0hn?=
 =?utf-8?B?dEsxcHlrWWxPVTJQOFBWWmxCaDNJSTBOSXJna1FobjRJc3hEVytLdEtNMGtI?=
 =?utf-8?B?R0tCakM5UE51cG11M3hHd2tyWWhXaHJZY2Z3SFZRVDhWa05LYWpqNjZDY00w?=
 =?utf-8?B?bWJOZWk1bjl4bXE1V2JkcW1VRE4vMmNoaUx1ZUpTVEpzZ2FHYVdDc0RheWpT?=
 =?utf-8?B?NWFEQ0trNmJacDhMVDRHRlI1MFRoUjUxSkc2OTlzNEJidVQzSDQzVGM5U1p1?=
 =?utf-8?B?MlpLMm9GdUw4VGtDSHM0ZHFMbytNWUt4dG44Y3JPY2RBUWgzKzZKVHdHN2sy?=
 =?utf-8?B?cTR3b2FWVHU4Mmt3clNabWErY1FrWlNnZFhQdEVhbkZMdUk2dU5xcElBeFdH?=
 =?utf-8?B?by9uM1BDZHdDS2c3dENRQzJ0N2ZjdmhRVjRlZUVuZEk5NWJGK2E5dTcwdDNx?=
 =?utf-8?B?UmJyN2VJa0c2WjVzL21pajExd092WkhxRFJkdXRrZEpJaEU1SVZjVTVMZ25w?=
 =?utf-8?B?U2k3T3NzMGZnREo4TnNBR01EOEVCNTIwb0pwdjUzeXhKRWNWaituUk9JZThi?=
 =?utf-8?B?Y2VwNzVkelQxTzAzeGZyZkF0bUFaWjhNbEJtb2FkSkFUUDlPN25GNCtSRkRq?=
 =?utf-8?B?NmVxVDJKak1tQ1VZNWpWN0VFOC8zdXBEczhiclRaZmE4eUNiUlpab20zNUlG?=
 =?utf-8?B?Zjl5dUU5QkJTM2MvVEhWbnpTZFp0OThHZHVReVk2ZTZLN3l0TXNnU2RvNXBo?=
 =?utf-8?B?ZkhaaGpxTHRKUDJpL20zNVhUS05MZXBwSU51RXc4N1hvUnFOMGU3THdvR2gr?=
 =?utf-8?B?eTZuSWxHeDdjS29qemRZeU9Qd0dJN1h3M3NyVmtEdXVSeDNRUURVczFBSU45?=
 =?utf-8?B?QXpDZmwvQXRoTCtRT3pWSGJVUzRPVzdUL1FLanhaVlNEOExuT2RqNndqNzNk?=
 =?utf-8?B?aDA2YXF5Zk1zYXF6dE5MbDFVZVllKzQyV21qbGp0ZlZzUE55eTBMdmN6bVBD?=
 =?utf-8?B?VEI4dmFRaG84ZFhxcjJSVWNPMU53TzM1SWp6QldtL3JnbnhMblNhdkhBbE1P?=
 =?utf-8?B?cDduOTZ1UWdFdFhMcFhNZDRBSFFPWFZFWnczL1VyOHYyTzNObVhBVGNwRitD?=
 =?utf-8?B?ZDBwTXBUUWl6QXpyeTJGbGt4Z0ozeVU4QlllUG53YXZEaHhqVmFJUWlMclVW?=
 =?utf-8?B?MTNmS2xDTWxWYTRhNnp1Zk9jQjFMMmQ2cExsbkMvblhtMUNJY2FqdjVmeExW?=
 =?utf-8?B?cTFzQkZ6L1Z0ckY1UGF4Y1p3Ry9DanhDMEJXd1l6bmhOWHBxd0RvR3Npb0Zx?=
 =?utf-8?B?MWM2VkNKTHZqazIzRGlXeFZvNGx2bThYeE90eUNaY3hMdVhHRmtnaDVIWmVS?=
 =?utf-8?B?N1BINEM4R2NydFFqcXlMdy82MFJ4ekg3czE1cCtVZ0c5MmxjVGtwZFpzT0Fl?=
 =?utf-8?B?MTJLeVZVNTdpRkpWYVcvT1pqUzVVSXhXNGhJbytmWW5aTVZzZFpqY0JLS255?=
 =?utf-8?B?VCtkTGNzYVBGV01aTXdyU0lIMnZQd1BYK3FzcXZrR3JDRnhFRjFSdE1mVWdm?=
 =?utf-8?B?cU5xajcyeDNQanhwWTk3a1NFaG5lam9QZDFqcVRsZ2FNMUl6Y253VUF6OUor?=
 =?utf-8?B?OTRYb3kyRDlpKzcyNjgwNFVZOTVvV0FZUGx2K3hyMVlCenlscklUTFMxekF4?=
 =?utf-8?B?MkZWSVkvL0VJOXZ2R0JrQXcrbkIzd3ByZlJaeFdyUktoTWllTWJ6YzdxV3lP?=
 =?utf-8?B?NUtiMXY2ZUlCWXNyWiswYVo2YS9McmZVZm9NbHBiWHVIeU0xU1pjcC9rcnJN?=
 =?utf-8?B?d28rZEdqZC90S3B4dTUvRzZnc09JK3FhSjJIeldVbE5CM01TZzN2STI4TXJu?=
 =?utf-8?B?RGZLTmtSajlpMWlNbjBMd2ZsUmV1UzYrL3crc20rVlpnbHViUjZjWHR4eXU3?=
 =?utf-8?B?VzYwK1RxQVQwWTdBZXFrUG5Tc2VWTUZoWnU5aVhkNzlhZE1DVXE2eVBiSDJP?=
 =?utf-8?B?MkV5M1dLOU5rYkhTZTlYQ0EyWVQ5eTR5R0g5MUlUTUdrV2FCaUpKQThlUEho?=
 =?utf-8?B?YTc4S0h5V1ZBWHF0TFVvOTFBcUdqZm9kOHJyVVVVVUNnc3JOYWRwWFd4cXpZ?=
 =?utf-8?B?eXpmdUdEUzlzNld4aDE3WS9mTkd0VVF1WGlQbGdGd2poQ05BMDFYNG41SjB2?=
 =?utf-8?B?SFkzRW5TYTVGQ3RBVHgwK2cxZUhIZDlwQ2Y3ZUFrTFJWWFNKVWhVNXI2VDBZ?=
 =?utf-8?B?Y3BtSDhLK3RCOWJOcFZrRGZzMUZTTjB3VS8xb1lGb3JJOTZXTjdFQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1aa84aa2-716a-40d0-94a6-08df55ef0eb3
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999248.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 12:22:14.4185
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iDZV8DSIOg3+tHeJNFNdI+Ioaflp220Bd1XDTGKgOvL/l18ttwnpfmHokURBmheIcMyCXFK5g6qc404DJd4NOg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB852390

On 05.12.26 00:10, Mina Almasry wrote:
> netif_rxq_cleanup_unlease() currently discards the return value of
> __netif_mp_close_rxq(), so memory providers cannot tell whether closing
> a leased queue failed and hardware may still be using the page pool.
> Tracking failed closes in a local variable in net_devmem_unbind_dmabuf()
> is also insufficient once leased-queue uninstalls span multiple queues
> or precede userspace socket close.
> 
> Pass a bool busy flag (!!err from __netif_mp_close_rxq()) through
> memory_provider_ops->uninstall() and record failed closes in a new
> binding->rxq_busy flag on struct net_devmem_dmabuf_binding. Both
> mp_dmabuf_devmem_uninstall() and net_devmem_unbind_dmabuf() then defer
> unmapping whenever any queue of the binding failed to close, leaving
> cleanup to net_devmem_dev_unregister() or
> __net_devmem_dmabuf_binding_free(). Existing io_uring/zcrx uninstall
> behavior is left unchanged.
> 
Same comment about not seeing the forrest for the trees.

> [...]
> diff --git a/include/net/page_pool/memory_provider.h b/include/net/page_pool/memory_provider.h
> index bceb5f7740e2f..82eac3feefc94 100644
> --- a/include/net/page_pool/memory_provider.h
> +++ b/include/net/page_pool/memory_provider.h
> @@ -26,7 +26,12 @@ struct memory_provider_ops {
>  	void (*destroy)(struct page_pool *pool);
>  	int (*nl_fill)(void *mp_priv, struct sk_buff *rsp,
>  		       struct netdev_rx_queue *rxq);
> -	void (*uninstall)(void *mp_priv, struct netdev_rx_queue *rxq);
> +	/* Called under netdev_lock(rxq->dev) on device unregister or queue
> +	 * unlease. If @busy is true, closing @rxq failed and hardware may
> +	 * still be using the page pool.
> +	 */
> +	void (*uninstall)(void *mp_priv, struct netdev_rx_queue *rxq,
> +			  bool busy);
Why not add a netdev_assert_locked() instead in __netif_mp_uninstall_rxq()?

Thanks,
Dragos

