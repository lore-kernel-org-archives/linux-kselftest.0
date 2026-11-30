Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796005887;
	b=QPDoqAr1h4H9dEqgTz7J/ShMvyXLXJ2GZywYXo+mBcqSm2RPok/eM2qmnpAs4NGN0J6/
	 Ds84+EEzzDpYjMC2ZJxkXPAk3mlspRVUQ82v0VS0bq+qva/6K41aBa8lps8EwRkCR5c0y
	 3wwG51T8XI0TCmY1zbFRD0tIlte2EKvEP8r/jHqMCpZRUqt9t95JGSZV/zdF+cfOzYsA+
	 ifcvhPPlYc0gGMOvOW67DedyrubCyVZ4ioaPhOqWtdXfwf4VJOfZguJImu2mlYEEBn2rl
	 KdQzPVh7FIWdFh+zN15uLvtbHm+GjsMbO3DgY6Vd2M/1rPLTvm2HwgFGgFqtpzOhUxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796005887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G4UXG0VMAMxfKCSEZOPnu6np5FADZFqaO1RD+JYLONw=;
	b=zZPvtVD2+s229D7BXkw90z7NDJEuU6Y9vPvaPW3iWPoUtzrUWnhQcpUCKHjeW1m4Lztb
	 1hW1t9yXWp8I3R6qs2YLFs/zwjlt2lswjgTJahfWSee+RN1hvW/Fnrj11OtLEE+m9+4im
	 c1jAmZK5t9Mqe28cUAsbh94jP/hlQ6phzynUntTrsH6gOoiooilvtR6F5OsWOaIHloBMt
	 kuLsyegAF3Rck7Psiqo9hRiLnPuYTygTEOBGeknvWamRv91z31Q6/Pn0VnnxD73mdTsgC
	 iHlpbx//jLMebHOEAEsxu0BHkB1nTq76mR8HpcHyRQGTUV4pW4TB3XM2nGtDNikFm5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=VdJg36Ql;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C8DD606A31D
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 02:31:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C8DD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=VdJg36Ql
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cde5a7d7849so4249597a12.0
        for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 18:31:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796005886; x=1796610686; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G4UXG0VMAMxfKCSEZOPnu6np5FADZFqaO1RD+JYLONw=;
        b=VdJg36QlMNXVS6CanSGwdiXIavc1gTv/sKUEPIqpWNulvL4EYwO8pqkLyI5Y9k34ca
         6qBoovbjTpxo/EJ2Lbri3gAiFjIl6LYY+oCRbD/C7h+rEYmW0i3hQP3iDmQKpHcpkbfD
         qpKBg3s36GSmJOXcKlLo1rewHQOnNVDAkbx/5Xxcoh74hf1cEZ8pUykLfVtxwyFj2eGZ
         iLvtpEN6Ic+7+E6q6gjQVgGjAdNc9yzp64K8DZIcutEl6E0da42wEW3RfslEQU3gwVM2
         7aOPU8k2rRmzEBsPOGFWZA/YUtmT3u/IrKDNqgWGHasldb8LeVIFK5nEeYzrgVnHlpOp
         IWtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796005886; x=1796610686;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G4UXG0VMAMxfKCSEZOPnu6np5FADZFqaO1RD+JYLONw=;
        b=lAEKt0ZrGaeW8g3oRKeM52cB+pcy5QSV3oNbci/P2uw1bxO4/EBU6TLFCKueQO4uvD
         N9Dg+vnTuK6Yw7dWvcKE9bzFFXx2q6tlw1cyPYrrd+/5ya9wjaaKaYP0nuxKGyNM9rvh
         vn+6jyIv+yPUDbVeQ98ywHQ5Wq0Lgj3UUaurib9Lq3K8G2GWYdcrkm3K3afDlcVlx/KT
         kAk4JbbjmeHvLw7pMadMSPM4AfuL66QjLs8aKmEZVsk0jIE2luo6lGLX40u+BgnaJXkO
         dgcaPQNPvHKdhojDhW+CtzJpcYzgwzmLO3GsXPZc7TuKozmvxw6+ZAAZRSs8UbLWq1ze
         e1Fw==
X-Forwarded-Encrypted: i=1; AL+hErGnHS11q22oJOnTuWkP0P3CJv61HdzcxTFTGGyMVQvtpyb5Iq+SGaQfHNAqIINRnw7vmYKgRW1myjwd/D/Jcy4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9OOgW2GOmjKtJX4aPDvVaUXsHKGEoEjdiRTXwMebQdb9ApzcZg
	ray/yBtA1LqL4AjN94wlmKr/1ZTDy+5VmQ3dOGuYYWeRJh1G4Bq+OLtLI1B2ZQ2viMU=
