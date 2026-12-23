Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997320;
	b=wfECEZBnm5f4nlUqkF+9ILchtPt3cRh8rPzTdcPMIGtkLN2UwOVBOgk7L+4PHbt6loLC
	 ij3RuYFapgfGrZnBxtG96xmv4Pi1mc2UVSSs7sSq3CudDWA6w25WhsZ8mwMkopDOdnuiD
	 Y9or2hpzvbs2dH+cxRC6o/lvFDN7ohhNveof7SnVLDNGOQzR77/gV4p0Wf9zOvNNFnivd
	 Bff2bKxb3C0J1AQupDC2rRNsMr9sDfKE3fIrYRrJz6NS9A/v2O8S5Tz7wIfbkspdTfFbE
	 E/H0fazi77YbAxLegukaZI+dPWxQybolzOSjnKPGZ6uJnKxRtPCrHoctxWCirTeJI/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997320;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=04/u92SuqkE5N3RQPS60tH/8YlXd+s+lU0ueAMIoC44=;
	b=pgNh70K4pacn28GC4lVOx598+qi4GtoHupiQW2e7ypgLM7ajx6DxLYdwwbwNflZh98g/
	 35Chwlo+5jWm9xRnP10By1EEMCVmXsWDfzi2FT4RfcehfGov7hl/lO8sSmhEwsSd2hEy0
	 8RmEsvnbWXZgEeQuXEvR6ewdNDp+V4mzo9rg736OI3YuqtABS1A9SssdW5CAHoXCchzox
	 ESYu+kXhGlXpnZmbDPb7kB0QwiDPtKRQh6EtZvs+59iqy208hzaIXge4qA0LrzXlwt2/a
	 CX07AEI0R+pHO7snjI99ZdayEp1EyZhMdTIg49ea+6hamBHguKr6bJlLMO0aWunPc+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=cjojuF46;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37731606A31A
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 03:41:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37731606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=cjojuF46
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8f23e273f34so687547b3a.1
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 19:41:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997319; x=1798602119; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=04/u92SuqkE5N3RQPS60tH/8YlXd+s+lU0ueAMIoC44=;
        b=cjojuF46hQR4+8t8Zn3XpSG5BWEc8x9eyWcQpTDQ7x0bTTwkBDzMzXx7qSm1Tm/ke2
         X7ijtGg3XACLTZ3WMBuNbk6fYUlA+eWhFGU8fwh7WQ3rFYFv+uTm09Hrz1ILjnNjSB7x
         pbKD53GzvbloE+Fsgoa0PtYa/bW8gFiBK/r+4JwKiG0vGYi78uCl/oIV6/PDGjPIqDsE
         irSXymJJDLkyMQ9k8YkwCHEaxq265I13tu6DjNCTkqLyV91YXNZuAQgO1+KqINR0ADMI
         Ap5WThPqsivDDZBir7jCsIELZ8jdMyyjFJcvEzqlQ1gJFFcCCistum9isHbRsmVg8tmC
         JsNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997319; x=1798602119;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=04/u92SuqkE5N3RQPS60tH/8YlXd+s+lU0ueAMIoC44=;
        b=Z8BwAnZ0RAVXgS+AGcoMJnO9xni/2TT98WI27LMIgR/iFAHv9a4WZNaENLF0t9+MtG
         GLi+uFKV60n3Qe9hWWxlgw0ckq2gAu/ppPJ7S/Ov0M/ofSGkEtc8xDxykRwsqO64wSd/
         /OrVfzkaiphVC5Q2swMjTNcHQQD+Xgu8cHuTp9VY43TT7gklnO87ndNB8f5VJZH8wBRg
         uVoOSO41iCA/Bognnmtz9EP1x6VFPxaxMh3m8kIVaeZIMgYKPcjKA4QNBPTsryFPJmna
         E731/Bjl40NUeyVq4fpCOQsm92Zr1875RVY0A3Na4cNFwUUx6te6/cx68oZC6ho6NAGH
         kVLw==
X-Forwarded-Encrypted: i=1; AL+hErFR9boPOc8aJZO39SsHbVkOyon+9nJS2fhHpaqWlVOQQNsxQpAg38FChp1AeFxi/YAb0j9m9043x9N+cxSbUW8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2pLZtpnYy9zLJEzGx7jkxP90FSKSlk+mT2RRrI8XZN0Tp5PFh
	VOj5epOeLWpagarTGWkB8EBFWJCxg8VQY4OeoyfYg6z9O84ZFojpbAuZesOfAInVaQc=
