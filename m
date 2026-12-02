Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796200168;
	b=gIi2A59lQ12DE6x0+rk71dHHZJNgh+YAMH3sPLlSIGxX0LDxSk+iggM7Nk/7c3Zs5b6E
	 gUw6X5alX7lBiQPaQTimvBEAP7cJ3gIvACyMtM5vkN2aftutQ7pVR3aJB36VX2Y33U250
	 /E4rzTPMbjJzkPChyLUYTDqhT/WThERcdwLy05wKM6Yyg+Zcb8fhKTcDQ60voCQ0g4/F/
	 syE6ZZOKRSGdSqRSRCQyeZyaVO3QDqXjiOxhI6M+TR4jg2xgrUlrekifEY7l+xoUuMMNp
	 4xyLKzGD1zuEcTAeilE5F/v54TPKrzBprXKCAUNHOivK1y3DXecdXKShRE2ZLJOIYlw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200168;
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
	bh=pF2lgT11I7r3c5h5lCtrIlPrZ8p75vQ1eux0aBEWRGs=;
	b=jzRqlCJXwgP78P9c8SNPnU49XBkSznO4+vF0+QlYGTouoPJu11uIhrzRRCxftttlCbEx
	 /AKaEVT3W/LXFoWd8cMFWUbxZOJy3YbTyF4OHKbi/bHLbeKIZ/WWFTTbRe028Xv42OIt4
	 NDziieKii6Lk+H5XDOnGdEC6+dimpsUWBHMcVrlwsSp8PzKSRxD390txfx9ys61hS1ivF
	 /gBpa8lQF27UtGpMSBJNLGHQML2xUsGOntLlckWtZmlUDq8Ol9oASXx+4SXWWBnQLZJOL
	 2p8zIM/Yt3XkLRTqpPo2IYJk40nyIgcIRxiTILSBsxicbC9XfKuzaL71d316sUt+vLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Ft6TSw7U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.15
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012015.outbound.protection.outlook.com [52.101.43.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D157606A31A;
	Wed,  2 Dec 2026 08:29:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D157606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Ft6TSw7U
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sTB4T6NtZ0OS/PzkrNCrP+l86RSp0cAtSpNYkmbRNIfaAQ+ZtZNezqiUsr12iXmv6uRw24WKjOqxegWLPH5gOLhQrw9mJ3ANdA0xCMzj6ikNypzQARRPUDNo8pO3/4T9eM6td7ZuihsAShNXILSx8U1T3fxdauZbfFbye+w84z10DMBoH8mjBsXBQKcCHhQgdRHgInL3XO368ShfR9PQiWaTe/N1jEPTGt2nQkuVn+s9t3D2Nxc9K1LH+/g54zgVUXZY984TB2Bf4WSGqzwykhihmemtngkyih2jJ1JXqzh9oMuI8zqwo23UUYFGrudDZn7CShiZkPTGXZ3gV5t3Pw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pF2lgT11I7r3c5h5lCtrIlPrZ8p75vQ1eux0aBEWRGs=;
 b=ZEcEaFY4XxvkQ7yVRccZU06TOP3bNHpQ0GYm0eJfIrqd3FuAj3sEvtYRhsGX+p0qfDUIZPSZZt302Q7YxC9A3lcXdKb4TckVArnEvzw11msZ9A68gU4m+EJAdxZTo679P8d2yM9iulfooGE1izsWc4+KgUFFc7FdI0I15xTY7vCan9R02HNEOf+k1ajBXLBCbHEO5UTisBhI8vEEvV969anIIXyizbOZBIUqLdYZhcsDfuJ4TopRWmGgZFQivZ3TpUDj/NVGBB2of1KM+kglOTdvp/6Bu7Bp+ct5nMP9YOisWw52YDj01bp/I54DA+zceap6O6GAEyA9EwXV/2NZdg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pF2lgT11I7r3c5h5lCtrIlPrZ8p75vQ1eux0aBEWRGs=;
 b=Ft6TSw7Ugz5DpIfEBalSecO8UD+6w8QeUECPLG1pqBM1Ss6K83jTYIbaXbJwoZBkmkX86MQCqdHiu1JgbC9hTrNzo98EbHuRW0UDZAjUEdI19ie5f29sq9KpkI8wWklcQ5Nsbm8sE3ktt4Xynik5Lz9RyEhJjOXD2beQATXizQIN9sfnQz/31HxRmaR7Z6TE8CqT0Mdstzd33MViC3mqNdqtQDYePR08wlB44YQRVWWaS3UdyeNnHsQqiS3ql8mkqL54CnyOa+qHpceMTMPmx55Mm4hwaLx90LHrjB8YF1sO2nkThYJkQxirvmIge7SBhwZeDv8LC47X3Qwk8BUgVQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by DS0PR12MB6582.namprd12.prod.outlook.com (2603:10b6:8:d2::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Wed, 2 Dec
 2026 08:29:23 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 08:29:23 +0000
Date: Wed, 2 Dec 2026 10:29:14 +0200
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
Message-ID: <20261202082914.GA2477721@shredder>
References: <20261130222631.1786545-1-florian.fainelli@broadcom.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130222631.1786545-1-florian.fainelli@broadcom.com>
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|DS0PR12MB6582:EE_
X-MS-Office365-Filtering-Correlation-Id: d2d9e87b-b2aa-4d5c-f2f7-08df504e5e5e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|56012099006|261028144727099003|261022075727099003|10067099003|261026121527099003|261022105027099003|261026140227099003|261021123027099003|261009223027099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	IjZS+gEWnrfr1OUzeniqOrrbRNL8+bOyKPzXEjYbvtc6xoqQs9+3OrFoAu/Si2TFMym+nVC1At3zpNrn4kQIqjBM75Rw0F4TeiDdYE+ewkSPhsWZn91Y1MjtPJcNUSwa/JP0BUubfW0+fiDoWqRmuF2+nhICTr46WDtYmA2VduaW/fqvE1yLqFcVL/80PxrxPy7phr3gTMSbdIQorRm+4ScjW/kXH3lN0QvBLJrGDFr93gNl++gBLLZ/5MXdTG5S3sZCaJUFagF3y+e+KRCsY19C2DTJTIudMP782tqLKzMvE53djQKXgxF3nv04RY84fz0XIclAlyf3Q0ufp+dg69zOV/LItwpIlN3JPXyB5O6etGTfLsjnPss7U4ShliWd4vldn3JNoVfYbHrrbO0mn2vDXKtYiCTaVSHYFfPLK/kyNe/WZM56JQTMe6IW5Mymrtm0MqLSvHIJG7bfdhIfLjlAapRZfwrt96FH8KpxKAmhftaMyeoyiSR3SbDtk5nWWo29kccvvNuEwAu7akt93mwpgQQGNLrX/hl79+gg3705A3hunDyKoh4fTd83odpINm3MA0Z/CQgsSvtXCFBcrynw++JuB2CEYQB3pnxVEhgEGc29d4mrRvfBIvhsF9pRvdWnBh+TyNBybKNMq6U1HWv4SbH+Opjz0pmcOKWF6no=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(56012099006)(261028144727099003)(261022075727099003)(10067099003)(261026121527099003)(261022105027099003)(261026140227099003)(261021123027099003)(261009223027099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?pIYipdkmRbakA37mscxbJI4pfqnZedEdD2PdzrBUW6d4rVx+JN2YWOb+Eqlh?=
 =?us-ascii?Q?/qu4rB4ypPcIbroJVylD+qYbc+rfHpdyFgR6R234OVYk9dM6ChhAxJIZZdFD?=
 =?us-ascii?Q?uOKRT557vU69h8WdBR0DS70OSvSwVRpuUKAfvLvXEEFYf407lZNpC7eBLee0?=
 =?us-ascii?Q?rkoSLlwOOHLSEQHccQFqYGS4wk0tH3WJuG7O+HvWZs8c32nBUdV+NI/11+g9?=
 =?us-ascii?Q?NvNwp+vG5/04y5jXBUoqtJFOMbePR79iw7Dk/0oQ0FXzxr4nqOVxd0sdC6HZ?=
 =?us-ascii?Q?q/ZcBS9FUiM0OHbYsD3JzzmBxV+UQXU4IZMuUNKPrpqde+DS7wPS9RRwSOGw?=
 =?us-ascii?Q?j8fZ2MQqnfieW4touMINUrIHyXJeQEAAkbEIc7+hRdN2/2oVNyvZoHYNYUMI?=
 =?us-ascii?Q?0jmAG9DLy0LSS2PJ9iH/fyzZEQ1m6ZBnjlfdoKI0aY6090sZc8Ag+pmoXxdI?=
 =?us-ascii?Q?oVhyn0WsUw5GudKut5tUHrDJ2QQOF8KqaodRq847Kiho6bTG8w7JD/JKN7Ko?=
 =?us-ascii?Q?zNrcndDblK8HVwighbmjEjcq9a+zLnFZboiX0utK5AZRt6Eyno6XxawMMAjw?=
 =?us-ascii?Q?18V6s4lxzDYHOShe5n5zOI94Tqm3SSZoRvOExiQaWb8lzW/2a1t+ETT/T66Z?=
 =?us-ascii?Q?XBkvuvLAWBLpUWJK5jMhzcNQriK2pCBvYHiHWYQCVYtyrEF2VhbLh2+q9oXE?=
 =?us-ascii?Q?sKOp7rcT7gpBfIauZL77IecoQWAFXXl/NAhyBJPqYSZVoAmuL/Ia996yA3Rp?=
 =?us-ascii?Q?RT7Ru7wZOZf6tSCXdFlC+bx0lbQEOgk+tCjbJUepAKkb/s3jJVaBVTGqOVGu?=
 =?us-ascii?Q?1ANlHP1ZDKYmDgVY42RidzVDuv0BqbBlCfRnVsXNkj2RXlVfZFkyjrgs6U9w?=
 =?us-ascii?Q?Jn2HZtZaQ7Qtt7u9fkXyaGaWcMUubxt6DN6x6uxoz2aJSqeNAglmxkUlrrPR?=
 =?us-ascii?Q?yyHws60ILf7gGjulEMR6DJx78gHWJosFKkVZdyg2aw/ZpWW3I8H+xLRL1U4H?=
 =?us-ascii?Q?hLki7FZS7O2nqWHPedntu1jjsFFmz4WNWdGbQipRYbl3iqT3iTQm4X85wlPw?=
 =?us-ascii?Q?oJANgqKvf4bgFwly+mAdKNTfzKmfMf3PcyRBwVu4qTVQcEWd57MV+t1m/8zw?=
 =?us-ascii?Q?m92cQS7GIftpKLaQH7jFh1nw5fyjZasToOdbH1fFxUuqTsRmSOXh5giNzPp0?=
 =?us-ascii?Q?7DwNwUIPukLAyHMtmbxUY7Jr5BPBzU7HOT6XY1GuPZPVVFAp8jXek7Cj8V8/?=
 =?us-ascii?Q?a999x+G5TKWV+c/eXH6OJjjzUQIynjt0PM9S128fmjd0e9vi3lZDe1Esvzwt?=
 =?us-ascii?Q?kRsmecSbox6gg5qV9RRO0UO4NIPaFi2JpEDgE0z42a3ptvjEbCSuUAoAfNZR?=
 =?us-ascii?Q?aJ0NYeUalJFa+lYDtVuS3MeeGXxGK5n7wKyHUb8Cmb2HhJwJ6dgvBhNgwVXv?=
 =?us-ascii?Q?/TYmmOiarLcPbjJ7QbanlVH0m1uD/WODPtjvEAIkx6mcLAV5qUZv+enyH20o?=
 =?us-ascii?Q?s7n58+0hpFWLuNMan6igW5MjcTb2igZViX5DeriJerNdbjVFZCdpQgfEsF54?=
 =?us-ascii?Q?Qmbx+kruSRQzVFwuyvU5MRCzajA6A18Y8zhgs363xMEMeQZ7R4gJ4bbkjd8G?=
 =?us-ascii?Q?00AIneAXsX93Ld0wZeNSzwRnshiqEC/ZGTgWb+vVa9QzYcEde2YVYOkUPj7b?=
 =?us-ascii?Q?9fOpGSY+rsgIyEX8fa8G+7g9mnIm3Cfmocf6CnYib9JnUX5b?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d2d9e87b-b2aa-4d5c-f2f7-08df504e5e5e
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 08:29:23.2155
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rnJucv4jcTg+e1Ziu4Hu5yi0SgHHUWBLjYdunwSnUglA5UPH6UuCFJnEi5jdH3HUoHZshNZZr4lHW81HIGGWIw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB6582

On Mon, Nov 30, 2026 at 02:26:29PM -0800, Florian Fainelli wrote:
> This patch series adds support for strict RFC 4861 section 6.3.6 default
> router selection along with a self test to exercise the newly added
> sysctl knob.

FYI, I don't see this in the review queue:

https://netdev.bots.linux.dev/suie.html?delegate=netdev

Most likely because the selftest was skipped:

https://netdev-ctrl.bots.linux.dev/logs/vmksft/net/results/934728/176-ipv6-strict-router-select-sh/stdout

Reproduce using:

https://github.com/linux-netdev/nipa/wiki/How-to-run-netdev-selftests-CI-style

Please resolve this and wait for the AI review before posting v2.