X-Gm-Gg: AZFdTZdfQKFxxMxL79pIQb9YX9bzq4gn7Aw6ABSu1x0QIXOzK8nzzMDLEe8+gMbMNBY
	dvJDdL/dY3oLAF1dhx+nJKvrMdHEcAhePfHNbRDa7kqurh76OE/tUfzO02D7MK1barIEDd8eqUv
	jiSKSog1Pr5yH8/Cqy/rBssA31dQivQadfXHJPeL+uBM9iWhLpuVXM7BdPtxCH/basbdCceTYRk
	z+xfxegy61igaf0SEtZhs6zITwe1TI68YF2ZjuOFibsU1AuMPcYAqgsnhERIrUwfrSytP2WPaCS
	k908lEMKmMrtQ/JN/tPRkU5Z8VXIO0Zdg4KRgF+2mam8/slW2JkSX3/SrbDsDpF+fc190o+sasu
	EdIr0fYr1nrwNfEFljUJQtENyO7/J3nioOPQs7b+lW0112FvT3zaFkUvbCpWfSCCCZWTz88NDFo
	ydI3H9q8cssonsWK0wSvTamdYBI0ByW9bzdrxeX7jJvVZwJt0ewB7eu/jG29v2MF2ii3blXihQ1
	E7aTOZH65kItQ99G6oWftG5QRC/UuM0a0u7HBceLDOLVDKAO+5KFmdGq3Ey/19PQDS8NK+cbRSu
	smtnlR+9c7pj+4X4YBuFrs2bMU4UrFVFuKNFEjdh2Y5ZALuuOL+UgpmlhgAXXLvmVuF0q8j5e5v
	4wBXRPnMWDkUSig==
X-Received: by 2002:a17:90b:5289:b0:3b3:8094:321d with SMTP id 98e67ed59e1d1-3b41c9080bamr31686562a91.32.1796005885831;
        Sun, 29 Nov 2026 18:31:25 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.228])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b495035339sm37055744a91.0.2026.11.29.18.31.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 18:31:25 -0800 (PST)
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
Subject: [RFC PATCH 09/13] arm_mpam: Separate request and internal PARTID limits
Date: Mon, 30 Nov 2026 10:29:25 +0800
Message-Id: <20261130022929.71748-10-cuiyunhui@bytedance.com>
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
has internal configuration entries. Treat the request and internal
PARTID limits separately: use the full request PARTID range for
components using narrowing, while direct-index components remain limited
by their internal entry count because the request PARTID directly
selects the configuration entry.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c | 46 ++++++++++++++++++++++++++--------
 1 file changed, 36 insertions(+), 10 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index d0b8f4c3f0c2c..4925b61be162c 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -1149,8 +1149,6 @@ static int mpam_ris_hw_probe(struct mpam_msc_ris *ris)
 					  nrwidr) + 1;
 		}
 		mpam_set_feature(mpam_feat_partid_nrw, props);
-		msc->partid_max = min_t(u32, msc->partid_max,
-					msc->nr_intpartids - 1);
 	}
 
 	return 0;
@@ -2952,6 +2950,24 @@ static bool mpam_component_all_mscs_narrow(struct mpam_component *comp)
 	return found;
 }
 
+static u16 mpam_component_safe_partid_max(struct mpam_component *comp,
+					  u16 partid_max)
+{
+	struct mpam_vmsc *vmsc;
+
+	if (comp->uses_partid_narrowing)
+		return partid_max;
+
+	list_for_each_entry(vmsc, &comp->vmsc, comp_list) {
+		struct mpam_msc *msc = vmsc->msc;
+
+		if (msc->nr_intpartids)
+			partid_max = min_t(u32, partid_max, msc->nr_intpartids - 1);
+	}
+
+	return partid_max;
+}
+
 bool mpam_component_uses_partid_narrowing(struct mpam_component *comp)
 {
 	return comp->uses_partid_narrowing;
@@ -3300,9 +3316,12 @@ static void mpam_enable_set_partid_narrowing(struct list_head *classes)
 {
 	struct mpam_component *comp;
 	struct mpam_class *class;
+	u16 partid_max;
 	bool changed;
 
 	lockdep_assert_held(&mpam_list_lock);
+	guard(spinlock)(&partid_max_lock);
+	partid_max = mpam_partid_max;
 	partid_narrowing_enabled = false;
 
 	list_for_each_entry(class, classes, classes_list) {
@@ -3334,6 +3353,16 @@ static void mpam_enable_set_partid_narrowing(struct list_head *classes)
 		list_for_each_entry(comp, &class->components, class_list)
 			partid_narrowing_enabled |= comp->uses_partid_narrowing;
 	}
+
+	list_for_each_entry(class, classes, classes_list) {
+		if (class->type == MPAM_CLASS_UNKNOWN)
+			continue;
+		list_for_each_entry(comp, &class->components, class_list)
+			partid_max = mpam_component_safe_partid_max(comp,
+								    partid_max);
+	}
+
+	mpam_partid_max = partid_max;
 }
 
 static int mpam_init_msc_partid_mappings(struct mpam_msc *msc)
@@ -3783,14 +3812,6 @@ static void mpam_enable_once(void)
 {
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
@@ -3802,6 +3823,11 @@ static void mpam_enable_once(void)
 		mpam_enable_merge_features(&mpam_classes);
 		mpam_enable_set_partid_narrowing(&mpam_classes);
 
+		/* All request and internal PARTID limits are now known. */
+		spin_lock(&partid_max_lock);
+		partid_max_published = true;
+		spin_unlock(&partid_max_lock);
+
 		err = mpam_register_irqs();
 		if (err) {
 			pr_warn("Failed to register irqs: %d\n", err);
-- 
2.39.2 (Apple Git-143)

