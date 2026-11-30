Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796005860;
	b=yBSMfSBQrkM18LgRWQwAh+CTZ+27ym7Rv9PcdodFnrF7mc9CTPv3zjjs9wMyfuPT5xZ7
	 rwPSVjX68wJEzDUaSOXtM28h7nUNYglhqN5y4oIGyo+slCjKrQbX6yfdlj8wYBIa+ILC9
	 +fOcuwVV9kcbSiZr0DuF3ci0P17lZKlhWmVvCFtAWukwBPMQkWmas+m4PD8nYF1hZrvwe
	 R3t34RKTaGVTpwJru/JtrXy7P+2aQ3v/0vaAcizVlL1yuzJVWc+T4dOKqEtp7Jo8CHkTp
	 wOxg1fcLp/ojzgPJBUhNCvcGPpbj1J+Hpcpjt+ZTmlYDbzOT9Xe8ycguYoz9txE7Vxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796005860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K2vHH6pk1MrdUYtD9uKjmuGgnh8jrkYNNzVABva4kiw=;
	b=uAceZvtqHOp4s5dr54sunSjwjx+C0ok0o4vTMYuhtWzNHVImfRU4QFItYCmTOzspKdEb
	 fLrfCRuN58encLNj2pQiWP9eJ/UkfvhdVQ/giE8m7eUxo4Mi+18+bpo0EYLqlOjk/NtgO
	 5idFto2Oa/EAc1b5FTH8PDnkMPAySx7BuXWXzRKJKQYnJoguMPz3m9hBOX5iEcZ/uzR1C
	 f9eh+BwdlGFHVAMSpsxYPCxwU6ilb582kspzlr5U3YoqVFK1/fCokV2zGdsC9fosEFbVB
	 kzPTBo29HT58f7oHvET0z2SGCmKErfcTyejggqoru0JGJTtld1uA4WZ+33tN2iFac8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=MgmHF+i6;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28D3D606A31D
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 02:30:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28D3D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=MgmHF+i6
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cdebab6fdb3so1802871a12.2
        for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 18:30:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796005858; x=1796610658; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K2vHH6pk1MrdUYtD9uKjmuGgnh8jrkYNNzVABva4kiw=;
        b=MgmHF+i6C6aStswpUfnGLotGEBAx5ImMKOfi0XUruz2mLHtdNjQZldoyX7r1n/+GpK
         8zmtRX1CYd/fRc15pPHL30IIIXegVXkgoI3Q+HveStKYaZEn4A8az8Sy/w38HlyQlc0V
         4IznyMHUL62Ne/8sxFasF6ZJqsZfcgFCjPIvdfvffJgf6Ahd4Sv7Lyy6b9h9oj0Dv9Yk
         nfU53vpEKHIuqK/IxOQqDUcPxZXxitWfTKy4Lm0O3S72c4TyukYzvDCspixBRjcdptYH
         6eXfItEFH682JotGUeE6oyI8+fN5NTcS7Mh27vrA6aQLWPxdy+3C78tLw3cNdosBJWtR
         auLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796005858; x=1796610658;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K2vHH6pk1MrdUYtD9uKjmuGgnh8jrkYNNzVABva4kiw=;
        b=oKKL/5bIvtr8goJ3g3GYmHSQhEzNIAHpA8BBQ3N/ZMgVCDFapEWNvns7cf6mC/vTmz
         mZ2IF/aGurbyic1HgAXeYubp8dCtpWjwlRosCE4G11ijLM0kFI8W9a48oCop4q9JzTAC
         ezcWOSzNcD0wU27GApSWZkaVCXbygTCyHu3oSt6jUWtyH5anhI4vo1uVwW1tcUmym/3q
         Rc7ZNf1uUwwyjZR23BSXSLun11lwFfccSo7HwYmnFkeZQ1TNsfHOJgehW19vZpSHnsha
         jqUfRB2diN4z1QrYFJ/kDm0Id4yRgE4nOncGzwlGiCz4yplRGfIadlEBQIPQvStThB0M
         Xw8w==
