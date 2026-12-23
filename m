Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997301;
	b=iChtfFZ+jthaCzXHx2BGfikU5vqfbcFf6qEWvczKmFc0P7ahbZvHEkV2lEkSeDF+j1b9
	 NbK/AK01Ef3F8JNhSsstf0vdzZbTw98ja2VGnwoWS63WsQ3M5OpnLzjmTTTXliLJ4qJ/v
	 pKy71SnI54jAnC0yG3s+rNo9reK4HaqZ1LxRmh/znmcE4vH6HKXtbvQiwkm7lmFKqA1fd
	 xdQUsq5hvCogRF0tHPr5pedOWfQuIXLvfONkHb9m5C5gBWRW2m/4m17WPFN2w6esRO/yv
	 LkAAJxC2vbDm15UfrL8sjXA8ubfpONf70lR9hrIpD9zo/QGJarNpuk7aSkRsmju3vpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yb2NB76yrG5wAIv0e5I1skpcf/cU7A0+IysRHySUcoU=;
	b=khxL5GrqXEEjHkCHeLSo3OUgjXU7k+oJ8BB/adRGjGlW6JPvDOh4hucbHIHtdAlOVL2D
	 neDriKda/g1/7yQ+3ifKNsf3AeSFXZC/KsrUmib6rE3pMj63d2jzNuDRoBEF2gnVGb9kt
	 MgePc46cY7zU67DWSbVwd1uBnSguWsnPL2yTaWxpK6gBLwumAVmtk3125tW+/Dc1ivdlI
	 X5F08gCDk2sQc+qkNdK0h/jFHNZvx4khuRuiWxJWp5izJEuAmOJupO1OBuSA7L4wGNqlq
	 bXik8+vaBpufij4/Op+cBOA6LKLET7raFGnxcnLOb8LG3jY7fHgrLOGCBog2nY05ubQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=jRgMxEJs;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04AAF606A684
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 03:41:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04AAF606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=jRgMxEJs
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso953803b3a.2
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 19:41:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997300; x=1798602100; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yb2NB76yrG5wAIv0e5I1skpcf/cU7A0+IysRHySUcoU=;
        b=jRgMxEJsGRNfF4RYvFjBx9MATVE3HB20WVDw0vM+sftoge0Yg0ALjdbLL63qa7YWQx
         8CKnn2rBNZVr/btXa2S9dUwbunH+EXYaJ+Kd+LJgogIxvqc8aM8GHliC+XAFyxypQ6Tk
         lp1sPf7eOCTOczZjobJHzptc5gHMyYWafPNUWhjCQw2VuRxzBQfB3Biy1CT/obQ3ZOcA
         ShAD61jOffrMIJ0Eg7LUHKmW6V+K1ITqgiARs5V4+j1U/sc87LcQggt8dAMlf0O4Cw9V
         oi8Nj5kjiSWa1IIQDPwv6IrSXNb64A9WrmErtmbCsGuDvpPvAF5Bwi7xd/rn2Li0hjqW
         /y3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997300; x=1798602100;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yb2NB76yrG5wAIv0e5I1skpcf/cU7A0+IysRHySUcoU=;
        b=L4byxoMI7qEZrFYzr+qur97Q4o+lImmYbkMs3FULZXqnB+BZxt7DTcEM7ZMNctE3A2
         9MPwe0SBIVskaGaMC4girB+UykbH9dt98lFixjO4V0lJpWPJPMmlMXZ/5Zv7PW2gnaEW
         InoJr7Q+UjX85S/eS7MsNv+wOr3wWxa+SJUqYVNq0njZqTRqSKT76UmOpLbstzVMfVep
         sVdltBZVgLl8AMmQCst6lX2ml/lCuO2eIcmh8UVRx4yJa4SowK1fX8dumdlIIdKtTg/Q
         HYAjjo3LLFr6inc/YEixke2YYARooZOVJdqS/2CRhPk1sTJR5xkj7ynW+XQpXcgIc//q
         6g4A==
