Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997348;
	b=iqk2Ce9UseAAuy/CXOgtqHMI7bZBaoifKsMlq2yEsfA6l0cwpSWmKQajkTtDU1DBzReK
	 +QildD+Np22EbDHTrdqcG0QEKyXAivtGLAhhjdK03DktDubf1j08z71ssb74XvtPrE19w
	 D2VPblLht8o3w/xmO0aZiGGT0OTJnTfyhv6/1zZI67uvI5GQbxsQxoToqWgsz379xyaDk
	 pzL4fIwMIR99QnGYSwrhqlj9GDZ/Tk/dTaz7RkK3prOIW5Mt8MwAPH4ST63f5DFNf1o0l
	 3hsJax078AzmZpdwhA8jNAexiShJLv2km2LLnGn8XCIEiInBC7tCNUgFiW3JF2be8nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HKxWdwxmct+rr/YaCltMeNlIxAZ1Dptg70GVMluZNds=;
	b=hg1TahR04EvbFTuPRlckNyevdAS4YHpfZRNzYFeCY3yeKLGbmWqoN6ZHCFt2ZlItBHzS
	 EvXOJMDuNyz80p42FftlePJpIy9Gn7b9MC+04E1zML6XW7Vkv51cIJCyn3p944KpHSGDj
	 5qQnVI2OwF42HcQ75dZOit6vHiKWbFDf4YltEptsD6Ilqs90f5Jqz1NPhiP95dIkDP9sR
	 p6gztK3efOI2vC/Jklkk2DeICCMmrGDLdzKpEjRtnIsmgfNmIsYtQU9CmACqNOgWzLcyN
	 d+TQ6c+KhK0GpLY15tahG5+zbPkGYcTjCiwJDK5Z41T/a56j4YzSVspD34RULrHLbOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=lXLHQnaF;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64B3D606A334
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 03:42:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64B3D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=lXLHQnaF
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso946622b3a.1
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 19:42:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997348; x=1798602148; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HKxWdwxmct+rr/YaCltMeNlIxAZ1Dptg70GVMluZNds=;
        b=lXLHQnaF9YFgNeDismC9d9HxFK+6qEQA4AJwDcM3T6DzR4xTj4EdGMiY7eL3FvpsgX
         75KnCRxjA5SHxK0lXKxwyNU2sJGZnPBLg4H+q6bhL0hhp9oUAS7GXGBPjf7lqvu3vaeU
         WY7JfJ4tyIJs00VnW9SZ2bu+3Je2E3SFZW0zUhlDfAYZ8GDWFx/Q/KXiCm//C+B/2oaE
         A2gW3bEVnEn6WBFtTyjZ9z43B5v8ilAO9o1VGrRfiUFSlnLHfxdxE1V9a7s0fsu0A1UO
         qWjgen1XPKDKofBsiPJ4j+CQfhy76euFTU2CwGYpZGg8rR0YwBNQKOlaXuQD1Aa0vKRd
         HERQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997348; x=1798602148;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HKxWdwxmct+rr/YaCltMeNlIxAZ1Dptg70GVMluZNds=;
        b=PpMHMHvpVs9/nAn80feEVgg2wnOrZhffpQeYMGo6Se9BdmAvdO2RgTJRtkALvQypfg
         1I7RTRVMixJEKuBicXxur69V6GW8NFttIM9DeFKdMq29WypGIfsAhucDl8PkF4ZOp0KX
         QmgwZVISdeRmYp1NgA2lGIRYp+7KqZLqEOKsmW96uB0WQNSgrbtFF/AwN+d2NJQe42M4
         S2OFS5I3g3oT/o+xwkIRGr/Iz/UI1gVNN6CksQ0pWQgd70AgdYVsej5jd+mGM9KyvZEO
         /b85CIKwnSR5VU98NrAbAWSRdDRzpIpE+SPxfC2pdyZ1YMdNha59L4+yvv1y/ZjyUj5g
         nfaA==
X-Forwarded-Encrypted: i=1; AL+hErHZKp4D0EFkbeSSjgV/FZG8VrUUyxUTD4/10Gdo/foTR495Ti9fluWd9S2DEJ0JnVt5a6laxFSeCWSdFVUYVso=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlJOPnA6nZ/ZryHl1WiyrwVvHjbJ23E78xx960p9dXr/ayEc6/
	6riH/ycCu/ObckZG0PHajq1QqM2h3DGVHtQEgPx9D60AaSstbrpdxdEf3p+8al1GeBc=
