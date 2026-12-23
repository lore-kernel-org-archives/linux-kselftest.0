Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997407;
	b=wdVTCD30MgIeeWJ3ZlNEI2oPOD7/uLTDM0YCJFKwxC2Eb/KUgPTK9201+1kk3ZG55lof
	 40ZE+JClCpyU9mHHaTjbYP+YjG/ITyl+q/TN77rYTfBMd5G6SuXpE02O1D7gq6Kz6fvbZ
	 wJ3qK/CsNFf6eBQkHiMT7L3N78Yq7FhFpDrljCzZSoWoXd4A8iyIb/1OsIoochSHCAJv7
	 N7V5lSG4JbKJdmKFwEVDLN2LNownBDA4AvXGegaT568xkmJVWYusm+qtLHTmVBiSQCAw3
	 phnTRyexlDmRG1V1I3fL2hObfA7wmmxgt3A5rDHW5HRIgKRSdmu/lVSqNKO8cpOpG/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gcLYjicUZI0xIncqMFmM9l1e3T+aX3/HAjEQkhXTTjQ=;
	b=1OHEakzeCZwWyBZU+KhAx7jStti69VJu3AJEP2SkS4u+ZPJushv+GxFioNpP8fQ4ljMz
	 lWxFFGD/SVnF0n0ll6gMWIuFrR/Jf26Th6mycrd9xtq3RnbwK7bwvxOIMwQcwf4u7lAYK
	 DfKG2M504zu9PO7AgnzgNC7HgxvqIO4dw/lTB2ctSSz3RU0EiVUcKZTiMhQyvhxi2tZej
	 JikDfOM+9fyhZjN6Gxx7heWpXqQpXRuM0n7KseixsGuZEyRgXdNIY2weE9hFNSh7X271f
	 TqAyALgo6l16CPBCj/kBkyQVC3pbEWkqAGdnPqz8QYJokj/mC6/UmiWIwUqo3r1MYhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=goEt0riM;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EF7D606A334
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 03:43:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EF7D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=goEt0riM
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8f2384e6587so653029b3a.1
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 19:43:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997406; x=1798602206; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gcLYjicUZI0xIncqMFmM9l1e3T+aX3/HAjEQkhXTTjQ=;
        b=goEt0riMutyCLk+Kzd3+SKXWVIKVHzD5U3Yug6D6/FXb51Z73vQe//q0+7OzZr9L21
         a1WSQW8ZoholBTLEA8omgz6IIDJ1vkuSwRzbOYC3xUsqkf2qdrrRWsIes5Fe4X3BWlaL
         Nm01VV0LcQQLgZGsfnKd5wJI3o0B3ot4nBJk+sQC/0qY08Fx78A1esuu8J4qqJHeUdi9
         xHCbqpnyL5noARWgR0Elt9JaPB+YSZNIuc0TNHWu3lFa79L6s07/5RIc3epukzsh6E3p
         SmO5KjjjLg2PYWZx4NZ57ncX6QOvmNKRCdOLPDR2zGwnMskPTxkIx3mSVTbjMjHQ9jYz
         DrCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997406; x=1798602206;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gcLYjicUZI0xIncqMFmM9l1e3T+aX3/HAjEQkhXTTjQ=;
        b=EHllAj5D+eCI6lO744m9HGIRnzlOBOgefMPJ48QjlMkGfhOSve2n1D6Mv8+SDiWHrI
         w9+j+qKDbenET+vYueiwUlWBRj0dssGDgIj44GJ9YRUmIOCjzdjFwGz1aTcZiB1gPIY2
         OyH4otOMVvyKqj91W83u/crqAo/BVvVET/cgrDY1X9p/piZshhfxnajRUIiQ7OaILn0d
         NJZNBiPAn8SXmKmB32JWjBmqM2y/Am2xYKK/2uAVZR0ZlrIYF5p2LTnZGq1eK5/c0fE6
         ox9LwGzJDvDzaFnQeDMb4RC9KjQygGYHISKv7WaPyPOyuGDn68M6QZyXwqKGwAIJjLsH
         dtZw==
X-Forwarded-Encrypted: i=1; AL+hErF/YOitsMZecEM7pHvB/YF8yLo1TGl0v4xOMJY6og9Y0kNPobEsieRHQpTskF8yb6q2E9AoULlj/an2BqAgPog=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYP/eaJeYNDMcrJA6DGr/pjuhs25l9n0oXlufKaBUXGZ7VSscQ
	dX4/o5ZuJhIkHyAikBqYhJ+AcPHpmAo41kelRYt/Og8O0udgNv0oehYiq5KYtF2pJbA=
X-Gm-Gg: AZFdTZdcEpnWJbLYwoRQTjCSDlbEi4zu89Wrts0sGEV+9SJZjFjkTyfxj/GqscvqxeF
	QqW9S7Wuo1PCFqjVArKvcLTmKFg2NQU4MYVHwI7a9hy8F3R3Vrbf5do4YWndiqOpoI/0sCIZlwp
	lzjNflfbfmaU/E6ViWVd//VpL1E50OQ6ll+ehmKJ9vsDMj0ZwHVA6wf138Hnfph4WJE8BV0KUxK
	A0LUIR1x/6h8KHnTk37VB/j42/PLPJkdkEgtkNVDA9AaQG1EYSyAfWTeufNBJ6pjdTIsAfK4mIL
	to8q+85sxco+D5jl3Ch5M2KHqIeTiMN+27QaCLPlCd653bSxUA/OUl0RFoScvfGJksrfBDnuxuY
	g6RRxCG6t+0ZlPvyGGLV+mgNmHQh2PqnkDKmeteUDpx9NX1YAfnRwXahHQRUFHdTKx1Li2bdoYR
	T3LJ74HWASvZV8G0pWqRoq9AEKbErJEUUrGAHNlDGPh/0fxWSxvnXnXrD6YaMfQ2J2Q7OohN9qX
	XWQ8e9rOgWsKHvjvOuXtFQHdeRojoOTi7DI36Yre/LIt5AZqw4k7FbQ7bCVJsdUdT4yJkS3coqV
	IlkWggHwMklB1S3U2COrRFcUpKqsCg4kyqlkDe15SQ0e7H4pC4lyla4nWCfL1eLzjaqYGzqXbna
	RKb7pJTrn6LeP