X-Forwarded-Encrypted: i=1; AL+hErHUJ95sxyVSgR+KzxuPGBb9w1j6XGlGoTHmWObvNIOdDYs7cInzF4zhbixsLq8rQuWFydQEyQLPlsZCtsAKQ5g=@vger.kernel.org
X-Gm-Message-State: APuU4Z8M4aBxuK4xYJygZLvkPoKpbzh+SclV5d7YW8HnK9gkcJ1+5Vr1
	cbatcXBF94qcIPucH9NMx80HhdloW+xhPyeL0OAqNWo3AFsJMBMMQ8dFceystJ6Spzg=
X-Gm-Gg: AZFdTZdxcYPkSlFBFwf/hpGHNmiZmXvYelMrfoaPTiyllT/vNzQrew7Apy/pIzLkL4U
	4pcyGvIBrkY7/jJkuzAJHmEVnNgbUbnuYqUyVJDMgnpmIIOTvyFwV+8d6NJXWAShwuJWx4xdL5w
	bhcRyIqTurjz2IY+Wk8P0WP/MYZEk6n5nHSffHIfFu/A2sLoZBU9MvA75Vdsx70clZSOb0r4EGO
	YgSPirrtPC5yfdKPKPsIhna1E0/in3/ZRBo6hA2Vg9qVFsuYzHjZDhw3Xu9ZoOZowwCOLq5YMwd
	VeB6ye3J38bjJCxMjrlYnk0s/h+K72SizASApRkCIOe31S2WveNua5vqsprtI7aefq0nnL3rPNf
	VWZasd7ySqInHh8tTMDFcJ11SWGRdK2WCeJcLymbwp3N0Nlr3LkkifYaN1aIwmlHjtpyv8JkEwB
	X8uPbmg2UhRDLR6CFEDT+ZaLEulG/Kdj+6OKuOVRdtcJytBNRb38k9iLQ1FpccRqn0ap1Qgih6y
	CMfzETuUWmeCOjTV+686+wNCh4jwuQIdY2YAKEKZquae2pzt88UWxHBtyT+zBCfZf3OxF8CUAjc
	+IQ3O368Wq363okyLOWw60XZPAC2JRJb/r1zgQ+WlD0gYU+8Vi+k8cMtvD49/eR9QTie
X-Received: by 2002:a17:90b:1dcd:b0:3b0:bd53:8e5d with SMTP id 98e67ed59e1d1-3b41cb3e4b9mr25456739a91.58.1796005858157;
        Sun, 29 Nov 2026 18:30:58 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.228])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b495035339sm37055744a91.0.2026.11.29.18.30.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 18:30:57 -0800 (PST)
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
Subject: [RFC PATCH 06/13] arm_mpam: Add an internal PARTID allocator
Date: Mon, 30 Nov 2026 10:29:22 +0800
Message-Id: <20261130022929.71748-7-cuiyunhui@bytedance.com>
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

PARTID narrowing allows an MSC to accept more request PARTIDs than it
has internal configuration entries. A logical PARTID only needs its own
internal PARTID when it requires a private policy, and different MSCs
may choose different internal PARTIDs for the same logical PARTID.

Allocate internal PARTIDs at MSC scope because all RIS in an MSC share
one mapping table. Reserve internal PARTID 0 for the root policy and
check every MSC serving a component before making any reservation, so
running out of entries cannot leave a partial allocation.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 176 +++++++++++++++++++++++++++++++-
 drivers/resctrl/mpam_internal.h |   9 +-
 2 files changed, 181 insertions(+), 4 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index 7cf4f4eece192..b4ee5a0354bfa 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -153,6 +153,7 @@ u16 mpam_partid_max;
 u8 mpam_pmg_max;
 static bool partid_max_init, partid_max_published;
 static DEFINE_SPINLOCK(partid_max_lock);
