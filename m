Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796005850;
	b=XdZ5y0iKa5m/t2BPeLLfyRecsE1WbKGzANIFApuBcmr8drmOAdlVR08Fci+Iqk/Mn96g
	 nDHxKDE+EHuDSVzH6grg3xiqi/qlncVBkL7O9ltM0aKvMDLpFfnRd4LjnX7H3PIwarglf
	 RPCJXwg3Ia6G0zz7uCM57K1NUEK8J/PpKSg9+0GClup9C1qRa/1TamgfyhsLHLmwEIU94
	 bDtCGHnp5VAGUuipoMOWcZlzGfdmkdUxK4bo6TZw32V9CTdI28W7vakEvgpBGf7NhOu+d
	 OJsfuis5jylsErtV3F0pNnWBquVnBGKC9U2ceW072Oe5xnMxMtz3nMhj5w0Wp6FEx1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796005850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EuuOifP6l+8Y4hWqIrZetFpxSGHAc0hwVqahTjOU6iM=;
	b=BducBBKjJsmRYV4QIbyjyCziItvvSGxONjZrt6/fNqZ/03Mvt8J55vEiKj6Rn+O1jWMT
	 Lg7BGrl0i+5Xn3uYYkJrqiljkJP+R8Yan3bDs+SrH/imKpBLyXwASbr2Ysv4qeJlx3Mzq
	 2GUy0nda4xyyjDbisCLybRzby6ud1omKQUhf+8jNoOJd+plzz899rjfC0Ek6pmB4w/SF6
	 1iEozzWlIFP1GD3fgruN3Z4wmhqOE+rMx+ECiWDO0lDPcnu7SCxG0DJXK6fld5AIKe6de
	 boaY+/TUtDwgJLoL56ZXneUXAyY3DyFGcdUH2/b+imXNJuBGdVIwFja4ARRUplu40mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=AiOoF4yD;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B411606A325
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 02:30:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B411606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=AiOoF4yD
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so6448554a91.3
        for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 18:30:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796005849; x=1796610649; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EuuOifP6l+8Y4hWqIrZetFpxSGHAc0hwVqahTjOU6iM=;
        b=AiOoF4yD85qOQ/XuUu0fFMy/rBBF6b/wGXyfdrsvtKHP1XGCK9TISGGmO9ii5ls4w7
         ULuVkQ8vAxiShYWjiXFwQAMXxuuC35HNJbCViwtmE8QnHMynmZqwohrgwfSvDclpJpQG
         dVbWiL3r9ycxELKGoDRGWb0jrFrJkMjhqgM8EP2Vlu74txkC7+3+iblLFaT557qofJKF
         czXpGLepvFG1TDDC1c4Bn82Hx9ON6VrHEgi8JV2/dUOWgcROTF5JDenwxznu8a2sAhHU
         u+5oOZJ5Z3RJWLc8hwSqhys+iviAV9H0DDr7CBVZx6chqVvZe5gCwxzQNUQYtrDSv6Qg
         fBVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796005849; x=1796610649;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EuuOifP6l+8Y4hWqIrZetFpxSGHAc0hwVqahTjOU6iM=;
        b=NvrbuJWaHZ/dyS6TUdxeXmKBd6RevxPE5ghEpmfzDroxnJOmRVnbzd+VMKBniXqGTh
         xB2rj+wmISv/3OhWFbh/sNKPKh0v9hOwf8m6EwssxevXW5CTWpvWOLMBqjC8Golc2/AU
         G+2MmSsLV3Tx8tBtoOOwkSUpAOpaAPjBzl1Czhruwlewnd6QZWkE02JQBZPMk68kjIIG
         ZopIIwD2UHaD+fQzdvz2v4ebR/k0EOeEJjMdHGMlpMSkf1FkbCgiILS+sYfhG7zUfzWK
         DyQntxw7rIvejW85j6GyrOoe8f8rXVnwCkMKtk4KLppePAWZDmWM9+ZCPnZz53u3hXzS
         EQzQ==
X-Forwarded-Encrypted: i=1; AL+hErHCa/KFAHr6QbJGcELJ+wAa+Qh3v3dtBkhU5GawHxcNO311vkg5/euQWU5dPHjPImr5rLOv5DL8PgPGHOjFqo8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+3xM+RnljEKY9z6myKshvGqV5qGSnyWRTF44RMwLWXjWCwpren
	lsb4vRfN70KQ+VU9Zb8MNoeeueMAkazVA5I7a/BWbKCclDCos9C+BkXVap46xlib7tw=
X-Gm-Gg: AZFdTZftZk0I9p1KcYgB24QLZakfKw1jUUDbrgnsAgzGX1JFCccAIBVszFRcOBJPhmu
	ygla15kPIsIW27bMADQsGXMYmGnFYVcHEW0IlWnPpCk6oUrtuDqmJT1tdJv0zhnAbuZIpcsask6
	0JePQVXTo6yx8F8CLdp5Tc1OoSZtA1i+6XJF27zTzjxn7RaE4dFM9KfoIXphi4eUDR5kljmvaaF
	rjkXEJmW1PIC+iDYOg6kGydIBBYWiqFbv886PxNN87smpQZDk2r4dsTgDifZxm+hBwoFGBq1tye
	vvzQgzuzanaDCEz+tledApDuZ+PF4Ekxq4599u7BpDFcSKjPAgIa3Vfd8Mxsg0PFoHGSL+twazz
	szYVvMm9Eg/ULNWWvweZhpyv5pCX3KRmG58MH5peCXQ6F48hlpVYV1iCL+VmLlRJfdqsYhG5gfE
	jV5lXI0335QywyNlI++zKhbeAMTSihxWbJzpGOtBUN4EFcmjfShUF/K7nShtatZ5VP+Vu1It6Gq
	eFb7YJH2OhPB3bg0h6EqVBfPpXAMXKEawZlvu/Aw/+dFWfZFjYWcigRTbFN9AdFTguX4csCl7FO
	bTxsQCQawLNEkKzobKHAi6zqaZ7pamBvdBWBbyn5gwGNgj+Sxs/FUoqTMW/ycq1SoyUh
