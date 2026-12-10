Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796902991;
	b=3/jRmTrNqDpGp/CpAYr/4/p8cvADZ3T2oX9Zh3BENmy4g7ufEIUREmqHQIChRw7pG0Yy
	 1hOw+p51YncGI+dNSiUaKntolHD2zpYXQ9ckubGCFsQeoGm39gu0DNnnGBifyYNejcjbo
	 1sDoGvG8zKJICC8d1b1tcPfIORRQsmrHTXnQVT5ixrK4j0B16K2p5NxkyotC1CzXDl65T
	 oSD3F9i8oh9iZj0rljKdJ6ErK/TQ3WkBF5WoVJb5VuljRtRvlu1ovpvv0OnOc4cMq5RGK
	 8M8Hp213BBWOvAvervAJRScdsnNfH+SKE+iMGe/LFf5gWcLuRKanroJlGbsiYRMGROw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902991;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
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
	bh=rRM4Lv5Y/R8tQEZK68JJ9DiLsbaTLRcjPdS1MrEwCqk=;
	b=cQGJ5uyPTRfpGU5LKKvk9ODy/7IcD/UIxZ/HcFcUweM88AxkubyjUEbsNQLAzsqrozBw
	 DcDZZ76KrkYtYYB4c1OA7eGGbVgdesfEdfJqjOBbYHMcX9kbSAcZDK/VgNmDVdZB+c85i
	 GjZ6fcAebF4gVPLEozdnksoMG+x5B2b9e+h+bUSPI8CrkESNof+MShjod9IzsdIzw0Kjx
	 kF3bm/u/D7zdgCugwtBP4lq94OjzG+t8/MueU6tfRvJmArboHG6dNXfdO55rxUI61qDIo
	 EFrmQ4S/zGV2oNOadlK/jGefUM+aImtCuHlzcxgBjKaflbQXLBrdq6jy1B2i3UtPaug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=FE6Bds68;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.25
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010025.outbound.protection.outlook.com [52.101.46.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA5C6606A31A;
	Thu, 10 Dec 2026 11:43:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA5C6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=FE6Bds68
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fVo5a1mX27RcOpAkQjzOOyjWenZirT1Zl4uy/IE5bfjyZx5c+Qzf19fg3CfctJWt0RlNmgqonWfWofaQLvmi+lwT//s+d73xrTSejnfwgMsaFEFWKatrVfWDrx1d8yvjnbAbiOROjfot7i4rq3DUQMXvH9ZwU98ucnfsAk98J4pqYJnGxuBAoNBW6jQ7oYya+LWFp5mH4LZFiQYSO/AL8yDLqd4KFBER1JWaLHHvuXHNEkWaB4X4SxUs+h0y+8VQgyv9w4U1DyUwi5kGbgsBW+ea2jus4/lpy6NAVJqH06f0i60StklDas+AoEfuZi44M4dvCL8V47apMKNViA5qPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rRM4Lv5Y/R8tQEZK68JJ9DiLsbaTLRcjPdS1MrEwCqk=;
 b=bMj4wJa1qNnM+zd2sAGvw+/l5/BRR5y2v11j+vkDe6Wpl5MQ3Cr66MH7MmNlvxtFcwsKVtl/wvbqLP8L3qVI1C0e38Ohdyf3v9MEETGEsNNkGq+Yh4VeFTfVCZxhA08WbPVKy6clCioqNY9/H6jJHGI6cam2vy82aMd2xBOmNcCL2OLshQnyXEtWsXW6wQrNs66jwOm6GeF9LcSOfHttsIarXzSpAEJdZQ8QKuI567fMDI6Xovi65/+3AQFuewqqdU07RK1bIa+9JzwPhFbQO788Q7pIXt7tC5+3Vmg2vu+DBBstn2ZzY2niPeXU7/w0jbJJCCmMyuE+d3P6etEp+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rRM4Lv5Y/R8tQEZK68JJ9DiLsbaTLRcjPdS1MrEwCqk=;
 b=FE6Bds68l09klhezNzDm4IsAtgNQjja+v5DN2+RmgPcl4AxNBrA7xQHBYDJiXL/joWGdB8A1sD3vszt7gBKT2CwbYBq9T4PVKuyHDQ7+CdO6caxTBPLnz2RBe+X3FQ2NFXKpjNBlbp/MDV415kerhFUHmKbNKuoqAzCE5aFcdZB9y4dvMW3TZEEJ/m2abjPS7w4jrSeKBvDXjSjuYLFb19EsEj2Zbu4H2N+lk/zbOjmWkDS4oVnbtKj8tYLGcNJpGFRG32+7zqaa0GcgUBK+kJTHGfUUW/Yo1bf1KLgg7+7L9110MTHdPAJaT+ThIIdJ1OKht7WLx7J1DYiwTTBaAw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by DS7PR12MB5717.namprd12.prod.outlook.com (2603:10b6:8:70::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 11:43:07 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 11:43:07 +0000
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
Subject: [PATCH net-next 2/2] selftests: fib_nexthops: Reduce FDB ageing test run time
Date: Thu, 10 Dec 2026 13:42:19 +0200
Message-ID: <20261210114219.2103883-3-idosch@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210114219.2103883-1-idosch@nvidia.com>
References: <20261210114219.2103883-1-idosch@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TLZP290CA0009.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::18) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|DS7PR12MB5717:EE_
X-MS-Office365-Filtering-Correlation-Id: 8f95525f-8a78-4af1-e605-08df56b2c1eb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|7416014|1800799024|376014|11063799006|6133799003|22082099003|18002099003|3023799007|10067099003|56012099006|261026140227099003|261102123227099003|261009223027099003|261021121427099003|261026121527099003|261022075727099003|261021123027099003|261022105027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	V5SU+0LbcTRLQXozIWvexvi5fzzVpBZKeEjs7Daizd1Kb/v/snqQUxVorjp8goqQrVg6omxSjst+WnGNhzcQsDlymgzrVKTAcrpmVOOBLDfaNCInS2/WHk0QgcnGj42xAiXnmcDhOxI2GlYC7wtgI4tpPjyH9kWWlZUNBteriY5kkYSp9mVcHZK9KZFa0ikxFEfhVggE+cuKV/HdLfqvjljNoUD/5bwlQH9b0DAzKAIY+SBjfAIo+tJSb1pwF50dlZf+ViW/4jPLvdhZjWQhswM+5BrLwZLNlNRJzNySCYCQDX2X+9ERWdmnbRhkWMf2HY3oIj6Xbke7LK2gYVb+481uw9s4baF0Lq7ewROmqG0YD8kDXMDz6FY/q4YVK9REYbKwHkenTNw7ji1m2sFySy/WWnDHJlzAIs4n2rFq+L62kCdP8fO1JOhrW1F/a4z5hT7wiF34W0csN8/Owr+CchDAfSFHOZfI9kNsqE5BXg5lB266KupKlMZZlF03UXGX2NHflLIhY153qIca55s/+OCzfJTSVFMWfrrTNIK/QUpTOUcW2p8DhZ5a+TgngIVwIo2tFDtiAv/ZG8VXT8GO7R5Dnk5T0aXEhUJuV2roW1yy064M3XjxgYeQdEQEavHQmwmJkSn6hMta3sw0dfysqy6pjMywcIyx6j/GGKvzyWA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(7416014)(1800799024)(376014)(11063799006)(6133799003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261026140227099003)(261102123227099003)(261009223027099003)(261021121427099003)(261026121527099003)(261022075727099003)(261021123027099003)(261022105027099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?3LqEk1AJHONmgNeBqIx9osSeg5YfkCTZ6dgxwZIJs2/z/IejzWnX6BTrmtww?=
 =?us-ascii?Q?clspaz7Yl5flW4P8KENSNbqy9wY6/7Wnt/QR0cTuC7/7FbcKh6l/3viedKm8?=
 =?us-ascii?Q?vGB5JBhkkw1NiIiz05UlmDQp0Kce3oJ+HUZR5adebkWz7u4Xv4OHSMmFGzP8?=
 =?us-ascii?Q?M0cC5QSynwjVIJlL7O80rgLAaF06SpFKsgj5TwBh0JTTi8EHZ5FSBESfaIXG?=
 =?us-ascii?Q?l4i5Tz1F/uPLg7K/2yq6p3NumRwoCzIagk3RRwMeGcOhCOTkEv4ufzWPtsLA?=
 =?us-ascii?Q?e+bGIOOq9KVkPEHgWj3tTY4KAPOOTQq2D3OkvIza9DrCpqJn8il4fug84jer?=
 =?us-ascii?Q?rloNk+otKpDO4chrVXmOTLEIdIciKkMN9NZyXrV9101wIELjgNdwsi72qoCU?=
 =?us-ascii?Q?q8GlKfAD/gN3UuiVlIXRHDMNcySZdliGXohlzlxdmcPSCh94W+tzP6ihkaBf?=
 =?us-ascii?Q?laL30SMpFMeCrOhjykfzs1TBnJpG6KB/oVPxkoaB8pInzM8cJNAVVNRAPOwM?=
 =?us-ascii?Q?BNCFNKWZZYStqch6PZR/VQ4B1ehMaO51UpX2YNUHyS96ye6pkU4EsQQqzm4Z?=
 =?us-ascii?Q?3HrRq8OTAErN3m/pMpDq2GefS5hiYFkMhTdSDrfpWIfCf5LXfT7eLrDvfUgC?=
 =?us-ascii?Q?A8lLFV8EdWFt12LfogF5NY0GmZRecBkFxOVqNFcTDdrIRTTeAMkYCsKodete?=
 =?us-ascii?Q?jWhp8bvhacHCE1dl1ahtyetn23IZE5tXxlkMicvz30fm+YbTCmiCZFNXtLOm?=
 =?us-ascii?Q?Xa+Sv/SzjcGzK9BjzHCcdWYcc/bKt1XG3q8Mm733YghmVu1rGw/WHHxSYNMt?=
 =?us-ascii?Q?LcZPKnm+hStsL18/67cestZtDy5DKO0szUPWRE9Ym8kWYy11cP2u32/s98Zu?=
 =?us-ascii?Q?ouJ8uaoyXM9b0SN4d+97ntAKB9bbM5T9NOE6Db+qmySGiPtOZFvrklcpPtsU?=
 =?us-ascii?Q?/ksoBTf1KY1I3MBrgdwU0cPLwKw40/7CjYGHw4BwlOoeu6EHlosQVPjoUztS?=
 =?us-ascii?Q?RT4Wj+nG5WdN7gtu+kZIoYTvfFS+0JFZIb9rPJi3e1xVu+5IwSwej2fMBDA6?=
 =?us-ascii?Q?B9Df9NuuDL6YUH9Ogc7RkV3fr8lw2FRCvil2IvQnemb06Vuhg/wX25CUGoqR?=
 =?us-ascii?Q?ZTCK7kHaI/6nwCAE1/453YJraSLJvhYOYWlQ/bgy5xEcTvlfw8jQoVjSDvrH?=
 =?us-ascii?Q?+tuVOqls3CIm/dOYlVGa9iiSzw0F5tzgUG2JVHhm/Yl8tSIiK2qSmDcSK0Ms?=
 =?us-ascii?Q?gKrSx3bczGe8DTnCZ0wq7zuRNPKU+m6w0OyfX6qx1YZwj2KuRQ/+SqAHxY/9?=
 =?us-ascii?Q?wSutPyq3VH6wZ2gWOh9BbT0m6bl6wkxmTHetMs0/g9mk2CdK48PY4Py+cPfI?=
 =?us-ascii?Q?Xt79+5A3uDBfSemZWAsozDtjrHOKG4kbhlHZVMrFbhsWgs9JPBOkWxTihfCB?=
 =?us-ascii?Q?mEl4hOdrqoaIjKYofjSacTY1/a6Ss87ODDnj4W20hrVr59/GkGu8QdrUFhT5?=
 =?us-ascii?Q?bLj1oTbsfegWowRCi5L9b2+AtT7iBYlRooe1dBrciOF67V4sXIkdc8ILb6t6?=
 =?us-ascii?Q?q3IC3/fyvF8k+cfgmlbN2b19Qh2EpUvhAQNmqONjxiQ9GwnUsOXcsB/2qLDX?=
 =?us-ascii?Q?xP71H14UQ3l9ClP8OgUWkZs1jQ6hWzeaLOt/N7bJY4Gklw2fXw/FWv8QUxlg?=
 =?us-ascii?Q?eghB/h9inhYwf35IGpvLtHhlKP7+HyjHGZ4efJlEG5lqzJf5?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8f95525f-8a78-4af1-e605-08df56b2c1eb
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 11:43:06.9839
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: scWRpj/AiFEvmbJSSPFck0H1VY0EX08nnAL8wB0x40WZTwdUIDZnMRxc3yaBv0PZrFPXu8tZCOa3HpaL6j40eg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB5717

The FDB ageing test cases bring the VXLAN device up and set its ageing
time to 1 second using a single command. The ageing time is changed
before the device is opened, so the ageing timer is only armed by
vxlan_open() with a 10 seconds interval and each test case waits about
10 seconds for the FDB entry to age out.

Instead, set the ageing time after bringing the device up and adding the
FDB entry. vxlan_changelink() then runs the ageing timer immediately and
the timer is rearmed according to the expiration time of the FDB entry.

This reduces the run time of the two test cases from 21.5 seconds to 3.5
seconds. Verified that they still fail with commit 7308ef8b4a67 ("vxlan:
Stop rejecting dynamic FDB entries with a nexthop ID") reverted.

Signed-off-by: Ido Schimmel <idosch@nvidia.com>
---

Notes:
    Sashiko:
    
    [Severity: Low]
    vxlan_changelink() runs the ageing timer before publishing the new
    configuration, so vxlan_cleanup() can see the old ageing time and rearm
    the timer for 10 seconds, losing the speedup.
    
    Answer:
    
    Pre-existing and theoretically possible, but vxlan_cleanup() would need
    to run in the few instructions between mod_timer() and
    vxlan_config_apply(). I didn't hit it and the test would still pass,
    just in about 10 seconds. If needed, it can be fixed separately by
    moving the mod_timer() call after vxlan_config_apply().

 tools/testing/selftests/net/fib_nexthops.sh | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/net/fib_nexthops.sh b/tools/testing/selftests/net/fib_nexthops.sh
index eddffddeaf45..e042d6b935d4 100755
--- a/tools/testing/selftests/net/fib_nexthops.sh
+++ b/tools/testing/selftests/net/fib_nexthops.sh
@@ -551,8 +551,9 @@ ipv6_fdb_grp_fcnal()
 	run_cmd "$BRIDGE fdb add 02:02:00:00:00:17 dev vx10 nhid 102 self dynamic extern_learn"
 	log_test $? 0 "Fdb mac add with nexthop group and extern_learn"
 
-	run_cmd "$IP link set dev vx10 up type vxlan ageing 1"
+	run_cmd "$IP link set dev vx10 up"
 	run_cmd "$BRIDGE fdb add 02:02:00:00:00:18 dev vx10 dst 2001:db8:91::11 self dynamic"
+	run_cmd "$IP link set dev vx10 type vxlan ageing 1"
 	slowwait 20 fdb_entry_aged 02:02:00:00:00:18 vx10
 	log_test $? 0 "Fdb mac without nexthop group aged out"
 
@@ -705,8 +706,9 @@ ipv4_fdb_grp_fcnal()
 	run_cmd "$BRIDGE fdb add 02:02:00:00:00:17 dev vx10 nhid 102 self dynamic extern_learn"
 	log_test $? 0 "Fdb mac add with nexthop group and extern_learn"
 
-	run_cmd "$IP link set dev vx10 up type vxlan ageing 1"
+	run_cmd "$IP link set dev vx10 up"
 	run_cmd "$BRIDGE fdb add 02:02:00:00:00:18 dev vx10 dst 10.0.0.3 self dynamic"
+	run_cmd "$IP link set dev vx10 type vxlan ageing 1"
 	slowwait 20 fdb_entry_aged 02:02:00:00:00:18 vx10
 	log_test $? 0 "Fdb mac without nexthop group aged out"
 
-- 
2.56.1

