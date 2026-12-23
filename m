Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997291;
	b=pe5C2ylV3BoBefNnLwXEs0O5xqnSA6L93d9A8TdzAfEf8H57BF4LHrHZF5vmUov3ishw
	 Lo2GrQm5+ZX78inD2YbmP6DayclUGwpfD/IGP6/Pjpj84ZPhW7dbYIkAryPDmOHAUVhMV
	 n0EO6/EzGwHCogdF15jGtBUAXujfgb3fI/aF20sfCk0zldPIg689lQvCxyhI3VB0yCun/
	 VX9jQUznfvH465RDEg6XmvccqiWkjy8JDnLzmU/Q0sZDAKHP47dGfRcWUoLkNlwAEWmOg
	 /KO4BMGmmLKk9GjHsjsFrewIcLbvT5Kbi2R3yy8tEb3lH75qQJS0SOJkzrNo6aMJCEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zT1qlorJs4X0thEF19/9ftoqfFyETER3OeA8z+oyD34=;
	b=Kp2WjQCUhXCzmSJ0lgN1iOtFyittUr8v82QHA1RBdjjeO7v9HIBffQtyQYO96szk0z8n
	 Gtqxjrw/dZ9J+RAeWkvV7HdWS8Ny8a+d22LjgETNLcG3YmwrRQ9IGgKRFlkgq3RmtC2TZ
	 BWXWcCUGT+ISqro/SzoTCmgfGpwxYTLs1iBZRzGL34RjVgu7UqF7+pkdRXnL3a77dXPsr
	 iLPNMkH7uFAh3TJE2evkRD+AkrVEUxfylIFE1Ej1Cf25fGQSTEwhdcZcrrSp2jAu/Vwmd
	 qMyF/1N18As7jOEYBoG0aPH/kWkLCNQAqfSdFdJCUwkqySTDNhdnr8R7GVG19+vLqdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=jaiTGLee;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8327606A333
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 03:41:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8327606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=jaiTGLee
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so684686b3a.0
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 19:41:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997290; x=1798602090; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zT1qlorJs4X0thEF19/9ftoqfFyETER3OeA8z+oyD34=;
        b=jaiTGLeeRD0teSulSg2Wf7txghft9pO27N7uK9HE/Cs2ar9eCh1f71yDqnbhWzXaBt
         AtnuLJInMO0vIWNH4957DQqylgvcSLv2Va3kSgmbbDxT8C3DPnQDvyjMeL5QXfATjiqe
         tTSaAxI/K4+W6XuWFPjiI077FNucv/x8yH+25PWQqvlmBjp70i4AGB2KPhKg0iqFO6pl
         +1AgZsnf2MTZhORFKXyd7vYOdsfRd1aUqIXp54jvBQT60/DwG7vmu69gdOL+Vx3TCR5s
         pylDDqDbWLeJPfgRv+yEhvZigewkbbkf5/Whk6zwTelOFJzsTi/D8OK337OtiEDJfw3s
         RNIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997290; x=1798602090;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zT1qlorJs4X0thEF19/9ftoqfFyETER3OeA8z+oyD34=;
        b=NH2HvOzQ9hYg2cRCixNBw+zCef9Eo4ELZgbKwtdUeVn2zATY4YmVpliidXzZBfJI0A
         qppn1GRv54yv5+8CGhx3dTbtp0F3g65sFrD4zvk589j7YBmjEjulC9z++epU3hcHy4rq
         lhnqjS21O1Tprlb3DfpfdP7aVlzJEteyco0hzkMwv9bptDBomcPiTpCC+glfrNGAydF/
         1qfi3+GciZ5bX1ESitIVFZssVVl+pFmdjbEXaYDwFmnkG8nDVOqB9Rhq4ngBzeq0XelU
         4oMPVX+FLA4CbWFHPbe9oy1UxfFsX6fo2pBM+AH0vlq/sKaRv8xKqbuDVRUsj44dCPzu
         BNRg==
X-Forwarded-Encrypted: i=1; AL+hErGfpD/PZmMA5YVTP8Ep9/DHT7en3XUjXithrJbaJqTlDrNB5g+u3jiwcyXKud+MFzjzdaPjTJ7mAoNyFhANFm8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUzT2Zb7Dn7qWZIFnBZyLPQ7ZHXz4hthWQiKCfHOMsb/JhCnvt
	nTia737sy1gidEKQUMvA4qAiciRVwWn7QjguNNIEz0lCYsiPgrVU+wrqrEOgAMWleXY=
