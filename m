Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997330;
	b=NvfsJKKVB0UWfVicf/7WN50G/Fv+tU7iPZDZhWIz4jl5XUOCazpG9xra4REo5c3IpVeV
	 oa5ESSSmSHUEuuE/sA5Xuuedmj3U4mOcr4hKYCBH7V4iYM2ysq3o1rJ3FmWc31HCZWIfu
	 SeZRwaGGw2myRklmiQ8nE3nry1QTvAgoUhMRWBNf0dbF5cssa6ZUcugEXswT/f8KoN568
	 CFLG+b9+HChjdy3GXTaVXJNabFGUtL/S9DTT3AtruK6aXGClydYzGcOIiW1H3hSJK4tUP
	 hxW3944fa3lnrhoMcETEnuDEzo93gy6LhjPHf72Ha7Cxt0at1xqklzw16B1jioaRC9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/EBMa3iQBwC7n/+ToRdBVCm0jaFrp5HWItrZkbT02Os=;
	b=44/ndzaYSRzhy+7tlCjWwLGW5n9uO7yIrfI1o9JcQIJOpMxtzw0aFsQMILkY40Elou6z
	 XAuo5oqkRrGkxNsOamEj6775dBy3Xg9GA8dOZdXkcehE20yJYgM09LWukB2CHXiBuBW+h
	 RQ9Yu7CrS72AW0XRl1hrGCC4rI9+/HNkqvC4/RQdNnkfrEIrG/9XWvkMooOFBIlnXiIZ2
	 xGXqIfZLtAT3b5278axNFnAO1LBUJUbNawf/TfeJF1Q9vgjN+58tnbSXvp9EPEUtUI+7J
	 QXPDyc8ISukE19PdoYw6AqPxj/kqHxK6Z0pQhgRgK640txeElb8P1vM/lBYNYtNwA3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=ZN0CQLbq;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E84CD606A31A
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 03:42:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E84CD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=ZN0CQLbq
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3bbb040e424so738330a91.0
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 19:42:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997328; x=1798602128; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/EBMa3iQBwC7n/+ToRdBVCm0jaFrp5HWItrZkbT02Os=;
        b=ZN0CQLbqE7G1ofxFm602Okmqd9Mmgsm1EuvOnCmFMSwgE/taLAKeGfruHbc9ajJCf1
         NFh0jtMDekHw027JR5mJTX3sj3hxKjJVMIS+gxDC9Hf4sgWZW9Sgdbz0Exp2HJDbi73z
         YEjELlAVTcG8IbTvYQCJ45hFl38nozwCgmJyKoaxHmctOG+rX27HCQ+rwPcLg7hdhvgK
         YNUHNkqA9NGqHFxKyo1i0t5lvGpHEzvt8+BQ4uUP21TIIhbVjJxZUDqg9vVqT5rysaOP
         ksAAodYhIdvyEMUisunNJf3SVO6h4bcINp23U9wxhTNz0K31Ms/8HrFsiQgc2p7GVn9F
         td7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997328; x=1798602128;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/EBMa3iQBwC7n/+ToRdBVCm0jaFrp5HWItrZkbT02Os=;
        b=ZtuW/v66lzlguzz5o3WJ5X+8BBD0l3LSMoTMJ5myVcdNkwlq7VRyDHUotPr1QUHOKo
         jRQtJNm+gkBYE7V4DnAcBPihMg3Yb+987s/boGYbF5iZZ4fOdksRFETy5GG6FxKK3Riy
         N0jQWMbSRNqvyFBRZMs8ARCj9GBeCC1IF/CKnLW/hSa7AOq13umfery9KjbWVaRbayFG
         HyPiUCbXHpdqV6sWAJV6p3j8OXr5/UW5JtbhO+eRujdwiTI8mdNLWOBjVHv8ZMdBEwZZ
         DTLkn9+ZQxkIwwlpsEpsNWXCCmZJmzCUQm3OWSOjIJXEbo6cfnDyW/M6rIU5NPhpiQBg
         3q2g==
X-Forwarded-Encrypted: i=1; AL+hErHLdMEtBRPH9PV1zpQj9CcOxZmrjuHTXPTE2eTuOJ5cwRPdFEkU0KNY/ucoAd5CjpkqXiDr7JVhsiNWu4BS4YY=@vger.kernel.org
X-Gm-Message-State: AB4q+uETYiAgy47dyWkND73/sSzzw/ZmN2RD+UdA98MRHHfi9EBx0l2N
	yG7QWpkHfX1kV+3EiV9RuAyUBRo5fkp28NpRypb2RYlyIWPI/Lx7llCje8uJNhAaW+I=
