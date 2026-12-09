Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796812742;
	b=4oz3yawJjmZl1MHQT/rwDNxGE/RRIWBPKn7vXH2C4G9OVHz++GPyEb19Y5d295so5jEF
	 10sxl+ANYllXUMMGkyMOh8sdOnv7BbtL54AH/yt0lOyMJmIjIDmSCOHUvrX8MFa5OR17t
	 7ubTcSSbff9LWx+1q6QTLkldbW+YoYnsAfKBejKRpgJnRe0YgDbI0r6aRzN4jUrFAasyP
	 4JBMCibfQxqf54dj5DyjFR3J7h+y72V5VX7VXmy65/KOLxUaBUqZMWf8xNtM0yKNfbyU9
	 lPTDO5Z2k9DcqbVMVhdW//pG5miAa4RcLR5R71ChMpHovzdyedfo9vkS+tbnrrfWi6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812742;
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
	bh=AQh7Bf6/tLoBPPTHuGWG8w2wYxDvDDBB5Lux2eqB7as=;
	b=4qG0T7eZPBTly/SGpWwDrxxxRRtW9E6MWmMfB470RYN9+A3qLr2U1Nhvj6dvZjXxjxpg
	 z5ip3zxzhIbhP3pPsre6XFX9VFBG5XOhFA7F9Zmx9+eoFRi0jamztv9K958GyMHkggIwF
	 S4A4GEymYZw6lUjYEOgCBipzY/kYqlOjIg+oT/WFPfHXKj8IxwFPq8I7QGqVwrSZydgtU
	 a/p+3HIWS+YgErDzB9S3ZmLM8heSgpPAhTUMlEusFqULlynKN91XVJK2xuHFnrPPP8aQi
	 Ycgw3X/QXPqv0L2lOFPY7uu8kLsO/utg0w7pRtkTj3HWQf8gOXMcR/bPI8ySa/0MQfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Bn1ao6FG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.35
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010035.outbound.protection.outlook.com [52.101.85.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A67E1606A681;
	Wed,  9 Dec 2026 10:39:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A67E1606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Bn1ao6FG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wV9aULcGgT4cBEKLul7HYKFt/RTdE+NfMmQyUwLClpJLVtV46IoFT1h9prz6oltkr7c2WI1ZIKKj2yaOqd5MJMXHVZqXSyeaXMfwFtJ1Q2uxlQWggjgzIJRRxS2xetS11csnw109IeBu3NHiYHs1tSc01AE89W01X+K1gjxB+AjQJ3eMv4hB801+HZzgT9jWDHdYO9iRtnIOicvAWV2LdRf2AZ4FuU4GIJCYN4vYF/1rVAY2wfv8wHGUZIAlD7G9kQ7YVXlBL363Jr0MbWsud8uLAqe6UBMvX7keIobkmvxKQPGQp4slrEpjokc7FzFgILjOASftyEdXtNXYtzSaLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AQh7Bf6/tLoBPPTHuGWG8w2wYxDvDDBB5Lux2eqB7as=;
 b=hZ0z2zxXvKzsE+q/J1pvYbZl32gPr0S0flM3RimBXGTuXQ9P6OFMfsrUbx2kGxJDSscQr2DzT0YtjucSW3+jxwsA62OrCjQvM1ZgEIFoEtC12nAE0bfs20Mn4R6KG2DxWsYHlAhW3PwCsiMKFM79y8wQPMXPxrH1bunNzmgZX/7FAizmPuPTlhd/XAfJyBeoDwPJLNVxxBLRNOk7lslr6ukYS50zoh3X9CBKKutsNAsDq4GqMQw6crRXpUSUt+0wRaeAhzFYTeexOwLIQ+uryngOufm/VyzCZo33EA+RXVEwZMCK23NlFXyKtbudB2ErmEkcnYIZy/LEUMrU6euHSA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AQh7Bf6/tLoBPPTHuGWG8w2wYxDvDDBB5Lux2eqB7as=;
 b=Bn1ao6FGsbQRQR8Y4BkauV+gI2FIzS8M/KglJPxotQq017d5jPXPfsS59XS0VSK+Zq+/z2Y4rvWIlcf58bHffhKHmFddcVNR+oTIX9nmFXYdIr9vXNCjDmLLz8/ruWV7ZPHKXhWgrIGIkYQ7yJdaUjClTXp8PdQjtJ50KTDtvLAQOl1qKwGpLFuZcfvs+qicv1LxCUjlGhIfQsimHTmkpUKQ6DvqU0rh0aBB9w9qhRyldEt63co+UqjF7jpil1ckRWP1qvIbx0nFy7Nbk/bu9ikjWKtawvLVx/DbBOdtGqNYjxRuV1k+JYh1c9nKeoccvAHhjJ2zvPzJTcGw5RjEzg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::22) by DS4PR12MB9633.namprd12.prod.outlook.com
 (2603:10b6:8:27f::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 9 Dec
 2026 10:38:54 +0000
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205]) by CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205%5]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 10:38:54 +0000
Message-ID: <03f8871a-d291-491a-bef5-e876de02c518@nvidia.com>
Date: Wed, 9 Dec 2026 11:38:47 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v5 2/6] net: devmem: fold
 net_devmem_lookup_dmabuf() into net_devmem_get_binding()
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
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Stanislav Fomichev <sdf@fomichev.me>
References: <20261204231030.3815575-1-almasrymina@google.com>
 <20261204231030.3815575-3-almasrymina@google.com>
