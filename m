Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798541099;
	b=3koUc77uoW/wi4LuLBkJby0JXchH+GcARPp30McZsEUDi0l8AsnIGc6cFET1XZUMDKDP
	 DPKRDJQjOy2lasOaG2+0B25fgmf0c7EvN8Qkl9NoA272v9lOC+983tHIzmEPYGDeWXwVL
	 28ZCBInUJ6AoYg7LW9SpHjYqhOxz6aBkFeGjjj3CEq0nKG/9ujhV5eLPrlEMQ4G9uGEk8
	 JRBIHiFuuoC/SStWpuLffT3s7gnUQ5cTXukaDb7A4BjlY0ZBcFez4vyXA1CLdkW299fjA
	 05iTRAVcd7MRu+E/lb4dODv0oxfdSCagEb4rJqRd7E8Ov3j9KoEb/hvJDqf0mDq+88g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798541099;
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
	bh=VdyunuhGGMXWDUF++PDkqsd67QvDLiT4IEkMhpsE7v8=;
	b=Acih8VdUPAtP71LwOwykg+a3UaY+1nKtPp/0hwXhKhQ/FU4PPZfETBAhZ7Tc6xkPyZxL
	 2ft5ymYyTEowPCu3O7mwYsmAkGxUj65yobmpKpHmQMmYepao+aI3Y1ZVKePeVDVCRgP/X
	 cI1bJ4uffoUc3GtJYjjGRk/fBXVa5gDaPXZgxiABBJdck3B4HbvgR7A+1lumC6NPK1W1J
	 PrD484zREonOz9EgWeItBZTluF7qdjTMMA5psms+eyRTLLGKn0F1hGuSs82pK0WvaqPtB
	 X9oo5qj/VuD+9g4pnC+SMR6+N/p8dxXQeN25S6sa7LN6v9wRURRi5+CeVFQCEzzQsMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=joGNqGhZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.10
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010010.outbound.protection.outlook.com [52.101.85.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29ED6606A31F;
	Tue, 29 Dec 2026 10:44:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29ED6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=joGNqGhZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FeF2Ydumeds9RlvfuCA14LOHHErtdghKLr3gGRvmZJU/rLYSTtRuwKC9hp3J0LdItS0r5O8MtlrOxQsTrsNMK97tU0rDhQ0lRPZWG1ksPz2ULGWpgrCrOH0fQVr4tNY08bHZqZVsmSil2NVkv1JDjqfLPHwgL471wa5A+Y690wBZQ/NcKfCLwZCsan8IliO5N+uT5tT5D60p89BD40DleBYkNk7MycT1E8PV+qL5YQ6FbEhiCyGoEKDsntfQyybcPBTuJVEmiQYv+3q61ain1R+4uGjcl6cr5ZV2YhSqh39D1q3IJ0jJGjDSIBoCp0eBarf1m9WSNsZsiZ0zgEpb9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VdyunuhGGMXWDUF++PDkqsd67QvDLiT4IEkMhpsE7v8=;
 b=qcj9BUBPGCBkEniydPwKjn5g+GneKHwdYnsRShVNpB7rU9HFQklRdLWx60iruGY30v5bU4xiM4xOrhQd5qcw3zzn53vqAjMh8zfrFevUbxP3+9klqffYJzhZrKSWuJln2eRRG4O15vHrTUykyeKVftHXoq1NlPbOFjPEpq/5xJQDr2KYroXBQexNEXqRgFfg4svrjzNPK2fLmpg1+bwpxRVr8XSgHX939500ZbbmwygEs7GHmZ2Loy68YPo3SlQZoeBSlM/x4yBXRpLkfv4dZycNFmLqItl9dmrKLLBSo2nmUm6PKaHBacJ2oOG9CiOQmeC/PfuaSlhdl0lsRTZ48w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VdyunuhGGMXWDUF++PDkqsd67QvDLiT4IEkMhpsE7v8=;
 b=joGNqGhZnb63Ctr5PvZA2GrQYIVJBfxFcZIZqX/snLCDpGnQMFEg1T2cLp8XZaKLghr7WQBg9XtDQNTWbgwlHE6B/qTd/6XCv6JriDV1jKg5YilQ9Fr4QcYNP3mYUVW4A0PH0s+R9t4GS60s6q8TrOednpNskLla5mneueB3k/ACDyICcTJbCtyuypoQB8RmiVjUkjMjpu5YWRRyTfKHYUc9ndTBTBQFkI1vONDXlHv72Bi4Ve/X/UYWNEC2GVxuVjlLOfnIJA2H8R7o/aVgpJfQnGbqjuNx1SIn6yqzGMbKSUW0+aPZSlxa3pyp0rxEWzpjOtLFgDzFy2vkdwxZ9Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by IA4PR12MB461082.namprd12.prod.outlook.com (2603:10b6:207:10f::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Tue, 29 Dec
 2026 10:44:56 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 10:44:56 +0000
From: Ido Schimmel <idosch@nvidia.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	willemb@google.com,
	horms@kernel.org,
	dsahern@kernel.org,
	petrm@nvidia.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	dev.kurt@vandijck-laurijssen.be,
	Ido Schimmel <idosch@nvidia.com>
Subject: [PATCH net] selftests: rtnetlink: Fix address proto test with new iproute2
Date: Tue, 29 Dec 2026 12:44:03 +0200
Message-ID: <20261229104403.734220-1-idosch@nvidia.com>
X-Mailer: git-send-email 2.98.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TL2P290CA0019.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::14) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|IA4PR12MB461082:EE_
X-MS-Office365-Filtering-Correlation-Id: 8b6ae382-07c8-4fe5-3623-08df6598c6fa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|261223233116899003|1800799024|23010399003|366016|11063799006|56012099006|6133799003|3023799007|18002099003|261028144727099003|261022075727099003|261022105027099003|261026121527099003|261026140227099003|261021123027099003|261102123227099003|261009223027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	YDEMwuP8p3ugE+Rk6rLwn5MpszziR36iD3/6AOcf99iwGS527tEmXvv+lOCpwVeMJYDw3olaNJaekydlTnRXQg3zLuIz9V0eZDkCVSil6oNwmmUiMwV9A7vr4F0p5F38gFRUVyE6ayPyAgdwz435MD6v5mAhExKGQeV4u7rBikSyiOLKCsXXwKPqSkRG/RzlEXogvcqT0taO7RGRawUWYDxMdqRlQXWE6LlPrordet+WcCP4qtJiIpIUKKII0lyrZdCv425dSsnnyyyDWE5T4xKyohS9igrpRREEDLXLOhorVuRTWuTGcRzvq5jYNNQ5GEADZZy4MAaQZWfLBz5cY1/RrI2be1ZL9ImaukcMtcrNjxo21IQdFk6Lyo1c2g2mKZvCsjanxt+QSpdInw8IVsgqlw+gbJm9EQTwdSK4Zw8Gn9za/ckNFV9z3JBvlY4AY93sfEYeXvSuOtT4OK3GnIUkWQAWzYstRUQdqvZ6S/oIKNqiWEBz8pyXplk4wbkCz3xM3mADitdjcDj2U4lCzWmlBb6jgWy6Hvvn4VCcoYIGxqeZOaolZnO0bEgWeDBCdXHYAt96owPeWQ39ceBqubztmOBP8I5ElNVoxGYd6fX4+D9OSG/r98m7pelB9eGoLmNKrGD6YfxjrdhoFNc64fZywgoomIDhnpwUFiDILHw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(261223233116899003)(1800799024)(23010399003)(366016)(11063799006)(56012099006)(6133799003)(3023799007)(18002099003)(261028144727099003)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021123027099003)(261102123227099003)(261009223027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?4CMvMIlCfoVR3BWqaasN3nvHrtiK2LMmwlNkO6AngHlnfgtM9iYs6TB23lDj?=
 =?us-ascii?Q?rdFeptrsvLGqwRPVwEOBH4A6VPXlXkq/rFDRFT68eNbn8+Xd3YDGXQesu1A4?=
 =?us-ascii?Q?TL4lbh8Dne+VyrZBfYlFqGQ3Wf3TWtHu1aWM6iesb1DXN2Q/KRGS3/kvyMvw?=
 =?us-ascii?Q?Sxe4Ngb1pFi0LWvcRp4dnsY+uyDlo04JOCgMwQN3PMBh/UEa3YZmwAohI5WQ?=
 =?us-ascii?Q?y/a6a0bn1IcpgCrNY0vMcNi0WlQuCykDJtqviKdIvfwz+2p5NWbQnxMw82of?=
 =?us-ascii?Q?WhnoR8vIez0OFBJANJSXcG6vTha5LbTptTe3+9DG1wp+MQ+KZHKwY1bMMsf4?=
 =?us-ascii?Q?i/sxYEH2E7qk3+QiMukuY6ufLVmEzE5vz/L0MSZzL8NUkyRGeg9FcD2gtwWy?=
 =?us-ascii?Q?4+Hwk30nYc1umlr3ZJ6dz7/oqhlpoqeB57pvtL5Hy6yKGCpdnvFyJpxDmfqJ?=
 =?us-ascii?Q?Ex/VxxKUH8gmUGFuFMIRAx6AApy/flkGPBtx1lChLNQEhdBLa92A7i2yJZO9?=
 =?us-ascii?Q?fOftyP7t96shoxJNoSg9soDFm6jguQiGabh75sePXWGkz9xVuOH8yt7sqyqm?=
 =?us-ascii?Q?c3Zu6HtYwLc3vNjajMaMnkVhu8gxoq8ZMeSDaw4M8VhaEXBZ4KPHrIqIORvC?=
 =?us-ascii?Q?SrxCDfd9PEyOFnIDH0hNGYwZN7l7jeoAqMhufucGvUrC02vYLaWiFdL6W6kN?=
 =?us-ascii?Q?5zjCt1qeS7xoRTM6u5SsRWqoWqYzYbuwDqE5dKjoZYeDha+XMxu7qK84VSeI?=
 =?us-ascii?Q?lU1oL8AsJBt3h5DHIrEiNe+x7t7ZMwH4P0PdcAJSaEO04YP+ah1Nij/8RQZT?=
 =?us-ascii?Q?XRzn+UMvIKCmgJkplIZ9t5feWbqLO/NmvfGZIZDNj0VV8um9fHLKhLS9KyHs?=
 =?us-ascii?Q?9f1GJu9cAb2AYl90J/fW82ji8vG6ErrifhkjzjP6ETeSy0baCCSoUVajZpof?=
 =?us-ascii?Q?ztI3ukkCX2Z4EWEtGniiLXAWH8K5jNrBlDvMv0o2fxtx+tu4VvcJ9yuLAziJ?=
 =?us-ascii?Q?E/NYNBaCJA8ByPb5faK2YV2Mci8TNSw/X73GZkuXbQn3WRjk+R3h1yzqgrqS?=
 =?us-ascii?Q?bnt2MOLQpCw2JJrpOTJdiDGpQdY54fFAZceReSHuEiBFOQz2sqNmdTst2QEc?=
 =?us-ascii?Q?WjqPjtUxiDDvp8h/UxsRHulQsmcoyX2C6n3cPxkKJos6jkgRMegleItEnzQY?=
 =?us-ascii?Q?YxBxBWjN1j7Wsmu3Q7lUgVlQSjf7cgIHWysbgAjsavdxMvJsBBLNuOs+6di3?=
 =?us-ascii?Q?1obizxSjm76MV1d2RSZ1apWePEsHd1P1kq0WaOvkXhe+KCMPZeeEut3WOgXj?=
 =?us-ascii?Q?GXNyh1EXtqcgSnm1B3a1Gq738/IFTzZozurrIg52QwFAoOpKfrZnl9o6Nnwg?=
 =?us-ascii?Q?9l/zh9L7klsFb0g/vSCjILz/qtM9Ce6G0fXMYzO6XiJbg0wK1qqMRKBB/G3D?=
 =?us-ascii?Q?V3t7sV5HqxMvOjxMfy5NAsEBr/UiEkqFlXuKlYetSYS6kJnExmQWy+Z0qEDH?=
 =?us-ascii?Q?6lWeYUTDQe5dNLUrpErAFp5qflAh1MZhzl/zdYCriwdgyEm90o/z+LFNSlKH?=
 =?us-ascii?Q?+O5u7i6yEqmnajR6bvF3yI9HQv1sZqdZUZ9zY6K6LGNBm0wofmJtdfYEDaiY?=
 =?us-ascii?Q?zyjPAhUidLcS0EZ/hdzTNeum5pbYVxwb0m0DRc4EceOw2z5skKllsW569atu?=
 =?us-ascii?Q?YA22j83SMSheSmtpJL35LdVGHXgBgM5/2oJAvO2d49ts27aQ?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8b6ae382-07c8-4fe5-3623-08df6598c6fa
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 10:44:55.8622
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9Q+AoAS4TQHHWpwepl9cNnm+jL3ZNWER/I/D/vLCL3Kbvi2wrQHuUzDbgcYoCZEfLHbAFoHZ2ASavnkI2DnksQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR12MB461082

The test counts the addresses that are returned when filtering by
protocol. The expected values rely on iproute2 always returning
addresses without a protocol, regardless of the requested protocol.

This is no longer the case since iproute2 commit 1df57655998f ("ip
address: proto filters rejects items without proto"), resulting in test
failures.

Fix by adding the address without a protocol only after filtering by the
protocols of the other addresses. This way the result does not depend on
the iproute2 version. Delete the addresses in reverse order, so that
deleting the primary address does not delete the secondary ones.

Before:

 # ./rtnetlink.sh -t kci_test_address_proto
 FAIL: address proto IPv4
 FAIL: address proto IPv6

After:

 # ./rtnetlink.sh -t kci_test_address_proto
 PASS: address proto IPv4
 PASS: address proto IPv6

Fixes: 6a414fd77f61 ("selftests: rtnetlink: Add an address proto test")
Signed-off-by: Ido Schimmel <idosch@nvidia.com>
---
 tools/testing/selftests/net/rtnetlink.sh | 28 ++++++++++++------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/tools/testing/selftests/net/rtnetlink.sh b/tools/testing/selftests/net/rtnetlink.sh
index 4843d474538f..a377b8137d6e 100755
--- a/tools/testing/selftests/net/rtnetlink.sh
+++ b/tools/testing/selftests/net/rtnetlink.sh
@@ -1396,12 +1396,6 @@ do_test_address_proto()
 		return $ksft_skip
 	fi
 
-	ip address add dev "$devdummy" "$addr3"
-	check_err $?
-	proto=$(address_get_proto "$addr3")
-	[[ "$proto" == null ]]
-	check_err $?
-
 	ip address add dev "$devdummy" "$addr2" proto 0x99
 	check_err $?
 	proto=$(address_get_proto "$addr2")
@@ -1420,29 +1414,35 @@ do_test_address_proto()
 	[[ "$proto" == 0x11 ]]
 	check_err $?
 
-	count=$(address_count)
+	count=$(address_count proto 0x11)
 	check_err $?
-	(( count >= 3 )) # $addr, $addr2 and $addr3 plus any kernel addresses
+	(( count == 1 )) # just $addr
 	check_err $?
 
-	count=$(address_count proto 0)
+	count=$(address_count proto 0xab)
 	check_err $?
-	(( count == 1 )) # just $addr3
+	(( count == 0 ))
 	check_err $?
 
-	count=$(address_count proto 0x11)
+	ip address add dev "$devdummy" "$addr3"
 	check_err $?
-	(( count == 2 )) # $addr and $addr3
+	proto=$(address_get_proto "$addr3")
+	[[ "$proto" == null ]]
 	check_err $?
 
-	count=$(address_count proto 0xab)
+	count=$(address_count)
+	check_err $?
+	(( count >= 3 )) # $addr, $addr2 and $addr3 plus any kernel addresses
+	check_err $?
+
+	count=$(address_count proto 0)
 	check_err $?
 	(( count == 1 )) # just $addr3
 	check_err $?
 
+	ip address del dev "$devdummy" "$addr3"
 	ip address del dev "$devdummy" "$addr"
 	ip address del dev "$devdummy" "$addr2"
-	ip address del dev "$devdummy" "$addr3"
 
 	if [ $ret -ne 0 ]; then
 		end_test "FAIL: address proto $what"
-- 
2.98.0

