Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796902976;
	b=dmrEdBOdD1Ls3eH/moov5u2fL5pEpMyG87nYoF1ADjg51550ChTK0BTxfXP55u3DwldW
	 +EYckcuJ4VDjPtzwGp3ADF8Q0KEMKdgzVy5w9n4A1Bqw7DXZYTDX7wdACqNkIQfpP3ldL
	 i6/5GF+buRR8EYrgFp3rEe2c8zXAq6wKawvV0lU1KrB8L+YGOgCCg8NF0BNhyK+N2hbxD
	 xs7MyGEX47QPqOQneQDVqm5kBEM54mn4Aa5+cDz0nxirgQUgb1M4L/Z4KsUaMSvSXMZCd
	 StLENFmB6CmBXpf0Oo1ujZQ5BoNTmz9JJ2I/mlizP53j+c2aeYIntB6ecQkeWIxcOKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902976;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=TBQICGyRYkz3E0utG5yAAGASo8EGwBmRN/3dobyjUK4=;
	b=21/3jc9VRn+YqY85sNkSgF20+n6RPIPtEI0yvYs74cLi+CC1wuUj1uRoAM+kvxtyQE5w
	 C+7KBVRP9AB/7WySBMZXfk8LuYo2sHmyVLA22ENP2qoWNiNzNiEZsVbGZzAbM9sLUP+gD
	 3Kpq7jMmbtZwZfPlc6cMuD3qpIe53Pi+q57arXeWpKfq3UEPTjIVnlY0g9Q/IPLsRIPND
	 XcRa+G8mA2g0FBZmKE4JtX6RC7EdAAD5YK8DAhB0txu6O5KyPK/AgLRPfzKl5FTDnd4F+
	 9Hh33e7XY8QKNFodD+nc/ztsHuA7dbDJ1e6TT1779pbJ5CZSv70Y7Hx/4+VyD01KlQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=r3KuzxFw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.32
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010032.outbound.protection.outlook.com [52.101.46.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A32BA606A31A;
	Thu, 10 Dec 2026 11:42:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A32BA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=r3KuzxFw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SPVIo14RNrZWkvjHBXiyF6cS3qTGAy1wHbNLddd8/kGgBqHLRgO7CrD3OBLsq9RFbxMAK2jnL5xyjUr+sGYF6yqDUappOji48liyzBihpI/MKIOY6pwHOqsutZFDGOyJtJFV2FQV7EcFCyc/I42vs9Z8D03bcFI6p6qAYk5pqnJMF1Hhfr7JXjE+AqeW8i6pyQ7hlt1WohLyBDbtDCVg6fV8WOb9S8xS/83lvv1o37OhCXk7Fzamo6GOqz0lwhWP78dmO+ztQaWsZqaLwhkfzASa9RWkGD/cSe3h1aDZQbqH2BiFWf8TnLvk8pziIrHA3bVgDNdIRtKR/EOrSoxVLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TBQICGyRYkz3E0utG5yAAGASo8EGwBmRN/3dobyjUK4=;
 b=pkvptAxLvPiIQj9oUX3rk8VJmw5vve7mfSv9js47rdgVbte4XUvKn7OyMAvXR7BAOQaMpDWgvzEuckHseVrMY68uuFtnVMzD42BF5K9E//+fJpZCH1Hzk93PifNiyHiSQe/x94DrQHB2rzEk+K9XyOUyLnYKPV3zshWUeoo8Rj9aCzrg/pmE22Ouo3/Tg165znulclZ5vpOnHcklfXRLnCxIr9/3cBI3trq6OpxjsyRVA/vu+G+JRQ2B9ACrcOje60F3qq8/KoaT9fgI6izYZWnZyu3Mkk7DRvFbOadfybZDLAEerO5oVA8S2BzoziB6wUEoxnGCC4BY/lYgVs/QuA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TBQICGyRYkz3E0utG5yAAGASo8EGwBmRN/3dobyjUK4=;
 b=r3KuzxFwocu42fdZBW8/E96KsN01keJmBHY1+nQSVLAzJ2MB4hT6acsFNGsmZ+TH/ClGi/cYKTN2+qimQEKr37yKP4qhenO2PjKUlCGGX8XN5f3v6kVhpr0Ul3NrFumPTZlp4wbSIl49pVchO5Vpct0hyPZ4L5H3WLmKBWJSNf9ZmPcK/Qwm0dkI3o/bcFiNgtj4Qw6DWXP+Rmvs9X6dc0IeBdUOyKSkzhNick2MJom+3t6Z6Qsd0ogXtgnwmNEQOtnTUYWPYPqVB8hGbbDfRr2IgGielgjAc3MYTkY0iJbdAXdta8mQycLxCMBxZQOxrSTTf+7m4CkGvtThJKwoEA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by DS7PR12MB5717.namprd12.prod.outlook.com (2603:10b6:8:70::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 11:42:48 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 11:42:48 +0000
From: Ido Schimmel <idosch@nvidia.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	willemb@google.com,
	dsahern@kernel.org,
	horms@kernel.org,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	Ido Schimmel <idosch@nvidia.com>
Subject: [PATCH net-next 0/2] selftests: fib_nexthops: Reduce run time to under a minute
Date: Thu, 10 Dec 2026 13:42:17 +0200
Message-ID: <20261210114219.2103883-1-idosch@nvidia.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TL2P290CA0022.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:3::6)
 To LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|DS7PR12MB5717:EE_
X-MS-Office365-Filtering-Correlation-Id: 895d914a-6642-425d-de07-08df56b2b705
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|7416014|1800799024|376014|11063799006|6133799003|18002099003|10067099003|56012099006|261026140227099003|261102123227099003|261009223027099003|261021121427099003|261026121527099003|261022075727099003|261021123027099003|261022105027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	TzBgCC+xzeS8IuqvmEJthKnzCB9RS3sJPrsu6B284b8LGxxywZjuENiNildjhkUbhdrootlNhU6XHZMm8uMVL+87KvAZ0m+vDjPw0q9zMFbdQa06oXUMpCkZkdUEArKRKw1tinGxIoQCnXoRb/kJKOD+layVJxJXIbIU7XaaieAdp3tL3kKampvGRYiuj+/58vqQeps8NQmxhV8BtQH0liu+4Zdm8KJRJMRmzdIwLvoAjFV2FPt0F2HQY01lshUvplulqugLpmfFrDFkRaPuamwHtlkeOFJ2PW5HRvrcrXdEwDus0AJL2xWiW3WJd6tcKQqz1jYYiBUF8w7qfUQ1tfkYhofdpdWzeDBYxeNnvBcPsaZrHPs6lrqq/TZAwB3XE821Wz1A0yPNf7RYu9AI1r27JgUESuHHJxqgAX+gAKN9/5tX+ZU1Q49omFiXHHtxv/01l9o69a0yh8Okv7LhhhMxDXYQ5PTNKXiQrDXzocDvqaBuC9rpjcNZnhJ/REe8o08Zox9kxjyX3dnrc173d/xGnGdVOV6TiQD9z78mL9kgVPjl2nXmT06JtsPO4U+OAiAQWu7ItWkCBKUrGcfGbQnU+ejumiuap5ow5lpCXAq5aC7GGJEvfllDeSlcFZa7AIRuk8c3Hmw6RLtkZRsBiTAFKbU7RoknblK4ZXVG/i0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(7416014)(1800799024)(376014)(11063799006)(6133799003)(18002099003)(10067099003)(56012099006)(261026140227099003)(261102123227099003)(261009223027099003)(261021121427099003)(261026121527099003)(261022075727099003)(261021123027099003)(261022105027099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?nAnuN++suVTKA4HxaU9wPRxuii0dtIri0d50TGEVuIEwAXUcpVBPIbC4tI97?=
 =?us-ascii?Q?uIUD7WwQR59k1F5fBZdU7/XJRNg55wDXe2XO4me0cTYrNbSfFVa3oCg6Kwtj?=
 =?us-ascii?Q?94HBJPuksf+38D1nIo9Dm4QygaYyrYeLYtAQHq9zFMkaIiOL9WmUS2TGmwr+?=
 =?us-ascii?Q?o6Q25VVbVlWtnjXPaKEJxUqME71YL2+3gyXRGM5FCI9xrndSw1+qWWqolAGe?=
 =?us-ascii?Q?OGK7UBKIr59r8cclI9AVTZiAw5GQsDQ4ehv3tXYIO4cblXNwpUNbwNAcPGPh?=
 =?us-ascii?Q?1/Hldc69wHKpxJVG1oxcpPxbfr66aogdh6iBEqNIscd02Kdy66/NMJnjpvxK?=
 =?us-ascii?Q?ahiPboo56IpfsSJYnU0Ode+UvtDn0K3Y+NExItb9IbHIePPisHkVOjR5t0Yz?=
 =?us-ascii?Q?YflsTDRHtqxpK7FTcJylSda7L8/FEwpoKUR1AfxdvVqWcJjHZVij4Pq8QIFK?=
 =?us-ascii?Q?A5643r/BcN+vN+2lNBLlAEa/JQu+9IP2gbcRRHbNYsfjVid0QZpDlVGT8h5I?=
 =?us-ascii?Q?ozViq6reKwxTiX9dUB0TO8NPbToxkrpRjKBGT8cQoj5YCw7wfNIOpbJfU8kF?=
 =?us-ascii?Q?hmggCysSWiZ9hKaabU1sM5Gl89zKtu0Puh1grB9BaKGq4PmnlqF4qF4qjTCn?=
 =?us-ascii?Q?+iMp8UXYplQQt9bASllOL9EOxdIGKbtnvTvgbfUn1dabZey8078Vz4Al3YLh?=
 =?us-ascii?Q?8PX6yG52AqGVozrWU+BGLmLGCjsYnvYCjNuidFuMz0J7EJeD4HHXbRsIlUso?=
 =?us-ascii?Q?TTNP6gHIHiXY6tND6EpDGL+iNukQRdnVXKjeNGqVdqBtYuvIAKCfpl3ADr/E?=
 =?us-ascii?Q?7BKFizBToHfaaDsxoSdfBjcpL3hAlOJZkGScj8EpJmHMReHddyTqOUoo/njd?=
 =?us-ascii?Q?wGE/B5TtPTbrd6ZUmieiyiysVyAhsYLCJOjthIgXX4HtPikT8FqwThgV4cQp?=
 =?us-ascii?Q?T/kDbnm6AYqnwjS5jvdULPNgdLCBy/0E3Y5SPRdVkw7nkZb1Vsuv+AdVkWMz?=
 =?us-ascii?Q?Pr6911XtJK5gsiAqEgksLhcw2ECDRkwJjpR0K3+3THvvwi5AFCW1PsNJ8NUQ?=
 =?us-ascii?Q?nj7pkKgayxKA9SokSs6cAmJQEC5ZZOUyd7V7zSKGXI2d50EDcLbXOXaarUpp?=
 =?us-ascii?Q?Ac2Blyzo0oUMePtXht3yz6lwJC8Mo9Q0UESdVn50LXqcUj7EkbwGePtmq8SZ?=
 =?us-ascii?Q?GMMROXHhup2rnpPQZ71C9HKya8SFUpnnNwECykKw3jI0uiHZXhqrnEuGLjN/?=
 =?us-ascii?Q?YZToN+/RanMvRjdlEqdMvmoCgSU1ISrGo8LhPAtGAf9RS7KJ9Rws23fBtj8o?=
 =?us-ascii?Q?pDnW9ZB/hHbNcpLSaorwyLjxTWi8KSK/DorxIXpL0nMNv/Xd8V/QqIlm0ndv?=
 =?us-ascii?Q?ddF6ZKI7kPd/3RY1qs6fENiIZX5npeVXjXViNBr8yj8J7HWlDF7PRnJzG8Gz?=
 =?us-ascii?Q?8+Bq2xAHLn9La3yQns44B19fk9eJs9bZ7ZFvrpWvlsFN5p35S/coCOf94JbD?=
 =?us-ascii?Q?olf87Eus5Ko+rnVwEJ3gn7sPD/SGxMYxchNq4l8W5TBr4+ebDX0aUkTddEWV?=
 =?us-ascii?Q?dBnD2wvxzBe7gLtPSHkEj1ZKjYM3VtFTakE47lkJhbmb1JVul0hx1btzCdZu?=
 =?us-ascii?Q?tMo7s8LwScyk4cz5HsLULvEv6QCVUKnLcehQ0bU7EzcvYyyiMVmfoqwXIBtQ?=
 =?us-ascii?Q?LAUtGfW0/Il+NTwzrRNzO5quL5ZLZ5IGj/iL3o9iAW6i1d0G?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 895d914a-6642-425d-de07-08df56b2b705
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 11:42:48.6178
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: n+ug2s6TsxDSUNXTrUb0RJxprN1aCJu04FYEu2G5JRyuhE2xEZ5onh8iFBXnYfwd88LVGocroeR9f8glEPgdqQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB5717

The selftest takes over 20 minutes to complete, mainly because of the
5 minute sleep in the four torture tests. It is therefore frustrating
to run as part of the development process and it also consumes valuable
time in the netdev CI.

Patch #1 reduces this sleep to 5 seconds while triggering the original
bugs these tests are meant to catch more reliably than before. This is
done by increasing the rate at which nexthop groups are replaced and
their members are deleted.

Patch #2 further reduces the run time by making sure that the VXLAN FDB
entry is aged out after the configured 1 second ageing time instead of
after 10 seconds.

With both patches:

 # time ./fib_nexthops.sh
 [...]
 Tests passed: 274
 Tests failed:   0
 Tests skipped:  0

 real	0m43.861s

Ido Schimmel (2):
  selftests: fib_nexthops: Reduce torture tests run time
  selftests: fib_nexthops: Reduce FDB ageing test run time

 tools/testing/selftests/net/fib_nexthops.sh | 124 ++++++++------------
 1 file changed, 46 insertions(+), 78 deletions(-)

-- 
2.56.1

