Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796818293;
	b=HqrfVbaV5L1p2FoxzG9E3g4huUC8vIqfIH5JrD5uLUz6fJfXpFXkMzPIq6uE461xG7my
	 DYo/aaXBpjhm06tPvwhgyx/Duk+kR73JUV9PWkFnTGcJ2oS7recq74IutQL89RUjVPMMs
	 jDc2t8E1KF3tx0JuA19PpnwEHAhirrdIY8DSxfjCTfI54DCs5A/JEclWYaGQFFoobRnqu
	 AyNafgFPqwUB9AJZAlQCAZ539aK9diJ9bZBC/0UVhnGr9sZftVKKFyYdo3onJmdv5Y9aY
	 9QEkvtiPsG6QYMnhZGm6jjETGxf5++Qm85p07xsdsfsZyFAw4VyOTFwewXK9PQfUH0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818293;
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
	bh=2GcZWdp8bplQXMvDCXh6jF8r1HcXWAgylOeBJ+z1cB4=;
	b=tIyoy8UwL8tUmBzsE0xtXMIjk9qZheWTjGA2TRd68GC0Q5Wsx9EeMM9d81HOLCpEgUHB
	 3772fSsu+ZASdsGFrg3JyYkyw+ixi4vXjvAihxCuu5/NuVVz/f1+YME/VBOxHNnETJlOl
	 YxQnUyEdK1NoP0GpxPiD99NKUyT46UQqLmS7gBz+XUoTav/j5oHbxC/7oLVxctf/Eg5Re
	 QXXbxOBGzL3Fxsk9VGwju+PFzNWyf8s6CqU4bhNPgIRYxQFhFa+R/qE33W1gccOPOZp5h
	 gDg47ab1AQcW3q8p/gnzn3VwtCKQZJmLo6jCNyObnqQkEzRgXZ1NeB4d1OkR+GrHl0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YJ3L4aPd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.20
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011020.outbound.protection.outlook.com [40.107.208.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53179606A32F;
	Wed,  9 Dec 2026 12:11:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53179606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YJ3L4aPd
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jJmYLDjq7F8uk2x3zu6nns8fKNluHx2+wJe75Uqz2dVhskDSUDzrxk9e2qzIkwvj/9iajMPRlRjGRCaTTjN/usbYkTS800thZr9+E6HzB4dF5uR8iZ5nX5LK+pAFDiqcjVsMBN1/59V5gpPA9JkG848UkTMb/qp/Ctgj+siYMDH87EXWyuSW3RpU8+omFaRgZCTxYSyLSkcCbPST1aoLXlJ+EWNDtl8MLuzpCdRKqZpDFFWxbExKUVyNEo3TENFahf0yjMx29T5u2UaNqpS05bXCZn5uyIMBYJphgOowUqjLPLzTCvnsZG+EiGk2P/H/tCWHKc9JK1WnkAlk25vtMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2GcZWdp8bplQXMvDCXh6jF8r1HcXWAgylOeBJ+z1cB4=;
 b=SvzRpwzc1PyiYRQONya6PlnxlcQYB9id6TCvokRuvnyGApR3Qi8HS3tPOpmL0aDwKGgT/92kFpXE/jbJcul66gtxO43j53eEeZ0bmBlUBCeu+vn+azpMCb9Oj+yF7XiO3pwFL9rTKwN7WP9e5soKbo5+IpAp+eLuIW3BbZ6/8BnoqFGkKDrBJDd5jRU9HCMjBbSfIMCusvChWWaC8h8mCiQEG3grht3pUznt84mtYYpEZz5Uvj1y5YDjZ3hrj/ltj9wAPy/tG0ycejVY04Cp/qaBwNUOv2qEWlHPbz1g+WS7l24F2/1Dk4XKTGwTcebGdib65JD28alVOHylYyciNw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2GcZWdp8bplQXMvDCXh6jF8r1HcXWAgylOeBJ+z1cB4=;
 b=YJ3L4aPdrlyqF1AdC45vFevQUAXPyNgO5OEgVcHFbX81G08fVd2rZ8cubYOaAiXrhdwpifOkbgA/vzBM77X5LeQ/tN9pQwgSJh4mVz2yKQfWAC6z97xjWAUsQPR/PEwOCMwWeDZYhy/woR1coOK9uzZ3TTfNP16z5LEcMTOf8lKqg7ir8mxjjg24doL/eIP04uRA6kiSB2YXzmbUpbjfqafa5INs/psg+aMf7nsvH5mdEifYRnpo78lqUu56r4WHc9daebjRB4ywl0Jc2m1bbyFbS+3Ax7YfmJx7k5uTLN7ntdtIOGme4cUet8JbL3N/1jRqc+qg+Twf8YH/lIWsOw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::22) by MW4PR12MB6899.namprd12.prod.outlook.com
 (2603:10b6:303:208::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 12:11:28 +0000
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205]) by CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205%5]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 12:11:28 +0000
Message-ID: <a54906be-b073-440a-935e-6b2ff5897b3a@nvidia.com>
Date: Wed, 9 Dec 2026 13:11:22 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v5 4/6] net: devmem: synchronize and unmap all
 device bindings on unregister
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
 <20261204231030.3815575-5-almasrymina@google.com>