Content-Language: en-US
From: Dragos Tatulea <dtatulea@nvidia.com>
In-Reply-To: <20261204231030.3815575-3-almasrymina@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AM7PR04CA0003.eurprd04.prod.outlook.com
 (2603:10a6:20b:110::13) To CHAPR12MB999248.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHAPR12MB999248:EE_|DS4PR12MB9633:EE_
X-MS-Office365-Filtering-Correlation-Id: f1fe9056-2cd2-48e3-5c5a-08df55e09f0f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|366016|23010399003|1800799024|261026140227099003|11063799006|56012099006|261022075727099003|10067099003|261026121527099003|261009223027099003|261028144727099003|261022105027099003|18002099003|22082099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	qSDoZ3HGbc0v0HtY/fkQ6Vq7VJGJqfp7xKyR5d6IkG/YjJzgG00WiYA8G4EUrZo3FjvIR9Vv7lypgJruJ9I4NBnZobyIOJ3XjjtvSdUggmfmuYORH/Q1slBOzOfZjOo1PZQ59HJaYiFfWbfx2b0Gr1ZIKgUgbzQ1acz8iNWZY4Xe3F4LRbF4DjHPAijNP+EqW8INwasESVWhz0aATVx1gbAj+qmVOX7Wexf10M2VPnTylsN/zCK8E+iWy/Npnim6pywCc+nm7jBaWybjc1yWtUKYtBu5TMI27RLf26NF5c1qXMxgVCT03LW1KQoZmC44aI/E8h8U9O2/qKk1gASrj8QGCqu3hwAGj3bMO0uiMuvoAsClDTxtNuiOo5Fzc1FJBsUsUzd5IcBqKQ/CmwVejIW//4cx3X4Zg+xNma+kEbbvFksYn90qs/rXe7/c3bcMN1ebM5pAL+VzrJuWecAGbNQtAwL2Y0oPWEZLvW4NVqBfbt+7ZBaNDKLZPOl1C3WXSL8SNoW/kUrDzMeveY6MiPqmTrT90Mv6jW2+qUZjFCAWvu6AQUtyQHgpzcAL2eON4eFIos25WdCsYX6G13AevSPm9ETpQZEhkSiQcNW66glkIL4XUpn7KT+6ku548H/kvLtDelsPPMM81TudRyHsUnYMvxQuifMlPbfoK/FWXTE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHAPR12MB999248.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(23010399003)(1800799024)(261026140227099003)(11063799006)(56012099006)(261022075727099003)(10067099003)(261026121527099003)(261009223027099003)(261028144727099003)(261022105027099003)(18002099003)(22082099003)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?djlWRC85NEd3YU5aWVB3QnhEZ0s5L0Fkc1hIWDZpbm04bU4wdHNXdHU3cUhM?=
 =?utf-8?B?OTRieENmSm9XM1crZUlOODdDL0NnaDRNbEFvSlJIUm55Y2RUQi9uVktIOWZ4?=
 =?utf-8?B?ZGZaQWwyVCt3a0VaWjk5bUJkL0VuQkhtY0ZrWTliZWNpTXZXcmxhNGcrSThy?=
 =?utf-8?B?RzVJdUt2WXdIQ1kwd1JVemxaZDUvREpXTmw5ZnE1Y2x5QkpEREJLRWdnaEtz?=
 =?utf-8?B?b0ZxclhsVm11QjBNOUYvVmR2ZVg2ZmFsbkM4OFQxV0R6OHgwaTdWZFA0WE9w?=
 =?utf-8?B?ZXB4N3QwSGdOcm9wNDNWdmlaOHBXby84aGdYT2RzcHg1VTRhdGw3WmdCVUJR?=
 =?utf-8?B?alRYQi85ZmpvdlYxZXppY3JuVkVYNGR1aE9kaWl1QUF5VTE1YWF6UEV0QnI1?=
 =?utf-8?B?OWh6Q0J4V3pMalVJbWk2bzJhbUFzaGFOamVlNUovRFBoZHAzU0NDdlUzUWt6?=
 =?utf-8?B?REVhQXJxaHFjeVFYd0pjWmlFYUVUQlNxR3ViUVV4RlpQQWZRRm8yOFpBQ0ND?=
 =?utf-8?B?Mnh0S1BLWHg1L1FpZWFHK0lZeGRQSU9NSUw5T3ZJR1d5NnlxZlk5QW9TaytC?=
 =?utf-8?B?RFZPSmo3enpEY21QZlNJR0NTVzFTTWNQQi9FbXZvbWovNjhwZ1F3R08zWG5E?=
 =?utf-8?B?RXBra0FYOGs4NTMrNHNMTSs2WTlHSi9TczFpcEJGZTZBY3hMbW5QRElnZU1K?=
 =?utf-8?B?bEFCTTdmUzIwZUs5Vk1pUG5WSzNjNytkOVNSOTJqQU1EK1JvSVcvSWQ0VjR0?=
 =?utf-8?B?NEpKa3g1U0RWZGJTVGdXS0JkY3V2T09zNCtpMzFNZmJOL3RVVnczS0grTmd1?=
 =?utf-8?B?YU9TbnBCTVdqdk9nQWtmZ0ZERFBXemxBSkJKbU9SSHA0R3ZZSUE0SDFTczlG?=
 =?utf-8?B?MG1nRTNWRHdhc2JDenpSaDNXd0pwRWcrdEkyTm9XR1lSbHNhWEZnSFRKa213?=
 =?utf-8?B?K3dDMmdjcXp6VHBmYlFYaTdmSEVURGZUc0g2TVQzWktLc2kveUR4QXRwajBr?=
 =?utf-8?B?SXdXTjhCa01xWnIrSERrRzFuTFV6aXNkY3BxYzFGSkZzQ01jdXhzRGNHelpn?=
 =?utf-8?B?Mk1Ybks4bzZpRmRiK3ozVXRBb3dGeUI3N241eWNRdmpPS0I1VFZJUklraDlO?=
 =?utf-8?B?OEc0QzNUTWtiQmFvZnRjQ3VBcml1NzVlL3JTMFhxV21yVmw3TGZUcHJuamlI?=
 =?utf-8?B?Q0xtTng3dE55cGI2dkFFc0w3VFkwaFJCVlZFUkR5NWkrTmpKZHRnR1J6b3pj?=
 =?utf-8?B?WkEzVUp0eUt4QUF0Zngrd1JUYUNCRnZFMEZ3YWRCeVYxYytvc2VNUkhxVzNV?=
 =?utf-8?B?OW9hR21iOTBHUEg4MExYS3FFeURTRlpXeUk4YVdweDU2VzhsWVN1M0IyaHlo?=
 =?utf-8?B?TjVUelpIVnBWSXVKcmZndWVISjJYSzRDM3Nqak92K2V3R1VHZUVHNUZkZW83?=
 =?utf-8?B?aW0ydjJqbzliOFVkQWRPdmFyZUZPRms5NUttdFRFTFZ1R3Ezeno5K3hKWmVl?=
 =?utf-8?B?am44dEVKNUlnTThWeFJzbTlSdHVXUTEwa2I5b3FNRDZoaTNqemFZSmR3YmlX?=
 =?utf-8?B?bjhXQTRpT2wrSmVlVDA1cFNrYTZDYUpqNEVXUHhrVzVJOG9pbURCa0U3aHNJ?=
 =?utf-8?B?VkFGWExUeFRoV0FjaE5pRWNSTVplYitZQXoxajNFbFRDdjRqU3NRVm9sUndR?=
 =?utf-8?B?SURyeFJMKzZwUXZacEpCSFhFYWpKWWZMQ2RCd2l5SG9sd3lmQXBraW1lVFlK?=
 =?utf-8?B?QmltVTRuNytGdFFFT3V6bHFLeEFVT010OUpFRzhUNVBBazkxMHBCQVp0Rm8x?=
 =?utf-8?B?c2dVMklzOEpPVDlpVm9GN2pESkM0SGp6NXhHMTd1MFJoUTRNMzRQK29MbVJ2?=
 =?utf-8?B?dGQ0U2R0NUl2WU04QWwzZW4zMW1NendjVmlSK056QzJzM2N1TjBiV3d3Vm1V?=
 =?utf-8?B?WVFWTTBRL1YxMHBlYjFkOVNPL1Blck9oMm1oMldEbVRueVY0TVlON1JYbjFQ?=
 =?utf-8?B?aS9qK1hrV2hKU1cwWVdjYUNTU3p5UzBlN01ReU9jNGE5VXdJdzF0dEt3VnhQ?=
 =?utf-8?B?UmdQWWd3M0Q2T2FTODBrVE4yTUQ5aDZBUTRzeWdqYkpOMlNhaGlrL1ZNclJr?=
 =?utf-8?B?aU9nWEFvRkMzQkNtVzJjR0tJODBLdUg4dUVVdGdiUXI1b1d4RTg4MUVzYlhv?=
 =?utf-8?B?VVNwVGwrYXN5RVR5c3o2di94WHhya0hyY0xTOEJKaFV6bk9IU1o4eVN0czJr?=
 =?utf-8?B?V1B5R3MwaUtpUkhaQzhTMWtTMXpUV2xyZTYrdHlEY2JCWkg5YXgzWTZJT0p0?=
 =?utf-8?B?NjcvNGlKSTZrNSsyK1dCcUlkRFIwY09hSXZHbXkvYU1jUVhUMkhSdz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f1fe9056-2cd2-48e3-5c5a-08df55e09f0f
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999248.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 10:38:54.1127
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1dYazXvLfF/2wKCc0zogeGw3QFBzn8+zp4dlc7TIAWDnbA6L33u6B/D+x91MQ8GyZnCgfURrJUEe3RzUIAgalA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB9633

