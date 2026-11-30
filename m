Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796005896;
	b=UNNHj/Xcb/7R/WYHGILFGDFK2jltBDOmDuvUcFvO2vrgHLgCkP4szEoay5XJVJK+Mdj5
	 ry7vnbv7pnlNNWTZbh3eO6xqU/8j+j4hBRiliRG3vOrixY9dWDQkwXATHUrBiX5EXrj1t
	 myxWW0SEiCmdaFmmsYX6aGdiztFHmb7Wl4xLOEVDEw7qJ5pGjYI0MqgoZwnA6YaKsWSCO
	 jEPsqF+QzQV8QuOQphpO1xmHu0fjIVfMZfq53isN4BvvY8LSiZTJH54Xdt+FNR5lgMnY1
	 F5zuVppbjTdr5uadvxW88zgipJCHMTGdRh7iVhDUsFlz4oxZuFYrB6XGa4QFIViiE0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796005896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=whUe+kRtXcw3UyW09j6hAmhzNuGySDCyKtuGaWZfK8g=;
	b=VyAQCQmKCypPfZ2HAi2Lo7iPIRIm1gLUZ9Se+wdxr1bTx7BUILLiU4e/pr1hccyl1fEf
	 1xkU9P9rcmyohFTE54m31+mMlDgJLjryQEKd20JSfOskhA58ThcwbJp5ZOMxcxsz7QFR7
	 FE5k7dlurJjHl/+s+nqWD8Y1iuHAkDAIe9jS3b7x/mU37omuGXflIUm3vE/SkHIN6CDzV
	 +YxSE1YqzEzk7xhzWxnq4b0rlZSt7rnPYaJcZquP1I2TryqQQ867r7oRBERObFHr3HyXt
	 Ko0utlk/WT62yZLpW+kLRUq5Sso5Us8QEKEaIdv29Xfh8UsQhM4/cMeWxFi9xsEOqhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=kdEkLj6k;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82B25606A31C
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 02:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82B25606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=kdEkLj6k
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cdb2dfcca94so4104752a12.1
        for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 18:31:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796005895; x=1796610695; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=whUe+kRtXcw3UyW09j6hAmhzNuGySDCyKtuGaWZfK8g=;
        b=kdEkLj6ksDuDRrKoikMHkgIvbwhcrDR0d2lZwTgR5qSs8zYWHlDHJfv+a2uyo80ugA
         XVE5fOdW5yOw8BZhb6JUyTxIOvWCtMSxnsnbRfJo5FfgNqoXXqQ0j2CiN3+Z14Cr+vpL
         w1v3Yr3IT5q1JoiC5e8RwKDIZJuGtPb1UHNx1pcLN5iX+N/5Wt2C6pcm9AccVxTeDJDT
         mG+A+5mItbFSFm2rqqIxG36Y0SxKtw+8uI0MPNzdMEcYDhfPfwn8wYVb9quMmA6BY3XD
         asZpcz95tZ8/QnJlbXe+oNT2LB7qQzRuqBPMEAOuNurTWgVhnX14q6zK2ZXxx+RW0C6X
         l/xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796005895; x=1796610695;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=whUe+kRtXcw3UyW09j6hAmhzNuGySDCyKtuGaWZfK8g=;
        b=e4y71rhceP/nVpl4ihzRK3NayZwkA7+SRnHGm7J4jLkAKRbRhDW7TmRwG3zi0uAR46
         vxsAdownnOZbeQ86ui8/jF4OwWdFiIzbX8U+5L0i4HlhAYzePx7vh/5xzuhlqHVYSaLt
         YE7xUNQG/4MjF1doUNzeXNfrTOVgLRBnhHAftDHiYz/9I9/+Xss841VmwnxV3W+0DyTP
         BCp0sXoU+r2Ms4BhFTR0wWfQ8UWPf65Y+YS9CaPmBpvpzrCgyv/IVyib7ANubaykxvF3
         NXie8e1ncEyt1lGfQ5g6lqSH8TcOq1J9yo67ug92wSTka/QjQAuxlJVUxWglxfiOFyzT
         Yqsw==
X-Forwarded-Encrypted: i=1; AL+hErEF2A4VZfiafICU7Eitk8hNOVQU6hIYdsGJl+7KONY/rPtIGUszcyU9Xe1GBPzPJBlhsQmeZ50BWtvms0t18jY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/TgGZXMdtTcbE9OTRHiGd1TdP3ARKUWikZDvOw9Xs6fx/gv9fE
	ZMSX3VKm4U90efsOD8TSTT5nLOEMF6Zfchg8QOArYUeDus3wSf9NWxS/q9L8R9ptQdw=
