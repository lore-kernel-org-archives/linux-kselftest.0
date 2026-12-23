Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997282;
	b=jN95RtIr7AfYUPpAsSdBAtedtGjegOTr4A6Gt7DPoujSN89yQk+Kup0/rTOOnbsAJh3j
	 v2psomWmicArA/HwzuYIwD3T49fETVF0VL2iIzu10o00Mr24eAz7SHfiKnyhowk7+2pBY
	 B14asm6gEJ3hhTfFi2+d08U8hFf1MURn7DAJ55VbtPCvJ2cCLVilE/NBvOwnvcepJaPn8
	 IlBVlm+UfMjTCd1IDeVnUQ0qze/x0kC8Y6DCCwU/HXk9I+jAyJUej5nD3DGB4gECq5Sfk
	 ixdCQZ1TUkSUgIbysm1okTfdMj9LfwGg8XjLnRRlYK/1i3YyvfZm+8dtr/yNzbSlVxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rdssAP76iu8TvA4XaquKn7w8fF7pPTURjxuLEPBAuGc=;
	b=QAMnSURVI/f2KWILQ5MXoZxxY2DJ2kPxfxYaoQFjVV0/FMgpQzSugsOmwKWunAMoXjT4
	 Rj2RwnBa6GHlJ++yLqc1JMfrf7PX/9KuSiRZlw8gNiqt+LV1DABv7+bcwCzyqc5LdYqWr
	 PE/ZXPc0FC0LPA1MXu/KPdnNVyOTLAX0Y6kDGWOBghKtfKujHcH8ZqQ0u5AO6MzGSjNZ1
	 zXdLgfGbioJP38t4shF/Fd6dGQQBArCT2GcMpEG8rQHLp4G8qzGEV0ev60eCKfOMsIWIS
	 6lmTeu6MiH+ScWeL8UzVrvkultuJSDHtiGuXH4/hmKYUpjsaHXR96Tnil+m0m54Diog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=ZrULx+7o;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AE58606A334
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 03:41:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AE58606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=ZrULx+7o
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so627979b3a.1
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 19:41:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997281; x=1798602081; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rdssAP76iu8TvA4XaquKn7w8fF7pPTURjxuLEPBAuGc=;
        b=ZrULx+7ojeiuPGyfclm6haWYpnEjN2ai8forf5rjnE8vuVmqy1jUXIaRmOLqswaMNu
         ZkMfIFCQVrLGs0UHvCaxAWAhKm2Pj4NP5mgAxo6HYAf3R5wVKDeDyvLKHVZgYWIE0Dgg
         f4eCUZsbCxSzn8AC66q76oPsHhijT4Bj9e9cxQdCBd0lyhx0Xdtnhvt1msVXD0tuekdE
         MD96WBBebUfQ5b0pkO4NXcrlx+ucEB5hUfMz1KyJdOJTjJlfrwnNIorrfjv+EZlgRUwc
         lnhiIq/+Iu/h/wD7f0cqhqGBbLPkXh0/9c5JcdIqV74AhUSnozWGPGeo3ORiOU+qSTf0
         ot2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997281; x=1798602081;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rdssAP76iu8TvA4XaquKn7w8fF7pPTURjxuLEPBAuGc=;
        b=MXnHVd3MyyvvUPHgOYhfNJw1PWNUG9AiBh+U+qzomPKknPpo6jKFDGA9rlWxqZrI43
         yvSy4+bfVvgT9SWLVm09aQxbYcewspAXezptTSOiveI4yioqRIOxwjhL+D4CO+8OPHTw
         M+G/4y600YhdrGD5fnOMpj9Rr+oeLppbQ4XHnFKIJEENeSr4kEHVGg/KoQVPYuyfxoF4
         lcKhZbUOB9kmbm7nGMwLPCSDsuA5lOvMOymRCoj9YI2lszcRQ8yCP4Ycw0Ajszu98+G1
         m0nVwy4ces7qvxiGh9W5JB+Vi0p8FEMVbxHRl6oiK/zEb8AMieTVSbLqe6bW2x2FzCWv
         H7ow==
X-Forwarded-Encrypted: i=1; AL+hErFfHEjqKuDIopIySLDMoXrLL2GSSTNqhxrkqL51bd0jfwXbBDZR0owK0ud+mvhTzOO/TC4JtLMExG6th99j+wg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgtHNFKDhk8Wyi7KqELgwATDjaXOcqRts72UTHcHEzBa8ZsYcu
	S9rnO+2qrWQd4zSoFRAuXfuiFdcsjJR906Ch6OqWa+9x6EbKhOdH89CtToDs396Mr80=
