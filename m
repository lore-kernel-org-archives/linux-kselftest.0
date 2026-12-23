Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997205;
	b=hqxU75mmEwituIBW20tQTIeCCqOuGXREHIJgc7phCDtsuZiZhj3sDlujGaJfogT9a48Y
	 SV3xSRPejzE26dJAloOe8eyh++56nkrXEODaDE7QPyoKaNO59RsBCWgWUsUKl/VRuehnU
	 6+qK2uDqMFCtF/umQSzCpp7WLJ/eDWRZp05coLIjzJB/YsmP/4LGNTzIyQRcg845VRoBV
	 ubFkFuLoxxjOFFCiOKB291ePbHR7kXhN/EkmNUAXym3d0LB+e3RSNQ1PyeSgzBj5RFWX6
	 JXgGy9jLtnGcFS/vyykSaaszqEt99vWV49s/Wpeylyv0dUDlf3mAVDX1DLMgc8VIXqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9rI/wdEimpTgmd7Hy7GVZjjoIc3ThDTgrrWWadIyaC4=;
	b=BAj0XF2BqCweFR4jt7yFiUNjCn7ekWBIG0cAsbO8wMYebqLKumYRZnBF7lk84nQS5j4d
	 guFLTLi0heYJrsZFinv3gAbR/LVjWlGRbYCAn0w9xa+FsJ0cXXERV1+R9Cb8q2RCU8TjD
	 RcpdU9ulMNhBVwHGuBT39rnnt8YER9I2k03zcZY/PeSyLRrJ7pJh/cMSs9klgAHhlgfpF
	 QL9mEvxQu+A8HHoiqx7sbFZ//QmLVqv8fME0vdL2WZV4UsuThbsNmO2lO3VSI9Po/7/CO
	 qUduooK2cLDHwZKrXWcrvzFL9P7tjH4dUMbBh5wvuQpYlXSf5a5SmL5Xckqs0CodVAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b="jHa95/YU";
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C94E4606A336
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 03:40:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C94E4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=jHa95/YU
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8f22638ba4dso993580b3a.2
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 19:40:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997204; x=1798602004; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9rI/wdEimpTgmd7Hy7GVZjjoIc3ThDTgrrWWadIyaC4=;
        b=jHa95/YUtyE439SImDXhVc/gAzZcpWf23RfRaj93iBoNdtZNSjPRn7PGa6vbr7/Pwy
         yLpifcCsbmBjf31238B8WF4aAhM2N6/V0sQrfRIm9/NZXXLZD+dpKA3Xw1x+NXM/3t2o
         vsYeF+y+7WFI+OVmG9ZxQcGMCIjrvGkBRi4rZednQGqdIYdQj2BRd6WMVMHK1vlniX/L
         Soq6n6wiS3eXemzReabBJY93/+QU6xe10Wh6mlIhnhRHSIjpHTeOzveZYqEgMpoNxuq7
         rylMSMp4TkcEIrEdd3Uq1uagbcbt+WP/PKMFJyjDds65VI8Upuk6Rc4HxJoSVhYAidvg
         j1vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997204; x=1798602004;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9rI/wdEimpTgmd7Hy7GVZjjoIc3ThDTgrrWWadIyaC4=;
        b=nUb2QA94Z3jbl0PMhbQ1efnAfcI7dBhJy0YW4zwaBT/ys9pIcu4yr6SYmk1mgE07Eg
         lWbxzeJrOp8KnUQu7OWKAtgBrS+1FeE3BIi4kiZY1r4B4oZ40+HH64Fz8JaGe2CuP03d
         cReZXTmXwEb3szlk8xThCKvP2eHc1J127tHteBbYRX8Tx9cWdgeu8b4iQEl043/TcrZo
         sRouvLikSmiMLmsuH5kt6LX8D/iFupQR5mNXX/A19JsxicZZAJJrQSDJKIDzfWauZIU3
         cCqceljw2eiX3LPOuS+7hwWQTvKGHd1dZIUu1RdmAAWxR5y/YHSSwmGSMsGdjBwA0qmH
         TraQ==