X-Gm-Gg: AZFdTZfNePVRVygd4FKiUkEcdGz2lawD3DFakBjZod9nbXIKBsieVwgkGFvylqn0p/3
	cnd9dMpud8aw4zodX9CJePC9JjVTkoqNy2vSI7XGGySA9DJtRsrDWQ6FcqW161PKsgQsgcXqsxx
	E0DVFOA2bOd+AdZM65wN9JtkesUxAiQWHsJm5Xo1b0GiSvfVPu4MUFYMz6p7r7kNjNPOwgY4aW5
	5x2WQXbDTPppdm/vUbBpqk/hSOh2zfwtf5RNmU7I2sQx/Sncs/JO9QBnV5IgvPSXlRbTySC+n5r
	y+ogwrUSVl6UJtFukl++xoJu1z2M0RPW8UvSeZbh18MAkowKXpEkmEZB88xCwBUhYTk1Iywu7nv
	v4HCoO7u1joETrPEvUm9hxXgNxRfBjcFqEW0LArV/gxgAHzQI3ONImF5JW6OUAJBVGUQCvEw2S+
	sReeTWW87WEXeBnFDrCvXbJmUyut1DLxAyVbFWDpXhASutMVas407Pukom3GZs+yNlmv46+2VtL
	bhFz59HZ9h2ePr4cp2ejgs51vzHdS41hhT1diB1JOo2HoXW+ST1F40cowoQEDeUWzFuB9aBRKtc
	mZxbz+vGClDcSjNKwDWfgNhXl7uX/TOKMdFPQVn1f2f6w17FgT1G0/tVLYpLa3qO+wpex5J0Xy7
	K5R9kLpLifuQI
X-Received: by 2002:a05:6a00:aa89:b0:8df:d313:9f44 with SMTP id d2e1a72fcca58-8f26fc40030mr3496536b3a.34.1797997347676;
        Tue, 22 Dec 2026 19:42:27 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.42.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:42:27 -0800 (PST)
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
Subject: [RFC PATCH v2 18/25] arm_mpam: Read and write allocation settings using the mapped PARTID
Date: Wed, 23 Dec 2026 11:39:13 +0800
Message-Id: <20261223033920.69380-19-cuiyunhui@bytedance.com>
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

A request PARTID can select a different internal PARTID. Resolve the
mapping so reads of schemata show the group's effective settings and
writes update the entry it actually uses.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  |  60 +++++++++-
 drivers/resctrl/mpam_internal.h |   6 +
 drivers/resctrl/mpam_resctrl.c  | 204 ++++++++++++++++++--------------
 3 files changed, 182 insertions(+), 88 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index 4bb3ff3fc..dac19c62c 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -291,7 +291,7 @@ static void mpam_assert_partid_sizes_fixed(void)
 		WARN_ON_ONCE(!partid_max_published);
 }
 
-static u16 mpam_component_cfg_max(struct mpam_component *comp)
+u16 mpam_component_cfg_max(struct mpam_component *comp)
 {
 	if (!comp->partid_scope || comp->partid_scope->scope_nr_intpartids > 1)
 		return mpam_partid_max;
@@ -3281,6 +3281,55 @@ static u16 mpam_binding_intpartid(void *binding)
 	return policy ? policy->intpartid : 0;
 }
 