X-Gm-Gg: AZFdTZfK77jsn7u1KjTTGsUmOCjRdybWMF/gvtEGFd7MwABCGGHeKc49XyDeWGn5H3d
	5kOVghnSgazktBvdczjsMz3+5oROaZInN4eRmB5k4Wm6jdmZyrnLrVgXEeX1gxVXaxe+/SA2FFi
	5TyEPa9bid6BG0dJQ/jKlTuNdSexln+hJQ59sqysFZKM6ByZF0XFtcxzRBKKZo63Q0IeVrBu8jx
	Sp00P9OHb9GHKqjDMR/FmYAAPCVSKlocZz33z01nsPsyiOyieiI8QC2X1eoLwBzd06qkqYJEdZu
	6ZB4bfDI466Tm/FQT3vGD5sHHyY3PgUzFB9FBQ8fa1jOsDqyttuaMTNv87ODaYUYVCx/B/iBZrF
	nn3c1kMIrSAX3CvkvK1KnAsAihap0VGNUANEmeurOKV8wMb0UZyT8Q7V6XOwdYr+576TpTenFl5
	UjkD6z40fK8bzljGlcEWhocXnXEPa8E42dS0b7pL0/35AgU6fR4byuJ+GkK++MVE6InRCxemnyq
	iR0OFm+IiwuvyZgne2zGuNuk14fhyxQrvYKtzMpLG2dh7yQ2Nl4RaFN8/MNS0KkVUFtR7lNFmPu
	P1iUQFlGWm4x1oTP99Z2bN56nyJLQqY3bOwsMdAtgQGtPFOU8Ir5KTLInkNfn3kT+GdmKq6lRd1
	8Etn2EhAY60q0
X-Received: by 2002:a05:6a00:4219:b0:8df:f722:c19c with SMTP id d2e1a72fcca58-8f274e0dafdmr3449876b3a.57.1797997280666;
        Tue, 22 Dec 2026 19:41:20 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.41.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:41:20 -0800 (PST)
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
Subject: [RFC PATCH v2 11/25] arm_mpam: Set the request PARTID limit for policy groups
Date: Wed, 23 Dec 2026 11:39:06 +0800
Message-Id: <20261223033920.69380-12-cuiyunhui@bytedance.com>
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

Separating request PARTIDs from allocation entries gives policy groups a
wider request range. That range still has to fit all requestors and
MSCs, including the internal range of any narrowing resource that
requires identity mappings.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 68 ++++++++++++++++++++++++++-------
 drivers/resctrl/mpam_internal.h |  1 +
 2 files changed, 56 insertions(+), 13 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index bf62b5cb2..ffa4e542f 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -158,6 +158,7 @@ static DEFINE_MUTEX(mpam_cpuhp_state_lock);
  * Generating traffic outside this range will result in screaming interrupts.
  */
 u16 mpam_partid_max;
+u16 mpam_policy_partid_max;
 u8 mpam_pmg_max;
 static bool partid_max_init, partid_max_published;
 static DEFINE_SPINLOCK(partid_max_lock);
@@ -287,6 +288,14 @@ static void mpam_assert_partid_sizes_fixed(void)
 		WARN_ON_ONCE(!partid_max_published);
 }
 