X-Received: by 2002:a05:6a00:14d5:b0:8f2:37f8:685e with SMTP id d2e1a72fcca58-8f274c10764mr3569966b3a.3.1797997405592;
        Tue, 22 Dec 2026 19:43:25 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.43.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:43:25 -0800 (PST)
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
Subject: [RFC PATCH v2 24/25] resctrl: Add KUnit tests for named policies
Date: Wed, 23 Dec 2026 11:39:19 +0800
Message-Id: <20261223033920.69380-25-cuiyunhui@bytedance.com>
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

Test parsing, composition and failure handling in the generic policy
layer independently of allocation hardware.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 fs/resctrl/.kunitconfig  |   6 +
 fs/resctrl/Kconfig       |  12 +
 fs/resctrl/internal.h    |   4 +
 fs/resctrl/policy.c      |   4 +
 fs/resctrl/policy_test.c | 865 +++++++++++++++++++++++++++++++++++++++
 fs/resctrl/rdtgroup.c    |   9 +
 6 files changed, 900 insertions(+)
 create mode 100644 fs/resctrl/.kunitconfig
 create mode 100644 fs/resctrl/policy_test.c

diff --git a/fs/resctrl/.kunitconfig b/fs/resctrl/.kunitconfig
new file mode 100644
index 000000000..e3340f3a8
--- /dev/null
+++ b/fs/resctrl/.kunitconfig
@@ -0,0 +1,6 @@
+CONFIG_KUNIT=y
+CONFIG_ARM64_MPAM=y
+CONFIG_ARM64_MPAM_DRIVER=y
+CONFIG_ARM64_MPAM_RESCTRL_FS=y
+CONFIG_RESCTRL_FS=y
+CONFIG_RESCTRL_FS_KUNIT_TEST=y
diff --git a/fs/resctrl/Kconfig b/fs/resctrl/Kconfig
index 21671301b..2724bb7ba 100644
--- a/fs/resctrl/Kconfig
+++ b/fs/resctrl/Kconfig
@@ -37,3 +37,15 @@ config RESCTRL_RMID_DEPENDS_ON_CLOSID
 	  Enabled by the architecture when the RMID values depend on the CLOSID.
 	  This causes the CLOSID allocator to search for CLOSID with clean
 	  RMID.
+
+config RESCTRL_FS_KUNIT_TEST
+	bool "KUnit tests for resctrl named policies" if !KUNIT_ALL_TESTS
+	depends on KUNIT=y
+	depends on RESCTRL_FS
+	default KUNIT_ALL_TESTS
+	help
+	  Tests generic named allocation policies, composition, parser
+	  validation, group bindings and backend error propagation using
+	  a mock policy backend. This does not add a filesystem ABI.
+
+	  If unsure, say N.
diff --git a/fs/resctrl/internal.h b/fs/resctrl/internal.h
index b04b84e9d..9562d55e4 100644
--- a/fs/resctrl/internal.h
+++ b/fs/resctrl/internal.h
@@ -353,6 +353,10 @@ extern enum resctrl_event_id mba_mbps_default_event;
 
 void rdt_last_cmd_clear(void);
 
+#ifdef CONFIG_RESCTRL_FS_KUNIT_TEST
+void rdt_last_cmd_init(void);
+#endif
+
 void rdt_last_cmd_puts(const char *s);
 
 __printf(1, 2)
diff --git a/fs/resctrl/policy.c b/fs/resctrl/policy.c
index 735da62f8..19defed89 100644
--- a/fs/resctrl/policy.c
+++ b/fs/resctrl/policy.c
@@ -970,3 +970,7 @@ void resctrl_policy_teardown(void)
 	WRITE_ONCE(policies_dir, NULL);
 	WRITE_ONCE(policy_ops, NULL);
 }