On 05.12.26 00:10, Mina Almasry wrote:
> net_devmem_lookup_dmabuf() has only one caller, net_devmem_get_binding(),
> which currently enters two separate RCU read-side critical sections: one
> inside net_devmem_lookup_dmabuf() to find the NET_DEVMEM_BINDING_LIVE
> entry and acquire a reference, and a second in net_devmem_get_binding()
> to verify dst_dev against binding->dev and binding->vdev.
> 
> Because the lookup and device checks are split across two RCU read-side
> critical sections, waiting for synchronize_net() after clearing
> NET_DEVMEM_BINDING_LIVE does not guarantee that in-flight
> net_devmem_get_binding() callers have finished validating the binding
> and returned.
> 
> Fold net_devmem_lookup_dmabuf() into net_devmem_get_binding() so the
> entire lookup, validation, device check, and
> net_devmem_dmabuf_binding_get() run inside a single rcu_read_lock()
> section. The binding stays alive for the duration of the RCU read-side
> critical section because net_devmem_unbind_dmabuf() calls
> synchronize_net() after clearing NET_DEVMEM_BINDING_LIVE and before
> percpu_ref_kill(). Deferring net_devmem_dmabuf_binding_get() until all
> checks pass also eliminates the error-path reference put.
> 
> Acked-by: Stanislav Fomichev <sdf@fomichev.me>
> Reviewed-by: Nikolay Aleksandrov <razor@blackwall.org>
> Signed-off-by: Mina Almasry <almasrymina@google.com>
> ---

Reviewed-by: Dragos Tatulea <dtatulea@nvidia.com>

Thanks,
Dragos