X-Received: by 2002:a17:90b:39a3:b0:3a0:9c9d:eb18 with SMTP id 98e67ed59e1d1-3b41cb20e66mr35197124a91.54.1796005849271;
        Sun, 29 Nov 2026 18:30:49 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.228])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b495035339sm37055744a91.0.2026.11.29.18.30.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 18:30:48 -0800 (PST)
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
Subject: [RFC PATCH 05/13] arm_mpam: Select PARTID narrowing per component
Date: Mon, 30 Nov 2026 10:29:21 +0800
Message-Id: <20261130022929.71748-6-cuiyunhui@bytedance.com>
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

A component may contain RIS from more than one MSC. It can use PARTID
narrowing only when every MSC provides internal PARTIDs; otherwise the
same request PARTID would be mapped on some paths and used directly on
others.

All RIS in an MSC share one PARTID mapping table, even when they belong
to different components. Select narrowing only when every component
connected to that MSC can use it; otherwise keep those components on
direct indexing.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 73 +++++++++++++++++++++++++++++++++
 drivers/resctrl/mpam_internal.h |  2 +
 2 files changed, 75 insertions(+)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index e2791d5368765..7cf4f4eece192 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -2831,6 +2831,78 @@ static void mpam_enable_merge_class_features(struct mpam_component *comp)
 		mpam_clear_feature(mpam_feat_mbw_min, &class->props);
 }
 
+static bool mpam_component_all_mscs_narrow(struct mpam_component *comp)
+{
+	struct mpam_vmsc *vmsc;
+	bool found = false;
+
+	if (comp->class->type == MPAM_CLASS_UNKNOWN)
+		return false;
+
+	list_for_each_entry(vmsc, &comp->vmsc, comp_list) {
+		if (!vmsc->msc->nr_intpartids)
+			return false;
+		found = true;
+	}
+
+	return found;
+}
+
+bool mpam_component_uses_partid_narrowing(struct mpam_component *comp)
+{
+	return comp->uses_partid_narrowing;
+}
+
+static bool mpam_component_shares_direct_msc(struct mpam_component *comp)
+{
+	struct mpam_vmsc *vmsc;
+
+	list_for_each_entry(vmsc, &comp->vmsc, comp_list) {
+		struct mpam_msc_ris *ris;
+
+		list_for_each_entry(ris, &vmsc->msc->ris, msc_list) {
+			struct mpam_component *other = ris->vmsc->comp;
+
+			if (other->class && other->class->type != MPAM_CLASS_UNKNOWN &&
+			    !other->uses_partid_narrowing)
+				return true;
+		}
+	}
+
+	return false;
+}
+
+static void mpam_enable_set_partid_narrowing(struct list_head *classes)
+{
+	struct mpam_component *comp;
+	struct mpam_class *class;
+	bool changed;
+
+	lockdep_assert_held(&mpam_list_lock);
+
+	list_for_each_entry(class, classes, classes_list) {
+		list_for_each_entry(comp, &class->components, class_list)
+			comp->uses_partid_narrowing =
+				mpam_component_all_mscs_narrow(comp);
+	}
+
+	/* An MSC has one mapping table, including when components share it. */
+	do {
+		changed = false;
+		list_for_each_entry(class, classes, classes_list) {
+			if (class->type == MPAM_CLASS_UNKNOWN)
+				continue;
+			list_for_each_entry(comp, &class->components, class_list) {
+				if (!comp->uses_partid_narrowing ||
+				    !mpam_component_shares_direct_msc(comp))
+					continue;
+				comp->uses_partid_narrowing = false;
+				changed = true;
+			}
+		}
+	} while (changed);
+}
+
 /*
  * Merge all the common resource features into class.
  * vmsc features are bitwise-or'd together by mpam_enable_merge_vmsc_features()
@@ -3206,6 +3278,7 @@ static void mpam_enable_once(void)
 	mutex_lock(&mpam_list_lock);
 	do {
 		mpam_enable_merge_features(&mpam_classes);
+		mpam_enable_set_partid_narrowing(&mpam_classes);
 
 		err = mpam_register_irqs();
 		if (err) {
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index 90430bd208ee8..25744cefe43f3 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -371,6 +371,7 @@ struct mpam_config {
 
 struct mpam_component {
 	u32			comp_id;
+	bool			uses_partid_narrowing;
 
 	/* mpam_vmsc in this component */
 	struct list_head	vmsc;
@@ -515,6 +516,7 @@ int mpam_reset_class_locked(struct mpam_class *class);
 
 int mpam_apply_config(struct mpam_component *comp, u16 partid,
 		      struct mpam_config *cfg);
+bool mpam_component_uses_partid_narrowing(struct mpam_component *comp);
 
 int mpam_msmon_read(struct mpam_component *comp, struct mon_cfg *ctx,
 		    enum mpam_device_features, u64 *val);
-- 
2.39.2 (Apple Git-143)