+
+#ifdef CONFIG_RESCTRL_FS_KUNIT_TEST
+#include "policy_test.c"
+#endif
diff --git a/fs/resctrl/policy_test.c b/fs/resctrl/policy_test.c
new file mode 100644
index 000000000..0175a839a
--- /dev/null
+++ b/fs/resctrl/policy_test.c
@@ -0,0 +1,865 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * This file is included into policy.c so it can exercise the generic policy
+ * model directly without adding test-only interfaces to the production code.
+ */
+
+#include <linux/cpu.h>
+#include <kunit/test.h>
+
+struct policy_test_fixture {
+	struct rdt_resource res;
+	struct rdt_ctrl_domain dom[2];
+	struct resctrl_schema schema;
+	struct rdt_resource mb_res;
+	struct rdt_ctrl_domain mb_dom;
+	struct resctrl_schema mb_schema;
+	struct rdtgroup group[2];
+	struct resctrl_policy policy;
+	struct resctrl_group_policy state[2];
+	struct resctrl_policy *selected[2][2];
+	bool l3_schema_added;
+	bool mb_schema_added;
+	bool state_added[2];
+};
+
+static bool mock_supports = true;
+static u32 mock_num_closid = 8;
+static int mock_init_ret;
+static int mock_apply_ret;
+static int mock_retire_ret;
+static int mock_get_ret;
+static u32 mock_get_value;
+static unsigned int mock_init_calls;
+static unsigned int mock_apply_calls;
+static unsigned int mock_retire_calls;
+static u32 mock_init_closid;
+static u32 mock_retire_closid;
+static bool mock_init_private;
+static bool mock_retire_private;
+static unsigned int mock_update_count;
+static u32 mock_update_closids[2];
+static struct resctrl_policy_control mock_seen[8];
+static unsigned int mock_seen_count;
+
+static bool mock_supports_domain(struct rdt_resource *r, struct rdt_ctrl_domain *d)
+{
+	return mock_supports;
+}
+
+static u32 mock_num_closid_fn(void)
+{
+	return mock_num_closid;
+}
+
+static int mock_init(u32 closid, bool private)
+{
+	mock_init_calls++;
+	mock_init_closid = closid;
+	mock_init_private = private;
+	return mock_init_ret;
+}
+
+static int mock_apply(const struct resctrl_policy_update *updates, unsigned int count)
+{
+	unsigned int i, j;
+
+	mock_apply_calls++;
+	mock_update_count = count;
+	mock_seen_count = 0;
+	for (i = 0; i < count && i < ARRAY_SIZE(mock_update_closids); i++) {
+		mock_update_closids[i] = updates[i].closid;
+		for (j = 0; j < updates[i].num_controls &&
+		     mock_seen_count < ARRAY_SIZE(mock_seen); j++)
+			mock_seen[mock_seen_count++] = updates[i].controls[j];
+	}
+	return mock_apply_ret;
+}
+
+static int mock_retire(u32 closid, bool private)
+{
+	mock_retire_calls++;
+	mock_retire_closid = closid;
+	mock_retire_private = private;
+	return mock_retire_ret;
+}
+
+static int mock_get_config(struct rdt_resource *r, struct rdt_ctrl_domain *d,
+			   u32 closid, enum resctrl_conf_type type, u32 *value)
+{
+	if (mock_get_ret)
+		return mock_get_ret;
+	*value = mock_get_value;
+	return 0;
+}
+
+static const struct resctrl_policy_ops mock_ops = {
+	.supports_domain	= mock_supports_domain,
+	.num_closid		= mock_num_closid_fn,
+	.init			= mock_init,
+	.apply			= mock_apply,
+	.retire			= mock_retire,
+	.get_config		= mock_get_config,
+};
+
+static void mock_reset(void)
+{
+	mock_supports = true;
+	mock_num_closid = 8;
+	mock_init_ret = 0;
+	mock_apply_ret = 0;
+	mock_retire_ret = 0;
+	mock_get_ret = 0;
+	mock_get_value = 0;
+	mock_init_calls = 0;
+	mock_apply_calls = 0;
+	mock_retire_calls = 0;
+	mock_init_closid = 0;
+	mock_retire_closid = 0;
+	mock_init_private = false;
+	mock_retire_private = false;
+	mock_update_count = 0;
+	mock_seen_count = 0;
+	memset(mock_update_closids, 0, sizeof(mock_update_closids));
+	memset(mock_seen, 0, sizeof(mock_seen));
+}
+
+static void policy_test_lock(void)
+{
+	cpus_read_lock();
+	mutex_lock(&rdtgroup_mutex);
+}
+
+static void policy_test_unlock(void)
+{
+	mutex_unlock(&rdtgroup_mutex);
+	cpus_read_unlock();
+}
+
+static void policy_test_cleanup(void *ctx)
+{
+	struct policy_test_fixture *fx = ctx;
+	int i;
+
+	policy_test_lock();
+	if (!policy_ops)
+		policy_ops = &mock_ops;
+	for (i = 0; i < 2; i++)
+		if (fx->group[i].policy)
+			resctrl_policy_retire_group(&fx->group[i]);
+	for (i = 0; i < 2; i++) {
+		if (fx->state_added[i])
+			list_del_init(&fx->state[i].list);
+		list_del_init(&fx->dom[i].hdr.list);
+	}
+	if (fx->l3_schema_added)
+		list_del_init(&fx->schema.list);
+	if (fx->mb_schema_added)
+		list_del_init(&fx->mb_schema.list);
+	list_del_init(&fx->mb_dom.hdr.list);
+
+	INIT_LIST_HEAD(&resctrl_policies);
+	INIT_LIST_HEAD(&resctrl_policy_groups);
+	policy_ops = NULL;
+	policy_cleanup_failed = false;
+	policies_dir = NULL;
+	policy_groups_dir = NULL;
+	kfree(fx->policy.controls);
+	fx->policy.controls = NULL;
+	policy_test_unlock();
+}
+
+static struct policy_test_fixture *policy_fixture_init(struct kunit *test)
+{
+	struct policy_test_fixture *fx;
+	int i;
+
+	fx = kunit_kzalloc(test, sizeof(*fx), GFP_KERNEL);
+	if (!fx)
+		return NULL;
+
+	mock_reset();
+	policy_test_lock();
+	if (resctrl_mounted || rdtgroup_default.kn || policy_cleanup_failed) {
+		policy_test_unlock();
+		kunit_skip(test, "resctrl is mounted or quarantined");
+	}
+	rdt_last_cmd_init();
+	INIT_LIST_HEAD(&resctrl_policies);
+	INIT_LIST_HEAD(&resctrl_policy_groups);
+	policy_ops = &mock_ops;
+	policy_cleanup_failed = false;
+	policies_dir = NULL;
+	policy_groups_dir = NULL;
+
+	INIT_LIST_HEAD(&fx->res.ctrl_domains);
+	fx->res.rid = RDT_RESOURCE_L3;
+	fx->res.name = "L3";
+	fx->res.alloc_capable = true;
+	fx->res.schema_fmt = RESCTRL_SCHEMA_BITMAP;
+	fx->res.cache.cbm_len = 8;
+	fx->res.cache.min_cbm_bits = 1;
+	fx->res.cache.arch_has_sparse_bitmasks = true;
+	fx->res.policy_ops = &mock_ops;
+	for (i = 0; i < 2; i++) {
+		fx->dom[i].hdr.id = i;
+		fx->dom[i].hdr.type = RESCTRL_CTRL_DOMAIN;
+		fx->dom[i].hdr.rid = RDT_RESOURCE_L3;
+		INIT_LIST_HEAD(&fx->dom[i].hdr.list);
+		list_add_tail(&fx->dom[i].hdr.list, &fx->res.ctrl_domains);
+	}
+	strscpy(fx->schema.name, "L3", sizeof(fx->schema.name));
+	fx->schema.fmt_str = "%d=%x";
+	fx->schema.conf_type = CDP_NONE;
+	fx->schema.res = &fx->res;
+	fx->schema.num_closid = 8;
+	INIT_LIST_HEAD(&fx->schema.list);
+	list_add_tail(&fx->schema.list, &resctrl_schema_all);
+	fx->l3_schema_added = true;
+
+	INIT_LIST_HEAD(&fx->mb_res.ctrl_domains);
+	fx->mb_res.rid = RDT_RESOURCE_MBA;
+	fx->mb_res.name = "MB";
+	fx->mb_res.alloc_capable = true;
+	fx->mb_res.schema_fmt = RESCTRL_SCHEMA_RANGE;
+	fx->mb_res.membw.min_bw = 0;
+	fx->mb_res.membw.max_bw = 100;
+	fx->mb_res.membw.bw_gran = 1;
+	fx->mb_res.policy_ops = &mock_ops;
+	fx->mb_dom.hdr.id = 0;
+	fx->mb_dom.hdr.type = RESCTRL_CTRL_DOMAIN;
+	fx->mb_dom.hdr.rid = RDT_RESOURCE_MBA;
+	INIT_LIST_HEAD(&fx->mb_dom.hdr.list);
+	list_add_tail(&fx->mb_dom.hdr.list, &fx->mb_res.ctrl_domains);
+	strscpy(fx->mb_schema.name, "MB", sizeof(fx->mb_schema.name));
+	fx->mb_schema.fmt_str = "%d=%u";
+	fx->mb_schema.conf_type = CDP_NONE;
+	fx->mb_schema.res = &fx->mb_res;
+	fx->mb_schema.num_closid = 8;
+	INIT_LIST_HEAD(&fx->mb_schema.list);
+	list_add_tail(&fx->mb_schema.list, &resctrl_schema_all);
+	fx->mb_schema_added = true;
+
+	for (i = 0; i < 2; i++) {
+		fx->group[i].closid = 3 + i;
+		fx->state[i].group = &fx->group[i];
+		INIT_LIST_HEAD(&fx->state[i].list);
+	}
+	INIT_LIST_HEAD(&fx->policy.list);
+	policy_test_unlock();
+
+	if (kunit_add_action_or_reset(test, policy_test_cleanup, fx))
+		return NULL;
+	return fx;
+}
+
+static void fixture_add_group(struct policy_test_fixture *fx, int idx,
+			      struct resctrl_policy *policy)
+{
+	fx->selected[idx][0] = policy;
+	fx->state[idx].selected = fx->selected[idx];
+	fx->state[idx].num_selected = 1;
+	fx->state[idx].managed = true;
+	policy_test_lock();
+	list_add_tail(&fx->state[idx].list, &resctrl_policy_groups);
+	fx->state_added[idx] = true;
+	policy_test_unlock();
+}
+
+static struct resctrl_policy_control *
+find_control(struct resctrl_policy_control *controls, unsigned int count,
+	     struct rdt_resource *res, u32 domain)
+{
+	unsigned int i;
+
+	for (i = 0; i < count; i++)
+		if (controls[i].res == res && controls[i].domain_id == domain)
+			return &controls[i];
+	return NULL;
+}
+
+static void test_parse_line_valid(struct kunit *test)
+{
+	struct policy_test_fixture *fx = policy_fixture_init(test);
+	struct resctrl_policy_control *controls = NULL;
+	unsigned int count = 0;
+	char buf[] = " L3 :0= 3 ;";
+	char *line = buf;
+	int ret;
+
+	KUNIT_ASSERT_NOT_NULL(test, fx);
+	policy_test_lock();
+	ret = resctrl_policy_parse_line(line, &controls, &count);
+	policy_test_unlock();
+
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, count, 1U);
+	KUNIT_ASSERT_NOT_NULL(test, controls);
+	KUNIT_EXPECT_PTR_EQ(test, controls[0].res, &fx->res);
+	KUNIT_EXPECT_EQ(test, controls[0].domain_id, 0U);
+	KUNIT_EXPECT_EQ(test, controls[0].value, 3U);
+	kfree(controls);
+}
+
+KUNIT_DEFINE_ACTION_WRAPPER(policy_test_kfree, kfree, const void *);
+
+static void test_parse_line_multiple_domains(struct kunit *test)
+{
+	struct policy_test_fixture *fx = policy_fixture_init(test);
+	struct resctrl_policy_control *controls = NULL;
+	struct resctrl_policy_control *found;
+	unsigned int count = 0;
+	char buf[] = "L3:0=1;1=2";
+	char *line = buf;
+	int ret;
+
+	KUNIT_ASSERT_NOT_NULL(test, fx);
+	policy_test_lock();
+	ret = resctrl_policy_parse_line(line, &controls, &count);
+	policy_test_unlock();
+
+	KUNIT_ASSERT_EQ(test, kunit_add_action_or_reset(test, policy_test_kfree,
+							controls), 0);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	KUNIT_ASSERT_EQ(test, count, 2U);
+	found = find_control(controls, count, &fx->res, 0);
+	KUNIT_ASSERT_NOT_NULL(test, found);
+	KUNIT_EXPECT_EQ(test, found->value, 1U);
+	found = find_control(controls, count, &fx->res, 1);
+	KUNIT_ASSERT_NOT_NULL(test, found);
+	KUNIT_EXPECT_EQ(test, found->value, 2U);
+}
+
+static void test_parse_line_bandwidth(struct kunit *test)
+{
+	struct policy_test_fixture *fx = policy_fixture_init(test);
+	struct resctrl_policy_control *controls = NULL;
+	unsigned int count = 0;
+	char valid[] = "MB:0=50";
+	char invalid[] = "MB:0=101";
+	char *line;
+	int ret;
+
+	KUNIT_ASSERT_NOT_NULL(test, fx);
+	line = valid;
+	policy_test_lock();
+	ret = resctrl_policy_parse_line(line, &controls, &count);
+	policy_test_unlock();
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, count, 1U);
+	KUNIT_ASSERT_NOT_NULL(test, controls);
+	KUNIT_EXPECT_PTR_EQ(test, controls[0].res, &fx->mb_res);
+	KUNIT_EXPECT_EQ(test, controls[0].value, 50U);
+	kfree(controls);
+
+	controls = NULL;
+	count = 0;
+	line = invalid;
+	policy_test_lock();
+	ret = resctrl_policy_parse_line(line, &controls, &count);
+	policy_test_unlock();
+	KUNIT_EXPECT_EQ(test, ret, -EINVAL);
+	kfree(controls);
+}
+
+static void test_parse_line_invalid_resource(struct kunit *test)
+{
+	struct policy_test_fixture *fx = policy_fixture_init(test);
+	struct resctrl_policy_control *controls = NULL;
+	unsigned int count = 0;
+	char unknown[] = "L2:0=1";
+	char missing_colon[] = "L3";
+	char empty[] = "";
+	char *line;
+
+	KUNIT_ASSERT_NOT_NULL(test, fx);
+	line = unknown;
+	policy_test_lock();
+	KUNIT_EXPECT_EQ(test, resctrl_policy_parse_line(line, &controls, &count), -EINVAL);
+	policy_test_unlock();
+	line = missing_colon;
+	policy_test_lock();
+	KUNIT_EXPECT_EQ(test, resctrl_policy_parse_line(line, &controls, &count), -EINVAL);
+	policy_test_unlock();
+	line = empty;
+	policy_test_lock();
+	KUNIT_EXPECT_EQ(test, resctrl_policy_parse_line(line, &controls, &count), -EINVAL);
+	policy_test_unlock();
+	kfree(controls);
+}
+
+static void test_parse_line_invalid_domain(struct kunit *test)
+{
+	struct policy_test_fixture *fx = policy_fixture_init(test);
+	struct resctrl_policy_control *controls = NULL;
+	unsigned int count = 0;
+	char missing_domain[] = "L3:2=1";
+	char empty_mask[] = "L3:0=0";
+	char wide_mask[] = "L3:0=100";
+	char unsupported[] = "L3:0=1";
+	char *line;
+
+	KUNIT_ASSERT_NOT_NULL(test, fx);
+	line = missing_domain;
+	policy_test_lock();
+	KUNIT_EXPECT_EQ(test, resctrl_policy_parse_line(line, &controls, &count), -ENOENT);
+	policy_test_unlock();
+	line = empty_mask;
+	policy_test_lock();
+	KUNIT_EXPECT_EQ(test, resctrl_policy_parse_line(line, &controls, &count), -EINVAL);
+	policy_test_unlock();
+	line = wide_mask;
+	policy_test_lock();
+	KUNIT_EXPECT_EQ(test, resctrl_policy_parse_line(line, &controls, &count), -EINVAL);
+	policy_test_unlock();
+
+	mock_supports = false;
+	line = unsupported;
+	policy_test_lock();
+	KUNIT_EXPECT_EQ(test, resctrl_policy_parse_line(line, &controls, &count), -EOPNOTSUPP);
+	policy_test_unlock();
+	mock_supports = true;
+	kfree(controls);
+}
+
+static void test_parse_line_duplicate_domain(struct kunit *test)
+{
+	struct policy_test_fixture *fx = policy_fixture_init(test);
+	struct resctrl_policy_control *controls = NULL;
+	unsigned int count = 0;
+	char buf[] = "L3:0=1;0=2";
+	char *line = buf;
+
+	KUNIT_ASSERT_NOT_NULL(test, fx);
+	policy_test_lock();
+	KUNIT_EXPECT_EQ(test, resctrl_policy_parse_line(line, &controls, &count), -EINVAL);
+	policy_test_unlock();
+	kfree(controls);
+}
+
+static void test_merge_controls(struct kunit *test)
+{
+	struct policy_test_fixture *fx = policy_fixture_init(test);
+	struct resctrl_policy_control old_controls[2];
+	struct resctrl_policy policy = { 0 };
+	struct resctrl_policy_control *controls;
+	struct resctrl_policy_control *found;
+	unsigned int count;
+	int ret;
+
+	KUNIT_ASSERT_NOT_NULL(test, fx);
+	old_controls[0].res = &fx->res;
+	old_controls[0].domain_id = 0;
+	old_controls[0].value = 1;
+	old_controls[1].res = &fx->res;
+	old_controls[1].domain_id = 1;
+	old_controls[1].value = 2;
+	policy.controls = old_controls;
+	policy.num_controls = 2;
+
+	controls = kmalloc_array(1, sizeof(*controls), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, controls);
+	controls[0].res = &fx->res;
+	controls[0].domain_id = 0;
+	controls[0].value = 3;
+	count = 1;
+	ret = resctrl_policy_merge_controls(&policy, &controls, &count);
+	KUNIT_ASSERT_EQ(test, kunit_add_action_or_reset(test, policy_test_kfree,
+							controls), 0);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	KUNIT_ASSERT_EQ(test, count, 2U);
+	found = find_control(controls, count, &fx->res, 0);
+	KUNIT_ASSERT_NOT_NULL(test, found);
+	KUNIT_EXPECT_EQ(test, found->value, 3U);
+	found = find_control(controls, count, &fx->res, 1);
+	KUNIT_ASSERT_NOT_NULL(test, found);
+	KUNIT_EXPECT_EQ(test, found->value, 2U);
+
+	controls = kmalloc_array(2, sizeof(*controls), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, controls);
+	controls[0].res = &fx->res;
+	controls[0].domain_id = 0;
+	controls[0].value = 7;
+	controls[1].res = &fx->res;
+	controls[1].domain_id = 1;
+	controls[1].value = 8;
+	count = 2;
+	ret = resctrl_policy_merge_controls(&policy, &controls, &count);
+	KUNIT_ASSERT_EQ(test, kunit_add_action_or_reset(test, policy_test_kfree,
+							controls), 0);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	KUNIT_ASSERT_EQ(test, count, 2U);
+	found = find_control(controls, count, &fx->res, 0);
+	KUNIT_ASSERT_NOT_NULL(test, found);
+	KUNIT_EXPECT_EQ(test, found->value, 7U);
+	found = find_control(controls, count, &fx->res, 1);
+	KUNIT_ASSERT_NOT_NULL(test, found);
+	KUNIT_EXPECT_EQ(test, found->value, 8U);
+}
+
+static void test_compose_disjoint(struct kunit *test)
+{
+	struct policy_test_fixture *fx = policy_fixture_init(test);
+	struct resctrl_policy_control cache_control;
+	struct resctrl_policy_control bw_control;
+	struct resctrl_policy cache = { 0 };
+	struct resctrl_policy bw = { 0 };
+	struct resctrl_policy *selected[2] = { &cache, &bw };
+	struct resctrl_policy_update update = { 0 };
+	struct resctrl_policy_control *found;
+	int ret;
+
+	KUNIT_ASSERT_NOT_NULL(test, fx);
+	cache_control.res = &fx->res;
+	cache_control.domain_id = 0;
+	cache_control.value = 1;
+	bw_control.res = &fx->mb_res;
+	bw_control.domain_id = 0;
+	bw_control.value = 2;
+	cache.controls = &cache_control;
+	cache.num_controls = 1;
+	bw.controls = &bw_control;
+	bw.num_controls = 1;
+
+	policy_test_lock();
+	ret = resctrl_policy_compose(selected, 2, NULL, NULL, 0, &update);
+	policy_test_unlock();
+	KUNIT_ASSERT_EQ(test, kunit_add_action_or_reset(test, policy_test_kfree,
+							(void *)update.controls), 0);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	KUNIT_ASSERT_EQ(test, update.num_controls, 2U);
+	found = find_control((struct resctrl_policy_control *)update.controls,
+			     update.num_controls, &fx->res, 0);
+	KUNIT_ASSERT_NOT_NULL(test, found);
+	KUNIT_EXPECT_EQ(test, found->value, 1U);
+	found = find_control((struct resctrl_policy_control *)update.controls,
+			     update.num_controls, &fx->mb_res, 0);
+	KUNIT_ASSERT_NOT_NULL(test, found);
+	KUNIT_EXPECT_EQ(test, found->value, 2U);
+}
+
+static void test_compose_overlap(struct kunit *test)
+{
+	struct policy_test_fixture *fx = policy_fixture_init(test);
+	struct resctrl_policy_control first_control;
+	struct resctrl_policy_control second_control;
+	struct resctrl_policy first = { 0 };
+	struct resctrl_policy second = { 0 };
+	struct resctrl_policy *selected[2] = { &first, &second };
+	struct resctrl_policy_update update = { 0 };
+	int ret;
+
+	KUNIT_ASSERT_NOT_NULL(test, fx);
+	first_control.res = &fx->res;
+	first_control.domain_id = 0;
+	first_control.value = 1;
+	second_control.res = &fx->res;
+	second_control.domain_id = 0;
+	second_control.value = 2;
+	first.controls = &first_control;
+	first.num_controls = 1;
+	second.controls = &second_control;
+	second.num_controls = 1;
+
+	policy_test_lock();
+	ret = resctrl_policy_compose(selected, 2, NULL, NULL, 0, &update);
+	policy_test_unlock();
+	KUNIT_EXPECT_EQ(test, ret, -EINVAL);
+	KUNIT_EXPECT_NULL(test, update.controls);
+}
+
+static void test_compose_edited_pending(struct kunit *test)
+{
+	struct policy_test_fixture *fx = policy_fixture_init(test);
+	struct resctrl_policy_control cache_control;
+	struct resctrl_policy_control bw_control;
+	struct resctrl_policy_control pending;
+	struct resctrl_policy cache = { 0 };
+	struct resctrl_policy bw = { 0 };
+	struct resctrl_policy *selected[2] = { &cache, &bw };
+	struct resctrl_policy_update update = { 0 };
+	struct resctrl_policy_control *found;
+	int ret;
+
+	KUNIT_ASSERT_NOT_NULL(test, fx);
+	cache_control.res = &fx->res;
+	cache_control.domain_id = 0;
+	cache_control.value = 1;
+	bw_control.res = &fx->mb_res;
+	bw_control.domain_id = 0;
+	bw_control.value = 2;
+	pending.res = &fx->res;
+	pending.domain_id = 0;
+	pending.value = 9;
+	cache.controls = &cache_control;
+	cache.num_controls = 1;
+	bw.controls = &bw_control;
+	bw.num_controls = 1;
+
+	policy_test_lock();
+	ret = resctrl_policy_compose(selected, 2, &cache, &pending, 1, &update);
+	policy_test_unlock();
+	KUNIT_ASSERT_EQ(test, kunit_add_action_or_reset(test, policy_test_kfree,
+							(void *)update.controls), 0);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	KUNIT_ASSERT_EQ(test, update.num_controls, 2U);
+	found = find_control((struct resctrl_policy_control *)update.controls,
+			     update.num_controls, &fx->res, 0);
+	KUNIT_ASSERT_NOT_NULL(test, found);
+	KUNIT_EXPECT_EQ(test, found->value, 9U);
+	found = find_control((struct resctrl_policy_control *)update.controls,
+			     update.num_controls, &fx->mb_res, 0);
+	KUNIT_ASSERT_NOT_NULL(test, found);
+	KUNIT_EXPECT_EQ(test, found->value, 2U);
+}
+
+static void test_edit_propagates_to_groups(struct kunit *test)
+{
+	struct policy_test_fixture *fx = policy_fixture_init(test);
+	struct resctrl_policy_control pending[2];
+	int ret;
+
+	KUNIT_ASSERT_NOT_NULL(test, fx);
+	pending[0].res = &fx->res;
+	pending[0].domain_id = 0;
+	pending[0].value = 5;
+	pending[1].res = &fx->mb_res;
+	pending[1].domain_id = 0;
+	pending[1].value = 7;
+	fixture_add_group(fx, 0, &fx->policy);
+	fixture_add_group(fx, 1, &fx->policy);
+
+	policy_test_lock();
+	ret = resctrl_policy_edit(&fx->policy, pending, 2);
+	policy_test_unlock();
+
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, mock_apply_calls, 1U);
+	KUNIT_EXPECT_EQ(test, mock_update_count, 2U);
+	KUNIT_EXPECT_EQ(test, mock_update_closids[0], 3U);
+	KUNIT_EXPECT_EQ(test, mock_update_closids[1], 4U);
+	KUNIT_EXPECT_EQ(test, mock_seen_count, 4U);
+}
+
+static void test_edit_without_groups(struct kunit *test)
+{
+	struct policy_test_fixture *fx = policy_fixture_init(test);
+	struct resctrl_policy_control pending;
+	int ret;
+
+	KUNIT_ASSERT_NOT_NULL(test, fx);
+	pending.res = &fx->res;
+	pending.domain_id = 0;
+	pending.value = 5;
+
+	policy_test_lock();
+	ret = resctrl_policy_edit(&fx->policy, &pending, 1);
+	policy_test_unlock();
+
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, mock_apply_calls, 0U);
+}
+
+static void test_edit_apply_failure(struct kunit *test)
+{
+	struct policy_test_fixture *fx = policy_fixture_init(test);
+	struct resctrl_policy_control pending;
+	int ret;
+
+	KUNIT_ASSERT_NOT_NULL(test, fx);
+	pending.res = &fx->res;
+	pending.domain_id = 0;
+	pending.value = 5;
+	fixture_add_group(fx, 0, &fx->policy);
+	mock_apply_ret = -EIO;
+
+	policy_test_lock();
+	ret = resctrl_policy_edit(&fx->policy, &pending, 1);
+	policy_test_unlock();
+
+	KUNIT_EXPECT_EQ(test, ret, -EIO);
+	KUNIT_EXPECT_EQ(test, mock_apply_calls, 1U);
+}
+
+static void test_init_retire_group(struct kunit *test)
+{
+	struct policy_test_fixture *fx = policy_fixture_init(test);
+	int ret;
+
+	KUNIT_ASSERT_NOT_NULL(test, fx);
+	policy_test_lock();
+	ret = resctrl_policy_init_group(&fx->group[0], true);
+	policy_test_unlock();
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_ASSERT_NOT_NULL(test, fx->group[0].policy);
+	KUNIT_EXPECT_TRUE(test, fx->group[0].policy->managed);
+	KUNIT_EXPECT_EQ(test, mock_init_calls, 1U);
+	KUNIT_EXPECT_EQ(test, mock_init_closid, 3U);
+	KUNIT_EXPECT_FALSE(test, mock_init_private);
+
+	policy_test_lock();
+	ret = resctrl_policy_retire_group(&fx->group[0]);
+	policy_test_unlock();
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_NULL(test, fx->group[0].policy);
+	KUNIT_EXPECT_EQ(test, mock_retire_calls, 1U);
+	KUNIT_EXPECT_EQ(test, mock_retire_closid, 3U);
+	KUNIT_EXPECT_FALSE(test, mock_retire_private);
+
+	policy_test_lock();
+	ret = resctrl_policy_init_group(&fx->group[1], false);
+	policy_test_unlock();
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_ASSERT_NOT_NULL(test, fx->group[1].policy);
+	KUNIT_EXPECT_FALSE(test, fx->group[1].policy->managed);
+	KUNIT_EXPECT_EQ(test, mock_init_closid, 4U);
+	KUNIT_EXPECT_TRUE(test, mock_init_private);
+
+	policy_test_lock();
+	ret = resctrl_policy_retire_group(&fx->group[1]);
+	policy_test_unlock();
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_NULL(test, fx->group[1].policy);
+	KUNIT_EXPECT_EQ(test, mock_retire_closid, 4U);
+	KUNIT_EXPECT_TRUE(test, mock_retire_private);
+}
+
+static void test_init_group_without_policy_ops(struct kunit *test)
+{
+	struct policy_test_fixture *fx = policy_fixture_init(test);
+	int ret;
+
+	KUNIT_ASSERT_NOT_NULL(test, fx);
+	policy_test_lock();
+	policy_ops = NULL;
+	ret = resctrl_policy_init_group(&fx->group[0], false);
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_NULL(test, fx->group[0].policy);
+	ret = resctrl_policy_init_group(&fx->group[0], true);
+	KUNIT_EXPECT_EQ(test, ret, -EOPNOTSUPP);
+	policy_test_unlock();
+}
+
+static void test_retire_failure_quarantines(struct kunit *test)
+{
+	struct policy_test_fixture *fx = policy_fixture_init(test);
+	int ret;
+
+	KUNIT_ASSERT_NOT_NULL(test, fx);
+	policy_test_lock();
+	ret = resctrl_policy_init_group(&fx->group[0], true);
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	mock_retire_ret = -EIO;
+	ret = resctrl_policy_retire_group(&fx->group[0]);
+	policy_test_unlock();
+
+	KUNIT_EXPECT_EQ(test, ret, -EIO);
+	KUNIT_EXPECT_NULL(test, fx->group[0].policy);
+	policy_test_lock();
+	KUNIT_EXPECT_TRUE(test, resctrl_policy_broken());
+	policy_test_unlock();
+}
+
+static void test_get_config(struct kunit *test)
+{
+	struct policy_test_fixture *fx = policy_fixture_init(test);
+	u32 value = 0;
+	int ret;
+
+	KUNIT_ASSERT_NOT_NULL(test, fx);
+	mock_get_ret = -EIO;
+	policy_test_lock();
+	ret = resctrl_policy_get_config(&fx->schema, &fx->dom[0], 3, &value);
+	policy_test_unlock();
+	KUNIT_EXPECT_EQ(test, ret, -EIO);
+
+	mock_get_ret = 0;
+	mock_get_value = 0x5a;
+	policy_test_lock();
+	ret = resctrl_policy_get_config(&fx->schema, &fx->dom[0], 3, &value);
+	policy_test_unlock();
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, value, 0x5aU);
+}
+
+static void test_request_count_and_supports_domain(struct kunit *test)
+{
+	struct policy_test_fixture *fx = policy_fixture_init(test);
+	u32 count;
+
+	KUNIT_ASSERT_NOT_NULL(test, fx);
+	policy_test_lock();
+	mock_num_closid = 12;
+	count = resctrl_policy_request_count();
+	KUNIT_EXPECT_EQ(test, count, 12U);
+
+	policy_ops = NULL;
+	count = resctrl_policy_request_count();
+	KUNIT_EXPECT_EQ(test, count, 0U);
+
+	policy_ops = &mock_ops;
+	fx->res.policy_ops = &mock_ops;
+	mock_supports = true;
+	KUNIT_EXPECT_TRUE(test, resctrl_policy_supports_domain(&fx->res, &fx->dom[0]));
+	mock_supports = false;
+	KUNIT_EXPECT_FALSE(test, resctrl_policy_supports_domain(&fx->res, &fx->dom[0]));
+	policy_ops = NULL;
+	KUNIT_EXPECT_FALSE(test, resctrl_policy_supports_domain(&fx->res, &fx->dom[0]));
+	policy_test_unlock();
+}
+
+static void test_managed_and_broken(struct kunit *test)
+{
+	struct resctrl_group_policy state = { 0 };
+	struct rdtgroup group = { 0 };
+
+	state.managed = true;
+	group.policy = &state;
+	KUNIT_EXPECT_TRUE(test, resctrl_policy_managed(&group));
+	state.managed = false;
+	KUNIT_EXPECT_FALSE(test, resctrl_policy_managed(&group));
+	group.policy = NULL;
+	KUNIT_EXPECT_FALSE(test, resctrl_policy_managed(&group));
+
+	policy_test_lock();
+	if (policy_cleanup_failed) {
+		policy_test_unlock();
+		kunit_skip(test, "resctrl has quarantined request IDs");
+	}
+	policy_cleanup_failed = true;
+	KUNIT_EXPECT_TRUE(test, resctrl_policy_broken());
+	policy_cleanup_failed = false;
+	KUNIT_EXPECT_FALSE(test, resctrl_policy_broken());
+	policy_test_unlock();
+}
+
+static struct kunit_case resctrl_policy_test_cases[] = {
+	KUNIT_CASE(test_parse_line_valid),
+	KUNIT_CASE(test_parse_line_multiple_domains),
+	KUNIT_CASE(test_parse_line_bandwidth),
+	KUNIT_CASE(test_parse_line_invalid_resource),
+	KUNIT_CASE(test_parse_line_invalid_domain),
+	KUNIT_CASE(test_parse_line_duplicate_domain),
+	KUNIT_CASE(test_merge_controls),
+	KUNIT_CASE(test_compose_disjoint),
+	KUNIT_CASE(test_compose_overlap),
+	KUNIT_CASE(test_compose_edited_pending),
+	KUNIT_CASE(test_edit_propagates_to_groups),
+	KUNIT_CASE(test_edit_without_groups),
+	KUNIT_CASE(test_edit_apply_failure),
+	KUNIT_CASE(test_init_retire_group),
+	KUNIT_CASE(test_init_group_without_policy_ops),
+	KUNIT_CASE(test_retire_failure_quarantines),
+	KUNIT_CASE(test_get_config),
+	KUNIT_CASE(test_request_count_and_supports_domain),
+	KUNIT_CASE(test_managed_and_broken),
+	{}
+};
+
+static struct kunit_suite resctrl_policy_test_suite = {
+	.name = "resctrl_policy_test_suite",
+	.test_cases = resctrl_policy_test_cases,
+};
+
+/* The fixture installs global policy state. Do not let it race with mounts. */
+kunit_test_init_section_suite(resctrl_policy_test_suite);
diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index 915785186..8cb2eaf61 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -109,6 +109,15 @@ void rdt_last_cmd_printf(const char *fmt, ...)
 	va_end(ap);
 }
 
+#ifdef CONFIG_RESCTRL_FS_KUNIT_TEST
+void rdt_last_cmd_init(void)
+{
+	lockdep_assert_held(&rdtgroup_mutex);
+	seq_buf_init(&last_cmd_status, last_cmd_status_buf,
+		     sizeof(last_cmd_status_buf));
+}
+#endif
+
 void rdt_staged_configs_clear(void)
 {
 	struct rdt_ctrl_domain *dom;
-- 
2.39.2 (Apple Git-143)

