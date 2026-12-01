Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796148713;
	b=jZCqrl45dh5Ewu8wrvaa8POFW8zSma8ksuyh8zA94HFEIZozBNewGQYpaBZybf5Y14M8
	 vfDOeM6pM7b5zvb4pPfi/OM1xc5gEgfm5P9SRA6xpGvMbOvExZLsUCtzSB+Okldfw9Li9
	 eOC+kSoeKH8iQibp09b8UxZWZnng3ylbJOiC2v3Dsis52hJBzx1nWao5hApN0IsAwSf+o
	 lyKnC58N7zUSULKXzHNq+9odaEcVf9XVIqR/fytBy0Q0jzSfUI1RbhoxF4relqppFTB7w
	 QXZVPYw6cupqwXx/+/zOIgLlG8xN/xsLqbwLVxXgiFVIOQ2uVmlLGbHjkRz6mnXQ+Pw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796148713;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:In-Reply-To:References:User-Agent:Date:
	 Message-ID:MIME-Version:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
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
	bh=Nd/K5TH9jYh0TX5PM5DgdDz+Ox7YVODvFcAHpKtPKfs=;
	b=dnd5ZNH9V5RF6NNmtuISM6wwfm1qW6Zm9odSHIJTQAyVi+hViEobAQsTcSEdyc5CWtTC
	 1MRCNAvmKsMfQds1NXhJvO5Tp4woEAGVQBrJelhVI25xjUbPAmdYS9ZLCh6VzbTPmOugx
	 RaM2PuvBv9mY124Y9/5sW2Rrxw9mqv5ADYrZTpYfwLJWwnd760Eh2/BVsU5N4CZyHttoi
	 NNpHFDzR9sbtuloyldWdz542qxhMizD1yuXJZdCi3E4O6um7+jYVsRmG5xbnywYJQLz9m
	 zM9rNqSndxIu8YzFaQtDNWHCG6Zq2z58mZL3YDgt8uBXaQHIlI8QqMJbiLilfJjnazQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=SYNABASv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.57
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011057.outbound.protection.outlook.com [52.101.52.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C7FC606A320;
	Tue,  1 Dec 2026 18:11:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C7FC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=SYNABASv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=daHD8Ct6QVRvoLP6n+43zEcGb14m5tTfqqxrti70bQRMI6BXAa8abHRg6G34KlGzMajkLyL5wtPEfiUuDE+xjuK2ZSwoFPe/yoydTJ7nQ4uDcBnjx+KqxiQTULwkUvRi60Sxz3BCQw5LIUo0Xu0WCK5/e4bXQ4m0kcDEQAZO8l2JOClM3fW/+KKCQO2WcTl+pYe4qpaHzgtpEZn11r0yOLWUxtoGiDyeGh5cx2aqyyavSxKeYHcvdzEwmEAZQBmpWHrazSrIdED7gmnvMgnmfWX5/q0sQm5n6gZqV2jv8W+NFRfVNqygMnBP8nwR+KIqrDGZo5Zh8J6AIlD+3fuqKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Nd/K5TH9jYh0TX5PM5DgdDz+Ox7YVODvFcAHpKtPKfs=;
 b=iNGPobYpyvpGfW3ZfV1N6tNyCHR4HCBcOIpldbQ7vI69NxWCZsz2p2SbCIxNZ7Va9GlMiV+XN4EdFRUqr+qPJcNZ1rUwSjPG78raeKFd0jIGu05GMp07KwaKtd7ybwuiwC1IziBMDxh0dVowtGYyyDNODeRViHTMRjOn8Zm2xiw/Gy8NrnJ9WLVYwxUSROXM7n3dOCgu3lpynlNPy9yZCFYUVTDrPjjcetq92lJI68E9OHP2krbFWBxk9eW9BOtGl49zs+h00nxmPEOcY585KoBynNfPhjWfzLckG5eZYdAJr8eF2ycmivCFX6Xu8DOkBWoSBDhFkyu08rH3ly9U2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Nd/K5TH9jYh0TX5PM5DgdDz+Ox7YVODvFcAHpKtPKfs=;
 b=SYNABASvD5ZQZg99MFfgo0+xDMIalyjIpnRHatbRXbU+2GONtZbfxrqI4Gr/Tzup8l5wNzjYu7rWNwJQ4ph2ZFGg5Ugep+iLaRRHEZpTAlZ13QN96m8QYO2dLmU3WpDNIHVafgFxMFkgVUjdk/7Kk1lF5F80h9GKaGjv5A/P6eY0CpNssl2ZWu44gEnXLHjP7dtalPGxBZgW+w8TnGi0qYjkqjy+sXZlfkJxWLu5HcKmhdrsS+xZJRvzZUn16tK3/9xLIo14fVJ3GigoFq8tZuYM2rGvBJ+50HyAZyw3b4UFdBenVVfbWEl37N74VJ1pPLw9ziD3C4kLcfWGO7fBFw==
Received: from DS1PR07CA0027.namprd07.prod.outlook.com (2603:10b6:8:44d::15)
 by MW6PR12MB9000.namprd12.prod.outlook.com (2603:10b6:303:24b::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 18:11:26 +0000
Received: from DM3PEPF000265BC.namprd04.prod.outlook.com
 (2603:10b6:8:44d:cafe::85) by DS1PR07CA0027.outlook.office365.com
 (2603:10b6:8:44d::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 18:11:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 DM3PEPF000265BC.mail.protection.outlook.com (10.167.23.249) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 18:11:26 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 10:10:57 -0800
Received: from tuxedo (10.126.230.37) by rnnvmail201.nvidia.com (10.129.68.8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 10:10:52 -0800
From: Petr Machata <petrm@nvidia.com>
To: <netdev-bot+sashiko@kernel.org>
CC: <petrm@nvidia.com>, <davem@davemloft.net>, <edumazet@kernel.org>,
	<kuba@kernel.org>, <pabeni@redhat.com>, <horms@kernel.org>,
	<netdev@vger.kernel.org>, <andrew+netdev@lunn.ch>, <razor@blackwall.org>,
	<bridge@lists.linux.dev>, <idosch@nvidia.com>, <aroulin@nvidia.com>,
	<mlxsw@nvidia.com>, <shuah@kernel.org>, <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH net-next v2 13/13] selftests: net: Add a test for port
 ID in FDB notifications
In-Reply-To: <179613063391.3146.12166861393519809084@kernel.org> (netdev-bot's
	message of "Tue, 01 Dec 2026 13:10:33 +0000")
References: <d31f15a3f8e54b84954afad7d57178086d1c9a49.1796041491.git.petrm@nvidia.com>
	<179613063391.3146.12166861393519809084@kernel.org>
User-Agent: mu4e 1.12.15; emacs 30.2
Date: Tue, 1 Dec 2026 19:10:43 +0100
Message-ID: <87jylsub18.fsf@pmachata.org>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265BC:EE_|MW6PR12MB9000:EE_
X-MS-Office365-Filtering-Correlation-Id: d9e47594-cfb1-4822-fc74-08df4fd683d7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|376014|7416014|23010399003|1800799024|82310400026|56012099006|11063799006|5023799004|10067099003|261021121427099003|261022105027099003|261102123227099003|261026140227099003|261028144727099003|261021123027099003|22082099003|18002099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	dkbClQfM108+ADtWLUFre0PpA8mXog/4fDsKCz84+FWwsVuUyOJ+BV5CliewMjBr3RF1vqbDi++bTQPxk/purizcuaG7OSohpprBUMHlb5SlsmBSWyI0YSKqfz+31qgTgkD6mMEkojE76uNmadZiXRbovvx6DzyX1q92JHVzct3wka6E1QRvKuOFgZoPmIAn1+rv26yMThdUbbU0N6+XePPd7Nhx2hYJlQBhnj9SoBLYAFF+UI9kjRWyYB/myUhqxlyr1zt9nr2wdOWLiLCxCBs3U4QTSafF2/pb5vmHQFyptXOQ3YvEtHqmCvrswYw+GBEFSk5uY0WtIGqaB8GN2xVd7+6OqqAgLDxNRisAFb9f8dNhcy83S+1q6vIWnt/6TEFOxp7LyOdDmM8jbpDxvR/j7iHtaw0qXEk1dpWQ6Gr0tqNSJuPk6SUT4AantOZcgHEMW7c+lJXjC5aokL794J83hSA0Y+emSMucy2Ka6Xjg8md0igAEnQOqj3gGgLDRDNmN5ySulapW0t3lgqok16Le1NRJ8qULUOjU7j7l1PwtYHmel6VJDZ/ZH5CYwkNTvAa+fdqZv6/k+MCz7MitcbnFCdlZXhONcZcxOOUARvz0qe6fFxkKVpDbP2MCxsxIqXTyoOz/t8GyLu4cAXh54svXQPK0DWmbFRXDe0wJ3KAQrA+OGqcm2PRtKxBjcGK5
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(376014)(7416014)(23010399003)(1800799024)(82310400026)(56012099006)(11063799006)(5023799004)(10067099003)(261021121427099003)(261022105027099003)(261102123227099003)(261026140227099003)(261028144727099003)(261021123027099003)(22082099003)(18002099003)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	RkLiFQL+FELMm5hYqDoiajw4T/e5XDfSqz529U2rsFYdqmIrIMmIwm3PHp4mzBEKyHSH6foxcHQatQnm6dO8Px5XKHU3ovH1kuh4MropS5pjDzhamj667P+/UFkvEbaeC3KEjL2hj2KVvpaE9wOqMz0YMMz3bFh1kkxF0w6V++F8KAjai4QLv7esBJXIZZV56A5vYbOj6phQK2KJ6g2TDQ2z9+6mG9tw87pAfjjV0PCtMaWpAFvvAo6+cciZzBQjCGucOUmwSEKW/Cul6AbUjVNFbWiph3excCBxp514N467nmrFXiVjygZh+LDlQ9WAWAcBeaMSXtcRevPhtZMdLBUjWEnQEvzb6CiRPGVdlBSM4nB5iGEhNTFG6OD8Q1c0zmNevqAgKnQLHGW7tLJk1evmEfHV06F05TH740nHUW5oILxfZqvchgGdhTxJzubk
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 18:11:26.2178
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d9e47594-cfb1-4822-fc74-08df4fd683d7
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DM3PEPF000265BC.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR12MB9000

netdev-bot+sashiko@kernel.org writes:

> Env creates three RtnlNeighFamily instances per test case (listener,
> a and b), and nothing ever closes their netlink sockets.
...
> Across the seven test cases that is up to 21 netlink sockets. Each one
> pins the namespace it was created in, even after NetNS has deleted
> that namespace.
...
> The raw AF_PACKET socket opened here is never closed.

Yeah, so this is valid, and I didn't see this citation from my Sashiko
runs.

That said, the test accumulates 7 NSs and a total of 22 sockets for
about a second. Not that big of a deal I would say. In the words of the
review bot:

> It is a minor thing for a single test

I have one more related patchset that I'm working on. I can fix this in
there if that's acceptable.