X-Gm-Gg: AZFdTZeOM7+6yflqZtI7YdP2dgbLDmmbLbHEZgbv0ytGt6zyNnQ8p+BXb4Y+5UKC3x6
	WW376Gky/ZuqBUDEabKG7UUVtjRmqngT6uhSMn3P353nIeTgSIe+0/UJgXWVuENJJ/xzfoMNJZi
	zq7EcU4IbiE+AxWNIvE0x2QD2jKqrasmSm8oyL9Efg3gc13VZl9FziAcH95JEfnJrx305D5pAV2
	k61AH2Miz+9LfOPFDBeCq1ItSbSz7T0ozVEHEnGJ/MjBH0bwwhoPMZmB5fIwHY1NbBE1RZ6bLzS
	yN+ZNP2MAnc8ixz0LkCJb8FR2ZsamFtivTcTm7ge4I4j+v/jwjPj2iIRVOACJB4OSFKrxEj6zi5
	qQBpECr+paw9lpNnTDGgske2NWv2/l+8gDP8IRvXLKp9F32XEVQfLoHZt6CrdI6i4+JZAx1cIW8
	cy7PORxHJZg9qKUokB16b89FAQBayDyt36+3sRqh68kbeJlwkDn/HIjnR3BHkm8y0JjX9hMjGq1
	KLPg/+UauS5/5KDFR+98zKS8H1EofL0OsP7fMo/aOijoLdUS2AjVhxxdV7hPPOXpt7roRCg5lxx
	1xP/mdm8oP2+Hec80c5YMQe7nJgXGEAzawM2mSSL+3hgBfxHCXJi6qrSiNSEqCGgPxUv
X-Received: by 2002:a17:90b:4a48:b0:3ad:eb15:aed9 with SMTP id 98e67ed59e1d1-3b41c7ac064mr28814197a91.9.1796005894637;
        Sun, 29 Nov 2026 18:31:34 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.228])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b495035339sm37055744a91.0.2026.11.29.18.31.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 18:31:33 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: tony.luck@intel.com,
	reinette.chatre@intel.com,
	ben.horgan@arm.com,
	Dave.Martin@arm.com,
	james.morse@arm.com,
	babu.moger@amd.com,
	fustini@kernel.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	fenghuay@nvidia.com,
	shuah@kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com,
	linux-doc@vger.kernel.org
Cc: Yunhui Cui <cuiyunhui@bytedance.com>
Subject: [RFC PATCH 10/13] arm_mpam: Map CDP data and code defaults separately
Date: Mon, 30 Nov 2026 10:29:26 +0800
Message-Id: <20261130022929.71748-11-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261130022929.71748-1-cuiyunhui@bytedance.com>
References: <20261130022929.71748-1-cuiyunhui@bytedance.com>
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

PARTID mapping initially sends all unconfigured request PARTIDs to a
single root entry, but CDP requires separate default policies for data
and code. Allocate a code-root entry and map unconfigured even and odd
request PARTIDs to the data and code roots. Before disabling CDP or
rolling back a failed enable, restore all default mappings to the data
root before releasing the code-root entry; retain it if restoration
fails because hardware may still select it.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 179 +++++++++++++++++++++++++++++---
 drivers/resctrl/mpam_internal.h |   1 +
 drivers/resctrl/mpam_resctrl.c  |  16 +--
 3 files changed, 175 insertions(+), 21 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index 4925b61be162c..f67bcda8209c9 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -155,9 +155,15 @@ static bool partid_max_init, partid_max_published;
 static DEFINE_SPINLOCK(partid_max_lock);
 static DEFINE_MUTEX(partid_map_lock);
 static bool partid_narrowing_enabled;
+static unsigned int default_partid_count = 1;
 static bool partid_mapping_failed;
 static void mpam_fail_partid_mapping(void);
 