X-Forwarded-Encrypted: i=1; AL+hErEihXyuKWz8L4dR3/NYlWKgxXJYlupNJ/wyrBvwIAuk9Kj7TYLrhmql+AaogaTZz/NvLV0fMxyrMW2QOtCrs7k=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9kgQJaRKxZkp1bZ82SJaRFmHPpaxl2J2Jr4LNKsYwAUCvKgw0
	seVqnhzNKm7ve8GB/1tYcjp2qhxK4ybuhYEt/HmeMUNvu2T+3HANx4zxYzJq9CVnNOE=
X-Gm-Gg: AZFdTZeTNXKYaeACUrinjwFWr7ewo+ZYoBdteDXU6BK/EGKhX0iYMlTsX/LBwC6JewW
	DcPfjDJB1IooJcwrsQG6j5SeELlrycsKzL97dL+iiy4kSWpHLM21opk424MKxXY0ktTPQXO6Rc+
	P93u+wrJy+sR1OUVZFGLMsk1UjKM/tYkLCa7jt8pQfHhjS1KW59iQ0yE4yEnEtRG2NEuNlrcE3X
	f5Hk84hk92IMCswKIfy2Ul9fOyUJAfYd6cAb0F4bcrXf0m8K8b7oEseSTY2DO6xE4c3g2+ky4Q4
	9orRGB2AyUDBt0l4Pfg2LbWorRW4OQF7WkTdjGr+c5NERMJIBZzRI97gL0taRNOMsCLH0annIPg
	r2lHZtWRDKpsGSGI+TQl6oq3d9pg898oROWH53agKP7LdB1gfsWQRA357gcYeT4JAs4ut4o5ipx
	0xdN0htuDGKSSImAJOKVsjQqM8TBIx17AgkqIEG1ckndz+5BOeyvRfpOk7sVu2avQSp7yVJlMhr
	mfRUKuQJ1kQ78mUoeikrsS6ej5/MePyJ6ShGyGr+i8Xtmd16fHNDXtaAFfJ7zWlQH9MIWpAeK8m
	idrprqwxy3r+8g3kdlSMI7jyvKQfH5LrBabQVb17e99n22CBT6KIdGoaJVJE9DJysFQ4JJx0b0s
	OeYxjyRiwMz99
X-Received: by 2002:a17:90a:d884:b0:3b9:4bd7:fde8 with SMTP id 98e67ed59e1d1-3bbbaeb7ab8mr3752540a91.8.1797997300055;
        Tue, 22 Dec 2026 19:41:40 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.41.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:41:39 -0800 (PST)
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
Subject: [RFC PATCH v2 13/25] arm_mpam: Bind a request PARTID to a policy entry
Date: Wed, 23 Dec 2026 11:39:08 +0800
Message-Id: <20261223033920.69380-14-cuiyunhui@bytedance.com>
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

A request must select the same policy entry on all MSCs in its scope.
Verify the mappings before publishing a binding and restore the previous
mappings if a write fails.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 199 ++++++++++++++++++++++++++++++++
 drivers/resctrl/mpam_internal.h |   5 +
 2 files changed, 204 insertions(+)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index 651a65c34..7222d1138 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -547,6 +547,7 @@ static void mpam_init_policies(struct mpam_component *comp)
 {
 	mutex_init(&comp->policy_lock);
 	xa_init_flags(&comp->policies, XA_FLAGS_ALLOC);
+	xa_init(&comp->policy_bindings);
 }
 
 static struct mpam_component *
@@ -582,6 +583,7 @@ static void mpam_destroy_policies(struct mpam_component *comp)
 
 	xa_for_each(&comp->policies, index, policy)
 		kfree(policy);
+	xa_destroy(&comp->policy_bindings);
 	xa_destroy(&comp->policies);
 	mutex_destroy(&comp->policy_lock);
 }