X-Gm-Gg: AZFdTZdeOlbLalTNEPW4xjthPqotr5efq/kPNKsGVAgl6JAUo7W0rEIygfbp0AlP1Lm
	jc0FAUwZeI3ztaBbVAYpI2iigU6m7J5nCmGQQ9ZM9SUScBCN8p4u8pal/a1cntJ/SPzqGXTwZCd
	wAYkWMVXyluqgw31J29iCEXsN/1Zt0vt+DcMleB58Hv0H3mU30coSl1g7Or160dPMu6vC1LwRPB
	ziImx42SG21uSKBAJtWcDSQugMMmSG22HA1z7wc5GhRH5rMlAlsPqLnRw5mQVsIXS+FtOFGJin4
	QeizAfI003EB9D2uAE2IVbLWCZqfTc4ZOMRmStXGRKFh2Ra+rsDbE6vZihKS7+/mSGuG7zq8eCr
	RyUkPau8yQo4PU96cOHZoNBRv91WSL1PXHv/IWWWF/AZTDuw1RqV53KUGxcRbdSAjmGGDIOYF3j
	6HyY9bWLzlUAXtS1w3f56J2AIcS9jlIEskq9XSo51P/LkNOA8VVPpeNZK4yLRpsms8HkHBQe8Uc
	9SpTxWqfcRY14CjShdDhVJzOqj2dRt2r+j5EHOSryx6QSf4aa/HvizzEdGXh9LFpgdPq2oZYlkD
	3cdEnR5TzoE3juvyrpqjMc2unuAf9HnuPVjefQ9faiILBkw7oDBJKEhGht+X0gHQESbP3xee6G9
	CWh/6YhCQm3zw
X-Received: by 2002:a05:6a00:1816:b0:8e0:632:bfe with SMTP id d2e1a72fcca58-8f274b9f829mr3706290b3a.8.1797997290075;
        Tue, 22 Dec 2026 19:41:30 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.41.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:41:29 -0800 (PST)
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
Subject: [RFC PATCH v2 12/25] arm_mpam: Add a per-scope allocator for policy entries
Date: Wed, 23 Dec 2026 11:39:07 +0800
Message-Id: <20261223033920.69380-13-cuiyunhui@bytedance.com>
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

Several request PARTIDs can share one allocation. Allocate entries
within each policy scope independently of the request IDs so they can be
shared and later reused.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 72 +++++++++++++++++++++++++++++++++
 drivers/resctrl/mpam_internal.h | 13 ++++++
 2 files changed, 85 insertions(+)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index ffa4e542f..651a65c34 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -543,6 +543,12 @@ mpam_class_find(u8 level_idx, enum mpam_class_types type)
 	return mpam_class_alloc(level_idx, type);
 }
 