+static DEFINE_MUTEX(partid_map_lock);
 
 /*
  * mpam is enabled once all devices have been probed from CPU online callbacks,
@@ -2853,6 +2854,132 @@ bool mpam_component_uses_partid_narrowing(struct mpam_component *comp)
 	return comp->uses_partid_narrowing;
 }
 
+static bool __mpam_component_has_partid_entries(struct mpam_component *comp,
+						u16 logical_partid)
+{
+	struct mpam_vmsc *vmsc;
+
+	if (!comp->uses_partid_narrowing || logical_partid == 0)
+		return true;
+
+	list_for_each_entry(vmsc, &comp->vmsc, comp_list)
+		if (!test_bit(logical_partid, vmsc->msc->partid_has_entry))
+			return false;
+
+	return true;
+}
+
+bool mpam_component_has_partid_entries(struct mpam_component *comp,
+				       u16 logical_partid)
+{
+	guard(mutex)(&partid_map_lock);
+
+	return __mpam_component_has_partid_entries(comp, logical_partid);
+}
+
+static bool mpam_partid_seen(const u16 *logical_partids, size_t nr_partids,
+			     u16 logical_partid)
+{
+	size_t i;
+
+	for (i = 0; i < nr_partids; i++) {
+		if (logical_partids[i] == logical_partid)
+			return true;
+	}
+
+	return false;
+}
+
+static unsigned int mpam_count_new_partid_entries(struct mpam_msc *msc,
+						  const u16 *logical_partids,
+						  size_t nr_partids)
+{
+	unsigned int needed = 0;
+	size_t i;
+
+	for (i = 0; i < nr_partids; i++) {
+		u16 logical_partid = logical_partids[i];
+
+		if (!logical_partid ||
+		    test_bit(logical_partid, msc->partid_has_entry) ||
+		    mpam_partid_seen(logical_partids, i, logical_partid))
+			continue;
+		needed++;
+	}
+
+	return needed;
+}
+
+static int mpam_preflight_partid_entries(struct mpam_component *comp,
+					 const u16 *logical_partids,
+					 size_t nr_partids)
+{
+	struct mpam_vmsc *vmsc;
+
+	lockdep_assert_held(&partid_map_lock);
+
+	list_for_each_entry(vmsc, &comp->vmsc, comp_list) {
+		struct mpam_msc *msc = vmsc->msc;
+		unsigned int free, needed;
+
+		needed = mpam_count_new_partid_entries(msc, logical_partids,
+						       nr_partids);
+		free = msc->nr_intpartids -
+			bitmap_weight(msc->intpartid_allocated,
+				      msc->nr_intpartids);
+		if (free < needed)
+			return -ENOSPC;
+	}
+
+	return 0;
+}
+
+static void mpam_allocate_partid_entries(struct mpam_component *comp,
+					 const u16 *logical_partids,
+					 size_t nr_partids)
+{
+	struct mpam_vmsc *vmsc;
+	size_t i;
+
+	lockdep_assert_held(&partid_map_lock);
+
+	list_for_each_entry(vmsc, &comp->vmsc, comp_list) {
+		struct mpam_msc *msc = vmsc->msc;
+
+		for (i = 0; i < nr_partids; i++) {
+			u16 logical_partid = logical_partids[i];
+			u16 intpartid;
+
+			if (!logical_partid ||
+			    test_bit(logical_partid, msc->partid_has_entry))
+				continue;
+			intpartid = find_next_zero_bit(msc->intpartid_allocated,
+						       msc->nr_intpartids, 1);
+			__set_bit(intpartid, msc->intpartid_allocated);
+			msc->partid_to_intpartid[logical_partid] = intpartid;
+			__set_bit(logical_partid, msc->partid_has_entry);
+		}
+	}
+}
+
+int mpam_prepare_partid_entries(struct mpam_component *comp,
+				const u16 *logical_partids, size_t nr_partids)
+{
+	int ret;
+
+	guard(mutex)(&partid_map_lock);
+
+	if (!comp->uses_partid_narrowing)
+		return 0;
+
+	ret = mpam_preflight_partid_entries(comp, logical_partids, nr_partids);
+	if (ret)
+		return ret;
+	mpam_allocate_partid_entries(comp, logical_partids, nr_partids);
+
+	return 0;
+}
+
 static bool mpam_component_shares_direct_msc(struct mpam_component *comp)
 {
 	struct mpam_vmsc *vmsc;
@@ -3186,6 +3313,42 @@ static void mpam_reset_component_cfg(struct mpam_component *comp)
 	}
 }
 
+static int mpam_alloc_msc_partid_state(struct mpam_msc *msc)
+{
+	struct device *dev = &msc->pdev->dev;
+	size_t nr_partids = mpam_partid_max + 1;
+	unsigned long *intpartids, *entries;
+
+	u16 *map;
+
+	if (msc->partid_to_intpartid)
+		return 0;
+
+	map = devm_kcalloc(dev, nr_partids, sizeof(*map), GFP_KERNEL);
+	if (!map)
+		return -ENOMEM;
+	intpartids = devm_bitmap_zalloc(dev, msc->nr_intpartids, GFP_KERNEL);
+	if (!intpartids)
+		goto out_free_map;
+	entries = devm_bitmap_zalloc(dev, nr_partids, GFP_KERNEL);
+	if (!entries)
+		goto out_free_intpartids;
+
+	__set_bit(0, intpartids);
+	__set_bit(0, entries);
+	msc->partid_to_intpartid = map;
+	msc->intpartid_allocated = intpartids;
+	msc->partid_has_entry = entries;
+
+	return 0;
+
+out_free_intpartids:
+	devm_kfree(dev, intpartids);
+out_free_map:
+	devm_kfree(dev, map);
+	return -ENOMEM;
+}
+
 static int __allocate_component_cfg(struct mpam_component *comp)
 {
 	struct mpam_vmsc *vmsc;
@@ -3212,10 +3375,17 @@ static int __allocate_component_cfg(struct mpam_component *comp)
 		struct mpam_msc_ris *ris;
 		struct msmon_mbwu_state *mbwu_state;
 
-		if (!vmsc->props.num_mbwu_mon)
-			continue;
-
 		msc = vmsc->msc;
+
+		if (comp->uses_partid_narrowing) {
+			int ret = mpam_alloc_msc_partid_state(msc);
+
+			if (ret) {
+				__destroy_component_cfg(comp);
+				return ret;
+			}
+		}
+
 		list_for_each_entry(ris, &vmsc->ris, vmsc_list) {
 			if (!ris->props.num_mbwu_mon)
 				continue;
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index 25744cefe43f3..f45a129689301 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -95,6 +95,9 @@ struct mpam_msc {
 	bool			probed;
 	u16			partid_max;
 	u32			nr_intpartids;
+	u16			*partid_to_intpartid;
+	unsigned long		*intpartid_allocated;
+	unsigned long		*partid_has_entry;
 	u8			pmg_max;
 	unsigned long		ris_idxs;
 	u32			ris_max;
@@ -514,9 +517,13 @@ void mpam_fb_disable_mpam(int err, int mpam_fb_err);
 /* Reset all the RIS in a class under cpus_read_lock() */
 int mpam_reset_class_locked(struct mpam_class *class);
 
-int mpam_apply_config(struct mpam_component *comp, u16 partid,
+int mpam_apply_config(struct mpam_component *comp, u16 logical_partid,
 		      struct mpam_config *cfg);
 bool mpam_component_uses_partid_narrowing(struct mpam_component *comp);
+bool mpam_component_has_partid_entries(struct mpam_component *comp,
+				       u16 logical_partid);
+int mpam_prepare_partid_entries(struct mpam_component *comp,
+				const u16 *logical_partids, size_t nr_partids);
 
 int mpam_msmon_read(struct mpam_component *comp, struct mon_cfg *ctx,
 		    enum mpam_device_features, u64 *val);
-- 
2.39.2 (Apple Git-143)