+static u16 mpam_default_partid(u16 partid, bool cdp)
+{
+	return cdp ? partid & 1 : 0;
+}
+
 /*
  * mpam is enabled once all devices have been probed from CPU online callbacks,
  * scheduled via this work_struct. If access to an MSC depends on a CPU that
@@ -2280,10 +2286,12 @@ static void mpam_reprogram_msc(struct mpam_msc *msc)
 
 	if (msc->partid_to_intpartid) {
 		for (u32 partid = 0; partid <= mpam_partid_max; partid++) {
+			bool cdp = READ_ONCE(default_partid_count) == 2;
+			u16 root = mpam_default_partid(partid, cdp);
 			struct mpam_partid_map_arg map_arg = {
 				.msc = msc,
 				.partid = partid,
-				.intpartid = msc->partid_to_intpartid[0],
+				.intpartid = msc->partid_to_intpartid[root],
 			};
 
 			if (test_bit(partid, msc->partid_has_entry))
@@ -2978,18 +2986,6 @@ bool mpam_has_partid_narrowing(void)
 	return partid_narrowing_enabled;
 }
 
-bool mpam_partid_mapping_failed(void)
-{
-	return READ_ONCE(partid_mapping_failed);
-}
-
-static void mpam_fail_partid_mapping(void)
-{
-	WRITE_ONCE(partid_mapping_failed, true);
-	mpam_disable_reason = "Failed to restore MPAM controller state.";
-	schedule_work(&mpam_broken_work);
-}
-
 static bool __mpam_component_has_partid_entries(struct mpam_component *comp,
 						u16 logical_partid)
 {
@@ -3293,6 +3289,159 @@ int mpam_release_partid(struct mpam_component *comp, u16 logical_partid,
 	return __mpam_unmap_partid(comp, logical_partid, root_partid, false);
 }
 
+bool mpam_partid_mapping_failed(void)
+{
+	return READ_ONCE(partid_mapping_failed);
+}
+
+static int mpam_update_default_msc_mappings(struct mpam_msc *msc)
+{
+	u32 partid;
+
+	if (!msc->partid_to_intpartid)
+		return 0;
+
+	for (partid = 0; partid <= mpam_partid_max; partid++) {
+		bool cdp = READ_ONCE(default_partid_count) == 2;
+		u16 root = mpam_default_partid(partid, cdp);
+		u16 intpartid;
+		int ret;
+
+		if (partid >= default_partid_count &&
+		    test_bit(partid, msc->partid_has_entry))
+			continue;
+		intpartid = msc->partid_to_intpartid[root];
+		ret = mpam_set_msc_partid_map(msc, partid, intpartid);
+		if (ret)
+			return ret;
+	}
+	return 0;
+}
+
+static int mpam_update_default_partid_mappings(void)
+{
+	struct mpam_msc *msc;
+
+	guard(srcu)(&mpam_srcu);
+	list_for_each_entry_srcu(msc, &mpam_all_msc, all_msc_list,
+				 srcu_read_lock_held(&mpam_srcu)) {
+		int ret = mpam_update_default_msc_mappings(msc);
+
+		if (ret)
+			return ret;
+	}
+	return 0;
+}
+
+static int mpam_remove_code_root(bool pending_only)
+{
+	struct mpam_class *class;
+	struct mpam_component *comp;
+	int error = 0;
+
+	list_for_each_entry(class, &mpam_classes, classes_list) {
+		list_for_each_entry(comp, &class->components, class_list) {
+			int ret;
+
+			if (!comp->uses_partid_narrowing)
+				continue;
+			if (pending_only)
+				ret = mpam_abort_partid(comp, 1, 0);
+			else
+				ret = mpam_release_partid(comp, 1, 0);
+			if (ret && !error)
+				error = ret;
+		}
+	}
+	return error;
+}
+
+static void mpam_fail_partid_mapping(void)
+{
+	WRITE_ONCE(partid_mapping_failed, true);
+	mpam_disable_reason = "Failed to restore MPAM controller state.";
+	schedule_work(&mpam_broken_work);
+}
+
+/*
+ * CDP has separate data and code defaults. Reserve the code root before
+ * publishing the odd-PARTID default mappings. Callers have moved all tasks
+ * and CPUs back to the data root before removing the code root.
+ */
+int mpam_set_cdp_mapping(bool enable)
+{
+	struct mpam_class *class;
+	struct mpam_component *comp;
+	unsigned int count = enable ? 2 : 1;
+	u16 code_partid = 1;
+	int ret, rollback_ret;
+
+	lockdep_assert_cpus_held();
+	if (mpam_partid_mapping_failed())
+		return -EIO;
+	if (!partid_narrowing_enabled || count == default_partid_count)
+		return 0;
+
+	if (!enable) {
+		WRITE_ONCE(default_partid_count, 1);
+		ret = mpam_update_default_partid_mappings();
+		if (!ret)
+			ret = mpam_remove_code_root(false);
+		if (ret)
+			mpam_fail_partid_mapping();
+		return ret;
+	}
+
+	list_for_each_entry(class, &mpam_classes, classes_list) {
+		list_for_each_entry(comp, &class->components, class_list) {
+			if (!comp->uses_partid_narrowing)
+				continue;
+			if (mpam_component_has_partid_entries(comp, 1))
+				return -EBUSY;
+		}
+	}
+	list_for_each_entry(class, &mpam_classes, classes_list) {
+		list_for_each_entry(comp, &class->components, class_list) {
+			if (!comp->uses_partid_narrowing)
+				continue;
+			ret = mpam_prepare_partid_entries(comp, &code_partid, 1);
+			if (ret)
+				goto abort;
+			ret = mpam_configure_pending_partid(comp, 1, 0);
+			if (ret)
+				goto abort;
+		}
+	}
+	list_for_each_entry(class, &mpam_classes, classes_list) {
+		list_for_each_entry(comp, &class->components, class_list) {
+			if (!comp->uses_partid_narrowing)
+				continue;
+			ret = mpam_commit_partid(comp, 1);
+			if (ret)
+				goto abort;
+		}
+	}
+
+	WRITE_ONCE(default_partid_count, 2);
+	ret = mpam_update_default_partid_mappings();
+	if (ret)
+		goto abort;
+	list_for_each_entry(class, &mpam_classes, classes_list) {
+		list_for_each_entry(comp, &class->components, class_list)
+			mpam_finish_partid(comp, 1);
+	}
+	return 0;
+
+abort:
+	WRITE_ONCE(default_partid_count, 1);
+	rollback_ret = mpam_update_default_partid_mappings();
+	if (!rollback_ret)
+		rollback_ret = mpam_remove_code_root(true);
+	if (rollback_ret)
+		mpam_fail_partid_mapping();
+	return ret;
+}
+
 static bool mpam_component_shares_direct_msc(struct mpam_component *comp)
 {
 	struct mpam_vmsc *vmsc;
@@ -3378,7 +3527,9 @@ static int mpam_init_msc_partid_mappings(struct mpam_msc *msc)
 		return ret;
 
 	for (partid = 0; partid <= mpam_partid_max; partid++) {
-		u16 intpartid = msc->partid_to_intpartid[0];
+		bool cdp = READ_ONCE(default_partid_count) == 2;
+		u16 root = mpam_default_partid(partid, cdp);
+		u16 intpartid = msc->partid_to_intpartid[root];
 
 		ret = mpam_set_msc_partid_map(msc, partid, intpartid);
 		if (ret)
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index d0c501ab94aae..8c5a5e5f9312b 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -523,6 +523,7 @@ int mpam_apply_config(struct mpam_component *comp, u16 logical_partid,
 		      struct mpam_config *cfg);
 bool mpam_component_uses_partid_narrowing(struct mpam_component *comp);
 bool mpam_has_partid_narrowing(void);
+int mpam_set_cdp_mapping(bool enable);
 bool mpam_partid_mapping_failed(void);
 bool mpam_component_has_partid_entries(struct mpam_component *comp,
 				       u16 logical_partid);
diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index 528159a48da4b..c470594807953 100644
--- a/drivers/resctrl/mpam_resctrl.c
+++ b/drivers/resctrl/mpam_resctrl.c
@@ -196,7 +196,7 @@ int resctrl_arch_set_cdp_enabled(enum resctrl_res_level rid, bool enable)
 	u32 partid_i = RESCTRL_RESERVED_CLOSID, partid_d = RESCTRL_RESERVED_CLOSID;
 	struct mpam_resctrl_res *res = &mpam_resctrl_controls[RDT_RESOURCE_L3];
 	struct rdt_resource *l3 = &res->resctrl_res;
-	int cpu;
+	int cpu, ret;
 
 	if (!IS_ENABLED(CONFIG_EXPERT) && enable) {
 		/*
@@ -206,8 +206,13 @@ int resctrl_arch_set_cdp_enabled(enum resctrl_res_level rid, bool enable)
 		pr_warn("CDP not supported\n");
 		return -EOPNOTSUPP;
 	}
-	if (enable && mpam_has_partid_narrowing())
-		return -EOPNOTSUPP;
+	if (enable) {
+		if (mpam_partid_max < 1)
+			return -EINVAL;
+		ret = mpam_set_cdp_mapping(true);
+		if (ret)
+			return ret;
+	}
 
 	if (enable)
 		pr_warn("CDP is an expert feature and may cause MPAM to malfunction.\n");
@@ -241,9 +246,6 @@ int resctrl_arch_set_cdp_enabled(enum resctrl_res_level rid, bool enable)
 		mpam_resctrl_controls[RDT_RESOURCE_MBA].resctrl_res.alloc_capable = true;
 
 	if (enable) {
-		if (mpam_partid_max < 1)
-			return -EINVAL;
-
 		partid_d = resctrl_get_config_index(RESCTRL_RESERVED_CLOSID, CDP_DATA);
 		partid_i = resctrl_get_config_index(RESCTRL_RESERVED_CLOSID, CDP_CODE);
 	}
@@ -258,7 +260,7 @@ int resctrl_arch_set_cdp_enabled(enum resctrl_res_level rid, bool enable)
 		mpam_set_cpu_defaults(cpu, partid_d, partid_i, 0, 0);
 	on_each_cpu(resctrl_arch_sync_cpu_closid_rmid, NULL, 1);
 
-	return 0;
+	return enable ? 0 : mpam_set_cdp_mapping(false);
 }
 
 static bool mpam_resctrl_hide_cdp(enum resctrl_res_level rid)
-- 
2.39.2 (Apple Git-143)