+static u16 mpam_component_cfg_max(struct mpam_component *comp)
+{
+	if (!comp->partid_scope || comp->partid_scope->scope_nr_intpartids > 1)
+		return mpam_partid_max;
+
+	return mpam_policy_partid_max;
+}
+
 static int __mpam_read_reg(struct mpam_msc *msc, u16 reg, u32 *res)
 {
 
@@ -469,14 +478,16 @@ int mpam_register_requestor(u16 partid_max, u8 pmg_max)
 	guard(spinlock)(&partid_max_lock);
 	if (!partid_max_init) {
 		mpam_partid_max = partid_max;
+		mpam_policy_partid_max = partid_max;
 		mpam_pmg_max = pmg_max;
 		partid_max_init = true;
 	} else if (!partid_max_published) {
 		mpam_partid_max = min(mpam_partid_max, partid_max);
+		mpam_policy_partid_max = min(mpam_policy_partid_max, partid_max);
 		mpam_pmg_max = min(mpam_pmg_max, pmg_max);
 	} else {
 		/* New requestors can't lower the values */
-		if (partid_max < mpam_partid_max || pmg_max < mpam_pmg_max)
+		if (partid_max < mpam_policy_partid_max || pmg_max < mpam_pmg_max)
 			return -EBUSY;
 	}
 
@@ -2121,7 +2132,7 @@ static int mpam_reset_ris(void *arg)
 		return 0;
 
 	spin_lock(&partid_max_lock);
-	partid_max = mpam_partid_max;
+	partid_max = mpam_component_cfg_max(ris->vmsc->comp);
 	spin_unlock(&partid_max_lock);
 	for (u32 partid = 0; partid <= partid_max; partid++) {
 		ret = mpam_reprogram_ris_partid(ris, partid, &reset_cfg);
@@ -2189,6 +2200,8 @@ static void mpam_reprogram_msc(struct mpam_msc *msc)
 	mutex_lock(&msc->cfg_lock);
 	list_for_each_entry_srcu(ris, &msc->ris, msc_list,
 				 srcu_read_lock_held(&mpam_srcu)) {
+		u16 partid_max = mpam_component_cfg_max(ris->vmsc->comp);
+
 		if (!mpam_is_enabled() && !ris->in_reset_state) {
 			mpam_touch_msc(msc, &mpam_reset_ris, ris);
 			ris->in_reset_state = true;
@@ -2198,7 +2211,7 @@ static void mpam_reprogram_msc(struct mpam_msc *msc)
 		arg.comp = ris->vmsc->comp;
 		arg.ris = ris;
 		reset = true;
-		for (u32 partid = 0; partid <= mpam_partid_max; partid++) {
+		for (u32 partid = 0; partid <= partid_max; partid++) {
 			cfg = &ris->vmsc->comp->cfg[partid];
 			if (!bitmap_empty(cfg->features, MPAM_FEATURE_LAST))
 				reset = false;
@@ -2949,6 +2962,35 @@ static void mpam_build_partid_scopes(struct list_head *classes,
 				comp->scope_nr_intpartids = 0;
 }
 
+static u16 mpam_limit_policy_partids(struct list_head *mscs, u16 legacy_max)
+{
+	struct mpam_msc_ris *ris;
+	struct mpam_msc *msc;
+	u16 max = U16_MAX;
+	bool capable = false;
+
+	lockdep_assert_held(&mpam_list_lock);
+	list_for_each_entry(msc, mscs, all_msc_list) {
+		max = min(max, msc->partid_max);
+		list_for_each_entry(ris, &msc->ris, msc_list) {
+			struct mpam_component *scope = ris->vmsc->comp->partid_scope;
+
+			if (!FIELD_GET(MPAMF_IDR_HAS_PARTID_NRW, ris->idr))
+				continue;
+
+			/* The firmware-described RIS could not be configured. */
+			if (!ris->nr_intpartids)
+				return legacy_max;
+			if (scope->scope_nr_intpartids > 1)
+				capable = true;
+			else
+				max = min_t(u16, max, ris->nr_intpartids - 1);
+		}
+	}
+
+	return capable ? max : legacy_max;
+}
+
 static char *mpam_errcode_names[16] = {
 	[MPAM_ERRCODE_NONE]			= "No error",
 	[MPAM_ERRCODE_PARTID_SEL_RANGE]		= "PARTID_SEL_Range",
@@ -3190,7 +3232,7 @@ static void mpam_reset_component_cfg(struct mpam_component *comp)
 	if (!comp->cfg)
 		return;
 
-	for (i = 0; i <= mpam_partid_max; i++) {
+	for (i = 0; i <= mpam_component_cfg_max(comp); i++) {
 		comp->cfg[i] = (struct mpam_config) {};
 		if (cprops->cpbm_wd)
 			comp->cfg[i].cpbm = GENMASK(cprops->cpbm_wd - 1, 0);
@@ -3210,7 +3252,7 @@ static int __allocate_component_cfg(struct mpam_component *comp)
 	if (comp->cfg)
 		return 0;
 
-	comp->cfg = kvzalloc_objs(*comp->cfg, mpam_partid_max + 1);
+	comp->cfg = kvzalloc_objs(*comp->cfg, mpam_component_cfg_max(comp) + 1);
 	if (!comp->cfg)
 		return -ENOMEM;
 
@@ -3274,16 +3316,9 @@ static int mpam_allocate_config(void)
 
 static void mpam_enable_once(struct work_struct *work)
 {
+	u16 policy_limit;
 	int err;
 
-	/*
-	 * Once the cpuhp callbacks have been changed, mpam_partid_max can no
-	 * longer change.
-	 */
-	spin_lock(&partid_max_lock);
-	partid_max_published = true;
-	spin_unlock(&partid_max_lock);
-
 	/*
 	 * If all the MSC have been probed, enabling the IRQs happens next.
 	 * That involves cross-calling to a CPU that can reach the MSC, and
@@ -3295,6 +3330,13 @@ static void mpam_enable_once(struct work_struct *work)
 		mpam_enable_merge_features(&mpam_classes);
 		mpam_build_partid_scopes(&mpam_classes, &mpam_all_msc);
 
+		policy_limit = mpam_limit_policy_partids(&mpam_all_msc,
+							 READ_ONCE(mpam_partid_max));
+		spin_lock(&partid_max_lock);
+		mpam_policy_partid_max = min(mpam_policy_partid_max, policy_limit);
+		partid_max_published = true;
+		spin_unlock(&partid_max_lock);
+
 		err = mpam_register_irqs();
 		if (err) {
 			pr_warn("Failed to register irqs: %d\n", err);
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index 8bfc67997..e5a06aaeb 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -510,6 +510,7 @@ extern struct list_head mpam_classes;
 
 /* System wide partid/pmg values */
 extern u16 mpam_partid_max;
+extern u16 mpam_policy_partid_max;
 extern u8 mpam_pmg_max;
 
 void mpam_disable(struct work_struct *work);
-- 
2.39.2 (Apple Git-143)

