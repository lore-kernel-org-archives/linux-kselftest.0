Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796285302;
	b=TBLQHS0397dGyCnN4wJAXOUYTAWR3gJiBdVYRqT/la+fK2fUinwzlsTpa+kBR7wky+tm
	 9J5JiwZ1a2m6ZJ2eiAdDUtIk8iI6Cr8mPqq2Xcf03FXpHZa1YVWk7J09qMkdeKpu6X3vO
	 xHJyicrFEhV5TdK2K5G2oIFjmWZ5PL5jYHBHioNnGp+5as2EODAEvuW3RIaXkCGnWmgVW
	 f6Wo0cD0vxYljg6+B+hd7U0uHFiOHoscGjESsRtYnIbC3kSm2QX8mr+2VOxHFdWtjFzOq
	 OHATjP2Zpb8c8rTj1WCz/OyOBBfDhVjfOrTG3L1oWd6MSHhdNGxhD2g3kvJwjsemiPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796285302;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=E09T3n3piC04OUza0FW0VH1PW3lETWS2aI2JGZ91Xmg=;
	b=0aoKNz+ZrmG6s7qTTyDIc9IOUKIgVi8td8S5Dw1dCNuP8WCdR3dIlSfQWTQyFoiGrfiR
	 SNOLQlno4N6WuSbcIMIPQXspas+vSJb7SlyzJBMunMkq38D8kPHpN+dhx9/Yl/EWIJYEG
	 kOHrRfXv4tX9bh7oIIY/byI2iwOMjvVErD5xU92/yMpjXzGcG55c02maN2/TK3GEY9zwK
	 kjDrrwsssnGydYsD388+d9/fWQUobb8SjgZwkpiYbmZLWMbsw19+TkwGVF1JIKcFtFeFH
	 V2AU6rRobTsOy1GozT8EVemENNXPbnsQ9eRncgYCLYr4zChZpFwvF0dnqkRubAIE6Lg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=kM4azo7W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.9
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013009.outbound.protection.outlook.com [40.93.201.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53292606A322;
	Thu,  3 Dec 2026 08:08:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53292606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=kM4azo7W
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=T2/6C/6Lo2mZxpPMHD2mSKDDxjNlqUF42lT3DMOu67RXcOPm6nAEtL2m7DwcQOZMsjBl9XpJZoaT6H99FNPsSs+a5AJnPXzNGSrR/ZPyAA9nuKAas+C7ASZyqg+0NNj1LWk4b7ZviJfDIJ3Wyx6o9K9N2X1V1dLENOlj8yol1Z/TO0q9kUn49wLX1p7fi8UMU3pxPTpTrG9alNawyH2fY5V6azl/YoarV6JGOR3T4uMG7KZjuuij6wDvuk/eyBU8FUSKby7nVN0oFuvYIpo8oiQaLuRvhopPaQDGkymSHGG+w+eZyltQOxUhpQr1+KZp9swvAA7mZWRIAoF6JZlPfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=E09T3n3piC04OUza0FW0VH1PW3lETWS2aI2JGZ91Xmg=;
 b=atFWsbx1zwSWHTZVGp5B/kwU+y+2mtxAis2LHn/DR8wb+NsZMBg2xrKPsGfompljDp0MPT9jOai587FIamRCx0XLEbTJYFVyVP1ee4LfjwOpMIEUHz2+tG/9LjDPbRuFBfw55wQubQLdEesUdMowe/AoU0swrsGEJm3IFGczD3oZNIBByt3qc8Sx8tbdtnxzhVbLH4FcDlwQ2wR0ER3qeugLrhLrU6fge2WMwrJ7RqZddLr2HbGHizojWTcxTcciPKuPP9OPiL6NfOwUsteDvKvpUbtbPCAnzcgxIeR8PgYSyWfOkW4rsRJo/HH2sc5MT06CwEsfMht9BhjVasU5GA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=E09T3n3piC04OUza0FW0VH1PW3lETWS2aI2JGZ91Xmg=;
 b=kM4azo7WcVHqM5YWj27PhSzlsCI+Fy8yLmG2EY89K3jThL2WMiJv6w23sthbbfCROGQr4VWWUPYUZ4fQrZGp1MTLAbCF1HgiKfUsQd10IR3hf6wGiH78grslLOOwJE1eFJqkSFrYoGtmUttBjxjpMkn+6LvHY2kdrjhlhvDae1E0s2Jtko+Il1OY6tlsrTfv4Aflk4v/1IzHQDg2rgk64bTCpKtbsS17lxTVGjMqFg/1yohbPreaPjnGMRAz4E/pR0sA/Lpr2t2dxNxVH4KBAMUdqAYr9cuZ/cb8ReYQzZnGMl2h2C3QfzEgvYJDepT1PT2htFfgzgTBKjbtjIuzTw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by BL1PR12MB5754.namprd12.prod.outlook.com (2603:10b6:208:391::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 08:08:17 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 08:08:17 +0000
Date: Thu, 3 Dec 2026 10:08:08 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Hideaki YOSHIFUJI <yoshfuji@linux-ipv6.org>,
	David Ahern <dsahern@kernel.org>, Shuah Khan <shuah@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Angus Peng <angus.peng@broadcom.com>,
	Maoyi Xie <maoyi.xie@ntu.edu.sg>,
	open list <linux-kernel@vger.kernel.org>,
	"open list:KERNEL SELFTEST FRAMEWORK" <linux-kselftest@vger.kernel.org>,
	bcm-kernel-feedback-list@broadcom.com
Subject: Re: [PATCH net-next 0/2] net: ipv6: add strict RFC 4861 6.3.6
 default router selection
Message-ID: <20261203080808.GA2943151@shredder>
References: <20261130222631.1786545-1-florian.fainelli@broadcom.com>
 <20261202082914.GA2477721@shredder>
 <55909218-9209-46f7-a7d8-8c988702bd72@broadcom.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <55909218-9209-46f7-a7d8-8c988702bd72@broadcom.com>
X-ClientProxiedBy: TL0P290CA0012.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::12) To LV8PR12MB9407.namprd12.prod.outlook.com
 (2603:10b6:408:1f9::13)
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|BL1PR12MB5754:EE_
X-MS-Office365-Filtering-Correlation-Id: 18c3b745-f8a0-42ed-281b-08df51149662
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|4143699003|11063799006|22082099003|261009223027099003|18002099003|261026121527099003|56012099006|10067099003|261028144727099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	WVraoIAWbbTuYTg/yk7BSh4dr8G3/Z/cELqIML28V8N530eqUwWkcXhFl1sQu8GinV8Y5OQ5m1W+eek0N1kHLIdo3aOu0V+e7GtZds5biRKD9Z6mblNy5T14HclSWd+yS5FVfF6+/SInn9Oi2A44mFlT1Cqs3yjbnfWNfh1+oVdNqTJBaSV4OP4q8jq/xj8Py635kvNFMq9b4C2LFGZ56ScmGycNj2ljZNowbQuSSe/v2Lj2rhWz0XdvtvwXvyOmksVtaUjPw4RnPaUOG3XcpIWfh3Odp6hWiLYZmQxabUdhgT5+koz9tYFPnFw6NU1CTdKGWAD4vP+x3/e1PAFVwXN5lob0smwaXpFa8fMHUJVN40EGWlagVGcD8IOM8iR92gESRZMhCX8y3ENcdnmt8VfTrrxIlY+HzrzdshN9q33YY5KB52zkYLpGQ6u+Nkak2psEPx7VEz5dbRyM2STew8wu0WWgVbvIadNF0K7/Ydl01ytsrT4EkunbupsO3H+9Kgc/Y57SHf3NsPuR3jVT92raoZcuNcrqMDAu5uOm6GSkf4wSZfjAIyo/36hkjhzySlEZjcta9LtWIvSiObMShO16IArf7h9aUPQJZM6ZtHWqarrqH6iS+zQwe/AGXB8hqMolWBG6Iyun2zD2scUGNo1eAU88S/MLAUPJ22d03ds=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(4143699003)(11063799006)(22082099003)(261009223027099003)(18002099003)(261026121527099003)(56012099006)(10067099003)(261028144727099003)(261026140227099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?/n6KdcD3qxaUjV+S2/CDqIAciY3cjfonlsoYjE4VZIwamU9rftuUAP3K7L/n?=
 =?us-ascii?Q?XERtSA1RIxdIw0UjZNpIOGwMVW2bhYcj+tyiCMdDT7y5H0ko5nkYjXQPTOpI?=
 =?us-ascii?Q?zNIkWjMVj6DE/Pdsd9wE+0LBNpdQ/TxoKuNw4wYx33kl/BFSrEc4ldaCCH7J?=
 =?us-ascii?Q?2LeD5DMPuiFMRRZZzp/qQiAhgDS26psDQ5kJsthAvQOysSwVGDvG00oKAl49?=
 =?us-ascii?Q?MFld2m7ipEHftSjmm/FKmqvJpAxZVKLFzpgCl6cvBdt+kQjtghrjHolTHdT5?=
 =?us-ascii?Q?mOxVm+koB+3hRii5cXarMEtcvTIRuAvRTdQBWHkr47a0Nn3WddFPAk4DWoMv?=
 =?us-ascii?Q?cAz54lo3MG2o8IEBtN2h6iEeFOuCuOciEzF8/Jmsnw83DPA5loc7nkcIhPfK?=
 =?us-ascii?Q?882YZCcALa+nihCZbfaB9iQcFUrU6/dirwtu4T951ZxPcyolTRQMADmHUGZv?=
 =?us-ascii?Q?/ktWC1G/zOybsx+kGcNNWLe6yqKM/UrGNVj12jrZn3UjycAvlc5s5WO1KWsV?=
 =?us-ascii?Q?88/ZfaCLeYuAY/leqdvQKFFdeYugYkOsoQ5XEo/9RW/foXpwWBcOT+lnmqUx?=
 =?us-ascii?Q?ydPTm9ZMZbUdk3HCktD9JMXvLijDPXAzRk47v4w5X2eXQ85AcY8NhRZ74uHb?=
 =?us-ascii?Q?FeDhlZRk69OSenpc92CIrm357+N4kMMV12koFYn0btuTyQBvSkolIBSVf/qh?=
 =?us-ascii?Q?g9Q+SiWJMbGTyArTaAbC0HcZIpmPaLrx4wv8y5BsJ9/oeArHI8BU78K4SeWh?=
 =?us-ascii?Q?R6ywCdAmWJLPa7KFI/2BZmAlLk8e6dq9F90mCW1+7vpBRbmSx5FVy/EeB9Mx?=
 =?us-ascii?Q?+Rg5NlTeY7S11ZDv83kN+ovj4J/iYNrC8CcJECmotUD3dAsemVUGN3aLCuvQ?=
 =?us-ascii?Q?7JQaqsU5FoyGy9/Fw9QaDLdYXxto0CQIek/f5/+1tnfN2IrgLFX6pC3AFk0F?=
 =?us-ascii?Q?CkzzTuyym7Z7RmEKUz+F4x57Zz40a3th9uabuNFV5PBFb1f77lOPA4kODCk9?=
 =?us-ascii?Q?zC087TgK1yYEzt8yv2ftFFtgTzE8kW/vTtmDciNfqfo73FFIdGjUYHtZBLtA?=
 =?us-ascii?Q?ktRVpT6vWu99Y1bKmyI4fiLSwr+cLOTUVlQrz3DWRMcYCqFTsPfNufnaitlj?=
 =?us-ascii?Q?vqlCvlxL5cAI4kyMFWCSa8o6njrX+QRSQqs8Tp6QLtvY++ElfAb1ve/zNSTE?=
 =?us-ascii?Q?ql4LXoMgcmRdFZ/qXRDpMbTqnIx84EGj0rVN6Uaau4z8iagZMl8WBSQAnjNS?=
 =?us-ascii?Q?GcNB44HIBf8TW5GwNelXI+p17nxqnP3j+ogAJpj43lAmkQewDfq8eqj6nhwu?=
 =?us-ascii?Q?ZXUbp865w/bmGj7BBzkVdwap1BDXdlpCCUkGeM1PoiD6zz/yCjTAuaLK5x3i?=
 =?us-ascii?Q?3hfXRsjzOIolt9Kev2OGffRVCKo6atdrojgVD7/Xr4D8TuwjxQWERYXKvZgC?=
 =?us-ascii?Q?BdBtbOM2tO+ikTMI1h963ZGIlmCNkp8xDnHeu+DacH/4PN2rPniZBcjap3Xx?=
 =?us-ascii?Q?Jc6l7EAAqVr/aMFtpgFjuwHm7r7K5sJ7PK9GUE3qerzC5hdbGLfJj/ULXbEa?=
 =?us-ascii?Q?pZT6tLWmSeJIIORGXVDho3hYm+Lv4Lafe36DtDlwCk2tvFHTCLqpkpsvgUAG?=
 =?us-ascii?Q?nWUCxfGVmCZiFIIEe1+8NYdLoGjnR3C5GRFsZzDtKHn9KlhTtG++3P7TJRbT?=
 =?us-ascii?Q?7hba0OrQ8co9URdIqnwpuMB3Z+wUu5xLLRui6ka8jJmkPIjc?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 18c3b745-f8a0-42ed-281b-08df51149662
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 08:08:17.6122
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1lWQcdaQgVR7aUQtfUMPLTjvA5aKksSjPg0HWlxurpnsO5QEr0f8cAsJiWvmIXfM6AHpsWn1R9+Hj5Kton4dhQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5754

On Wed, Dec 02, 2026 at 03:37:22PM -0800, Florian Fainelli wrote:
> Thank you Ido, is the AI review going to happen if it is not in the review
> queue?

I see that it was already reviewed and currently embargoed:

https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261130222631.1786545-1-florian.fainelli%40broadcom.com
