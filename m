Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796812708;
	b=V3aeDWBecGMZWl605YPXcqJUX4xjWG5WB0jfSeDlND8mXey27t9NVm1ZRg0YdKtzElR3
	 o+EFmBjHdLSSSZ85VwR35mv2Vt7Q+v+Cr1GSOW5a0nLnndeKInPArSARSuhL6s5p22mBO
	 PGkKn5p/4haRhVXMS6wWgBsb6Ualw38Z1Fi207vHPWWLIauJQJfaMB0roMG6DYhki3xhB
	 tqcQCdYbttp8kXaQV7+/6E5PPfSwY4MfqxwSkkxQHqLEiq++ApqJRPVFqesGW7C59X8Lv
	 SuXDzhWrxl/ZY44FAF+IMuEhB5cM7hPeZvNU56VuMzD4d5BrSzxGo7cgZGUr7uRHSZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812708;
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
	bh=SaUdX/M0u+NGs7NRZvPJTszKUYEkrY0ZHqiGUdfrem4=;
	b=CDwJr3R/sLO/3AdlBjn2AEGa4UgHaiK66SGsA5wRRgakwZE1OMq/EwAPEnGhakByIKTP
	 lf8tqEx5gT6NUZL/2nCQCj+V1jUB3yNa3qGb8cFlKywWq55czvaNLUDX/fmv/n6A9/FPO
	 UyUqEj6+AXiqZLdEbDbHNetakBdh/66ePez9GGhxvQq7YvkiP5jcrLWm2SK0WyFdJ1tto
	 qGnAcienmyv6MsAbcKwQwLRD4lVyr2LjadIaWWpOOdb15yneglwzWJFIdedR3FQDmNjjG
	 Rq1F4j8BeH6DN3EU0LIvWLdQIsDTvzqGE/5oPdD4jozjPSyQyZw75MfR8rDxNbLrOYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=HixsHaaM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.12
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011012.outbound.protection.outlook.com [40.107.208.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6643A606A335;
	Wed,  9 Dec 2026 10:38:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6643A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=HixsHaaM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=E303N8VkpZMoFKFyEz0nnggQUfd5cUebkMKexq2bnUAAYLmVzT0VxqYNtOUK2KrFA9u6wBkIkwNpoTYceNKnLBh6P5pVUAp7+vg8fsmWJBYzNQG+rxY1Lx5tmUE3d7wR4TdBU40jcMSZ+CPGewwCIf/k/MIKlS9JRixyW2ckgfZeMgErO+I8Z2L/vRLuctdFDep6rTqNwRtUAaPWxAUCHFWc2Ora3AgQ9PBBMJcE7d31oEcnOoFGAgNTdp2N41sCb2peDAr8MdWGtKyJc0WdSOvEkNV/eIHtLOPSNcu7wAmz1lZIEGBTbpmZIC+cpKiiRA6Gyd3/S2BkBV6rzADwoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SaUdX/M0u+NGs7NRZvPJTszKUYEkrY0ZHqiGUdfrem4=;
 b=ihdaVC6bMAnCF0J6/mrM3qvlSb2bVIyMGboPtnIgyVF7vNuc5vb+6ab+tIkvRFOkeT1v66ZYPBral1DCtqfdJkICDzJ9/qh0shJu9qmpdvsBNkKr6oy6dnf6oExlHs1Lyu+8/RNMkQouiD2PMtyVx0YpjgWWnztdtV2AoSJCLc/dF1Wtb/gd2xT7Qs8LTS+e1PLmrWZGrNoPMFujR7+z2xiCs2BBHud2Xina0C8bMo5FQ68LhWU8Yd7ScXuCzJI9OGECzHWules+EiNjvxcx5AktdO3sdl/d7CI4TeQQQKQm6vAISWudjLrVta56tS0l7IHXVmPzB8oTzEPQ+4OOKg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SaUdX/M0u+NGs7NRZvPJTszKUYEkrY0ZHqiGUdfrem4=;
 b=HixsHaaMEVKRwbgyPXmxKer3J1B8uZ+wIlUr7DAEzOSGpmiBMiteFU65XKZMezA5MtGFOFgzPEiOXSb39YfLfms7HGetC9UEUH6k3tmUlo+H2OCkmwx3TZlqnscTA+Xj8o2bc2PGR6Bso9VAz1vDcBqdYZCLTSUk2LSLoaawImz41Sg/qpJsMYJGzAJaEs97oeqZ28OIT9XdctHB37qILXSB4KPzE9Rrc0/cw8ZyTIPMU6CwUwmw6PVJ2IKFOLXNxlX/185Z/i/2RZSYATdPf85NcTp6CV1ttSvRuhiSGjZ1N6gEmNKTMdnK3a7A/J0MB1Yh6WeOWU+m/r49apvP8Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::22) by DS4PR12MB9633.namprd12.prod.outlook.com
 (2603:10b6:8:27f::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 9 Dec
 2026 10:38:21 +0000
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205]) by CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205%5]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 10:38:21 +0000
Message-ID: <db7a3eec-eba4-4d51-9eb9-94433a27bc2e@nvidia.com>
Date: Wed, 9 Dec 2026 11:38:16 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v5 3/6] net: devmem: resolve leased RX queues to
 physical device on bind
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
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, dtatulea@nvidia.com
References: <20261204231030.3815575-1-almasrymina@google.com>
 <20261204231030.3815575-4-almasrymina@google.com>