X-Forwarded-Encrypted: i=1; AL+hErGTRsFKrFKZQNZRrnKMjFtuBqzGiB4/giLzY94kSk2wiN/L9XCeR45L89zfUVfzV/S0iuyPJ1eUqqiMR7zdTW0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQjPnhBbyOSyk5Yhktl30nnoyHZ3/LBd8pvj+ZbzUYQwSDMlvH
	Pgarxtd2Maj7FJMCVcbTmx6zTRZYY/M22qdtvcgZaIm4evm/J0MOuBt88LZz9Faskrw=
X-Gm-Gg: AZFdTZcRTZ/93mqYz2q/FzI94GufNQx/PpV9nzt3kji5LsYWnXeyjTqbtD4iBhKqM2Z
	FqlmpTNilwN2O5TAwx97PBiWeknQvBL6Ms3uEKVTxVdutqSneKEgmJ6jlmlpfDHrptnjC7JhqIq
	pDhemoYQq7JlszcPlCFxNKYat3UKoYkTNZpM8KEf01st+feXpvs7qFkBoWJMZ0vnNf4vvdz1luz
	5PY08e0b1f47CboL7qXlzgWyfziihjegN+c5JXVHdYpejGFHmRZ6zRBAVtQkJvCpWyGDdb+LkHw
	KF/nXb7fMoHPw7FLmw9h3kHUPFsORYgp4K+ZuUxZidL+MAsL5VIV4ZZw6Jf0h7ZIcLjlZ3dlLm6
	8oeeJXYwfrkGIDNx1S6E8/RtN8RrorRR6Qjci4tMOpb3waKH7OHub4PLUGL3f8hrl5U3rAlNu1R
	910fxuZiSPmLJ8FMTO8HPUeUY5XTPcgw4A/Nh7OuhRnKG8NoyAyY9HFnL3HzhGQbi6lKv+wNo+R
	LKFSyLzLWNHpuJISSsakRrB37cr5PHnA5Mn7nY5TgfN8ZZLN8S3jo6DaKckO6ybc6Yjbue5ncuU
	B/yG/rGM8zAzN9eFzurebdqQVMBp1Q/hgQhm7iiso1oPFzvD0+QFG+0mLJ8tWGq99kmF0FyENvI
	jiWnZqyn/KJ0k7UJ2UYj7u/i7rF8EZkZ609k=
X-Received: by 2002:a05:6a00:844:b0:8f2:3d03:83e5 with SMTP id d2e1a72fcca58-8f274df6e7dmr3790759b3a.58.1797997204072;
        Tue, 22 Dec 2026 19:40:04 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.39.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:40:03 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: tony.luck@intel.com,
	reinette.chatre@intel.com,
	ben.horgan@arm.com,
	james.morse@arm.com
Cc: Dave.Martin@arm.com,
	babu.moger@amd.com,
	fustini@kernel.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	fenghuay@nvidia.com,
	shuah@kernel.org,
	skhan@linuxfoundation.org,
	corbet@lwn.net,
	rdunlap@infradead.org,
	brendan.higgins@linux.dev,
	david@davidgow.net,
	raemoar63@gmail.com,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com,
	linux-doc@vger.kernel.org
Subject: [RFC PATCH v2 03/25] resctrl: Extend the CLOSID range for policy groups
Date: Wed, 23 Dec 2026 11:38:58 +0800
Message-Id: <20261223033920.69380-4-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261223033920.69380-1-cuiyunhui@bytedance.com>
References: <20261223033920.69380-1-cuiyunhui@bytedance.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hardware with ID mapping can distinguish more requests than it has
allocation entries. Let policy groups prefer those extra IDs so ordinary
groups have more room in the range they can use.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 fs/resctrl/rdtgroup.c | 31 ++++++++++++++++++++-----------
 1 file changed, 20 insertions(+), 11 deletions(-)

diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index d7653e70e..7d515443e 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -146,16 +146,18 @@ static bool resctrl_is_mbm_enabled(void)
 static unsigned long *closid_free_map;
 
 static int closid_free_map_len;
+static u32 closid_legacy_limit;
 
 int closids_supported(void)
 {
 	return closid_free_map_len;
 }
 
-static int closid_init(void)
+static int closid_init(u32 policy_count)
 {
 	struct resctrl_schema *s;
 	u32 rdt_min_closid = ~0;
+	u32 request_count;
 
 	/* Monitor only platforms still call closid_init() */
 	if (list_empty(&resctrl_schema_all))
@@ -165,14 +167,16 @@ static int closid_init(void)
 	list_for_each_entry(s, &resctrl_schema_all, list)
 		rdt_min_closid = min(rdt_min_closid, s->num_closid);
 
-	closid_free_map = bitmap_alloc(rdt_min_closid, GFP_KERNEL);
+	request_count = max(rdt_min_closid, policy_count);
+	closid_free_map = bitmap_alloc(request_count, GFP_KERNEL);
 	if (!closid_free_map)
 		return -ENOMEM;
-	bitmap_fill(closid_free_map, rdt_min_closid);
+	bitmap_fill(closid_free_map, request_count);
 
 	/* RESCTRL_RESERVED_CLOSID is always reserved for the default group */
 	__clear_bit(RESCTRL_RESERVED_CLOSID, closid_free_map);
-	closid_free_map_len = rdt_min_closid;
+	closid_legacy_limit = rdt_min_closid;
+	closid_free_map_len = request_count;
 
 	return 0;
 }
@@ -183,8 +187,10 @@ static void closid_exit(void)
 	closid_free_map = NULL;
 }
 
-static int closid_alloc(void)
+static int closid_alloc(bool managed)
 {
+	u32 first = managed ? closid_legacy_limit : 0;
+	u32 limit = managed ? closid_free_map_len : closid_legacy_limit;
 	int cleanest_closid;
 	u32 closid;
 
@@ -192,14 +198,17 @@ static int closid_alloc(void)
 
 	if (IS_ENABLED(CONFIG_RESCTRL_RMID_DEPENDS_ON_CLOSID) &&
 	    resctrl_is_mon_event_enabled(QOS_L3_OCCUP_EVENT_ID)) {
-		cleanest_closid = resctrl_find_cleanest_closid(0, closid_free_map_len);
+		cleanest_closid = resctrl_find_cleanest_closid(first, limit);
 		if (cleanest_closid < 0)
 			return cleanest_closid;
 		closid = cleanest_closid;
 	} else {
-		closid = find_first_bit(closid_free_map, closid_free_map_len);
-		if (closid == closid_free_map_len)
-			return -ENOSPC;
+		closid = find_next_bit(closid_free_map, limit, first);
+		if (closid == limit) {
+			closid = find_first_bit(closid_free_map, first);
+			if (closid == first)
+				return -ENOSPC;
+		}
 	}
 	__clear_bit(closid, closid_free_map);
 
@@ -3202,7 +3211,7 @@ static int rdt_get_tree(struct fs_context *fc)
 	if (ret)
 		goto out_schemata_free;
 
-	ret = closid_init();
+	ret = closid_init(0);
 	if (ret)
 		goto out_schemata_free;
 
@@ -4082,7 +4091,7 @@ static int rdtgroup_mkdir_ctrl_mon(struct kernfs_node *parent_kn,
 		return ret;
 
 	kn = rdtgrp->kn;
-	ret = closid_alloc();
+	ret = closid_alloc(false);
 	if (ret < 0) {
 		rdt_last_cmd_puts("Out of CLOSIDs\n");
 		goto out_common_fail;
-- 
2.39.2 (Apple Git-143)