+/*
+ * The resctrl group lock protects the returned policy from being removed
+ * while the caller is using it. A tracked default binding has a NULL policy.
+ */
+int mpam_lookup_policy(struct mpam_component *comp, u16 reqpartid,
+		       struct mpam_policy **policy)
+{
+	struct mpam_component *scope = comp->partid_scope;
+	void *binding;
+
+	*policy = NULL;
+	if (!reqpartid || !scope || scope->scope_nr_intpartids < 2)
+		return 0;
+
+	guard(mutex)(&mpam_policy_lock);
+	if (scope->policy_mapping_failed)
+		return -EIO;
+
+	binding = xa_load(&scope->policy_bindings, reqpartid);
+	*policy = mpam_binding_policy(binding);
+
+	return !!binding;
+}
+
+int mpam_read_policy_config(struct mpam_policy *policy, struct mpam_component *comp,
+			    struct mpam_config *cfg)
+{
+	struct mpam_policy_config *config;
+
+	guard(mutex)(&mpam_policy_lock);
+	if (comp->partid_scope->policy_mapping_failed)
+		return -EIO;
+	if (!policy) {
+		*cfg = comp->cfg[0];
+		return 0;
+	}
+	if (policy->scope != comp->partid_scope)
+		return -EINVAL;
+
+	list_for_each_entry(config, &policy->configs, list) {
+		if (config->comp == comp) {
+			*cfg = config->cfg;
+			return 0;
+		}
+	}
+
+	return -ENODATA;
+}
+
 static int mpam_snapshot_policy_maps(struct mpam_map_update *update,
 				     struct list_head *mscs, u16 reqpartid,
 				     struct list_head *changes)
@@ -3505,6 +3554,15 @@ int mpam_unbind_policy(struct mpam_component *comp, u16 reqpartid)
 	return mpam_change_policy_bindings(reqpartid, &selection, 1, true);
 }
 