+static void mpam_init_policies(struct mpam_component *comp)
+{
+	mutex_init(&comp->policy_lock);
+	xa_init_flags(&comp->policies, XA_FLAGS_ALLOC);
+}
+
 static struct mpam_component *
 mpam_component_alloc(struct mpam_class *class, int id)
 {
@@ -557,6 +563,7 @@ mpam_component_alloc(struct mpam_class *class, int id)
 
 	comp->comp_id = id;
 	INIT_LIST_HEAD_RCU(&comp->vmsc);
+	mpam_init_policies(comp);
 	/* Affinity is updated when RIS are added */
 	INIT_LIST_HEAD_RCU(&comp->class_list);
 	comp->class = class;
@@ -568,6 +575,17 @@ mpam_component_alloc(struct mpam_class *class, int id)
 
 static void __destroy_component_cfg(struct mpam_component *comp);
 
+static void mpam_destroy_policies(struct mpam_component *comp)
+{
+	struct mpam_policy *policy;
+	unsigned long index;
+
+	xa_for_each(&comp->policies, index, policy)
+		kfree(policy);
+	xa_destroy(&comp->policies);
+	mutex_destroy(&comp->policy_lock);
+}
+
 static void mpam_component_destroy(struct mpam_component *comp)
 {
 	struct mpam_class *class = comp->class;
@@ -575,6 +593,7 @@ static void mpam_component_destroy(struct mpam_component *comp)
 	lockdep_assert_held(&mpam_list_lock);
 
 	__destroy_component_cfg(comp);
+	mpam_destroy_policies(comp);
 
 	list_del_rcu(&comp->class_list);
 	add_to_garbage(comp);
@@ -2991,6 +3010,59 @@ static u16 mpam_limit_policy_partids(struct list_head *mscs, u16 legacy_max)
 	return capable ? max : legacy_max;
 }
 
+/*
+ * Allocate at the same internal index on all MSCs in a scope. Index zero
+ * belongs to its default policy. A request PARTID is allocated separately.
+ */
+struct mpam_policy *mpam_alloc_policy(struct mpam_component *comp)
+{
+	struct mpam_component *scope = comp->partid_scope;
+	struct mpam_policy *policy;
+	u32 intpartid;
+	int ret;
+
+	if (!scope || !scope->scope_nr_intpartids)
+		return ERR_PTR(-EOPNOTSUPP);
+	if (scope->scope_nr_intpartids == 1)
+		return ERR_PTR(-ENOSPC);
+
+	guard(mutex)(&scope->policy_lock);
+	if (scope->policy_mapping_failed)
+		return ERR_PTR(-EIO);
+
+	policy = kzalloc_obj(*policy);
+	if (!policy)
+		return ERR_PTR(-ENOMEM);
+
+	ret = xa_alloc(&scope->policies, &intpartid, policy,
+		       XA_LIMIT(1, scope->scope_nr_intpartids - 1), GFP_KERNEL);
+	if (ret) {
+		kfree(policy);
+		return ERR_PTR(ret == -EBUSY ? -ENOSPC : ret);
+	}
+
+	policy->scope = scope;
+	policy->intpartid = intpartid;
+
+	return policy;
+}
+
+int mpam_free_policy(struct mpam_policy *policy)
+{
+	struct mpam_component *scope = policy->scope;
+
+	guard(mutex)(&scope->policy_lock);
+	if (scope->policy_mapping_failed)
+		return -EIO;
+	if (policy->nr_bindings)
+		return -EBUSY;
+
+	xa_erase(&scope->policies, policy->intpartid);
+	kfree(policy);
+
+	return 0;
+}
+
 static char *mpam_errcode_names[16] = {
 	[MPAM_ERRCODE_NONE]			= "No error",
 	[MPAM_ERRCODE_PARTID_SEL_RANGE]		= "PARTID_SEL_Range",
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index e5a06aaeb..f09431cf8 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -17,6 +17,7 @@
 #include <linux/spinlock.h>
 #include <linux/srcu.h>
 #include <linux/types.h>
+#include <linux/xarray.h>
 
 #include <asm/mpam.h>
 
@@ -371,6 +372,12 @@ struct mpam_config {
 	struct mpam_garbage	garbage;
 };
 
+struct mpam_policy {
+	struct mpam_component	*scope;
+	u16			intpartid;
+	unsigned int		nr_bindings;
+};
+
 struct mpam_component {
 	u32			comp_id;
 
@@ -381,6 +388,10 @@ struct mpam_component {
 	struct mpam_component	*partid_scope;
 	/* Valid on the scope representative. Zero if narrowing is unusable. */
 	u32			scope_nr_intpartids;
+	/* Serializes entry ownership and binding changes in this scope. */
+	struct mutex		policy_lock;
+	struct xarray		policies;
+	bool			policy_mapping_failed;
 
 	cpumask_t		affinity;
 
@@ -523,6 +534,8 @@ int mpam_reset_class_locked(struct mpam_class *class);
 
 int mpam_apply_config(struct mpam_component *comp, u16 partid,
 		      struct mpam_config *cfg);
+struct mpam_policy *mpam_alloc_policy(struct mpam_component *comp);
+int mpam_free_policy(struct mpam_policy *policy);
 
 int mpam_msmon_read(struct mpam_component *comp, struct mon_cfg *ctx,
 		    enum mpam_device_features, u64 *val);
-- 
2.39.2 (Apple Git-143)

