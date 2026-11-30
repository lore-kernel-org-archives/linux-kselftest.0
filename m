Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796005906;
	b=2cAUKOHIfuchiXNLDtY/uaCNT1BCu8y33XOzWGZfUd4dgfM/i1Naf0ESnPcW+RWuJSo8
	 8bjKkYbinJuAZWTTh0vW3k297VMGmzzUqEVpcG7YuBwuvV+aQkfu81r1b3sVBy+HkavUF
	 tXmbo4DsJ7+3srjug8bBfVbk+FDBGP9ve5opnzW6DSIDy0Nci7WVrBc6znS2SRs46YIkx
	 CmBb5xvW0vv4IWmEQSR8/eNBWIBzPO+f6A+wQomu42UTegoiyKj+n7cIjaYYupu8N+KSW
	 oZ6d1F7UrmNq0W+Q9IN1ruRx4JVICn+z21RlIvfWN4H+pZixGuEASt9VobNE9plb+Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796005906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qAUnvwZRxtAyEK4NN87ElvyzFJ6HNvA3K8mjov1Nnys=;
	b=ZyQe7EBLfQKB98hPyxT1eCSzeplyBiZ6OFiQ7gdOuDJdsJrOg0UPdrqvWGky6dwUFcD/
	 eP80WoUQrOpy5+3hoW01l+Q9aaeciHxPC+zjRGgGWRUTqBo/Dwm1Hy0Hyk41WV30J24aa
	 x15z5pqXplxRLplipctyV/j+wkA5KHb9zhWsKYmSM6ajXURpoQJTJlZfo0te0E41hMOcO
	 WFsG83EXii3NNM6UEfqJUOJbKMe51lAKpzQVHL3OftdQf/9PvrzLQ61+rPcpvn/fTk7RT
	 /NrzpsBbr1VX1u25RCNF1aaHIJG/6wrD4Z0ylJP0WCcb7UGf7mLEygunDJqE7D4btbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=e849NCCV;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39E9C606A325
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 02:31:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39E9C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=e849NCCV
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso4753233a91.3
        for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 18:31:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796005904; x=1796610704; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qAUnvwZRxtAyEK4NN87ElvyzFJ6HNvA3K8mjov1Nnys=;
        b=e849NCCV/vrNtyjiIIwyLP5BtzQfv2eEgWJJb6EZBBwC2sF2uARe8fM/ib8qxaTSFw
         9kJyQFA3rHSLU1bFCjtTFHDX8nM+NNxggAYWYSiOlXXGEEU8+OhBKucNGPmWUMZF6CCP
         IEjeMwQzFNvOTiOCsjJ785bjylITKmmoQ1GA68HZVPXQGKqhhWo0+74CyhfNR4sdyUX3
         rjbRux/NJbayTOd0eiwx4cmNRKXoirtf078A9B+KUw2+YwtOyGaGwa2K00HBhgQV0i9X
         bhgEz71bzJA1KG2RdgBim50/LiYNrjd1sCa7albBjxNtbtQvBI6rDCwFjrQuH6RE5HSs
         l+JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796005904; x=1796610704;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qAUnvwZRxtAyEK4NN87ElvyzFJ6HNvA3K8mjov1Nnys=;
        b=NNXMPS9FRlcPA8cPco2m0au86B8awMyqeBr+pnJraMZsaYvtKu8uX/XjPnUTRHeFze
         2vB39N7RnyMpp1BYAm7Q6DVdnap0tLj2UvOcDDcGPZYMsm242KHOKZNiT98vwoNx5Sg9
         Id3hD5pXxuBJ00YbnfAWHlfstOMj6b8r1Ur7NoaK+boT1x38rP0loxJvOuU2Xf0AVuRe
         adjnZ7+qxRO1KGiYZxOJ9ox6tTIqm87Ia+7oWVrl9tzu6JID4RNuAptQwOAUiRO/6Ltc
         IWcf63WBAS2eCkc1l8okz4uwSTgoYTm+fIXwOpyxdO7Dvg76NPqk7P/x00gu1JmfJBAS
         ydHw==
X-Forwarded-Encrypted: i=1; AL+hErEPcXyt6oFVJ4Aj/8OHeoNbFi5h4pkXu5XjMGfu8LSLRcuR8BTH+E1U6Bmh6f93ynFYsJOXMzkZoUpAoU3kCr4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+kN7/vOHND+kG7951i6UPu5JqcBoTGAa+id+4RZkyZapWslj5u
	Z7+By6rmmicYgFm62k+y/I3NSljEtfpCbp3vCMmPt2uiAir+eCfrv/RN6+owQRW290k=
X-Gm-Gg: AZFdTZfY6hGh1gIT2BdRtV5mUT3XWWvHuj35TcMziV0RjhoRvoKRon9YowM0jdSrpAt
	dvI3fY+PQeLKgQePa9vUsfBXMUtjO066N/Fq1aGl/0sPGifulD+4HNfPnT7EON04KugkfeKcrdo
	OrLkv1zVGj+cvzcQtT5eRyAAGzxlLyB/s7CJnCE05p2poKCUIBadv+J9AS7yQjQfLGt4mDRMMIR
	XXBWg/fR5yPXTrMbjzKOiVYKzYcEgt4DlXypbvGMHcpJMbx5SSSzJtePzelk/jRTRFtNN9/pJJ+
	GpIL+I3bMyPK12QQphxTrn1p6tmkWR27qGM4UIAesWvZHbgqPKWDHWNGwHAjoKL/ww8LLxnmMqQ
	mqVFS/GhOjlDLygN2kmvMohKLfLBySEnJq+PCEI7yDliT7flSfQ7Nxs9Zl47BNSgSDHWGUBv3wj
	GTWAVE6updvSwwROcNb9zqTvyjWbv1rP6zd3GG8wncZD2koxMgwCq+RPZQIUrbjrTnmSvNn/PNS
	LKeEpX7diaubsigaWurXBmmafrmy4j8tz/xBd9QreuwYGXbS2fzU27HFFG3lL02rxbbmTHR3Gqm
	ONjeZnnsR0kxEeKA2GAiWF5WukGU+3obdcpti4/xE1ILK28Q9XjcC66V5XRT/2tD1BoL