X-Gm-Gg: AZFdTZc9Z4kdqaaCveVpJ8ve2WCBY8bIHfnG+ZhxgmyAS0FJ5IuT1f/NN/doWiCdjoU
	7b88/WcI25QV0le/VAzOjTFTpbVWIwLWd0yo7pWVtGzTzvN1tf60kY3OFQ2+YCgl+sZyMf7XzjR
	mCjw7WzGE8f7mGpZEg6fbb461F7uEaUpLJKwsQfwmP53impXoDxKmQl/0GOghj9egORGWwQ88P+
	fNEAqRcKalOWNUXB/8aOYpK4PovJlCIdOI8ADZa6PYnDVhM6XtwPmM2P4nRIuhMm79MCE2Jflm8
	Mh/RHNTJf5rWYPmSNJBwzlNGokCHqG0RLuM89R+8mCRtTjt/0QPC+nuS66gIIuZ1L6zIyJ7elvH
	186IVCPPQClN3zHzMJQ/VSrWpy7Tk+B66MOGpm/X7K6sh1gowRhODfx2epm2fOtmxLWpib3CDxu
	ACqVepx3kmgNcI98AeDIqHljC+kuaeNo43GbnqVLh13zZWvvEKSgFruVXCUE/Av8xJxnMO37z7w
	RbmleOz+oGEeQRnc9R7HssPePN3X1KZoIEZkQdhmXR29YLr8mkGbjl4qPo4DLmGTMOgceuV9OFi
	yXoNiXFx2BeKCosZrAkL3yDrUxrZam8CrSsPAnYuJXeHXKqNamq8KKHk360hCI8SQ4lRfVqKA78
	3Hut4dJrAVqo5kX9lMzJmp8SNDPzXx1PaHBM=
X-Received: by 2002:a05:6a00:f87:b0:8f2:3cdd:b8a9 with SMTP id d2e1a72fcca58-8f274b9f4afmr3403327b3a.6.1797997318834;
        Tue, 22 Dec 2026 19:41:58 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.41.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:41:58 -0800 (PST)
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
Subject: [RFC PATCH v2 15/25] arm_mpam: Unbind a request PARTID from a policy entry
Date: Wed, 23 Dec 2026 11:39:10 +0800
Message-Id: <20261223033920.69380-16-cuiyunhui@bytedance.com>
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

A policy entry can be reused once its requests have been redirected.
Restore identity mappings for retired legacy PARTIDs and the default
mapping for retired extended PARTIDs before releasing the old binding.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 83 +++++++++++++++++++++++++++------
 drivers/resctrl/mpam_internal.h |  1 +
 2 files changed, 69 insertions(+), 15 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index bce7a91b0..e2d57a5c5 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -3160,6 +3160,17 @@ static int mpam_access_policy_map(struct mpam_msc *msc, u16 reqpartid,
 	return ret;
 }
 