Content-Language: en-US
From: Dragos Tatulea <dtatulea@nvidia.com>
In-Reply-To: <20261204231030.3815575-4-almasrymina@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AM7PR04CA0004.eurprd04.prod.outlook.com
 (2603:10a6:20b:110::14) To CHAPR12MB999248.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: f32bbb6d-b416-40ab-0cfe-08df55e08bc8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|366016|23010399003|1800799024|261102123227099003|5023799004|261026140227099003|11063799006|56012099006|261022075727099003|10067099003|261026121527099003|261009223027099003|261021123027099003|261028144727099003|261022105027099003|261021121427099003|18002099003|22082099003|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	3qEmJ4+Od9WHmI5YTNl/KZQQnb+UkTWiIL+YFec11wo/0tsSzelOg0Rag86hNNmaHhVcDFKUk0JptuRewjFry0aLTNt7hW4f4ngtM5ScVFHZfebxWaC5M6ISuOHWIVu0GF5cdakMAvK1WYfHP9/tY+3Z7KzTLHTizRT9AJ35mBnPFS2TcP0De5aCjB3RrrKaI50TOyqPCkGywxrkhB1ri596TA1Vcl5VE5I1PtDi1RJAm2TWCtcZMddlHNOqnn5RDTEiiJ8RqdllMWbbLdnRhF3JYHYP0at/Q6mwBKhHtFFa6Y/ZRfFdg3M6P1Fz3CzcXux76jD4S67LbFmupiQefBGEhb5xa11jLqA2SFTrRFdR3KNVWK78Kn9VLvlx5KspHTj8LOCitky7Psjdsq8EVUm/iZ4A+Ko38uMyrrWMYlo95rN9fUBNZONprEz4MV8+wJlifohS0WPiaAO2J4nPJTiwRA8EVXfrYke4K1hi8XrG/WK179Cft/yFH8Xz8tN0I8KiPxM4zkeTKJxwCSvKFxnsF9HsaIgen8zH5JE7M6ukBPbsn/OkpRgakBgCa3eMCm3AzOB3VwWcC0QVYbHCEYsDPvMhJyW7M6LA7eZ1G/XKDH+OesM4iivT/bRRP+h3Dj1q15EicIv+//DdGzk25pfuYQCch4Q9PLEffkixXVk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHAPR12MB999248.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(23010399003)(1800799024)(261102123227099003)(5023799004)(261026140227099003)(11063799006)(56012099006)(261022075727099003)(10067099003)(261026121527099003)(261009223027099003)(261021123027099003)(261028144727099003)(261022105027099003)(261021121427099003)(18002099003)(22082099003)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VmRWNkt4WnBERENBZld6RDkrZy81N3AwdGtHSjVsdnNmN25mWTAzZVdyckZQ?=
 =?utf-8?B?cEt2bmRUajkyYmRtRzlHT3RseVZsWnZYMit5MW9SMUM2K0VKWFNNWmFyUDM0?=
 =?utf-8?B?ZUs4TTJqRm5mYUxrc1J3S1kwRjVIa2pEWG1YWWRTc1VUT0VYeEJ1ZHNwWEZC?=
 =?utf-8?B?U0NHTjNacDhpejA1YUxiSXFnRThBR3RLbFdGeFhnS0N3K05TeXZHU09BMkRT?=
 =?utf-8?B?b0xUOTIwQ1FHckFRbFEzdndkSTJYaVFUUm5uYjNxVFNNUnJIcjRFYWt0V1lo?=
 =?utf-8?B?OXhLcTQ3R1VHM2NSYkYwUTNFd3dKZVFVTE5QMWFsVDRlblFjV0FZM2VYL0E3?=
 =?utf-8?B?ZE0zaURQQmZKNkkxdzdURVFFYmExUk1oRVdmQ1Y3eHlESDBaOHZGMXI3Q3Mr?=
 =?utf-8?B?dko2UWM0bjZzSkRuSUhSOTQ5enZLRWRkdlhncW9OQ2Q5MnVYdnI1MTZqVmht?=
 =?utf-8?B?bkpLN1FEOUcvRGtNZ3htQ2JTYU8zKzlqT1BFSk1mbVc0V290V002RUU2UEIx?=
 =?utf-8?B?ai9acVNqOVFWR3VpczVEWmgyUnZaaGJBZ0I3SnhSVWJkTitCc1hESHlTNDFr?=
 =?utf-8?B?UFJmcUVYNUNXTmNKM0Ewb0dDUW5sMHFLNWsrSnQ5WVhQdFUyMjQxSjR2MFVY?=
 =?utf-8?B?aWNQSXgySG9Yc0J4TE9KU2hpaTBrK0JiWnprelhqcFZkQVJVdkZudHl1NTZ6?=
 =?utf-8?B?bkFiOGY3aDQ4RTdGdmgyR1dTY2hBUTJWTG84WWpIN2dxa1MzUmN2VjdKMy9q?=
 =?utf-8?B?azdlVVI4Vno3a0VJUHhocmMwNnJLK2tLbjBzbytDeDJYRjJORkNnS0FTYmtU?=
 =?utf-8?B?WHkyUmZWb25NQU1vZHVIdHVyQzZZQkhHcHBSQmNzRXBzL2E5Tng4QzhFcFNY?=
 =?utf-8?B?Q3h4KzBBbGR4SWJsN1JVQzRkcWMwU3hGT1ZqTEtpWkZseWhCRlNGdGl0eC8v?=
 =?utf-8?B?VWpMVkJEaCtxNkVjOFZ3M2R2WGZYaTl0OGd4T3NlY0JUbnBMU2ZlaDVYVXV0?=
 =?utf-8?B?RmtIdk4vOEdNckpPQUtOY1lYZlNvK0J3MkhPVUlYc3ZKZDZZemJWcmhLaEhU?=
 =?utf-8?B?aFN0QW5Ma3d5Zmp1WGNlYkFaSmlXYnVvRlArTzQ0UStuZHBPcGpVckl4ZWFa?=
 =?utf-8?B?TFk1M25nYnIwdW85cTQ5WElrTFkzVTFhV282S0NUOGcyd1pyY0Ura2xaYTly?=
 =?utf-8?B?bk84cnFUbG1wVzlnOGo4K0JodEs3WU5IaVUvMW1BTHlTZ1NaUTU0NlB5MUxw?=
 =?utf-8?B?TUs5dWttWlJISDRMZFlEc2czelBkck43TlpBSVRRVkUzVm9KWHZ6anBtZ1Qx?=
 =?utf-8?B?VklGTHA0cnFxdy9FdVBHdTY3RjFjZVVWN2xlZEJBMGowMHQ0YVRYQlZEY1BK?=
 =?utf-8?B?OW9tcEZELzh5S1BPNkNKT1U1ZE01YjM3bWNUbWpNVGV6RHpJOUxKTUFEc2x4?=
 =?utf-8?B?NDZ2eFpZaktVb1hoUjVvYnpxYTFQclRVWnBOYXNHZ0d0ZkZEeFJWSm0xc3Br?=
 =?utf-8?B?UDFjODdWa2twaU5pN3ZKL0NiOW5lbTJtVktiTXlIbGFDcUhFbEdQdzk3N2c3?=
 =?utf-8?B?OHJpMUtISklCUzkzTmx2cVRHTWNvdU5tZUlSYk9FMkJDR1FkZVVwZlBxcFJj?=
 =?utf-8?B?WjgzWlk4VVR1MURuZk9IR0lPTkZQRDhKRVlTQ0xMdGthYU9PTkVXNWttYWlW?=
 =?utf-8?B?R3dWY1Vpa0dkd2Z1VGdMemlEZVJiWVJXOXJCK3NWUTBVNlUzSDBhdUhzbzZ3?=
 =?utf-8?B?QlY1dUtiSG5VTXpWeisyNGJ1MHZWVVMvOUs5b2RGUFRYRExxbG92bkJsTVZo?=
 =?utf-8?B?cWdhK3RwcUYzdktTU3p2UFkyaUlWdm5mblFpYTgvSFJwcUJieWlXaENvalVH?=
 =?utf-8?B?ZUQwYk50TitLakRPWjRBNEVMZm5nZVJ1T0NtT1IxeVMzR2xaUUpxdy83OFBo?=
 =?utf-8?B?KzdhWTJIdm9wNk9jUldUcnoxRFBnZGNOeGFXZGpQM1lpVENYbUpIL3E2NnRi?=
 =?utf-8?B?VVh0c3dkWG8raHZnSXF0eEhJWjl2MUIwamN0SDExYUxDeVZHVEdyalhnREJo?=
 =?utf-8?B?L2V0WVF6dHJpc1Z5QXYrRUVKRHNaVGpmRFdwU1h0WExiek5JZXovZVNWWVJU?=
 =?utf-8?B?UDhLeEpUU2I1UGRiK1c0UEF3bUlnNFErTExEbW1jZkFGaGJSaFhuVUJGTG1m?=
 =?utf-8?B?NS9ENzJtOFIrUUZIZENoeG14TjF0eG8xUmk2ZzVYSTU2RWdWQ25rK1RjSFRW?=
 =?utf-8?B?cXB1cW9MN2E3TExobFFwODk0KytYZ0ZENmpCb2V3bEg3T001Q2xaMXhVY04v?=
 =?utf-8?B?b0hDaXlaQzZqQlBXZWFJUC9MYm5DQ2dyOWp3aGIwdVRIbDJtWUxZUT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f32bbb6d-b416-40ab-0cfe-08df55e08bc8
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999248.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 10:38:21.7004
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: e/sBZO4SDxfjpxyE1YCGNgNu0gfJJ+vGtug1nSdIbAX+3d/nE0Mgn925VBdL9/3B9/03Z4Gx6F0NIoJMGA2Q9Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB9633

