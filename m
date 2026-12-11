Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796989780;
	b=nMgu+gePg5cRzi0781ZJBEo1dq4zY830M7DK8C51EUd5FFpfFva720T9AlkzJLb//bWY
	 sVqHbmfHn/cpXN6C9994Iv4RCla0+D4EJCmQEIjAWvu0LtYy+4GsGdXSbnXXTg6fU7tCB
	 OnQWflzZyEBwVCr0AfX1TmpAm1aOun6n0XcQtE665qD2DwxqlzvZ8mK27OUmUkYAXlgkC
	 +JRL6T8HktgtVvIc7l+Hn8wsTOp55RLQN9GwO1MSxm1y1ikRM0YosyFhqbupz7b+bssh2
	 j14Zb6VHHwoMcceKj5co4UtUOX168rCBNOUewhITdJvt5gJ/JwtxZMDbZVHyYpxNBXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989780;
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
	bh=YuZNk4DGeMwCQeBytOxvt7QIuIPQgnfFSc4WW2lT2as=;
	b=kYd8t0RFSHVMVYnqTBEMpnU96/E1KNm8qpoU78qeahk+aMYKulrMQv51ru29bNSITlqQ
	 Vev91p8uIluvBDofkXnLg6NJp0ydmYv8e7zkihc23aZ5kSTL1dRZryZa06as0tspbmVrR
	 J0PtE9FH+9V+jiMrUQTT4hVbpz9EPKs7x06yxzbGQvML1PXh7w4zesgTEnmehTdz/e4xo
	 b6FTwms02OVZ2ph3jervjCSGZKLqta44Wk5RBXbXaqMhiv+ozTyTp1ANkY6k27aoJ9Y5S
	 l97T64TLLH7sfA3AIgsx3KsMggT1eaIFHZm6e18IBSmlfVaXY4uzkHAd0qxqa4wNLXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NR6ftfuA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.70
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010070.outbound.protection.outlook.com [52.101.56.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9120606A31A;
	Fri, 11 Dec 2026 11:49:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9120606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NR6ftfuA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UlLhC26XfQ0++JTO8+p3rTSWMOcnWnhaps5m9rCdzApN3aTPS54OotHlIup588tqQJIV5xaL1lKrMbN6OimnC3V88I+M5y36iPIxmRAQQDGBf/c0YeF6eSiH+swEHZ36yjGgpM9kONOHbKxbL8zXpp7wA4bKu06HE2OOnSC27q0hzzTALQ6ZBHolsidhNv7PKOxrt+cj/3z+9hvkBxnjQjl3KJwrwoP3Cg/dMxt0H+0K3AU93L8GBib2IC6bRJ7MNf7zg/bWZhBlhRoIrPpQaHwncfVJNfCRfXiUtg+ZkWcSDqH8Y3AXmPH79V56pLXDbL2bo9A0v8Bu0Wqc3A231w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YuZNk4DGeMwCQeBytOxvt7QIuIPQgnfFSc4WW2lT2as=;
 b=xMwOwzRNxD6TybVsx+60PpMqmtAZHN1SwA4p+Ce3eXTjHozBKAPc/unJ4DO5DkJeXtCIsTh6p41Yz6861vPILr4n96VTE6XIvI6hVXQrUkFE2d1EHAcjG8vX03gEwHK8f5JsYUflZolsrjNIitcNWoDu5nzBbNXxah8EANeXsM31PFPpk0IPjOCDZRgsqZDs/kxO2wPWX+tGXuEHATN6phh9V3BYYOKoL1/qnGkcSYzBiVgp6pNzLhFHAy29XW6vYEeEdleq+0aJ9o6gS++mYFM7zernmHcc1eX5l/FdkMm3abpGuw1xIt6v6UKfGw1EzvJ/YUOUXZXDZvItKQ6c/A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YuZNk4DGeMwCQeBytOxvt7QIuIPQgnfFSc4WW2lT2as=;
 b=NR6ftfuATGAlXQONn8Y1f9tMUbz3vKWZWRHRb2RTD8InR2nz6fqRjmm6JRp1Z95dzd7HdVVEwcUemD0Q7KoQ4ZS5n9jClV6ZHcyqY/NrRuklSWUJfpEAi3glVYP5tc2mwuFULt0ksRnFVEyDzLMA0aYMJu+VbVGrIDgvEIPY0jmnA8nZZU7sLKsynCHZKMllsw/Uae+zXM0AZ6JLWeKRxsOnSzCmRHPkVq/GXyG10ZwTpTt+6W8QMEK+sozik0hb11vc7jnR+CREihLYi2zXtvIdgDXgcX2q66h//xLJ2Ddfa147IavmivsxaYjW47Jesi5GS3YVJrWLOQXSxSuMwQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::22) by CHAPR12MB999224.namprd12.prod.outlook.com
 (2603:10b6:610:302::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 11:49:34 +0000
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205]) by CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205%5]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 11:49:34 +0000
Message-ID: <59a6a567-025e-456c-80e2-813f477a44a0@nvidia.com>
Date: Fri, 11 Dec 2026 12:49:28 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v5 3/6] net: devmem: resolve leased RX queues to
 physical device on bind