X-Gm-Gg: AZFdTZePJgEDCx8C5sfmj28ass/evJcGCJvY8VuLba0G629MnxQeKegMSVSwMTlaJm4
	2WqGYGRM+6nqDh70AGfOsuh2J1P9DdPJMYVjXykurTEJeONid59FrFczWG2x/DqJJXm1Fgb+oc9
	8SwXNhSCBb5LwDhGNTd4Av33C7HaGluldGQsYYF8dWQhePcCRHrjV72hKoQm3krsAeKSxUvAb7L
	qcbUXguycK7IDI+r4ZuKOldGQi5bn7rrPqtxkL9FoQt7pTO1fHFypoEzk7Vn8iUCVyay1YafMZk
	g0l+Qt7jod4wuFC0xYFjqCx91zesRcOO4fixTVMeZ00kx+UnMuat2+Uc08FPGC4CuSmdSYJHgBs
	PwvBzkoOVFmwCr16NqqOyx3wMphY/WSk6govDfYnsXjKWP5QQ8LOd5BKqY7CDK7QWFf4jcVuc0N
	C9uqm1V5v5NBlhw5gozPT0bitNk/XGaWSKZuYydc2jkmm9D3u1Df8RtIQhalFwfWWiFaKQONh3T
	G7TgEFRzD2sdO7eHadwozih//OWOoVdaF3K6TaQuxfT6hkDx8MalPitD/3GMWKUxndjyWYDQi5/
	+yjVUtGLaPrd9kj9uya3CoboYcEmEOMTtsnMq6yndKa4+pNuX4d6AyAm0Yx3ZzXrXQnecgibm6T
	500UTEwW3yefM
X-Received: by 2002:a17:90b:1c09:b0:3bb:af05:8b5a with SMTP id 98e67ed59e1d1-3bbbb7cceaemr3678974a91.37.1797997328116;
        Tue, 22 Dec 2026 19:42:08 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.41.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:42:07 -0800 (PST)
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
Subject: [RFC PATCH v2 16/25] arm_mpam: Reset and restore policy state on MSC hotplug
Date: Wed, 23 Dec 2026 11:39:11 +0800
Message-Id: <20261223033920.69380-17-cuiyunhui@bytedance.com>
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

An MSC can lose allocation state while its CPUs are offline. Reset
policy entries and mappings when it goes offline and restore them on
return so requests use their intended allocation.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c | 230 +++++++++++++++++++++++++++++++--
 1 file changed, 217 insertions(+), 13 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index e2d57a5c5..87f289d00 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -2166,22 +2166,93 @@ static int mpam_save_mbwu_state(void *arg)
 	return 0;
 }
 
