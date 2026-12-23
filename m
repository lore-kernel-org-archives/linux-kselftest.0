Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997187;
	b=XTp7jomp3SpyqH2bjFzNOWlyE1fRQdkFHS6nWg16MenzFGvqd4VXfSMlhMUt88fautEp
	 FjJgCWZ0G/WnK/w2hLcpnFLpiXocgykc1MniXaXgkSqA8CK11dEQoJVL8p/56GwfSvZo/
	 YnRTnl499AwWlpCSEfJ0ji+JXvuRV+hNUNMXjfToUF3oOCIdEfcL5Iswe9i/9SwTnW35e
	 +7us0NSgY8Pv40uU8XH8AF2EAKidfAp684tikSQq8npJ5ggqrStjPjgmXi6kHmB+mO2cd
	 8uFyTL3Z+LTfEUvf9mC2zE4BEtjmcEqmsyCnJ3AB7jSvrtPS3sZvF58vNYn0jeosHjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PBn6EXJrgwolUYxQwzTJIZoR6sacDreesbW7m5Mz4Po=;
	b=Q0zXsZIJvr2OoW/m/i6j8za/8SfmMFDWVB1ogzSRA5oAxRIC5iFshebfNY/io+wyYVqA
	 Ne5u1HGuhwAFJWU+TJrZZHIzq3m1uY+WBhvjOk+W8RB9TOUe4DUyt2KLKs+58otNg/4V+
	 OVeB93rUYkJOh4+6Cqo580rDio6/tj/P6yezWkt4C+J/t1AkIvi4da+G/LKtEcuSiMHd/
	 2TtJJjopnBKdtMSH+fiR2vnk0jFEY/HbiYbc8rwdSOKI96xJrSnNEUnlJzoJy2fSnAaQ8
	 LpHQudxsxNVUTTvoXto21F+MQ/8HLeyYn33aMthaaOLe21Xqox9nfN/+/iTrht2IwdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=HRduDa+L;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E9A9606A334
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 03:39:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E9A9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=HRduDa+L
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e9cec84da4so996144b3a.3
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 19:39:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997187; x=1798601987; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PBn6EXJrgwolUYxQwzTJIZoR6sacDreesbW7m5Mz4Po=;
        b=HRduDa+LINQgR5o/Ij1UyTXaLiHOQEmJa0cQkg/Sm27WdNhKHsOsu73KBkj7efSzWB
         zW2zPre4S6TM8jXdMTcmvp6Ft2jKMuiVM9GhTi/T/BaaOwEaZepBsOk7KzCkZLnKyFjy
         VFqJrX8Qkpou5iXWBWvsLuBhyddeA4GbUzQ4kn+vMjhM6gLDuuMX9DZDt6HcTmq9dPUB
         aiZthy6LlbkYe8v6v7zXPuUIyFJxtJo6bA9nKRrVg0fwj7Kt99A4swawtYgFYqxoTD/J
         V4kmiUwbrjC747n+5CGx94JrjXfrf3dvOt31TBOCLXMHV79B17j8QqSJIXmSqN4cgqqv
         PJ8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997187; x=1798601987;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PBn6EXJrgwolUYxQwzTJIZoR6sacDreesbW7m5Mz4Po=;
        b=FfTyux4kaGYURO5pIzgzbmkNks6v4LXpyrC/OX43bfM3t4p337wMKv4hrzJTsQjbaH
         qYG5LFCQWdNCgrlyrGPXJ+SSu0KiMiiYn4basGMH38oTWoBX5jb4bx9rkP2ZVpXxxfjv
         X1HTL6Gfss+t6Berqy/FtBy0IyCQS4ObymZwKGqpVN5h3t1mCgQQjuEDTYl91EsKRgwb
         ISlNC2dCElP2p7/e9JKI0zolRJM/tapkJalzTxmtV5qFulUxyXafs5wM+zsXi44PVU/n
         u5JbIU0Pq5UwSG/AQdrvxvO+IyoqQLAk5xNX9pD4dhqkaZs7BQ/Clw7nB/NIMwLSA9dW
         T96A==