+void mpam_policy_disable(void)
+{
+	if (!mpam_is_enabled())
+		return;
+
+	mpam_disable_reason = "Failed to retire resctrl policies";
+	schedule_work(&mpam_broken_work);
+}
+
 static char *mpam_errcode_names[16] = {
 	[MPAM_ERRCODE_NONE]			= "No error",
 	[MPAM_ERRCODE_PARTID_SEL_RANGE]		= "PARTID_SEL_Range",
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index a9f019be7..610a140c1 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -542,11 +542,17 @@ int mpam_reset_class_locked(struct mpam_class *class);
 
 int mpam_apply_config(struct mpam_component *comp, u16 partid,
 		      struct mpam_config *cfg);
+u16 mpam_component_cfg_max(struct mpam_component *comp);
+int mpam_lookup_policy(struct mpam_component *comp, u16 reqpartid,
+		       struct mpam_policy **policy);
+int mpam_read_policy_config(struct mpam_policy *policy, struct mpam_component *comp,
+			    struct mpam_config *cfg);
 struct mpam_policy *mpam_alloc_policy(struct mpam_component *comp);
 int mpam_free_policy(struct mpam_policy *policy);
 int mpam_bind_policy(struct mpam_component *comp, u16 reqpartid,
 		     struct mpam_policy *policy);
 int mpam_unbind_policy(struct mpam_component *comp, u16 reqpartid);
+void mpam_policy_disable(void);
 int mpam_change_policy_bindings(u16 reqpartid,
 				const struct mpam_policy_selection *selection,
 				unsigned int nr_selections, bool unbind);
diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index a2ccd25c6..1e79b03e3 100644
--- a/drivers/resctrl/mpam_resctrl.c
+++ b/drivers/resctrl/mpam_resctrl.c
@@ -1409,136 +1409,166 @@ static int mpam_resctrl_monitor_init(struct mpam_resctrl_mon *mon,
 	return 0;
 }
 
-u32 resctrl_arch_get_config(struct rdt_resource *r, struct rdt_ctrl_domain *d,
-			    u32 closid, enum resctrl_conf_type type)
+static u32 mpam_control_value(struct rdt_resource *r, struct mpam_config *cfg)
+{
+	struct mpam_resctrl_res *res = container_of(r, struct mpam_resctrl_res,
+						    resctrl_res);
+	struct mpam_props *props = &res->class->props;
+
+	switch (r->rid) {
+	case RDT_RESOURCE_L2:
+	case RDT_RESOURCE_L3:
+		if (mpam_has_feature(mpam_feat_cpor_part, cfg))
+			return cfg->cpbm;
+		break;
+	case RDT_RESOURCE_MBA:
+		if (mpam_has_feature(mpam_feat_mbw_max, props) &&
+		    mpam_has_feature(mpam_feat_mbw_max, cfg))
+			return mbw_max_to_percent(cfg->mbw_max, props);
+		break;
+	default:
+		break;
+	}
+
+	return resctrl_get_default_ctrl(r);
+}
+
+static int mpam_control_config(struct rdt_resource *r, u32 value,
+			       struct mpam_config *cfg)
+{
+	struct mpam_resctrl_res *res = container_of(r, struct mpam_resctrl_res,
+						    resctrl_res);
+	struct mpam_props *props = &res->class->props;
+
+	switch (r->rid) {
+	case RDT_RESOURCE_L2:
+	case RDT_RESOURCE_L3:
+		cfg->cpbm = value;
+		mpam_set_feature(mpam_feat_cpor_part, cfg);
+		return 0;
+	case RDT_RESOURCE_MBA:
+		if (!mpam_has_feature(mpam_feat_mbw_max, props))
+			return -EINVAL;
+		cfg->mbw_max = percent_to_mbw_max(value, props);
+		mpam_set_feature(mpam_feat_mbw_max, cfg);
+		return 0;
+	default:
+		return -EINVAL;
+	}
+}
+
+static int mpam_get_config(struct rdt_resource *r, struct rdt_ctrl_domain *d,
+			   u32 closid, enum resctrl_conf_type type, u32 *value)
 {
+	struct mpam_resctrl_dom *dom = container_of(d, struct mpam_resctrl_dom,
+						    resctrl_ctrl_dom);
+	struct mpam_component *comp = dom->ctrl_comp;
+	struct mpam_policy *policy;
+	struct mpam_config cfg;
 	u32 partid;
-	struct mpam_config *cfg;
-	struct mpam_props *cprops;
-	struct mpam_resctrl_res *res;
-	struct mpam_resctrl_dom *dom;
-	enum mpam_device_features configured_by;
+	int ret;
 
 	lockdep_assert_cpus_held();
 
 	if (!mpam_is_enabled())
-		return resctrl_get_default_ctrl(r);
-
-	res = container_of(r, struct mpam_resctrl_res, resctrl_res);
-	dom = container_of(d, struct mpam_resctrl_dom, resctrl_ctrl_dom);
-	cprops = &res->class->props;
+		return -EIO;
+	if (!r->alloc_capable)
+		return -EOPNOTSUPP;
 
 	/*
-	 * When CDP is enabled, but the resource doesn't support it,
-	 * the control is cloned across both partids.
-	 * Pick one at random to read:
+	 * If the control is duplicated for CDP, either copy represents it.
 	 */
 	if (mpam_resctrl_hide_cdp(r->rid))
 		type = CDP_DATA;
-
 	partid = resctrl_get_config_index(closid, type);
-	cfg = &dom->ctrl_comp->cfg[partid];
+	if (partid > mpam_policy_partid_max)
+		return -EINVAL;
 
-	switch (r->rid) {
-	case RDT_RESOURCE_L2:
-	case RDT_RESOURCE_L3:
-		configured_by = mpam_feat_cpor_part;
-		break;
-	case RDT_RESOURCE_MBA:
-		if (mpam_has_feature(mpam_feat_mbw_max, cprops)) {
-			configured_by = mpam_feat_mbw_max;
-			break;
-		}
-		fallthrough;
-	default:
-		return resctrl_get_default_ctrl(r);
+	ret = mpam_lookup_policy(comp, partid, &policy);
+	if (ret < 0)
+		return ret;
+	if (ret) {
+		ret = mpam_read_policy_config(policy, comp, &cfg);
+		if (ret)
+			return ret;
+	} else {
+		if (partid > mpam_component_cfg_max(comp))
+			return -EINVAL;
+		cfg = comp->cfg[partid];
 	}
 
-	if (!r->alloc_capable || partid >= resctrl_arch_get_num_closid(r) ||
-	    !mpam_has_feature(configured_by, cfg))
-		return resctrl_get_default_ctrl(r);
+	*value = mpam_control_value(r, &cfg);
+	return 0;
+}
 
-	switch (configured_by) {
-	case mpam_feat_cpor_part:
-		return cfg->cpbm;
-	case mpam_feat_mbw_max:
-		return mbw_max_to_percent(cfg->mbw_max, cprops);
-	default:
+u32 resctrl_arch_get_config(struct rdt_resource *r, struct rdt_ctrl_domain *d,
+			    u32 closid, enum resctrl_conf_type type)
+{
+	u32 value;
+
+	if (mpam_get_config(r, d, closid, type, &value))
 		return resctrl_get_default_ctrl(r);
-	}
+
+	return value;
 }
 
 int resctrl_arch_update_one(struct rdt_resource *r, struct rdt_ctrl_domain *d,
 			    u32 closid, enum resctrl_conf_type t, u32 cfg_val)
 {
-	int err;
-	u32 partid;
+	struct mpam_resctrl_dom *dom = container_of(d, struct mpam_resctrl_dom,
+						    resctrl_ctrl_dom);
+	struct mpam_component *comp = dom->ctrl_comp;
+	struct mpam_policy *policy;
 	struct mpam_config cfg;
-	struct mpam_props *cprops;
-	struct mpam_resctrl_res *res;
-	struct mpam_resctrl_dom *dom;
+	u32 partid;
+	int ret;
 
 	lockdep_assert_cpus_held();
 	lockdep_assert_irqs_enabled();
 
-	if (!mpam_is_enabled())
+	if (!mpam_is_enabled() || !r->alloc_capable)
 		return -EINVAL;
 
-	/*
-	 * No need to check the CPU as mpam_apply_config() doesn't care, and
-	 * resctrl_arch_update_domains() relies on this.
-	 */
-	res = container_of(r, struct mpam_resctrl_res, resctrl_res);
-	dom = container_of(d, struct mpam_resctrl_dom, resctrl_ctrl_dom);
-	cprops = &res->class->props;
-
 	if (mpam_resctrl_hide_cdp(r->rid))
 		t = CDP_DATA;
 
 	partid = resctrl_get_config_index(closid, t);
-	if (!r->alloc_capable || partid >= resctrl_arch_get_num_closid(r)) {
-		pr_debug("Not alloc capable or computed PARTID out of range\n");
+	if (partid > mpam_policy_partid_max)
 		return -EINVAL;
-	}
 
-	/*
-	 * Copy the current config to avoid clearing other resources when the
-	 * same component is exposed multiple times through resctrl.
-	 */
-	cfg = dom->ctrl_comp->cfg[partid];
+	ret = mpam_lookup_policy(comp, partid, &policy);
+	if (ret < 0)
+		return ret;
+	if (ret) {
+		if (!policy)
+			return -EPERM;
+		cfg = (struct mpam_config) {};
+		ret = mpam_control_config(r, cfg_val, &cfg);
+		if (ret)
+			return ret;
+		return mpam_configure_policy(policy, comp, &cfg);
+	}
 
-	switch (r->rid) {
-	case RDT_RESOURCE_L2:
-	case RDT_RESOURCE_L3:
-		cfg.cpbm = cfg_val;
-		mpam_set_feature(mpam_feat_cpor_part, &cfg);
-		break;
-	case RDT_RESOURCE_MBA:
-		if (mpam_has_feature(mpam_feat_mbw_max, cprops)) {
-			cfg.mbw_max = percent_to_mbw_max(cfg_val, cprops);
-			mpam_set_feature(mpam_feat_mbw_max, &cfg);
-			break;
-		}
-		fallthrough;
-	default:
+	if (partid > mpam_component_cfg_max(comp))
 		return -EINVAL;
-	}
+
+	cfg = comp->cfg[partid];
+	ret = mpam_control_config(r, cfg_val, &cfg);
+	if (ret)
+		return ret;
 
 	/*
-	 * When CDP is enabled, but the resource doesn't support it, we need to
-	 * apply the same configuration to the other partid.
+	 * When CDP is enabled, but the resource doesn't support it, apply
+	 * the same configuration to the other PARTID.
 	 */
 	if (mpam_resctrl_hide_cdp(r->rid)) {
-		partid = resctrl_get_config_index(closid, CDP_CODE);
-		err = mpam_apply_config(dom->ctrl_comp, partid, &cfg);
-		if (err)
-			return err;
-
-		partid = resctrl_get_config_index(closid, CDP_DATA);
-		return mpam_apply_config(dom->ctrl_comp, partid, &cfg);
+		ret = mpam_apply_config(comp, resctrl_get_config_index(closid, CDP_CODE),
+					&cfg);
+		if (ret)
+			return ret;
 	}
 
-	return mpam_apply_config(dom->ctrl_comp, partid, &cfg);
+	return mpam_apply_config(comp, partid, &cfg);
 }
 
 int resctrl_arch_update_domains(struct rdt_resource *r, u32 closid)
-- 
2.39.2 (Apple Git-143)

