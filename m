Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797265678;
	b=KJukK5TSkh0E8v/cshAkXMZS/G/KOF7uCjc5XATbRKK6utyoYZ/GufblkZW49gdsdOQQ
	 ctcofz49vntSCS2RM+2tKz4J/Kmn/sMJnivIX8fbLFDOVr0SrvdW8I8nu+DROBNUTCvGv
	 XTYJ6pztgd2k2GADMi3jFtc1QPRoWzY2edifIrIwlz5dirhfSYRcjIs10/ej9SGJrINBm
	 rukslDQ/7QCpK6cfYQbq7zpu7WETTNqPX7kSMDv471ZcpBJy/dJFORyu6O3V7Jn9aLRnI
	 GIGILJmJWqGmkbbCT1m5nk48sLpNVSb4+AAqKw1Ppi5aGepXZflODKYjzs3oVb8xX4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265678;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:X-Mailer:Message-ID:In-Reply-To:References:Content-Type:
	 X-MS-Reactions:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=Pn24W/sAmPXt4PdS2pXRUnqZpsSkj1T8+bn/9QEAt/k=;
	b=QBdqNejxS88oyBzepSZfBsYefyeREI64zedL+7KonlquC9ts0s8y8oR3REQiob8hWE9z
	 5DGYB5tlkwshX7UrYWQQ4imiBfBW6KR9egUgOiHVdlO7u1QSwgtzvSrb5b7a0j5ZU5V6g
	 xxiaJ1fqUQ7rrm7sbg4eYNCvKN2udPcpv4GNr1nXq0yFsZfcmjlFWoqaeAEjXI76Ynw48
	 bTeIwsQbRlTFDtkGHfRqTTJy05pN/to50KkWnjsBT6aVWV3xC/GKOoz1kKBDbtcVPS6Lj
	 9JzECNqFEc0SMYDFxiXD76l7BOrXzM+vSlY/nHcyqGuj0iiubrl6/PwT36oCNpOu+gA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GcXo46WJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.50
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010050.outbound.protection.outlook.com [52.101.61.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31C85606A31D;
	Mon, 14 Dec 2026 16:27:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31C85606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GcXo46WJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LdtCHPC59qOkLE9z7PiLcd4qIWvIoFvblA20u2UcS3Jan3j0UO9hKQGBoT0DagLot7KCw2S7cG9ns5mqr5Ul596w2lT7lIPtNNTCHaCvJliVnsxBJiCRq4vBoHA9cc3wi88kPOEsOJzEibLjay7rZPGKjAX/+UA3K+fVYAmsuSBlKQISRokQ9Dqzmx1RJEQsfxy0gZfaWI93LeaH9QMvLhxgmAC3rvHm2af913r72wxAhl1RsesQgjAr5zECPbyywltUwa0Ps7x0ZyOPPa+H6EYs1JjbNWhKYrIBz/UkqNpKLJbKv0fc4v1n9jD5OS9jglIuVU9c6AsUks/tG1v72Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Pn24W/sAmPXt4PdS2pXRUnqZpsSkj1T8+bn/9QEAt/k=;
 b=hcKavpvq0TlHjfh2uiibHRJTYus7j6TvHPZ/1p66DK04WWEwUevCx33yz8MDdc7dpqZ10lReyB95lzhOtnRavKM8nb5ZDY90B07+McLj0XmsAc14Mbk1S0nB2O3gYtDd2cVhtzIl7z2WTd3MeT/ITgULtrcBBsRzs8ehUhLFYSE5hSmVHXqJHTs2SNqZsP98KTmDWY39nSoa1i+mR9l9vElsFoymGMJPVXkAdkmHN0U8ssawsvaMGcoitvEFje9G1MQjZlYCNswuPN+gFMeZylJKW8sH1ZM8q+ilEIRaar0zAeCFrKSVnK8sWd3gY+9EvzjDY5x7Na0twaFSsbWH6g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Pn24W/sAmPXt4PdS2pXRUnqZpsSkj1T8+bn/9QEAt/k=;
 b=GcXo46WJxyIh/QOm+f3lUqI+hWNHa3PY97gd7c8fOg2d0X+Uj4ZnyJgaMQPw4IMZefabrS1kHQMtGJoNrIruxOicVWt0KMbbE9mKgE5nCtQueT77ub3fBmzC632h64vjc/Xl1N+9jsK0opFnWkqOoPkPOSDAesXkDoEdJjxdXFOzdumA/fjqumgqmrEFMkX6w4IzkXk4eyjjBOV3DRzjwpazLm9e20YlrboWunt51Hn0n7m87mPyQC2aPX2c9qzHe0Eijser0nDsLpqaInRH6Hos3yVUfjkA25jD8eXYp77w8emIrCZdUnp6XJibttmrRP+Lk/eAuInuebE/oBwF+A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by PH8PR12MB7157.namprd12.prod.outlook.com (2603:10b6:510:22b::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 16:27:52 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%4]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 16:27:51 +0000
From: Zi Yan <ziy@nvidia.com>
To: Kurt Lin <lylin1023@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Shuah Khan <shuah@kernel.org>,
 Mina Almasry <almasrymina@google.com>, Sayali Patil <sayalip@linux.ibm.com>,
 Song Hu <husong@kylinos.cn>, linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org,
 Li Wang <li.wang@linux.dev>
Subject: Re: [PATCH 1/4] selftests/mm: don't wait for a hugetlb reservation
 that is expected to fail
Date: Mon, 14 Dec 2026 11:27:47 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <05D9E525-6FDA-4F7B-9507-7A8C8BF54D08@nvidia.com>
In-Reply-To:
 <20261205-hugetlb-charge-multi-cgroup-v1-1-e88105afc12a@gmail.com>
References: <20261205-hugetlb-charge-multi-cgroup-v1-0-e88105afc12a@gmail.com>
 <20261205-hugetlb-charge-multi-cgroup-v1-1-e88105afc12a@gmail.com>
Content-Type: text/plain
X-MS-Reactions: disallow
X-ClientProxiedBy: MN2PR16CA0054.namprd16.prod.outlook.com
 (2603:10b6:208:234::23) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|PH8PR12MB7157:EE_
X-MS-Office365-Filtering-Correlation-Id: caa06e38-330e-448f-35e2-08df59ff321b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|22082099003|18002099003|10067099003|56012099006|261021123027099003|261028144727099003|261022105027099003|261021121427099003|261102123227099003|261026140227099003|261009223027099003|6133799003|5023799004|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	XSMCzFp6aSxuGQex5XRxmxAKTwshCYDG/8gRjrZfUfeRmmHJ88r1Sxy9TnHW5WQCIHxahjcxekHwBqv8b/2VHfaZQ00Oagm+4Ohe/VZEyzSLln62v0TMpJYA/Jo6xHjH+HO/COV4A2/7lzHJ7aS5IRQfCSjjdC6XH2eP76FWLGVZjuy8d3w+ltyIz5luzbUAp7+rc1L0BgZIO9O+tIdoGdOdJ1LvAwpEOaKnFzwONo1rxYkzaL6xyb1V1jZ1xFKTPjORd+v9RrJI73PFX3NAs4Skwuh9ioZE1cD+RmuB6FntyuYDAZsEu+JhQ6GFffF7HiAF/9irjibTaHJEKScsD7tIIgSSx9iFOB0tplpeBwnB1aJNXroD60D5Gn5U5l86MlhIaCouXgCBgUPijFM3hzPhJzE/zM75QENOGS+Wg8uI8qd9rMdO8dWodd3jM/Lt21cUL3EuZy6HMqMugS6M3dv7swgAgGgtuq88uNmAVu+407uHTJ0/kLUtcKseak4/bQn/JHHPtSwoYpeYP86AYfpE2n91kbxbAGhcgJMp2oTIl2Gs3g7cjHZiipO/g3Ut0f4tMpfguBj+D7/e20eYZzsGzQYmeCw44rrLxcbTIR4UR6/xSlEdfxYWcVVdCpeAZBK9MHGKx2SwKLyf7gxkMiuLfxkA39pZ4gfd1Mgk8kY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(22082099003)(18002099003)(10067099003)(56012099006)(261021123027099003)(261028144727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261026140227099003)(261009223027099003)(6133799003)(5023799004)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?4nxKxqCdvkqnkXgiyQmimGh1ReF5aei3tDrM5MwhImVnGe4S7Xs4Gc1CJ/xo?=
 =?us-ascii?Q?0sqrfRwftHHH2y1xIy6I6Ir9Mo+GgPxFp29v+vXVtv1RLHrcUi5A0Tt0tqiy?=
 =?us-ascii?Q?vXpSA2L0jJw/0EWPtM3HFPF50OIupwY8l1kYQOxNkz0eLVypieUZjRxAFT4e?=
 =?us-ascii?Q?WO9nYxSbif6xyUbjLfghyepakORPgeG+BEhTCMltTNlhDjeyML0b8zim4IGY?=
 =?us-ascii?Q?oVKnPLTH9PwTZBPXh6mh8EUiEMZf1cmi+CrOR8Kgn62nLPRo98LEjloloPhm?=
 =?us-ascii?Q?M3SlxWun/xOd58emXlemkZQej/fHELNhxAnY7dXdd03ybq6AajKsl2Z/snRX?=
 =?us-ascii?Q?7oCLsY6l/JcI0Y7mtphtNdtdR4KrNQNG9jMUnxK0oDzrERkTI6ViwRUMToqM?=
 =?us-ascii?Q?+5JlJPYjAsd8FpmnJKuy2fbY87WeIjrf7pa1odpMVQrP2lkoltz+ZoPWoItu?=
 =?us-ascii?Q?/3udi4vjlPGZxyAovRLEhzQIjjxDdaqpAHsOO0IIv9yetbVCMB/NdEB9sFu/?=
 =?us-ascii?Q?AsQl4SggK2xpeDGKc8LG9TSdtuUGH5lD16OIQLZi4MMp9dW+YPYrermOWOJ0?=
 =?us-ascii?Q?jMvA5ExFUzPe662O8xzHtr6KKhC2ldVKLlJPSll8Uz5QfzuzF8g8ASG/L3k1?=
 =?us-ascii?Q?N5vvVwX67Cpt2ROzhn2WleiZYelz4tIKLFJOBWLyJDDF713kHLH2/WM52lrd?=
 =?us-ascii?Q?MdzPESEqQ5oJDnYTCKbG16RCRPDbsl5NDttkV2lnqV/etR3QV/sraesszYYK?=
 =?us-ascii?Q?UF9ymp9vwluGUYSlN/iJ+71d9cMvPu9US96fq+lxi7lCjOZmpZowFrmiH02t?=
 =?us-ascii?Q?mcvElkQw5ussjqz9h3qMFsgDmnojrNWwWapHawG3EUOHJuSOfGIVIrxYQmhL?=
 =?us-ascii?Q?+BSANxFSI9mEaB9+RCxA+M+oQNLNTPt23YFOhpMzt+ZLci1bPgFWGd1rLP0G?=
 =?us-ascii?Q?iNbar3+glKCDm/9Qa4VAobjglSIEBhUbWCJ4YDdgFLp9iXUkzd9D4p6krKfv?=
 =?us-ascii?Q?fQpWnysIgu4KOHFfAMRi1BTfJUFhsYhOcgWtggzU/TSxyfYT8ObkcbQmDZ7v?=
 =?us-ascii?Q?t3F2X8pENgr+FaKw3K+DNx6SVFEdNhkA4BwUCaq3AYSRy2OwM8Km5q5rvnRh?=
 =?us-ascii?Q?WmAPUxfhlC19NSa2IjnuEnpx8nFpj/lQuH4+0df/T3QivareWbl5zgx9HHpR?=
 =?us-ascii?Q?46C9UUnCJAhHh0SFFaMKof8EcXg3r8a6CbHbxW2+bZ4imsowDfWQbMPGUCUT?=
 =?us-ascii?Q?kSCV9kWV+82nFDHsgxrmF4UCkpPNp5ir7vKuJVC7o8Irz7wfbrzYfzcvrrgK?=
 =?us-ascii?Q?U1lZxPJp1BKTiOaadDUq7t63mJzNemAMhgXXsqAUwPv4TNQpFmJ/wOgYslaL?=
 =?us-ascii?Q?yeqLWUHWOU89R0Hv/ihWWm15s3rPjYLXNlvguh1LkSKw7iwTQRg1Rt67pKsg?=
 =?us-ascii?Q?Kxsg8IFfiuPw5OkjzpuN9xSMfQk2ix8cRg/ZnT76gUPVSN5i3vYVV5Y3L9hF?=
 =?us-ascii?Q?iGK54NJ2SkOTIWDN2M3Nvd6J+fftwaTYXO/nfh9oOkvHXMPmamLjUNmOlSVh?=
 =?us-ascii?Q?y3iE0YUg+KDsGIysq755HXxWEwYceTCTM7VceJMEWYJ/wdC+eUBkg5Wolt1x?=
 =?us-ascii?Q?7MF+ykvcak7Kf6ImqEiHpBd1eet2DI4q0Nj9wAS4pWB21RdFMegTr8L6vkfJ?=
 =?us-ascii?Q?QrT1kzw6MUNBmsb6Iv7CyoVVebMj2LhoRKvoWw9jjLpQAsAs?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: caa06e38-330e-448f-35e2-08df59ff321b
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 16:27:51.0469
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YaEGvqxtR/pzGtGdrmPGv77gJ+AFGnmK+MLiELZRzx4U4r4Fqh60ZfKG8RD1YGKT
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB7157

On 4 Dec 2026, at 12:31, Kurt Lin wrote:

> After a synchronous write, write_hugetlbfs_and_get_usage() waits for
> the reservation usage to reach the requested size, even when the
> reservation is expected to fail. That wait then times out after 60
> seconds.
>
> The "more than reservation" and "more than cgroup limit" cases, hidden
> by a stray 'continue' today, take this path. When they were restored,
> the hugetlb category of the linux-mm CI hit its 300 second timeout
> after three such waits.
>
> Only wait when the reservation is expected to succeed.
>
> Signed-off-by: Kurt Lin <lylin1023@gmail.com>
> ---
>  tools/testing/selftests/mm/charge_reserved_hugetlb.sh | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
LGTM.

Reviewed-by: Zi Yan <ziy@nvidia.com>


Best Regards,
Yan, Zi