@@ -2956,10 +2958,14 @@ static void mpam_build_partid_scopes(struct list_head *classes,
 		struct mpam_component *scope = NULL;
 		struct mpam_msc_ris *ris;
 
+		msc->partid_ris = NULL;
 		list_for_each_entry(ris, &msc->ris, msc_list) {
 			if (!FIELD_GET(MPAMF_IDR_HAS_PARTID_NRW, ris->idr))
 				continue;
 
+			if (!msc->partid_ris && ris->nr_intpartids)
+				msc->partid_ris = ris;
+
 			comp = mpam_partid_scope_root(ris->vmsc->comp);
 			if (scope)
 				comp->partid_scope = scope;
@@ -3063,6 +3069,199 @@ int mpam_free_policy(struct mpam_policy *policy)
 	return 0;
 }
 
+struct mpam_map_access {
+	struct mpam_msc	*msc;
+	u16		reqpartid;
+	u16		intpartid;
+	bool		write;
+};
+
+static int __mpam_access_policy_map(void *data)
+{
+	struct mpam_map_access *access = data;
+	struct mpam_msc *msc = access->msc;
+	u32 reg;
+	int ret;
+
+	guard(mutex)(&msc->part_sel_lock);
+	ret = __mpam_part_sel(msc->partid_ris->ris_idx, access->reqpartid, msc);
+	if (ret)
+		return ret;
+
+	if (access->write) {
+		reg = MPAMCFG_INTPARTID_INTERNAL | access->intpartid;
+		ret = mpam_write_partsel_reg(msc, INTPARTID, reg);
+		if (ret)
+			return ret;
+	}
+
+	ret = _mpam_read_partsel_reg(msc, MPAMCFG_INTPARTID, &reg);
+	if (ret)
+		return ret;
+
+	reg = FIELD_GET(MPAMCFG_INTPARTID_INTPARTID, reg);
+	if (access->write)
+		return reg == access->intpartid ? 0 : -EIO;
+
+	access->intpartid = reg;
+	return 0;
+}
+
+static int mpam_access_policy_map(struct mpam_msc *msc, u16 reqpartid,
+				  u16 *intpartid, bool write)
+{
+	struct mpam_map_access access = {
+		.msc = msc,
+		.reqpartid = reqpartid,
+		.intpartid = write ? *intpartid : 0,
+		.write = write,
+	};
+	int ret;
+
+	guard(mutex)(&msc->cfg_lock);
+	ret = mpam_touch_msc(msc, __mpam_access_policy_map, &access);
+	if (!ret && !write)
+		*intpartid = access.intpartid;
+
+	return ret;
+}
+
+struct mpam_map_change {
+	struct list_head	list;
+	struct mpam_msc		*msc;
+	u16			old_intpartid;
+	bool			attempted;
+};
+
+static int mpam_snapshot_policy_maps(struct mpam_component *scope,
+				     struct list_head *mscs, u16 reqpartid,
+				     struct list_head *changes)
+{
+	struct mpam_msc *msc;
+
+	list_for_each_entry_srcu(msc, mscs, all_msc_list,
+				 mscs != &mpam_all_msc || srcu_read_lock_held(&mpam_srcu)) {
+		struct mpam_map_change *change;
+		int ret;
+
+		if (!msc->partid_ris || msc->partid_ris->vmsc->comp->partid_scope != scope)
+			continue;
+		if (reqpartid > msc->partid_max)
+			return -EINVAL;
+
+		change = kzalloc_obj(*change);
+		if (!change)
+			return -ENOMEM;
+
+		change->msc = msc;
+		list_add_tail(&change->list, changes);
+		ret = mpam_access_policy_map(msc, reqpartid, &change->old_intpartid,
+					     false);
+		if (ret)
+			return ret;
+	}
+
+	return list_empty(changes) ? -ENODEV : 0;
+}
+
+static int mpam_commit_policy_maps(struct mpam_component *scope, u16 reqpartid,
+				   u16 intpartid, struct list_head *changes)
+{
+	struct mpam_map_change *change;
+	int ret;
+
+	list_for_each_entry(change, changes, list) {
+		if (change->old_intpartid == intpartid)
+			continue;
+
+		change->attempted = true;
+		ret = mpam_access_policy_map(change->msc, reqpartid, &intpartid,
+					     true);
+		if (ret)
+			goto restore;
+	}
+
+	return 0;
+
+restore:
+	/* A failed write may have reached the controller before it failed. */
+	list_for_each_entry_reverse(change, changes, list) {
+		if (!change->attempted)
+			continue;
+		if (mpam_access_policy_map(change->msc, reqpartid,
+					   &change->old_intpartid, true))
+			scope->policy_mapping_failed = true;
+	}
+
+	return scope->policy_mapping_failed ? -EIO : ret;
+}
+
+static int mpam_bind_policy_scope(struct mpam_component *comp, u16 reqpartid,
+				  struct mpam_policy *policy,
+				  struct list_head *mscs)
+{
+	struct mpam_component *scope = comp->partid_scope;
+	void *target = policy ? (void *)policy : xa_mk_value(0);
+	struct mpam_map_change *change, *tmp;
+	void *old;
+	int ret;
+	LIST_HEAD(changes);
+
+	if (!scope || !scope->scope_nr_intpartids)
+		return -EOPNOTSUPP;
+	if (!reqpartid || (policy && policy->scope != scope))
+		return -EINVAL;
+
+	guard(mutex)(&scope->policy_lock);
+	if (scope->policy_mapping_failed)
+		return -EIO;
+
+	old = xa_load(&scope->policy_bindings, reqpartid);
+	if (old == target)
+		return 0;
+
+	/* Reserve metadata before touching registers. */
+	ret = xa_reserve(&scope->policy_bindings, reqpartid, GFP_KERNEL);
+	if (ret)
+		return ret;
+
+	ret = mpam_snapshot_policy_maps(scope, mscs, reqpartid, &changes);
+	if (ret)
+		goto release;
+
+	ret = mpam_commit_policy_maps(scope, reqpartid,
+				      policy ? policy->intpartid : 0, &changes);
+	if (ret)
+		goto release;
+
+	xa_store(&scope->policy_bindings, reqpartid, target, GFP_NOWAIT);
+	if (old && !xa_is_value(old))
+		((struct mpam_policy *)old)->nr_bindings--;
+	if (policy)
+		policy->nr_bindings++;
+	goto free;
+
+release:
+	xa_release(&scope->policy_bindings, reqpartid);
+free:
+	list_for_each_entry_safe(change, tmp, &changes, list) {
+		list_del(&change->list);
+		kfree(change);
+	}
+	return ret;
+}
+
+int mpam_bind_policy(struct mpam_component *comp, u16 reqpartid,
+		     struct mpam_policy *policy)
+{
+	lockdep_assert_cpus_held();
+	if (!mpam_is_enabled())
+		return -EIO;
+
+	guard(srcu)(&mpam_srcu);
+	return mpam_bind_policy_scope(comp, reqpartid, policy, &mpam_all_msc);
+}
+
 static char *mpam_errcode_names[16] = {
 	[MPAM_ERRCODE_NONE]			= "No error",
 	[MPAM_ERRCODE_PARTID_SEL_RANGE]		= "PARTID_SEL_Range",
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index f09431cf8..523ed5a20 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -114,6 +114,8 @@ struct mpam_msc {
 
 	/* mpam_msc_ris of this component */
 	struct list_head	ris;
+	/* A narrowing RIS used to select the shared request mapping table. */
+	struct mpam_msc_ris	*partid_ris;
 
 	/*
 	 * part_sel_lock protects access to the MSC hardware registers that are
@@ -391,6 +393,7 @@ struct mpam_component {
 	/* Serializes entry ownership and binding changes in this scope. */
 	struct mutex		policy_lock;
 	struct xarray		policies;
+	struct xarray		policy_bindings;
 	bool			policy_mapping_failed;
 
 	cpumask_t		affinity;
@@ -536,6 +539,8 @@ int mpam_apply_config(struct mpam_component *comp, u16 partid,
 		      struct mpam_config *cfg);
 struct mpam_policy *mpam_alloc_policy(struct mpam_component *comp);
 int mpam_free_policy(struct mpam_policy *policy);
+int mpam_bind_policy(struct mpam_component *comp, u16 reqpartid,
+		     struct mpam_policy *policy);
 
 int mpam_msmon_read(struct mpam_component *comp, struct mon_cfg *ctx,
 		    enum mpam_device_features, u64 *val);
-- 
2.39.2 (Apple Git-143)