+static u16 mpam_legacy_partid_max(void)
+{
+	return READ_ONCE(mpam_partid_max);
+}
+
+static u16 mpam_retired_intpartid(u16 reqpartid)
+{
+	/* Only the legacy range is safe for an identity mapping on every MSC. */
+	return reqpartid <= mpam_legacy_partid_max() ? reqpartid : 0;
+}
+
 struct mpam_map_change {
 	struct list_head	list;
 	struct mpam_msc		*msc;
@@ -3230,14 +3241,15 @@ static int mpam_commit_policy_maps(struct mpam_component *scope, u16 reqpartid,
 	return scope->policy_mapping_failed ? -EIO : ret;
 }
 
-static int mpam_bind_policy_scope(struct mpam_component *comp, u16 reqpartid,
-				  struct mpam_policy *policy,
-				  struct list_head *mscs)
+static int mpam_change_policy_scope(struct mpam_component *comp, u16 reqpartid,
+				    struct mpam_policy *policy, bool unbind,
+				    struct list_head *mscs)
 {
 	struct mpam_component *scope = comp->partid_scope;
-	void *target = policy ? (void *)policy : xa_mk_value(0);
 	struct mpam_map_change *change, *tmp;
-	void *old;
+	struct mpam_policy *previous;
+	void *old, *target;
+	u16 intpartid;
 	int ret;
 	LIST_HEAD(changes);
 
@@ -3252,27 +3264,54 @@ static int mpam_bind_policy_scope(struct mpam_component *comp, u16 reqpartid,
 	if (policy && list_empty(&policy->configs))
 		return -EINVAL;
 
+	/*
+	 * A live group selecting the default is tracked for replay. A
+	 * retired group restores its unused mapping without a replay record.
+	 */
+	target = policy;
+	if (!policy && !unbind)
+		target = xa_mk_value(0);
+
 	old = xa_load(&scope->policy_bindings, reqpartid);
 	if (old == target)
 		return 0;
+	previous = xa_is_value(old) ? NULL : old;
 
 	/* Reserve metadata before touching registers. */
-	ret = xa_reserve(&scope->policy_bindings, reqpartid, GFP_KERNEL);
-	if (ret)
-		return ret;
+	if (target) {
+		ret = xa_reserve(&scope->policy_bindings, reqpartid, GFP_KERNEL);
+		if (ret)
+			return ret;
+	}
 
 	ret = mpam_snapshot_policy_maps(scope, mscs, reqpartid, &changes);
 	if (ret)
 		goto release;
 
-	ret = mpam_commit_policy_maps(scope, reqpartid,
-				      policy ? policy->intpartid : 0, &changes);
+	if (old) {
+		u16 expected = previous ? previous->intpartid : 0;
+
+		list_for_each_entry(change, &changes, list) {
+			if (change->old_intpartid != expected) {
+				scope->policy_mapping_failed = true;
+				ret = -EIO;
+				goto release;
+			}
+		}
+	}
+
+	if (unbind)
+		intpartid = mpam_retired_intpartid(reqpartid);
+	else
+		intpartid = policy ? policy->intpartid : 0;
+
+	ret = mpam_commit_policy_maps(scope, reqpartid, intpartid, &changes);
 	if (ret)
 		goto release;
 
 	xa_store(&scope->policy_bindings, reqpartid, target, GFP_NOWAIT);
-	if (old && !xa_is_value(old))
-		((struct mpam_policy *)old)->nr_bindings--;
+	if (previous)
+		previous->nr_bindings--;
 	if (policy)
 		policy->nr_bindings++;
 	goto free;
@@ -3287,15 +3326,29 @@ static int mpam_bind_policy_scope(struct mpam_component *comp, u16 reqpartid,
 	return ret;
 }
 
-int mpam_bind_policy(struct mpam_component *comp, u16 reqpartid,
-		     struct mpam_policy *policy)
+static int mpam_change_policy_binding(struct mpam_component *comp,
+				      u16 reqpartid, struct mpam_policy *policy,
+				      bool unbind)
 {
 	lockdep_assert_cpus_held();
 	if (!mpam_is_enabled())
 		return -EIO;
 
 	guard(srcu)(&mpam_srcu);
-	return mpam_bind_policy_scope(comp, reqpartid, policy, &mpam_all_msc);
+	return mpam_change_policy_scope(comp, reqpartid, policy, unbind,
+					&mpam_all_msc);
+}
+
+int mpam_bind_policy(struct mpam_component *comp, u16 reqpartid,
+		     struct mpam_policy *policy)
+{
+	return mpam_change_policy_binding(comp, reqpartid, policy, false);
+}
+
+/* The caller has moved the CPUs and tasks off this request PARTID. */
+int mpam_unbind_policy(struct mpam_component *comp, u16 reqpartid)
+{
+	return mpam_change_policy_binding(comp, reqpartid, NULL, true);
 }
 
 static char *mpam_errcode_names[16] = {
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index f25c5ec5d..3c87051c5 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -542,6 +542,7 @@ struct mpam_policy *mpam_alloc_policy(struct mpam_component *comp);
 int mpam_free_policy(struct mpam_policy *policy);
 int mpam_bind_policy(struct mpam_component *comp, u16 reqpartid,
 		     struct mpam_policy *policy);
+int mpam_unbind_policy(struct mpam_component *comp, u16 reqpartid);
 int mpam_configure_policy(struct mpam_policy *policy, struct mpam_component *comp,
 			  const struct mpam_config *cfg);
 
-- 
2.39.2 (Apple Git-143)