+static int mpam_reset_policy_map(struct mpam_msc_ris *ris, u16 reqpartid)
+{
+	struct mpam_msc *msc = ris->vmsc->msc;
+	u32 reg;
+	int ret;
+
+	guard(mutex)(&msc->part_sel_lock);
+	ret = __mpam_part_sel(ris->ris_idx, reqpartid, msc);
+	if (ret)
+		return ret;
+
+	ret = mpam_write_partsel_reg(msc, INTPARTID, MPAMCFG_INTPARTID_INTERNAL);
+	if (ret)
+		return ret;
+
+	ret = _mpam_read_partsel_reg(msc, MPAMCFG_INTPARTID, &reg);
+	if (ret)
+		return ret;
+
+	reg = FIELD_GET(MPAMCFG_INTPARTID_INTPARTID, reg);
+	return reg ? -EIO : 0;
+}
+
+static int mpam_reset_intpartid(struct mpam_msc_ris *ris, u16 intpartid)
+{
+	struct mpam_msc *msc = ris->vmsc->msc;
+	struct mpam_config reset_cfg = {};
+	int ret;
+
+	guard(mutex)(&msc->part_sel_lock);
+	ret = __mpam_intpart_sel(ris->ris_idx, intpartid, msc);
+	if (ret)
+		return ret;
+
+	return mpam_write_ris_config(ris, intpartid, &reset_cfg);
+}
+
+static int mpam_reset_policy_ranges(void *arg)
+{
+	struct mpam_msc_ris *ris = arg;
+	struct mpam_component *comp = ris->vmsc->comp;
+	u16 partid_max, policy_max;
+	int ret;
+
+	if (!mpam_has_feature(mpam_feat_partid_nrw, &ris->props))
+		return 0;
+	if (!comp->partid_scope || comp->partid_scope->scope_nr_intpartids <= 1)
+		return 0;
+
+	spin_lock(&partid_max_lock);
+	partid_max = mpam_component_cfg_max(comp);
+	policy_max = mpam_policy_partid_max;
+	spin_unlock(&partid_max_lock);
+
+	for (u32 reqpartid = partid_max + 1; reqpartid <= policy_max;
+	     reqpartid++) {
+		ret = mpam_reset_policy_map(ris, reqpartid);
+		if (ret)
+			return ret;
+	}
+	for (u32 intpartid = partid_max + 1; intpartid < ris->nr_intpartids;
+	     intpartid++) {
+		ret = mpam_reset_intpartid(ris, intpartid);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
 /*
  * Called via smp_call_on_cpu() to prevent migration, while still being
  * pre-emptible. Caller must hold mpam_srcu.
  */
 static int mpam_reset_ris(void *arg)
 {
-	u16 partid_max;
-	struct mpam_config reset_cfg = {};
 	struct mpam_msc_ris *ris = arg;
+	struct mpam_component *comp = ris->vmsc->comp;
+	struct mpam_config reset_cfg = {};
+	u16 partid_max;
 	int ret;
 
 	if (ris->in_reset_state)
 		return 0;
 
 	spin_lock(&partid_max_lock);
-	partid_max = mpam_component_cfg_max(ris->vmsc->comp);
+	partid_max = mpam_component_cfg_max(comp);
 	spin_unlock(&partid_max_lock);
 	for (u32 partid = 0; partid <= partid_max; partid++) {
 		ret = mpam_reprogram_ris_partid(ris, partid, &reset_cfg);
@@ -2189,7 +2260,7 @@ static int mpam_reset_ris(void *arg)
 			return ret;
 	}
 
-	return 0;
+	return mpam_reset_policy_ranges(ris);
 }
 
 /*
@@ -2238,8 +2309,11 @@ static int __write_config(void *arg)
 					 &c->comp->cfg[c->partid]);
 }
 
+static bool mpam_replay_msc_policies(struct mpam_msc *msc);
+
 static void mpam_reprogram_msc(struct mpam_msc *msc)
 {
+	bool policies;
 	bool reset;
 	struct mpam_config *cfg;
 	struct mpam_msc_ris *ris;
@@ -2251,17 +2325,20 @@ static void mpam_reprogram_msc(struct mpam_msc *msc)
 	 */
 	mpam_assert_partid_sizes_fixed();
 
+	policies = mpam_is_enabled() && mpam_replay_msc_policies(msc);
 	mutex_lock(&msc->cfg_lock);
 	list_for_each_entry_srcu(ris, &msc->ris, msc_list,
 				 srcu_read_lock_held(&mpam_srcu)) {
 		u16 partid_max = mpam_component_cfg_max(ris->vmsc->comp);
 
 		if (!mpam_is_enabled() && !ris->in_reset_state) {
-			mpam_touch_msc(msc, &mpam_reset_ris, ris);
-			ris->in_reset_state = true;
+			ris->in_reset_state = !mpam_touch_msc(msc, &mpam_reset_ris, ris);
 			continue;
 		}
 
+		if (policies && ris->nr_intpartids)
+			goto restore_monitors;
+
 		arg.comp = ris->vmsc->comp;
 		arg.ris = ris;
 		reset = true;
@@ -2271,10 +2348,12 @@ static void mpam_reprogram_msc(struct mpam_msc *msc)
 				reset = false;
 
 			arg.partid = partid;
-			mpam_touch_msc(msc, __write_config, &arg);
+			if (mpam_touch_msc(msc, __write_config, &arg))
+				reset = false;
 		}
 		ris->in_reset_state = reset;
 
+restore_monitors:
 		if (mpam_has_feature(mpam_feat_msmon_mbwu, &ris->props))
 			mpam_touch_msc(msc, &mpam_restore_mbwu_state, ris);
 	}
@@ -3154,6 +3233,8 @@ static int mpam_access_policy_map(struct mpam_msc *msc, u16 reqpartid,
 
 	guard(mutex)(&msc->cfg_lock);
 	ret = mpam_touch_msc(msc, __mpam_access_policy_map, &access);
+	if (!ret && write && msc->partid_ris)
+		msc->partid_ris->in_reset_state = false;
 	if (!ret && !write)
 		*intpartid = access.intpartid;
 
@@ -3890,13 +3971,28 @@ static int __mpam_write_policy_config(void *data)
 	return mpam_write_ris_config(ris, write->intpartid, write->cfg);
 }
 
-static int mpam_write_policy_config(struct mpam_component *comp, u16 intpartid,
-				    struct mpam_config *cfg)
+static int mpam_write_ris_policy(struct mpam_msc_ris *ris, u16 intpartid,
+				 struct mpam_config *cfg)
 {
 	struct mpam_write_policy_config write = {
+		.ris = ris,
 		.cfg = cfg,
 		.intpartid = intpartid,
 	};
+	struct mpam_msc *msc = ris->vmsc->msc;
+	int ret;
+
+	lockdep_assert_held(&msc->cfg_lock);
+	ret = mpam_touch_msc(msc, __mpam_write_policy_config, &write);
+	if (!ret)
+		ris->in_reset_state = false;
+
+	return ret;
+}
+
+static int mpam_write_policy_config(struct mpam_component *comp, u16 intpartid,
+				    struct mpam_config *cfg)
+{
 	struct mpam_msc_ris *ris;
 	struct mpam_vmsc *vmsc;
 	int ret;
@@ -3911,18 +4007,126 @@ static int mpam_write_policy_config(struct mpam_component *comp, u16 intpartid,
 		guard(mutex)(&msc->cfg_lock);
 		list_for_each_entry_srcu(ris, &vmsc->ris, vmsc_list,
 					 srcu_read_lock_held(&mpam_srcu)) {
-			write.ris = ris;
-			ret = mpam_touch_msc(msc, __mpam_write_policy_config,
-					     &write);
+			ret = mpam_write_ris_policy(ris, intpartid, cfg);
+			if (ret)
+				return ret;
+		}
+	}
+
+	return 0;
+}
+
+static int mpam_replay_policy_controls(struct mpam_msc_ris *ris)
+{
+	struct mpam_component *comp = ris->vmsc->comp;
+	struct mpam_component *scope = comp->partid_scope;
+	struct mpam_config reset_cfg = {};
+	struct mpam_policy *policy;
+	unsigned long idx;
+	u16 legacy_max = mpam_legacy_partid_max();
+	int ret;
+
+	lockdep_assert_held(&scope->policy_lock);
+	for (u32 intpartid = 0; intpartid < ris->nr_intpartids; intpartid++) {
+		struct mpam_config *cfg = &reset_cfg;
+
+		if (xa_load(&scope->policies, intpartid))
+			continue;
+		if (intpartid <= legacy_max)
+			cfg = &comp->cfg[intpartid];
+		ret = mpam_write_ris_policy(ris, intpartid, cfg);
+		if (ret)
+			return ret;
+	}
+
+	xa_for_each(&scope->policies, idx, policy) {
+		struct mpam_policy_config *config;
+
+		list_for_each_entry(config, &policy->configs, list) {
+			if (config->comp != comp)
+				continue;
+
+			ret = mpam_write_ris_policy(ris, policy->intpartid,
+						    &config->cfg);
 			if (ret)
 				return ret;
-			ris->in_reset_state = false;
 		}
 	}
 
 	return 0;
 }
 
+static int mpam_replay_policy_bindings(struct mpam_msc *msc,
+				       struct mpam_component *scope,
+				       u16 reqpartid_max)
+{
+	u16 legacy_max = mpam_legacy_partid_max();
+	int ret;
+
+	lockdep_assert_held(&scope->policy_lock);
+
+	/* Unbound extended request IDs use the default entry. */
+	for (u32 reqpartid = 0; reqpartid <= reqpartid_max; reqpartid++) {
+		void *binding = xa_load(&scope->policy_bindings, reqpartid);
+		u16 target = reqpartid <= legacy_max ? reqpartid : 0;
+
+		if (binding) {
+			struct mpam_policy *policy = xa_is_value(binding) ? NULL : binding;
+
+			target = policy ? policy->intpartid : 0;
+		}
+		ret = mpam_access_policy_map(msc, reqpartid, &target, true);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
+static bool mpam_replay_msc_policies(struct mpam_msc *msc)
+{
+	struct mpam_component *scope;
+	struct mpam_msc_ris *ris;
+	int ret = 0;
+
+	if (!msc->partid_ris)
+		return false;
+
+	scope = msc->partid_ris->vmsc->comp->partid_scope;
+	if (scope->scope_nr_intpartids <= 1)
+		return false;
+
+	guard(mutex)(&scope->policy_lock);
+	if (scope->policy_mapping_failed) {
+		ret = -EIO;
+		goto fail;
+	}
+
+	/* Initialize the available entries even with no live policies. */
+	scoped_guard(mutex, &msc->cfg_lock) {
+		list_for_each_entry_srcu(ris, &msc->ris, msc_list,
+					 srcu_read_lock_held(&mpam_srcu)) {
+			if (!ris->nr_intpartids)
+				continue;
+
+			ret = mpam_replay_policy_controls(ris);
+			if (ret)
+				break;
+		}
+	}
+	if (!ret)
+		ret = mpam_replay_policy_bindings(msc, scope, mpam_policy_partid_max);
+	if (!ret)
+		return true;
+
+fail:
+	scope->policy_mapping_failed = true;
+	mpam_disable_reason = "Failed to replay MPAM policies";
+	mpam_disable_errno = ret;
+	schedule_work(&mpam_broken_work);
+	return true;
+}
+
 static int mpam_init_policy_configs(struct mpam_policy *policy,
 				    struct mpam_component *target,
 				    const struct mpam_config *cfg,
-- 
2.39.2 (Apple Git-143)