X-Forwarded-Encrypted: i=1; AL+hErGcG5/kP91u4zbEoSzVNVt7PA7TH3txcGqhkHsMn45zt2PacJJjlD+b2uwId7Orfy4Hp859iedvvwu+rvKvBIQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4Py6KBAn0bF40iCMKSUXs1k3QFG4WvfUzGIcTok8SfZy4B++7
	NJcjEarfIVU1v4G8hYV5PUbb+viMRSBRQETOIfw3Ai/Yl//7KGwpGndj6+yqusaguww=
X-Gm-Gg: AZFdTZcGeVYtg2vLBeWEWegsTj5K4JP4n1spCSsmwyTfSIzjrPmyHJJ2Xht2SgzBlBm
	8M3ndXxdUMxpNZjMcScQMDOXwHDoBOAPUtvDX8yK5bVDM1hnmNut1irSBi7NbSOjhT9IUlu76ua
	qqzAl/d1tAA2BWQx6To33udXq0pYXwMphWuBcWyJKz5YMYfC5/gpGa2EbF4KhvqcaVHVRZwS3y/
	o7ktlQGUTmVkwmZfdnQnJqFMxZw9GXrxHCOoCSU413Y/vfoZJGJ7yjGtVAUhj/aA8/KhmWm4vZa
	PRsWiJ2B0cCSM8d1luKwU4dwiXiOVc7Wt/CWZD+Vkwzxl3ufi0Fj/eMjJQdLp8sba8lAyA7YX0X
	l90N7AfAUVDs6ZhPLMjH4LaHXV3Zn0BqKThSyaZVzsI1egqfzaPsVo0ubqb0YBw5gVi1IcLvKZE
	ekc+xJtzBT5Ro5Ei/ekFImvKY4rtNjHDt0eZF9QMIy/hdHHCjoh6tND7BRar7LT35J7mCMsaIbL
	IrITnXMlbLeBh5HvkthPlMHc6+NwqIQsQ6HHLLSY0v1Rzmd5oCt3kkiExEWxMMDPPg8OH9HHm7H
	ZGdSBCnVNtIE9mW4iCshJj1RXPMJ0orVqgdVFuGo+TohIi+MUuYP1dqqho2atv7/zeFf+Y58T5/
	F6CLr2my/HxJH
X-Received: by 2002:a05:6a00:178b:b0:8e1:af82:d3b3 with SMTP id d2e1a72fcca58-8f274dca1b5mr3987804b3a.23.1797997186545;
        Tue, 22 Dec 2026 19:39:46 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.39.38
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:39:46 -0800 (PST)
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
Subject: [RFC PATCH v2 01/25] resctrl: Prepare CLOSID selection for policy groups
Date: Wed, 23 Dec 2026 11:38:56 +0800
Message-Id: <20261223033920.69380-2-cuiyunhui@bytedance.com>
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

Policy groups can use request IDs beyond the ordinary CLOSID range. On
systems where RMIDs depend on CLOSID, selection must account for dirty
RMIDs across the wider range before those IDs can be used.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 fs/resctrl/internal.h |  2 +-
 fs/resctrl/monitor.c  | 28 ++++++++++++++++++++--------
 fs/resctrl/rdtgroup.c |  2 +-
 3 files changed, 22 insertions(+), 10 deletions(-)

diff --git a/fs/resctrl/internal.h b/fs/resctrl/internal.h
index e62a277de..3228fabd9 100644
--- a/fs/resctrl/internal.h
+++ b/fs/resctrl/internal.h
@@ -417,7 +417,7 @@ bool closid_allocated(unsigned int closid);
 
 bool closid_alloc_fixed(u32 closid);
 