X-Received: by 2002:a17:90b:2807:b0:3b5:7d1d:8829 with SMTP id 98e67ed59e1d1-3b57d1d8ebamr2155575a91.52.1796005903333;
        Sun, 29 Nov 2026 18:31:43 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.228])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b495035339sm37055744a91.0.2026.11.29.18.31.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 18:31:42 -0800 (PST)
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
Subject: [RFC PATCH 11/13] arm_mpam: Add kunit tests for PARTID narrowing
Date: Mon, 30 Nov 2026 10:29:27 +0800
Message-Id: <20261130022929.71748-12-cuiyunhui@bytedance.com>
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

PARTID narrowing shares allocation state across RIS and may update
several MSCs before a control change completes. Add KUnit coverage for
component mode selection, request and internal PARTID limits, per-MSC
allocation and mapping, CDP defaults, and failure paths that must keep
entries reserved until hardware mappings can be restored.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c      |   4 +
 drivers/resctrl/mpam_resctrl.c      |   9 +
 drivers/resctrl/test_mpam_devices.c | 619 +++++++++++++++++++++++++++-
 drivers/resctrl/test_mpam_resctrl.c | 172 ++++++++
 4 files changed, 801 insertions(+), 3 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index f67bcda8209c9..665ac4f8fc546 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -5,6 +5,7 @@
 
 #include <linux/acpi.h>
 #include <linux/atomic.h>
+#include <kunit/static_stub.h>
 #include <linux/arm_mpam.h>
 #include <linux/bitfield.h>
 #include <linux/bitmap.h>