To: Mina Almasry <almasrymina@google.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>,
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
 <20261204231030.3815575-4-almasrymina@google.com>
 <db7a3eec-eba4-4d51-9eb9-94433a27bc2e@nvidia.com>
 <CAHS8izNkQVLAY5rvYJogdZJr=8sx5xC-69Br7ad09TVS-JT6iQ@mail.gmail.com>
Content-Language: en-US
From: Dragos Tatulea <dtatulea@nvidia.com>
In-Reply-To: <CAHS8izNkQVLAY5rvYJogdZJr=8sx5xC-69Br7ad09TVS-JT6iQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR2P281CA0170.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:99::19) To CHAPR12MB999248.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHAPR12MB999248:EE_|CHAPR12MB999224:EE_
X-MS-Office365-Filtering-Correlation-Id: 59ef12e6-314c-4b01-5998-08df577cd34d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|7416014|376014|4143699003|11063799006|6133799003|18002099003|22082099003|261022105027099003|261102123227099003|56012099006|261022075727099003|261026121527099003|10067099003|261021121427099003|261028144727099003|261026140227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	WiReBaVtbB4B61laIaMlKr8Ako+TpOUxu1tedPA2LQUiuP2GkP8wOSkm3o5XlF7isvEVD2vP5DsB3gDDbdIFBav1jawwE5Fve2jwqMZemxTAh5p74oye65XKcH2SxcUIvTRD5tPlW5ypYHO5ax7Vbw7vylL36alBsZFrB5tE4Y4Jf6RTqqr7kM6+YbR5zGmrJfKKegwt/kiMBvcpmjpVKzsYthTf3QBQ8GCJhqizJVorqVjYazyyhfpD/gHTFtG86RCvJbpMtVw/bVw/cKh5Jq9yVfDcBapUz00dnQ9fJ12HxF+6COrJ4q7v3GKBKwHGRAK5ijSxOK4eqzfzOaXL6lSj41ceJm1T+0GrUjOTr+qifGGYQXEDCYKDQ4WoNbf5KAD7/J9i8bOs/A8hRtvWsCZnsru9lav9KISpak1Tbx3By8mM9p8rRx2045AZpQZa/7r9nJvTU3N/0ucP4Q89y1nLovjwJg/8l/D4xcqVHr5Eva8o3RJUM3eqqgqSvWQgNEPyRvEbvLhoTfbWNXLj5vrwQ3cIuWILumRVFhgvbEvUh5Mb83PPrgm2NxiOdPRxgGQZwe3Z4UnGXlL96UKCrd/a3/DJIgVOO8lxbt1HLaNxiJDjVm7ZzAMWrRIwdoDQFZjUNxeVIPGl8XaU0/9Qko6IFi/yEFTH+kG/vODrb88=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHAPR12MB999248.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(7416014)(376014)(4143699003)(11063799006)(6133799003)(18002099003)(22082099003)(261022105027099003)(261102123227099003)(56012099006)(261022075727099003)(261026121527099003)(10067099003)(261021121427099003)(261028144727099003)(261026140227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bmR6dExoc3BwRGF1Tk0rSzd3ZVhaZFFwd3RjZzMxZVJ5RlNmSkVtZ1lDWG4z?=
 =?utf-8?B?a0QvazVxYUdNL2kyTHF0dnYzQXk2bW9wdFhqM25VZWl2eXdSOHIzZ1dTakhL?=
 =?utf-8?B?aE1LVzBvZnV5VkpOdzZZMHhYYWNkcTFtakRjR05qQXh2dlFkaUpscldaN2ZK?=
 =?utf-8?B?T2JNUDV4cytFZ1FRQ3ljSnFMSDFlQXhLbXVrZ1U2SnR3V3VHR0t1MTUya3BU?=
 =?utf-8?B?dWdFZXZFS2JwQmVZci8walVFY2V5eXg5Tk5PN1JEV0RtYVBIT2pPSVpPb0tJ?=
 =?utf-8?B?bkcyaE9pTmtKT01iU3BGTWlnYm9iNnZDUlhydlNTTVJRQmpNRmgvS2hxRUNS?=
 =?utf-8?B?eDRQMU5ybUJ2Y0VqaklxR05HenJBWTBBVzhFZjAwMjloV2VlU1UyMUN4Y2wr?=
 =?utf-8?B?NmhYVms5aEs5cDlaUHBLci9aczFuV0ZWOWVFZ2lDYWNzU3JXaTI5eHFSZG4z?=
 =?utf-8?B?ZThMRVp6MjMrb2tVMWZLYTQ0eDQyOWpJdGxZTEg5WFFhSWM1Z1hvK0NxbnJN?=
 =?utf-8?B?cjVoOW9saGNCMG9ZcVZVSDVHaFFVdHRyUmMxNWxQamsvem01RUdjRVQzTTJK?=
 =?utf-8?B?UlU2V2NYd3lrdzlIWk5DSDQwZEZyaTZEOURmc0krT2wwYm1EajBEYzJwdjVp?=
 =?utf-8?B?eWRjeWVoNjFMdWhZZExMbW1CcGRNeHZRNmlTNWlPdDQ0eW9NMVRoVTJyVGdi?=
 =?utf-8?B?UGxOZkhCRVRnaVVKeDdZSFBTOVJXOEtpSCtQN0tKVWtjZ2ZQR3M0ZXRta0x4?=
 =?utf-8?B?dVE5VVRIZG96YzZJdG1VTFdmc1M3dUtNc2lPWXZvdXlZenVPaWZ5dnUrNXZE?=
 =?utf-8?B?cEFkZW9jQTVSSUlteW5jak00ZmFLRmt4VWQxZ2JXVGtOekcrQThNbVZQTXlM?=
 =?utf-8?B?c1RQZ1YzdGZSamdlR0pkSmdER0xCYVhTOTlsQnhhT3IxRjdqZjkweU9CWjhH?=
 =?utf-8?B?dUxQV1NSVHNrK2o5WjR2MlllRWJ2T005WW41eGZZQnhVMWlWMDlKeUJJUjdR?=
 =?utf-8?B?alpTcHNFQ0FMemF3ZFB0UVFjM005SjVZdnRjWFNwcFpsNTVoN2lKZ1NJVy9r?=
 =?utf-8?B?VVhIRjUvSnY4K3FXQ3phQTVZbXk3eFNjeGFZc0hjUDdWOStVaVRRdVIzNXJy?=
 =?utf-8?B?eHBkdTE3ZlZueXBvV1pqOTI5TWI1SVlHUVFQbUhnQm5rU3BUaDN1aGFISkd1?=
 =?utf-8?B?VkFBM21RWnovdWN6SHZGRmVWN3lwLzNPTFlNcUxEZXIxZmZkUXI1RVpudmFh?=
 =?utf-8?B?YSsrbEhyNGM1NnJzOUVISGJoZzNwT1FsZ0dOTzBsVFhTNmdLamRzWmowRmFX?=
 =?utf-8?B?b0NaYVNNKzZ4TUtFWmIrMExvcEVHWUViZTVBYk5RL2prUTNva1ZXOFNMNDNu?=
 =?utf-8?B?eTZxeE44UmxaRi9tUG1tbUVnWjRzaVJYczRHd05HbWt3cnV6ZXZOaGRyNk1x?=
 =?utf-8?B?MHJMTExCbk53eVVwRGJIbWl1K1B5VWtEcnNLMWtKNFo0Y3ZTZERPTndrUmU3?=
 =?utf-8?B?UUU4SkFyaDJDRndwT2J2RDNCcnlKRjJDcWh1QkRnd0gvbVNnTjF4ZW04dnlG?=
 =?utf-8?B?a0lZQTJXOTF3QnJ6MGFhTmRWSmR3aC9DbitmWTFMalRRSmhQdFlDT0xYYkZ1?=
 =?utf-8?B?VTR0bjZjZmk5d0NVNGE0RDQ1a2d3TkxSamJ3cTNtNUsrZDY0TWdpcGMxeG4x?=
 =?utf-8?B?RXhDRlNjVHlvTm9pN0E0UUJ3a09yQ3V3NjRrZ2gzVGdQczZvOE8yVnFMRG1k?=
 =?utf-8?B?cnErKzhOeHNMS3VHTTlWcnJzNUFhWEl5Z0FCcUF5NWxYSUFsdFVDa0VSaWN6?=
 =?utf-8?B?S3FxS2NKVHdTUmRtZTRCdi9nQzNnWkJ5ZDNqeFkwdDhMRmY4SjlHVnNPdGJj?=
 =?utf-8?B?T0NDU2VwV1FpTWpCUlhzaWZuR1hkSGl3b085bUc1OVNxZEVSU0JwZVcyb0JI?=
 =?utf-8?B?RUpxREdBTVl1TVFaWTExNnVXQXNYOUtCR1ArTi9FNHdWRXBPU09NYjBsZkxS?=
 =?utf-8?B?RXRzSCtMQng5eUM5MGdBZWJJSzFKUERhd1E5eWJ6cFdmdm4xVXZJdjA1NEdS?=
 =?utf-8?B?NlBkTldKWm1VSThLRm5xd1QzTDQ2T0x4a05OL3poeXZJMDRxRXZFTE1DVHNs?=
 =?utf-8?B?SnF0RVc0ZWhmdllvK3RES0tqY3JYeEtFRmJNUW9qbGxyUVA0bWhWdml1U2VM?=
 =?utf-8?B?cjNNNkt4Wk1sRnFsanNXYlVLenYwYnYrbkFMUUp5a3lWTTVybDN3TitKKzlQ?=
 =?utf-8?B?c3I4NnVDQUJSMW55YW5XV2Q0SUFzaTNRMW92SWxaNVgwVmdJVCs4TkFnK3dn?=
 =?utf-8?B?d3VTbXpNYjNVa0hucXp0THJpc1lSU0dxSWx5SnJXakI1YktNTnFJdz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 59ef12e6-314c-4b01-5998-08df577cd34d
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999248.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 11:49:34.3787
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vhgVK8FpTTFhm+MpYqkMUQ6j/JT22eLuOlESX7NjfcExqW5zMbNuNjZLLwmADWrkESgb//pCTjiH+wOoNDrQsA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHAPR12MB999224

On 10.12.26 22:41, Mina Almasry wrote:
> On Wed, Dec 9, 2026 at 11:38 AM Dragos Tatulea <dtatulea@nvidia.com> wrote:
>>
>> Could this patch be split in smaller parts?
> 
> Sorry I don't see how to do it. Most of the patch is adding the 1
> helper and integrating it. I don't see how to split the helper and/or
> not hit the -Wunused-function warning. Do you have a concrete
> suggestion?
> 
Nope. Tried to come up with one during the review and couldn't.
I was naively hoping that you would come up with something if I prod
more in this direction.

> But I can slim down the diff here per your comments below.
> 
>>> +                   net_devmem_dmabuf_binding_unmap(binding);
>>> +                   WRITE_ONCE(binding->dev, NULL);
>>> +           }
>>>     }
>> This is a big diff. If you'd use if (!READ_ONCE(...)) goto out it would slim things down.
> 
> Good call, will switch to `if (!READ_ONCE(binding->dev)) goto out;` in v6.
> 
>>> +           *phys_bitmap_out = rxq_bitmap;
>>> +           return 0;
>>> +   }
>>> +
>> Could this loop be folded in the code below? It would yield simpler
>> code. Also in the caller (no need for a check when freeing phys_bitmap).
> 
> Folding the two loops is awkward because the non-leasee and leasee
> paths check opposite conditions on rxq->lease (non-leasee rejects any
> leased-out queue and returns without locking or allocating; leasee
> requires every queue to be leased to the same phys_dev, then acquires
> netdev_lock_if_alive(phys_dev) and builds the physical bitmap.
Ack.

Thanks,
Dragos