-int resctrl_find_cleanest_closid(void);
+int resctrl_find_cleanest_closid(u32 first, u32 limit);
 
 void *rdt_kn_parent_priv(struct kernfs_node *kn);
 
diff --git a/fs/resctrl/monitor.c b/fs/resctrl/monitor.c
index b9336464c..6cd5303ac 100644
--- a/fs/resctrl/monitor.c
+++ b/fs/resctrl/monitor.c
@@ -232,6 +232,8 @@ static struct rmid_entry *resctrl_find_free_rmid(u32 closid)
  * resctrl_find_cleanest_closid() - Find a CLOSID where all the associated
  *                                  RMID are clean, or the CLOSID that has
  *                                  the most clean RMID.
+ * @first: First CLOSID to consider, wrapping around to zero.
+ * @limit: Exclusive CLOSID limit for this allocation.
  *
  * MPAM's equivalent of RMID are per-CLOSID, meaning a freshly allocated CLOSID
  * may not be able to allocate clean RMID. To avoid this the allocator will
@@ -242,31 +244,32 @@ static struct rmid_entry *resctrl_find_free_rmid(u32 closid)
  *
  * Return: Free CLOSID on success, < 0 on failure.
  */
-int resctrl_find_cleanest_closid(void)
+int resctrl_find_cleanest_closid(u32 first, u32 limit)
 {
 	u32 cleanest_closid = ~0;
-	int i = 0;
+	u32 i;
 
 	lockdep_assert_held(&rdtgroup_mutex);
 
 	if (!IS_ENABLED(CONFIG_RESCTRL_RMID_DEPENDS_ON_CLOSID))
 		return -EIO;
 
-	for (i = 0; i < closids_supported(); i++) {
+	for (i = 0; i < limit; i++) {
+		u32 closid = (first + i) % limit;
 		int num_dirty;
 
-		if (closid_allocated(i))
+		if (closid_allocated(closid))
 			continue;
 
-		num_dirty = closid_num_dirty_rmid[i];
+		num_dirty = closid_num_dirty_rmid[closid];
 		if (num_dirty == 0)
-			return i;
+			return closid;
 
 		if (cleanest_closid == ~0)
-			cleanest_closid = i;
+			cleanest_closid = closid;
 
 		if (num_dirty < closid_num_dirty_rmid[cleanest_closid])
-			cleanest_closid = i;
+			cleanest_closid = closid;
 	}
 
 	if (cleanest_closid == ~0)
@@ -1876,8 +1879,17 @@ static int closid_num_dirty_rmid_alloc(struct rdt_resource *r)
 {
 	if (IS_ENABLED(CONFIG_RESCTRL_RMID_DEPENDS_ON_CLOSID)) {
 		u32 num_closid = resctrl_arch_get_num_closid(r);
+		u32 idx_limit, last_closid, last_rmid;
 		u32 *tmp;
 
+		/* Include request IDs that can have RMIDs in a policy mount. */
+		idx_limit = resctrl_arch_system_num_rmid_idx();
+		if (idx_limit) {
+			resctrl_arch_rmid_idx_decode(idx_limit - 1, &last_closid,
+						     &last_rmid);
+			num_closid = max(num_closid, last_closid + 1);
+		}
+
 		/* For ARM memory ordering access to closid_num_dirty_rmid */
 		mutex_lock(&rdtgroup_mutex);
 
diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index c56cc1507..ca8828fe5 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -192,7 +192,7 @@ static int closid_alloc(void)
 
 	if (IS_ENABLED(CONFIG_RESCTRL_RMID_DEPENDS_ON_CLOSID) &&
 	    resctrl_is_mon_event_enabled(QOS_L3_OCCUP_EVENT_ID)) {
-		cleanest_closid = resctrl_find_cleanest_closid();
+		cleanest_closid = resctrl_find_cleanest_closid(0, closid_free_map_len);
 		if (cleanest_closid < 0)
 			return cleanest_closid;
 		closid = cleanest_closid;
-- 
2.39.2 (Apple Git-143)