@@ -2201,6 +2202,7 @@ static int mpam_get_msc_preferred_cpu(struct mpam_msc *msc)
 
 static int mpam_touch_msc(struct mpam_msc *msc, int (*fn)(void *a), void *arg)
 {
+	KUNIT_STATIC_STUB_REDIRECT(mpam_touch_msc, msc, fn, arg);
 	if (msc->iface != MPAM_IFACE_MMIO)
 		return fn(arg);
 
@@ -2983,6 +2985,7 @@ bool mpam_component_uses_partid_narrowing(struct mpam_component *comp)
 
 bool mpam_has_partid_narrowing(void)
 {
+	KUNIT_STATIC_STUB_REDIRECT(mpam_has_partid_narrowing);
 	return partid_narrowing_enabled;
 }
 
@@ -3358,6 +3361,7 @@ static int mpam_remove_code_root(bool pending_only)
 
 static void mpam_fail_partid_mapping(void)
 {
+	KUNIT_STATIC_STUB_REDIRECT(mpam_fail_partid_mapping);
 	WRITE_ONCE(partid_mapping_failed, true);
 	mpam_disable_reason = "Failed to restore MPAM controller state.";
 	schedule_work(&mpam_broken_work);
diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index c470594807953..1bd1035506fbc 100644
--- a/drivers/resctrl/mpam_resctrl.c
+++ b/drivers/resctrl/mpam_resctrl.c
@@ -3,6 +3,7 @@
 
 #define pr_fmt(fmt) "%s:%s: " fmt, KBUILD_MODNAME, __func__
 
+#include <kunit/static_stub.h>
 #include <linux/arm_mpam.h>
 #include <linux/cacheinfo.h>
 #include <linux/cpu.h>
@@ -1450,6 +1451,9 @@ int resctrl_arch_update_one(struct rdt_resource *r, struct rdt_ctrl_domain *d,
 	struct mpam_resctrl_res *res;
 	struct mpam_resctrl_dom *dom;
 
+	KUNIT_STATIC_STUB_REDIRECT(resctrl_arch_update_one, r, d, closid, t,
+				   cfg_val);
+
 	lockdep_assert_cpus_held();
 	lockdep_assert_irqs_enabled();
 
@@ -1524,6 +1528,9 @@ static int resctrl_arch_update_domains_id(struct rdt_resource *r, u32 id,
 	int err;
 	struct rdt_ctrl_domain *d;
 
+	KUNIT_STATIC_STUB_REDIRECT(resctrl_arch_update_domains_id, r, id,
+				   group_init);
+
 	lockdep_assert_cpus_held();
 	lockdep_assert_irqs_enabled();
 
@@ -1659,6 +1666,8 @@ static int mpam_component_partid_op(struct mpam_component *comp, u32 logical_ctr
 	size_t i, nr_partids = 0;
 	int error = 0;
 
+	KUNIT_STATIC_STUB_REDIRECT(mpam_component_partid_op, comp, logical_ctrl_id, op);
+
 	if (!mpam_component_uses_partid_narrowing(comp))
 		return 0;
 
diff --git a/drivers/resctrl/test_mpam_devices.c b/drivers/resctrl/test_mpam_devices.c
index 31871f5197299..06364229510bf 100644
--- a/drivers/resctrl/test_mpam_devices.c
+++ b/drivers/resctrl/test_mpam_devices.c
@@ -65,6 +65,17 @@ static inline void reset_fake_hierarchy(void)
 	INIT_LIST_HEAD(&fake_vmsc2.comp_list);
 	fake_vmsc2.msc = &fake_msc2;
 
+	memset(&fake_msc1, 0, sizeof(fake_msc1));
+	memset(&fake_msc2, 0, sizeof(fake_msc2));
+	INIT_LIST_HEAD(&fake_msc1.ris);
+	INIT_LIST_HEAD(&fake_msc2.ris);
+	mutex_init(&fake_msc1.cfg_lock);
+	mutex_init(&fake_msc2.cfg_lock);
+	mutex_init(&fake_msc1.part_sel_lock);
+	mutex_init(&fake_msc2.part_sel_lock);
+	fake_msc1.pdev = &fake_pdev;
+	fake_msc2.pdev = &fake_pdev;
+
 	memset(&fake_ris1, 0, sizeof(fake_ris1));
 	memset(&fake_ris2, 0, sizeof(fake_ris2));
 	fake_ris1.ris_idx = 1;
@@ -72,9 +83,6 @@ static inline void reset_fake_hierarchy(void)
 	fake_ris2.ris_idx = 2;
 	INIT_LIST_HEAD(&fake_ris2.msc_list);
 
-	fake_msc1.pdev = &fake_pdev;
-	fake_msc2.pdev = &fake_pdev;
-
 	list_add(&fake_class.classes_list, &fake_classes_list);
 }
 
@@ -382,9 +390,614 @@ static void test_mpam_reset_msc_bitmap(struct kunit *test)
 	mutex_unlock(&fake_msc.part_sel_lock);
 }
 
+static void test_mpam_component_partid_narrowing(struct kunit *test)
+{
+	reset_fake_hierarchy();
+	fake_comp1.class = &fake_class;
+	list_add(&fake_comp1.class_list, &fake_class.components);
+	fake_vmsc1.comp = &fake_comp1;
+	list_add(&fake_vmsc1.comp_list, &fake_comp1.vmsc);
+	fake_ris1.vmsc = &fake_vmsc1;
+	fake_ris2.vmsc = &fake_vmsc1;
+	list_add(&fake_ris1.vmsc_list, &fake_vmsc1.ris);
+	list_add(&fake_ris2.vmsc_list, &fake_vmsc1.ris);
+
+	fake_msc1.nr_intpartids = 4;
+	KUNIT_EXPECT_TRUE(test, mpam_component_all_mscs_narrow(&fake_comp1));
+
+	fake_msc1.nr_intpartids = 0;
+	KUNIT_EXPECT_FALSE(test, mpam_component_all_mscs_narrow(&fake_comp1));
+
+	fake_class.type = MPAM_CLASS_UNKNOWN;
+	fake_msc1.nr_intpartids = 4;
+	KUNIT_EXPECT_FALSE(test, mpam_component_all_mscs_narrow(&fake_comp1));
+}
+
+static void test_mpam_component_safe_partid_max(struct kunit *test)
+{
+	reset_fake_hierarchy();
+	fake_comp1.class = &fake_class;
+	list_add(&fake_comp1.class_list, &fake_class.components);
+	fake_vmsc1.comp = &fake_comp1;
+	list_add(&fake_vmsc1.comp_list, &fake_comp1.vmsc);
+	fake_vmsc2.comp = &fake_comp1;
+	list_add(&fake_vmsc2.comp_list, &fake_comp1.vmsc);
+	fake_msc1.nr_intpartids = 4;
+	fake_msc2.nr_intpartids = 4;
+	fake_msc1.nr_intpartids = 4;
+	fake_msc2.nr_intpartids = 8;
+
+	fake_comp1.uses_partid_narrowing = true;
+	KUNIT_EXPECT_EQ(test, mpam_component_safe_partid_max(&fake_comp1, 255),
+			255);
+
+	fake_comp1.uses_partid_narrowing = false;
+	KUNIT_EXPECT_EQ(test, mpam_component_safe_partid_max(&fake_comp1, 255),
+			3);
+
+	fake_msc1.nr_intpartids = 0;
+	fake_msc2.nr_intpartids = 0;
+	KUNIT_EXPECT_EQ(test, mpam_component_safe_partid_max(&fake_comp1, 255),
+			255);
+}
+
+static void test_mpam_components_choose_partid_mode(struct kunit *test)
+{
+	u16 saved_partid_max;
+
+	reset_fake_hierarchy();
+	fake_comp1.class = &fake_class;
+	fake_comp2.class = &fake_class;
+	list_add(&fake_comp1.class_list, &fake_class.components);
+	list_add(&fake_comp2.class_list, &fake_class.components);
+
+	fake_vmsc1.comp = &fake_comp1;
+	fake_vmsc2.comp = &fake_comp2;
+	list_add(&fake_vmsc1.comp_list, &fake_comp1.vmsc);
+	list_add(&fake_vmsc2.comp_list, &fake_comp2.vmsc);
+	fake_msc1.nr_intpartids = 4;
+	fake_msc1.nr_intpartids = 32;
+	fake_msc2.nr_intpartids = 0;
+	fake_msc2.partid_max = 255;
+
+	mutex_lock(&mpam_list_lock);
+	spin_lock(&partid_max_lock);
+	saved_partid_max = mpam_partid_max;
+	mpam_partid_max = 255;
+	spin_unlock(&partid_max_lock);
+
+	mpam_enable_set_partid_narrowing(&fake_classes_list);
+
+	KUNIT_EXPECT_TRUE(test, mpam_has_partid_narrowing());
+	KUNIT_EXPECT_TRUE(test, fake_comp1.uses_partid_narrowing);
+	KUNIT_EXPECT_FALSE(test, fake_comp2.uses_partid_narrowing);
+	KUNIT_EXPECT_EQ(test, mpam_partid_max, 255);
+
+	spin_lock(&partid_max_lock);
+	mpam_partid_max = saved_partid_max;
+	spin_unlock(&partid_max_lock);
+	partid_narrowing_enabled = false;
+	mutex_unlock(&mpam_list_lock);
+}
+
+static void test_mpam_logical_partid_allocator(struct kunit *test)
+{
+	unsigned long entries[BITS_TO_LONGS(8)] = {};
+	unsigned long pending[BITS_TO_LONGS(8)] = {};
+	unsigned long intpartids[BITS_TO_LONGS(4)] = {};
+	u16 map[8] = {};
+	u16 pair[] = { 1, 2 };
+	u16 partid;
+	int ret;
+
+	reset_fake_hierarchy();
+	fake_comp1.class = &fake_class;
+	fake_comp1.uses_partid_narrowing = true;
+	list_add(&fake_comp1.class_list, &fake_class.components);
+	fake_vmsc1.comp = &fake_comp1;
+	list_add(&fake_vmsc1.comp_list, &fake_comp1.vmsc);
+	fake_ris1.vmsc = &fake_vmsc1;
+	fake_ris2.vmsc = &fake_vmsc1;
+	list_add(&fake_ris1.vmsc_list, &fake_vmsc1.ris);
+	list_add(&fake_ris2.vmsc_list, &fake_vmsc1.ris);
+
+	fake_msc1.nr_intpartids = 4;
+	fake_msc1.partid_to_intpartid = map;
+	fake_msc1.intpartid_allocated = intpartids;
+	fake_msc1.partid_has_entry = entries;
+	fake_msc1.partid_pending = pending;
+	__set_bit(0, intpartids);
+	__set_bit(0, entries);
+
+	ret = mpam_prepare_partid_entries(&fake_comp1, pair, ARRAY_SIZE(pair));
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, map[1], 1);
+	KUNIT_EXPECT_EQ(test, map[2], 2);
+	KUNIT_EXPECT_TRUE(test,
+			  mpam_component_has_partid_entries(&fake_comp1, 1));
+	KUNIT_EXPECT_TRUE(test, test_bit(1, pending));
+	KUNIT_EXPECT_EQ(test, bitmap_weight(intpartids, 4), 3);
+
+	partid = 3;
+	KUNIT_ASSERT_EQ(test, mpam_prepare_partid_entries(&fake_comp1, &partid, 1), 0);
+	partid = 4;
+	KUNIT_EXPECT_EQ(test, mpam_prepare_partid_entries(&fake_comp1, &partid, 1),
+			-ENOSPC);
+}
+
+struct test_partid_maps {
+	DECLARE_BITMAP(entries1, 8);
+	DECLARE_BITMAP(entries2, 8);
+	DECLARE_BITMAP(pending1, 8);
+	DECLARE_BITMAP(pending2, 8);
+	DECLARE_BITMAP(intpartids1, 4);
+	DECLARE_BITMAP(intpartids2, 4);
+	u16 map1[8];
+	u16 map2[8];
+};
+
+static struct test_partid_maps *setup_test_partid_maps(struct kunit *test)
+{
+	struct test_partid_maps *maps;
+
+	maps = kunit_kzalloc(test, sizeof(*maps), GFP_KERNEL);
+	if (!maps)
+		return NULL;
+
+	reset_fake_hierarchy();
+	fake_comp1.class = &fake_class;
+	fake_comp1.uses_partid_narrowing = true;
+	list_add(&fake_comp1.class_list, &fake_class.components);
+	fake_vmsc1.comp = &fake_comp1;
+	fake_vmsc2.comp = &fake_comp1;
+	fake_vmsc1.msc = &fake_msc1;
+	fake_vmsc2.msc = &fake_msc2;
+	list_add(&fake_vmsc1.comp_list, &fake_comp1.vmsc);
+	list_add(&fake_vmsc2.comp_list, &fake_comp1.vmsc);
+	fake_ris1.vmsc = &fake_vmsc1;
+	fake_ris2.vmsc = &fake_vmsc2;
+	list_add(&fake_ris1.vmsc_list, &fake_vmsc1.ris);
+	list_add(&fake_ris2.vmsc_list, &fake_vmsc2.ris);
+	list_add(&fake_ris1.msc_list, &fake_msc1.ris);
+	list_add(&fake_ris2.msc_list, &fake_msc2.ris);
+	fake_msc1.nr_intpartids = 4;
+	fake_msc2.nr_intpartids = 4;
+	fake_msc1.partid_to_intpartid = maps->map1;
+	fake_msc2.partid_to_intpartid = maps->map2;
+	fake_msc1.partid_has_entry = maps->entries1;
+	fake_msc2.partid_has_entry = maps->entries2;
+	fake_msc1.partid_pending = maps->pending1;
+	fake_msc2.partid_pending = maps->pending2;
+	fake_msc1.intpartid_allocated = maps->intpartids1;
+	fake_msc2.intpartid_allocated = maps->intpartids2;
+	fake_msc1.partid_max = 7;
+	fake_msc2.partid_max = 7;
+	fake_msc1.iface = MPAM_IFACE_MMIO;
+	fake_msc2.iface = MPAM_IFACE_MMIO;
+	__set_bit(0, maps->intpartids1);
+	__set_bit(0, maps->intpartids2);
+	__set_bit(0, maps->entries1);
+	__set_bit(0, maps->entries2);
+	return maps;
+}
+
+static void test_mpam_partid_pair_preflight(struct kunit *test)
+{
+	struct test_partid_maps *maps = setup_test_partid_maps(test);
+	u16 pair[] = { 6, 7 };
+	u16 repeated[] = { 6, 6 };
+	int ret;
+
+	KUNIT_ASSERT_NOT_NULL(test, maps);
+	__set_bit(1, maps->intpartids2);
+	__set_bit(2, maps->intpartids2);
+	ret = mpam_prepare_partid_entries(&fake_comp1, pair, ARRAY_SIZE(pair));
+	KUNIT_EXPECT_EQ(test, ret, -ENOSPC);
+	KUNIT_EXPECT_EQ(test, bitmap_weight(maps->intpartids1, 4), 1);
+	KUNIT_EXPECT_EQ(test, bitmap_weight(maps->intpartids2, 4), 3);
+	KUNIT_EXPECT_FALSE(test, test_bit(6, maps->entries1));
+	KUNIT_EXPECT_FALSE(test, test_bit(6, maps->entries2));
+
+	ret = mpam_prepare_partid_entries(&fake_comp1, repeated, ARRAY_SIZE(repeated));
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_TRUE(test, test_bit(6, maps->entries1));
+	KUNIT_EXPECT_TRUE(test, test_bit(6, maps->entries2));
+}
+
+static void test_mpam_partid_pair_allocation(struct kunit *test)
+{
+	struct test_partid_maps *maps = setup_test_partid_maps(test);
+	u16 pair[] = { 6, 7 };
+	u16 partid = 4;
+	int ret;
+
+	KUNIT_ASSERT_NOT_NULL(test, maps);
+	__set_bit(1, maps->intpartids2);
+	ret = mpam_prepare_partid_entries(&fake_comp1, pair, ARRAY_SIZE(pair));
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, maps->map1[6], 1);
+	KUNIT_EXPECT_EQ(test, maps->map2[6], 2);
+	KUNIT_EXPECT_EQ(test, maps->map1[7], 2);
+	KUNIT_EXPECT_EQ(test, maps->map2[7], 3);
+	ret = mpam_prepare_partid_entries(&fake_comp1, pair, ARRAY_SIZE(pair));
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, bitmap_weight(maps->intpartids1, 4), 3);
+	KUNIT_EXPECT_EQ(test, bitmap_weight(maps->intpartids2, 4), 4);
+	KUNIT_EXPECT_EQ(test, mpam_prepare_partid_entries(&fake_comp1, &partid, 1),
+			-ENOSPC);
+}
+
+static void test_mpam_default_partid_selection(struct kunit *test)
+{
+	for (u16 partid = 0; partid < 8; partid++) {
+		KUNIT_EXPECT_EQ(test, mpam_default_partid(partid, false), 0);
+		KUNIT_EXPECT_EQ(test, mpam_default_partid(partid, true),
+				partid & 1);
+	}
+}
+
+static void test_mpam_cleanup_srcu(void *arg)
+{
+	struct srcu_struct *srcu = arg;
+
+	cleanup_srcu_struct(srcu);
+	memset(srcu, 0, sizeof(*srcu));
+}
+
+static void test_mpam_partid_release_retry(struct kunit *test)
+{
+	struct test_partid_maps *maps = setup_test_partid_maps(test);
+	void *regs1, *regs2;
+	u16 partid = 6;
+	int ret;
+
+	if (!IS_ENABLED(CONFIG_SMP)) {
+		kunit_skip(test, "Requires an unavailable CPU target");
+		return;
+	}
+	KUNIT_ASSERT_NOT_NULL(test, maps);
+	/* The driver skips SRCU setup when the virtual CPU has no MPAM. */
+	if (!mpam_srcu.sda) {
+		KUNIT_ASSERT_EQ(test, init_srcu_struct(&mpam_srcu), 0);
+		ret = kunit_add_action_or_reset(test, test_mpam_cleanup_srcu,
+						&mpam_srcu);
+		KUNIT_ASSERT_EQ(test, ret, 0);
+	}
+	regs1 = kunit_kzalloc(test, SZ_64K, GFP_KERNEL);
+	regs2 = kunit_kzalloc(test, SZ_64K, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, regs1);
+	KUNIT_ASSERT_NOT_NULL(test, regs2);
+	fake_msc1.mapped_hwpage = (void __iomem *)regs1;
+	fake_msc2.mapped_hwpage = (void __iomem *)regs2;
+	fake_msc1.mapped_hwpage_sz = SZ_64K;
+	fake_msc2.mapped_hwpage_sz = SZ_64K;
+	KUNIT_ASSERT_EQ(test, mpam_prepare_partid_entries(&fake_comp1, &partid, 1), 0);
+	cpus_read_lock();
+	cpumask_set_cpu(raw_smp_processor_id(), &fake_msc1.accessibility);
+	cpumask_clear(&fake_msc2.accessibility);
+	ret = mpam_release_partid(&fake_comp1, 6, 0);
+	cpus_read_unlock();
+	KUNIT_EXPECT_LT(test, ret, 0);
+	KUNIT_EXPECT_TRUE(test, test_bit(1, maps->intpartids1));
+	KUNIT_EXPECT_TRUE(test, test_bit(1, maps->intpartids2));
+	KUNIT_EXPECT_TRUE(test, test_bit(6, maps->entries1));
+	KUNIT_EXPECT_TRUE(test, test_bit(6, maps->entries2));
+
+	cpus_read_lock();
+	cpumask_set_cpu(raw_smp_processor_id(), &fake_msc2.accessibility);
+	ret = mpam_release_partid(&fake_comp1, 6, 0);
+	cpus_read_unlock();
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	KUNIT_EXPECT_FALSE(test, test_bit(1, maps->intpartids1));
+	KUNIT_EXPECT_FALSE(test, test_bit(1, maps->intpartids2));
+	KUNIT_EXPECT_FALSE(test, test_bit(6, maps->entries1));
+	KUNIT_EXPECT_FALSE(test, test_bit(6, maps->entries2));
+	KUNIT_EXPECT_EQ(test, maps->map1[6], 0);
+	KUNIT_EXPECT_EQ(test, maps->map2[6], 0);
+	partid = 4;
+	KUNIT_ASSERT_EQ(test, mpam_prepare_partid_entries(&fake_comp1, &partid, 1), 0);
+	KUNIT_EXPECT_EQ(test, maps->map1[4], 1);
+	KUNIT_EXPECT_EQ(test, maps->map2[4], 1);
+}
+
+struct test_mapping_update {
+	struct test_partid_maps *maps;
+	struct list_head saved_classes;
+	struct list_head saved_mscs;
+	unsigned int saved_count;
+	u16 saved_partid_max;
+	bool saved_published;
+	bool saved_enabled;
+	bool saved_failed;
+	bool fail_config;
+	int fail_enable;
+	int fail_restore;
+	unsigned int map_writes;
+	unsigned int config_writes;
+	bool published_without_config;
+	unsigned int code_removals;
+	u16 hardware_map[2][8];
+};
+
+static void test_restore_mapping_state(void *arg)
+{
+	struct test_mapping_update *state = arg;
+
+	list_splice_init(&mpam_classes, &fake_classes_list);
+	list_splice_init(&state->saved_classes, &mpam_classes);
+	list_del_init(&fake_msc1.all_msc_list);
+	list_del_init(&fake_msc2.all_msc_list);
+	list_splice_init(&state->saved_mscs, &mpam_all_msc);
+	default_partid_count = state->saved_count;
+	partid_narrowing_enabled = state->saved_enabled;
+	partid_mapping_failed = state->saved_failed;
+	spin_lock(&partid_max_lock);
+	mpam_partid_max = state->saved_partid_max;
+	partid_max_published = state->saved_published;
+	spin_unlock(&partid_max_lock);
+}
+
+static void test_mapping_failure_stub(void)
+{
+	WRITE_ONCE(partid_mapping_failed, true);
+}
+
+static int test_mapping_touch_stub(struct mpam_msc *msc,
+				   int (*fn)(void *arg), void *arg)
+{
+	struct kunit *test = kunit_get_current_test();
+	struct test_mapping_update *state = test->priv;
+
+	if (fn == __write_internal_config) {
+		state->config_writes++;
+		return state->fail_config ? -EIO : 0;
+	}
+	if (fn == __mpam_set_partid_map) {
+		struct mpam_partid_map_arg *map = arg;
+		unsigned int index = msc == &fake_msc1 ? 0 : 1;
+
+		state->map_writes++;
+		if (!state->config_writes)
+			state->published_without_config = true;
+		if (default_partid_count == 2 && map->partid == state->fail_enable) {
+			state->fail_enable = -1;
+			return -EIO;
+		}
+		if (default_partid_count == 1 && map->partid == state->fail_restore) {
+			state->fail_restore = -1;
+			return -EIO;
+		}
+		if (default_partid_count == 1 && map->partid == 1 &&
+		    map->intpartid == 0)
+			state->code_removals++;
+		state->hardware_map[index][map->partid] = map->intpartid;
+	}
+
+	return 0;
+}
+
+static struct test_mapping_update *setup_mapping_update(struct kunit *test)
+{
+	struct test_mapping_update *state;
+	int ret;
+
+	state = kunit_kzalloc(test, sizeof(*state), GFP_KERNEL);
+	if (!state)
+		return NULL;
+	if (!mpam_srcu.sda) {
+		if (init_srcu_struct(&mpam_srcu))
+			return NULL;
+		ret = kunit_add_action_or_reset(test, test_mpam_cleanup_srcu,
+						&mpam_srcu);
+		if (ret)
+			return NULL;
+	}
+	state->maps = setup_test_partid_maps(test);
+	if (!state->maps)
+		return NULL;
+	fake_comp1.cfg = kunit_kcalloc(test, 8, sizeof(*fake_comp1.cfg), GFP_KERNEL);
+	if (!fake_comp1.cfg)
+		return NULL;
+	fake_ris1.in_reset_state = true;
+	fake_ris2.in_reset_state = true;
+	state->saved_count = default_partid_count;
+	state->saved_enabled = partid_narrowing_enabled;
+	state->saved_failed = partid_mapping_failed;
+	spin_lock(&partid_max_lock);
+	state->saved_partid_max = mpam_partid_max;
+	state->saved_published = partid_max_published;
+	mpam_partid_max = 7;
+	partid_max_published = true;
+	spin_unlock(&partid_max_lock);
+	INIT_LIST_HEAD(&state->saved_classes);
+	list_splice_init(&mpam_classes, &state->saved_classes);
+	list_splice_init(&fake_classes_list, &mpam_classes);
+	INIT_LIST_HEAD(&state->saved_mscs);
+	list_splice_init(&mpam_all_msc, &state->saved_mscs);
+	INIT_LIST_HEAD(&fake_msc1.all_msc_list);
+	INIT_LIST_HEAD(&fake_msc2.all_msc_list);
+	list_add_tail(&fake_msc1.all_msc_list, &mpam_all_msc);
+	list_add_tail(&fake_msc2.all_msc_list, &mpam_all_msc);
+	default_partid_count = 1;
+	partid_narrowing_enabled = true;
+	partid_mapping_failed = false;
+	state->fail_enable = -1;
+	state->fail_restore = -1;
+	test->priv = state;
+	ret = kunit_add_action_or_reset(test, test_restore_mapping_state, state);
+	if (ret)
+		return NULL;
+	kunit_activate_static_stub(test, mpam_touch_msc, test_mapping_touch_stub);
+	kunit_activate_static_stub(test, mpam_fail_partid_mapping,
+				   test_mapping_failure_stub);
+
+	return state;
+}
+
+static void test_mpam_cdp_disable_restore_failure(struct kunit *test)
+{
+	struct test_mapping_update *state = setup_mapping_update(test);
+	u16 code_partid = 1;
+	unsigned int i;
+	int ret;
+
+	KUNIT_ASSERT_NOT_NULL(test, state);
+	KUNIT_ASSERT_EQ(test, mpam_prepare_partid_entries(&fake_comp1, &code_partid, 1), 0);
+	mpam_finish_partid(&fake_comp1, code_partid);
+	default_partid_count = 2;
+	for (i = 0; i < 8; i++) {
+		state->hardware_map[0][i] = i & 1;
+		state->hardware_map[1][i] = i & 1;
+	}
+	state->fail_restore = 3;
+	cpus_read_lock();
+	ret = mpam_set_cdp_mapping(false);
+	cpus_read_unlock();
+
+	KUNIT_EXPECT_EQ(test, ret, -EIO);
+	KUNIT_EXPECT_TRUE(test, mpam_partid_mapping_failed());
+	KUNIT_EXPECT_EQ(test, state->hardware_map[0][3], 1);
+	KUNIT_EXPECT_EQ(test, state->code_removals, 0);
+	KUNIT_EXPECT_TRUE(test, test_bit(1, state->maps->intpartids1));
+	KUNIT_EXPECT_TRUE(test, test_bit(1, state->maps->intpartids2));
+	KUNIT_EXPECT_TRUE(test, test_bit(1, state->maps->entries1));
+	KUNIT_EXPECT_TRUE(test, test_bit(1, state->maps->entries2));
+}
+
+static void test_mpam_cdp_enable_rollback_failure(struct kunit *test)
+{
+	struct test_mapping_update *state = setup_mapping_update(test);
+	int ret;
+
+	KUNIT_ASSERT_NOT_NULL(test, state);
+	state->fail_enable = 5;
+	state->fail_restore = 3;
+	cpus_read_lock();
+	ret = mpam_set_cdp_mapping(true);
+	cpus_read_unlock();
+
+	KUNIT_EXPECT_EQ(test, ret, -EIO);
+	KUNIT_EXPECT_TRUE(test, mpam_partid_mapping_failed());
+	KUNIT_EXPECT_EQ(test, state->hardware_map[0][3], 1);
+	KUNIT_EXPECT_EQ(test, state->code_removals, 0);
+	KUNIT_EXPECT_TRUE(test, test_bit(1, state->maps->intpartids1));
+	KUNIT_EXPECT_TRUE(test, test_bit(1, state->maps->intpartids2));
+	KUNIT_EXPECT_TRUE(test, test_bit(1, state->maps->pending1));
+	KUNIT_EXPECT_TRUE(test, test_bit(1, state->maps->pending2));
+}
+
+static void test_mpam_config_restore_failure(struct kunit *test)
+{
+	struct test_mapping_update *state = setup_mapping_update(test);
+
+	KUNIT_ASSERT_NOT_NULL(test, state);
+	state->fail_config = true;
+	cpus_read_lock();
+	scoped_guard(srcu, &mpam_srcu)
+		mpam_reprogram_msc(&fake_msc1);
+	cpus_read_unlock();
+
+	KUNIT_EXPECT_EQ(test, state->map_writes, 0);
+	KUNIT_EXPECT_TRUE(test, mpam_partid_mapping_failed());
+}
+
+static void test_mpam_mapping_restore_failure(struct kunit *test)
+{
+	struct test_mapping_update *state = setup_mapping_update(test);
+
+	KUNIT_ASSERT_NOT_NULL(test, state);
+	state->fail_restore = 3;
+	cpus_read_lock();
+	scoped_guard(srcu, &mpam_srcu)
+		mpam_reprogram_msc(&fake_msc1);
+	cpus_read_unlock();
+
+	KUNIT_EXPECT_EQ(test, state->map_writes, 4);
+	KUNIT_EXPECT_TRUE(test, mpam_partid_mapping_failed());
+}
+
+static void test_mpam_initial_root_mapping(struct kunit *test)
+{
+	struct test_mapping_update *state = setup_mapping_update(test);
+	int ret;
+
+	KUNIT_ASSERT_NOT_NULL(test, state);
+	state->hardware_map[0][0] = 3;
+	cpus_read_lock();
+	scoped_guard(srcu, &mpam_srcu)
+		ret = mpam_init_msc_partid_mappings(&fake_msc1);
+	cpus_read_unlock();
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, state->hardware_map[0][0], 0);
+	KUNIT_EXPECT_GT(test, state->config_writes, 0);
+	KUNIT_EXPECT_FALSE(test, state->published_without_config);
+}
+
+static void test_mpam_shared_msc_mode(struct kunit *test)
+{
+	struct mpam_vmsc *shared;
+	u16 saved_max;
+	bool saved_enabled;
+
+	reset_fake_hierarchy();
+	shared = kunit_kzalloc(test, sizeof(*shared), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, shared);
+	fake_comp1.class = &fake_class;
+	fake_comp2.class = &fake_class;
+	list_add(&fake_comp1.class_list, &fake_class.components);
+	list_add(&fake_comp2.class_list, &fake_class.components);
+	fake_vmsc1.comp = &fake_comp1;
+	fake_vmsc2.comp = &fake_comp2;
+	list_add(&fake_vmsc1.comp_list, &fake_comp1.vmsc);
+	list_add(&fake_vmsc2.comp_list, &fake_comp2.vmsc);
+	shared->comp = &fake_comp2;
+	shared->msc = &fake_msc1;
+	INIT_LIST_HEAD(&shared->ris);
+	INIT_LIST_HEAD(&shared->comp_list);
+	list_add(&shared->comp_list, &fake_comp2.vmsc);
+	fake_ris1.vmsc = &fake_vmsc1;
+	fake_ris2.vmsc = shared;
+	list_add(&fake_ris1.msc_list, &fake_msc1.ris);
+	list_add(&fake_ris2.msc_list, &fake_msc1.ris);
+	fake_msc1.nr_intpartids = 4;
+	fake_msc1.nr_intpartids = 32;
+	fake_msc2.nr_intpartids = 0;
+
+	mutex_lock(&mpam_list_lock);
+	spin_lock(&partid_max_lock);
+	saved_max = mpam_partid_max;
+	mpam_partid_max = 255;
+	spin_unlock(&partid_max_lock);
+	saved_enabled = partid_narrowing_enabled;
+	mpam_enable_set_partid_narrowing(&fake_classes_list);
+	KUNIT_EXPECT_FALSE(test, fake_comp1.uses_partid_narrowing);
+	KUNIT_EXPECT_FALSE(test, fake_comp2.uses_partid_narrowing);
+	KUNIT_EXPECT_FALSE(test, mpam_has_partid_narrowing());
+	KUNIT_EXPECT_EQ(test, mpam_partid_max, 31);
+	spin_lock(&partid_max_lock);
+	mpam_partid_max = saved_max;
+	spin_unlock(&partid_max_lock);
+	partid_narrowing_enabled = saved_enabled;
+	mutex_unlock(&mpam_list_lock);
+}
+
 static struct kunit_case mpam_devices_test_cases[] = {
+	KUNIT_CASE(test_mpam_cdp_disable_restore_failure),
+	KUNIT_CASE(test_mpam_cdp_enable_rollback_failure),
+	KUNIT_CASE(test_mpam_config_restore_failure),
+	KUNIT_CASE(test_mpam_mapping_restore_failure),
+	KUNIT_CASE(test_mpam_initial_root_mapping),
+	KUNIT_CASE(test_mpam_shared_msc_mode),
 	KUNIT_CASE(test_mpam_reset_msc_bitmap),
 	KUNIT_CASE(test_mpam_enable_merge_features),
+	KUNIT_CASE(test_mpam_component_partid_narrowing),
+	KUNIT_CASE(test_mpam_component_safe_partid_max),
+	KUNIT_CASE(test_mpam_components_choose_partid_mode),
+	KUNIT_CASE(test_mpam_logical_partid_allocator),
+	KUNIT_CASE(test_mpam_partid_pair_preflight),
+	KUNIT_CASE(test_mpam_partid_pair_allocation),
+	KUNIT_CASE(test_mpam_default_partid_selection),
+	KUNIT_CASE(test_mpam_partid_release_retry),
 	KUNIT_CASE(test__props_mismatch),
 	{}
 };