Content-Language: en-US
From: Dragos Tatulea <dtatulea@nvidia.com>
In-Reply-To: <20261204231030.3815575-5-almasrymina@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR3P281CA0123.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:94::9) To CHAPR12MB999248.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHAPR12MB999248:EE_|MW4PR12MB6899:EE_
X-MS-Office365-Filtering-Correlation-Id: 4ec39f49-1006-4d7b-5626-08df55ed8d7d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|366016|23010399003|376014|1800799024|56012099006|261009223027099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|18002099003|4143699003|11063799006|22082099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	NeMrtESj3gSCS9kL4QQ8pyiOHuc8UFoSGnn1dDNcgegE3M/fqTuNXKQmjPKr1/IxpYu6ZZaccuvr4SUTVvYA5s5qnRvL1cv6ci2aAn7RB2nIP6peNKZyCocsUtt4AhUb0WV4EiU8b/vSN28OWMioTROFNqm2D3VxfLOSpAVZ86s9rhOi+Xbg7H3rZnhMmwsSLEjPOT4539aS6oCKHRIVsWuNCZQXkLzk3Sv2iXMzdwx+soGWuQeYVFtiNv3PpU21h6fuzjTy09+FARIHL083HzYROTOZpylSoeq7Cy8llkKTLcfAkfC/w9gLXIjIY9HQps/e5FWw8Bd5BwO5JMOkrR+ZrCPfzK4+hRMzlexe3pL4DEhRpn+g7QKLA/JRjSjZJXTaJscj9JJBJ2m7DtlgKuIezkpqDEZllSkyCmDBoplStWva81VS9yWtQE9abCRRIEe5OoDUc0iUAYJpRpCGDE1+ePQr2rj1aGXfVlOela1i4gomLfySxnfZsqwm6/TkJl2rebOQeYnqcamHuAgbFc0IPQKkns3HJ5EiR59f2sGOfm4O2tMp5K7PAs25PrzeudjSeZrUa7oa2axtuLI6wI3fK1F0kWzVcX7Qkmx2tHnT6r9FKgBfqgm8hHWPTOpj7LUZSTHEsLXbqb2LTX0ctMGvWPMNGb0W5F5hVUmf3Mc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHAPR12MB999248.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(366016)(23010399003)(376014)(1800799024)(56012099006)(261009223027099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(18002099003)(4143699003)(11063799006)(22082099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aVdQalBrOUxicko5VnhzK0Z3R201RTQwZWxpb1JZTUd6KytxTUxVNDdSeEtH?=
 =?utf-8?B?UE5Cd3BGbG93MDNiTlBOWkVZUzRSd3BVcW43QmYvWlBPcDBYbm84eXlyVFhP?=
 =?utf-8?B?aVpMY1krQUdJVkdxUXliRngvNEJDNkF0ZGZzZkFVVEl2Ti82OVVvZmM3VU5F?=
 =?utf-8?B?Vktvd2thNEsycURreHpFdTN4WmI3QU90ekxaMWVUalArZ0RqRE9yWTFlY20y?=
 =?utf-8?B?cnFaekJPWkk0QiswaGZpU29BN3RxRWw2K1N2aHVIaGk5VTN5VHlWY1NlSC9F?=
 =?utf-8?B?VzNGeUJnUGN6TWM0OU92T0tFZnFjVVYvVHVldWwyckJPVEdpeUJ6QnhaM3F1?=
 =?utf-8?B?dmV4RTZwTkRXSzVEckZBdXdjS1ErSGFnYW5DRUcreHFGUktIYVZVSUVzSDM5?=
 =?utf-8?B?SXBCeHBRSktNQkpzRitDdytZT0RLRU4vVytpc1NYNW1Gbk1oMWlSdk1FcmZR?=
 =?utf-8?B?MHI1ZVRxazZnWHljSDEyWWlpRjZ2YnJHSHJwbWNmeG9FZkNDN2lxRlZzRlVY?=
 =?utf-8?B?NzJ1dVFCMEZDRDVXZXdTR21JRjkyQllEZVFFTzVEN1o3L1J5WWpyaFdDOWI3?=
 =?utf-8?B?bHU4bE5MTnpZNHZwM0VHbWpsNWtYTmw3MXBjSTFzN2tHZDNNU0VRYzJxSEQv?=
 =?utf-8?B?SXlNaTVUUzlMUmFIRVEweDk2a2pQeHFLUFcyQnFnZkFNdE1TMU9NUGNZUFla?=
 =?utf-8?B?ajE4eTJ2ZFhJMUllSnFDRDAwd3A0MmtjQWlLVy8ydUtyQ3J6a1dpNFJ3U284?=
 =?utf-8?B?V3ZVanBXN1FkV0tSek1pZGM3VEhpVkc3eUxiUU1iQjFNeFNTTHJCRkE5M2ov?=
 =?utf-8?B?Y0JWbjN2c1UwbmFaZnR5RXpkbTdPYnlvTG5SUUJhNXRBQk1Cc214WnlCejdB?=
 =?utf-8?B?Wkd6RGNXZXZZb1R4VGg1K1RCTTVhdVRPb09rblBFRG5zNFREMDBkL3poNFg1?=
 =?utf-8?B?MjJsUGFDV2twMm0zZUF2b0F6bHFGSFMxODRqbk9iUXE1WmFoMDcvUjdLYzBV?=
 =?utf-8?B?Y1BJK2wwM2RxaXdnV25zckhoMXRiejVhQlp6elFSbDcycDZqU0FZaXNuVDYr?=
 =?utf-8?B?d29Vc2RGT2FLRmxaOUpIYVA4K0lZS2JGSHZMc0llTEo3eE9QTTl5UFYxbSsr?=
 =?utf-8?B?N21pU0E1TTAyQy8zT1lrRFUzUWFCQkZSMFpqQ2J1K2czMnp5cThOZmRBR01R?=
 =?utf-8?B?UmVmZnlkQURDeDZYN09ra0RRQzlDam92cWZaK1pKdmZqdkUrcklZNmhiQmd1?=
 =?utf-8?B?cEpTc0dJMGZGak5keGhZaUNPRE5WN01BMkIxTHlrdVQyTG1tcG5BZnZhdzJG?=
 =?utf-8?B?Y3FhS0gxaW55V1JXbVhIbkxNdHE3MnFTTGJyK2ZYbTdkYWVJbzhVU09JV21J?=
 =?utf-8?B?Rkt5cndCbWVtaEhJajlxMldocTkwVmtxREtWMEJQa2d0dHNhMUExb1hzRm9Y?=
 =?utf-8?B?SkZ4OHJRcDdJK0VLcEc3NE0vbFlsbWNNdFhFUjdiZ204Qm9kY3lxK2F6RzMv?=
 =?utf-8?B?NHlnc25SZEtQWHZQcHZXQ3UvazRzcmlIUHd5eUtITVRVRzlVY3B5SVN1TWY0?=
 =?utf-8?B?c2hmajQxSWFDT1h3NGZmcDY5cEpNU1BEMnowTXNidWhpU2tjMW9vcDR5SEZ6?=
 =?utf-8?B?TCtDV2YzVHBoMC96amVYcnNVTmt4OC9WMUJDK3RNYXZYMmp1eXRsTVo3OGNp?=
 =?utf-8?B?SXQxRVM3TVc3YUNrSmRzZzZ5TWFUQU94NVA2dGRBWXc3NEo5VWQ2cEU2M0Rp?=
 =?utf-8?B?L0QzNVNoVjVPYnJoc0FCTnVZWFI5YnZjNG91L1lrcTRpRTk1Zm5JSUw4bGpj?=
 =?utf-8?B?SmRXNytlVVRGNTlyN3RLMTFWZHZ4QlNIQTh0VDhmaGpLelBjbEVBL2krMUJL?=
 =?utf-8?B?dkxoaFB2azhVbnRsVFozUDdGSDFpRG5ZajBodW0vOVNzQ28vdDcraXNRdFRD?=
 =?utf-8?B?OWI1QkxJOHZJanI0MU5VUzdHNlN3ODFaT1Buajk2Q0VxMU1UMXVwbTZTVm5F?=
 =?utf-8?B?T0xQR05jZnNaekhGcStmMUNwL0JsSHR2bU82L0tpaWpLd09TM3hVb0Fjb3Y0?=
 =?utf-8?B?WW5wQ2NYRjk1QUNiWW1iaDVrNzFYUVV0T3Z5c3c4bEUyZndZL3BXRnBCQmJC?=
 =?utf-8?B?SjM0cnBFWk9pZ3dnamlRZXA4YUxrdkRMcUZpQzJVWHdzd25IajFSVXUyZkpx?=
 =?utf-8?B?S0psZ0tzcGl2dktFRkFGZHdTUlFMUmFtcm1nN3N4NUg0Rm1nVnVGRG9OaDdG?=
 =?utf-8?B?TDl6ODdza1c1T3B3c3ZxYnhHalFzSi9sei9qbzNodms2OXFMbmVBY1Nia01v?=
 =?utf-8?B?MUtJcW5ZdE96TGUvLys4SHdpWng1bVQ2MGd4ckJEZm5EU1R6N1ZZUT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4ec39f49-1006-4d7b-5626-08df55ed8d7d
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999248.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 12:11:28.5996
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kMBM1925qbqSleR2YXQOvVoR3PrJWM6axA/WGRdcsSY0eOtsURV9d6cW3QdUvo71p2UFcCEDJ2nWYYizhD4jlg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB6899

On 05.12.26 00:10, Mina Almasry wrote:
> net_devmem_dev_unregister() currently has three issues when tearing down
> devmem bindings:
> 
> 1. For TX bindings, it clears NET_DEVMEM_BINDING_LIVE and immediately
>    calls net_devmem_dmabuf_binding_unmap() without waiting for an RCU
>    grace period, racing with in-flight net_devmem_get_binding() lookups
>    (both direct on dev and leased via binding->vdev).
> 2. For RX bindings, it skips bindings that still have
>    NET_DEVMEM_BINDING_LIVE set. If an RX queue fails to close while
>    userspace still holds the netlink socket open and defers unmapping,
>    net_devmem_dev_unregister() would skip it too, leaving the dmabuf
>    mapped past physical device unregistration.
> 3. It checks !netif_is_queue_leasee(dev), which is now obsolete since
>    binding->dev always points to the physical device for both RX and TX
>    bindings.
> 
> Split net_devmem_dev_unregister() into two passes separated by a single
> synchronize_net():
> 
> - First pass clears binding->vdev for any binding referencing dev (both
>   when unregistering a virtual device and when unregistering the
>   physical device) and clears NET_DEVMEM_BINDING_LIVE for all bindings
>   with binding->dev == dev.
> - If any bindings match binding->dev == dev, call synchronize_net() once
>   to wait for in-flight net_devmem_get_binding() RCU readers to finish.
> - Second pass unmaps every binding with binding->dev == dev (both TX and
>   any deferred-unmap RX bindings, regardless of whether LIVE was set)
>   and clears binding->dev to NULL.
> 
It is hard to see the forrest for the trees. It would be useful
to rephrase this to be more focused on the main ideas than the code.

The code is clear though.

Thanks,
Dragos