On 05.12.26 00:10, Mina Almasry wrote:
> Currently, netdev_nl_bind_rx_doit() stores the virtual leasee (e.g.
> netkit) in binding->dev and its virtual RX queues in binding->bound_rxqs,
> relying on netif_mp_{open,close}_rxq() to redirect each queue operation to
> the underlying physical device. This breaks netdev unregistration for
> leased RX bindings in several ways:
> 
> - When the physical device unregisters first,
>   dev_memory_provider_uninstall(phys_dev) passes phys_rxq to
>   mp_dmabuf_devmem_uninstall(), which searches binding->bound_rxqs for
>   virt_rxq, fails to match, and leaves the dmabuf mapped.
> - When the virtual device unregisters first, mp_dmabuf_devmem_uninstall()
>   skips unmapping whenever rxq->lease is set, leaking the DMA mapping on
>   the physical device until the netlink socket closes.
> - Leaving rxq->mp_params clearing to each memory provider (done by
>   io_pp_uninstall() but not mp_dmabuf_devmem_uninstall()) causes the
>   cascaded netif_rxq_cleanup_unlease() on physical device unregister to
>   invoke ->uninstall() a second time on an already-uninstalled queue.
> - netdev_nl_sock_priv_destroy() locks binding->dev (virt_dev) while
>   physical device teardown locks phys_dev, leaving unmap/unbind
>   unsynchronized across the two lock domains.
> - Calling netdev_queue_get_dma_dev() and netif_mp_open_rxq() without
>   holding netdev_lock(phys_dev) continuously leaves a TOCTOU window where
>   phys_dev can begin unregistering mid-bind.
> 
> Resolve leased RX queues to their physical net_device and physical
> rx_queue indices once at bind-rx time, holding netdev_lock(virt_dev) ->
> netdev_lock(phys_dev) continuously across DMA device lookup, dmabuf
> mapping, and queue opens:
> 
> - Store phys_dev in binding->dev and phys_rxq in binding->bound_rxqs so
>   RX teardown paths (dev_memory_provider_uninstall(),
>   netif_rxq_cleanup_unlease(), netdev_nl_sock_priv_destroy(), and
>   net_devmem_dev_unregister()) serialize on netdev_lock(phys_dev).
> - Reject direct bind-rx on leased-out physical queues, unleased or mixed
>   virtual queues, and queues spanning multiple physical devices up front
>   in netdev_nl_resolve_rx_phys(), and reject any queue returning a NULL
>   DMA device in netdev_nl_get_dma_dev().
> - Expose __netdev_queue_get_dma_dev() and __netif_mp_{open,close}_rxq()
>   internally so devmem operates directly on the already-validated and
>   locked phys_dev, while netif_mp_{open,close}_rxq() continues to proxy
>   for io_uring/zcrx.
> - Clear rxq->mp_params centrally in __netif_mp_uninstall_rxq() (dropping
>   the now-redundant clearing from io_pp_uninstall()), pass phys_rxq to
>   __netif_mp_uninstall_rxq() in netif_rxq_cleanup_unlease(), and drop
>   the !rxq->lease guard in mp_dmabuf_devmem_uninstall() so virtual-first,
>   physical-first, and same-batch teardown all unmap once bound_rxqs
>   empties.
> 
> These issues were identified by code inspection and selftest development
> while extending devmem unregister teardown to leased queues; they have not
> been observed in production or tested on real hardware. Verified with
> netdevsim and netkit selftests in nl_netdev.py and nk_qlease.py.
> 
Could this patch be split in smaller parts?