diff --git a/drivers/resctrl/test_mpam_resctrl.c b/drivers/resctrl/test_mpam_resctrl.c
index b93d6ad87e43f..7fcae7aa2b8d9 100644
--- a/drivers/resctrl/test_mpam_resctrl.c
+++ b/drivers/resctrl/test_mpam_resctrl.c
@@ -296,7 +296,179 @@ static void test_percent_to_max_rounding(struct kunit *test)
 	KUNIT_EXPECT_LE(test, 4 * num_rounded_up, 3 * total);
 }
 
+struct test_ctrl_update {
+	struct rdt_resource resource;
+	struct mpam_resctrl_dom domains[2];
+	struct mpam_component components[2];
+	unsigned int calls[2];
+};
+
+static bool test_narrowing_enabled_stub(void)
+{
+	return true;
+}
+
+static int test_update_one_stub(struct rdt_resource *r,
+				struct rdt_ctrl_domain *d, u32 closid,
+				enum resctrl_conf_type type, u32 value)
+{
+	struct test_ctrl_update *state = kunit_get_current_test()->priv;
+	struct mpam_resctrl_dom *dom;
+
+	dom = container_of(d, struct mpam_resctrl_dom, resctrl_ctrl_dom);
+	state->calls[dom->ctrl_comp == &state->components[0] ? 0 : 1]++;
+	return 0;
+}
+
+static int test_update_domains_stub(struct rdt_resource *r, u32 id,
+				    bool group_init)
+{
+	struct rdt_ctrl_domain *d;
+	int ret;
+
+	list_for_each_entry(d, &r->ctrl_domains, hdr.list) {
+		struct mpam_resctrl_dom *dom;
+		enum resctrl_conf_type type;
+
+		dom = container_of(d, struct mpam_resctrl_dom,
+				   resctrl_ctrl_dom);
+		if (group_init && id &&
+		    mpam_component_uses_partid_narrowing(dom->ctrl_comp))
+			continue;
+		for (type = 0; type < CDP_NUM_TYPES; type++) {
+			struct resctrl_staged_config *cfg = &d->staged_config[type];
+
+			if (!cfg->have_new_ctrl)
+				continue;
+			ret = resctrl_arch_update_one(r, d, id, type,
+						      cfg->new_ctrl);
+			if (ret)
+				return ret;
+		}
+	}
+
+	return 0;
+}
+
+static void test_mpam_mixed_domain_initialization(struct kunit *test)
+{
+	struct test_ctrl_update *state;
+	unsigned int i;
+	int ret;
+
+	state = kunit_kzalloc(test, sizeof(*state), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, state);
+	test->priv = state;
+	INIT_LIST_HEAD(&state->resource.ctrl_domains);
+	state->components[1].uses_partid_narrowing = true;
+	for (i = 0; i < 2; i++) {
+		struct rdt_ctrl_domain *d = &state->domains[i].resctrl_ctrl_dom;
+
+		state->domains[i].ctrl_comp = &state->components[i];
+		INIT_LIST_HEAD(&d->hdr.list);
+		list_add_tail(&d->hdr.list, &state->resource.ctrl_domains);
+		d->staged_config[CDP_NONE].have_new_ctrl = true;
+	}
+	kunit_activate_static_stub(test, mpam_has_partid_narrowing,
+				   test_narrowing_enabled_stub);
+	kunit_activate_static_stub(test, resctrl_arch_update_domains_id,
+				   test_update_domains_stub);
+	kunit_activate_static_stub(test, resctrl_arch_update_one, test_update_one_stub);
+	cpus_read_lock();
+	ret = resctrl_arch_init_ctrl_domains(&state->resource, 4);
+	cpus_read_unlock();
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, state->calls[0], 1);
+	KUNIT_EXPECT_EQ(test, state->calls[1], 0);
+
+	memset(state->calls, 0, sizeof(state->calls));
+	cpus_read_lock();
+	ret = resctrl_arch_update_domains(&state->resource, 4);
+	cpus_read_unlock();
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, state->calls[0], 1);
+	KUNIT_EXPECT_EQ(test, state->calls[1], 1);
+
+	memset(state->calls, 0, sizeof(state->calls));
+	cpus_read_lock();
+	ret = resctrl_arch_init_ctrl_domains(&state->resource, 0);
+	cpus_read_unlock();
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, state->calls[0], 1);
+	KUNIT_EXPECT_EQ(test, state->calls[1], 1);
+}
+
+struct test_partid_operations {
+	struct mpam_class class;
+	struct mpam_component components[2];
+	struct mpam_class *saved_classes[RDT_NUM_RESOURCES];
+	bool saved_alloc_capable[RDT_NUM_RESOURCES];
+	unsigned int calls[2];
+};
+
+static void test_restore_resctrl_classes(void *arg)
+{
+	struct test_partid_operations *state = arg;
+	unsigned int i;
+
+	for (i = 0; i < RDT_NUM_RESOURCES; i++) {
+		mpam_resctrl_controls[i].class = state->saved_classes[i];
+		mpam_resctrl_controls[i].resctrl_res.alloc_capable =
+			state->saved_alloc_capable[i];
+	}
+}
+
+static int test_component_partid_op_stub(struct mpam_component *comp, u32 ctrl_id,
+					 enum mpam_partid_op op)
+{
+	struct test_partid_operations *state = kunit_get_current_test()->priv;
+	unsigned int index = comp == &state->components[0] ? 0 : 1;
+
+	state->calls[index]++;
+	return index ? 0 : -EIO;
+}
+
+static void test_mpam_abort_all_components(struct kunit *test)
+{
+	struct test_partid_operations *state;
+	unsigned int i;
+	int ret;
+
+	state = kunit_kzalloc(test, sizeof(*state), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, state);
+	test->priv = state;
+	INIT_LIST_HEAD(&state->class.components);
+	for (i = 0; i < 2; i++) {
+		INIT_LIST_HEAD(&state->components[i].class_list);
+		list_add_tail(&state->components[i].class_list, &state->class.components);
+	}
+	for (i = 0; i < RDT_NUM_RESOURCES; i++) {
+		state->saved_classes[i] = mpam_resctrl_controls[i].class;
+		state->saved_alloc_capable[i] =
+			mpam_resctrl_controls[i].resctrl_res.alloc_capable;
+		mpam_resctrl_controls[i].class = NULL;
+	}
+	KUNIT_ASSERT_EQ(test, kunit_add_action_or_reset(test,
+							test_restore_resctrl_classes, state), 0);
+	mpam_resctrl_controls[RDT_RESOURCE_L3].class = &state->class;
+	mpam_resctrl_controls[RDT_RESOURCE_L3].resctrl_res.alloc_capable = true;
+	kunit_activate_static_stub(test, mpam_component_partid_op,
+				   test_component_partid_op_stub);
+	ret = mpam_all_components_partid_op(4, MPAM_PARTID_ABORT);
+	KUNIT_EXPECT_EQ(test, ret, -EIO);
+	KUNIT_EXPECT_EQ(test, state->calls[0], 1);
+	KUNIT_EXPECT_EQ(test, state->calls[1], 1);
+
+	memset(state->calls, 0, sizeof(state->calls));
+	ret = mpam_all_components_partid_op(4, MPAM_PARTID_COMMIT);
+	KUNIT_EXPECT_EQ(test, ret, -EIO);
+	KUNIT_EXPECT_EQ(test, state->calls[0], 1);
+	KUNIT_EXPECT_EQ(test, state->calls[1], 0);
+}
+
 static struct kunit_case mpam_resctrl_test_cases[] = {
+	KUNIT_CASE(test_mpam_mixed_domain_initialization),
+	KUNIT_CASE(test_mpam_abort_all_components),
 	KUNIT_CASE(test_get_mba_granularity),
 	KUNIT_CASE_PARAM(test_mbw_max_to_percent, test_percent_value_gen_params),
 	KUNIT_CASE_PARAM(test_percent_to_mbw_max, test_percent_value_gen_params),
-- 
2.39.2 (Apple Git-143)