> Signed-off-by: Mina Almasry <almasrymina@google.com>
> ---
> v4 -> v5:
> - Drop v4's dual-device bind_dev/map_dev split in favour of resolving
>   leased RX queues to phys_dev and phys_rxq at bind-rx time while
>   holding netdev_lock(virt_dev) -> netdev_lock(phys_dev) continuously
>   (Willem).
> - Clear rxq->mp_params centrally in __netif_mp_uninstall_rxq().
> 
> ---
>  io_uring/zcrx.c            |   4 --
>  net/core/dev.h             |  10 ++-
>  net/core/devmem.c          |  36 +++++-----
>  net/core/netdev-genl.c     | 130 +++++++++++++++++++++++++++++++++----
>  net/core/netdev_queues.c   |   4 +-
>  net/core/netdev_rx_queue.c |  35 ++++++----
>  6 files changed, 166 insertions(+), 53 deletions(-)
> [...]
> diff --git a/net/core/devmem.c b/net/core/devmem.c
> index f00c1d8fcc2d2..3a894ff06b32b 100644
> --- a/net/core/devmem.c
> +++ b/net/core/devmem.c
> @@ -219,21 +219,24 @@ void net_devmem_unbind_dmabuf(struct net_devmem_dmabuf_binding *binding)
>  	if (binding->list.next)
>  		list_del(&binding->list);
>  
> -	xa_for_each(&binding->bound_rxqs, xa_idx, rxq) {
> -		const struct pp_memory_provider_params mp_params = {
> -			.mp_priv	= binding,
> -			.mp_ops		= &dmabuf_devmem_ops,
> -		};
> -
> -		rxq_idx = get_netdev_rx_queue_index(rxq);
> -
> -		if (netif_mp_close_rxq(binding->dev, rxq_idx, &mp_params))
> -			busy = true;
> -	}
> +	if (READ_ONCE(binding->dev)) {
> +		xa_for_each(&binding->bound_rxqs, xa_idx, rxq) {
> +			const struct pp_memory_provider_params mp_params = {
> +				.mp_priv	= binding,
> +				.mp_ops		= &dmabuf_devmem_ops,
> +			};
> +
> +			rxq_idx = get_netdev_rx_queue_index(rxq);
> +
> +			if (__netif_mp_close_rxq(binding->dev, rxq_idx,
> +						 &mp_params))
> +				busy = true;
> +		}
>  
> -	if (binding->direction == DMA_FROM_DEVICE && binding->dev && !busy) {
> -		net_devmem_dmabuf_binding_unmap(binding);
> -		WRITE_ONCE(binding->dev, NULL);
> +		if (binding->direction == DMA_FROM_DEVICE && !busy) {
> +			net_devmem_dmabuf_binding_unmap(binding);
> +			WRITE_ONCE(binding->dev, NULL);
> +		}
>  	}
This is a big diff. If you'd use if (!READ_ONCE(...)) goto out it would slim things down.

>  
>  	percpu_ref_kill(&binding->ref);
> @@ -296,7 +299,7 @@ int net_devmem_bind_dmabuf_to_queue(struct net_device *dev, u32 rxq_idx,
>  	if (err)
>  		return err;
>  
> -	err = netif_mp_open_rxq(dev, rxq_idx, &mp_params, extack);
> +	err = __netif_mp_open_rxq(dev, rxq_idx, &mp_params, extack);
>  	if (err)
>  		xa_erase(&binding->bound_rxqs, xa_idx);
>  
> @@ -693,8 +696,7 @@ static void mp_dmabuf_devmem_uninstall(void *mp_priv,
>  
>  		xa_erase(&binding->bound_rxqs, xa_idx);
>  		if (xa_empty(&binding->bound_rxqs)) {
> -			if (!rxq->lease)
> -				net_devmem_dmabuf_binding_unmap(binding);
> +			net_devmem_dmabuf_binding_unmap(binding);
>  			ASSERT_EXCLUSIVE_WRITER(binding->dev);
>  			WRITE_ONCE(binding->dev, NULL);
>  		}
> diff --git a/net/core/netdev-genl.c b/net/core/netdev-genl.c
> index 87dac9c5e84c3..5150e8b0a0c57 100644
> --- a/net/core/netdev-genl.c
> +++ b/net/core/netdev-genl.c
> @@ -1003,6 +1003,91 @@ static int netdev_nl_read_rxq_bitmap(struct genl_info *info,
>  	return 0;
>  }
>  
> +static int netdev_nl_resolve_rx_phys(struct net_device *netdev,
> +				     unsigned long *rxq_bitmap,
> +				     struct net_device **phys_dev_out,
> +				     unsigned long **phys_bitmap_out,
> +				     struct netlink_ext_ack *extack)
> +{
> +	struct net_device *phys_dev = NULL;
> +	unsigned long *phys_bitmap;
> +	u32 rxq_idx;
> +	int err;
> +
> +	if (!netif_is_queue_leasee(netdev)) {
> +		for_each_set_bit(rxq_idx, rxq_bitmap,
> +				 netdev->real_num_rx_queues) {
> +			if (netif_rxq_is_leased(netdev, rxq_idx)) {
> +				NL_SET_ERR_MSG(extack,
> +					       "rx queue leased to a virtual netdev");
> +				return -EOPNOTSUPP;
> +			}
> +		}
> +		*phys_dev_out = netdev;
> +		*phys_bitmap_out = rxq_bitmap;
> +		return 0;
> +	}
> +
Could this loop be folded in the code below? It would yield simpler
code. Also in the caller (no need for a check when freeing phys_bitmap).

> +	for_each_set_bit(rxq_idx, rxq_bitmap, netdev->real_num_rx_queues) {
> +		struct netdev_rx_queue *rxq = __netif_get_rx_queue(netdev,
> +								   rxq_idx);
> +
> +		if (!rxq->lease || !rxq->lease->dev->dev.parent) {
> +			NL_SET_ERR_MSG(extack,
> +				       "rx queue belongs to a virtual netdev");
> +			return -EOPNOTSUPP;
> +		}
> +		if (phys_dev && rxq->lease->dev != phys_dev) {
> +			NL_SET_ERR_MSG(extack,
> +				       "Cannot bind queues from different physical devices");
> +			return -EOPNOTSUPP;
> +		}
> +		phys_dev = rxq->lease->dev;
> +	}
> +
> +	if (!phys_dev)
> +		return -EINVAL;
> +
> +	if (!netdev_lock_if_alive(phys_dev)) {
> +		NL_SET_ERR_MSG(extack, "Device is being unregistered");
> +		return -ENODEV;
> +	}
> +
> +	if (!netif_device_present(phys_dev)) {
> +		err = -ENODEV;
> +		goto err_unlock_phys;
> +	}
> +
> +	phys_bitmap = bitmap_zalloc(phys_dev->real_num_rx_queues, GFP_KERNEL);
> +	if (!phys_bitmap) {
> +		err = -ENOMEM;
> +		goto err_unlock_phys;
> +	}
> +
> +	for_each_set_bit(rxq_idx, rxq_bitmap, netdev->real_num_rx_queues) {
> +		struct netdev_rx_queue *phys_rxq =
> +			__netif_get_rx_queue(netdev, rxq_idx)->lease;
> +		unsigned int phys_rxq_idx = get_netdev_rx_queue_index(phys_rxq);
> +
> +		if (WARN_ON_ONCE(phys_rxq_idx >=
> +				 phys_dev->real_num_rx_queues)) {
> +			err = -ERANGE;
> +			goto err_free_bitmap;
> +		}
> +		bitmap_set(phys_bitmap, phys_rxq_idx, 1);
> +	}
> +
> +	*phys_dev_out = phys_dev;
> +	*phys_bitmap_out = phys_bitmap;
> +	return 0;
> +
> +err_free_bitmap:
> +	bitmap_free(phys_bitmap);
> +err_unlock_phys:
> +	netdev_unlock(phys_dev);
> +	return err;
> +}
> +

Thanks,
Dragos
