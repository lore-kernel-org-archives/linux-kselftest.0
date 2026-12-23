Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997262;
	b=spVgTopdmbwOw5SLFzzWo/f+9NPUsD7MG0jbydanKeIt/bHmdS+fUvnYYNWV+4nhUNba
	 oaKbmszya8HU+PBnJTlAkXZq2UGahEMTpaYG0gf+jrQ2q/wLFGye1vQLigrXvdCW1QHAm
	 VdKTvgtTmyYdqiQhB1hmx6VbmuHxEobZXVj8h5LNRgxDbpdT34XTSMRYBXs7juF1hq5n4
	 Dytu3XuhKByBTfS46nqAK51GeQKtJ5EytvVV2dOfEXTWVwzRTJimpMHido4P5H1BvkKgV
	 igpanpA2f5yA0G7rN7bWuf7Mn1J2IdUdJzHUNaiYorXZ8i/yQ4DXqsv48Ww26iR5BHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Rd7ey+PC78Zx97Kg3aRHaOp6fFP7B3cAW9OOOQeBugI=;
	b=ipC5HwcT4yF01BVxDo+zbRt5KcDCDl84gvNGvQG99ADi39kPvneWuoS49KsKQqe82ucr
	 YzepB761cyxcmU6xKGHWkxmMTfcgtynWqcsYAxcbNCKduFZpI/j9C9zyFydsyPQINgH3G
	 b2KiLfGrFlhzrAR5vAx6nH94+8xku9eDqg07hwfbpV8L+ZJ36R3Cqd2Wf8OBjF6nd41hK
	 BPnCqY5jq+VmJVGhUh9RyVuENkNG4gZYggvGmbgqTpCYT7dzp3hkhRNkSM+w1hqiW10G6
	 JpICUi7L70fti1KmH4vSdr7DJx1j0xOa0WogXJm5a99P0WbMAmjHTqCKY72yalZabTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Os3dq8TQ;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49872606A333
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 03:41:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49872606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Os3dq8TQ
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so1216102b3a.0
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 19:41:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997261; x=1798602061; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rd7ey+PC78Zx97Kg3aRHaOp6fFP7B3cAW9OOOQeBugI=;
        b=Os3dq8TQ4zrAJjLdczNtxX/BV0P4qIT5CZ4IsCPLQ1lydeRgkP4LDpm/nuFW6Cv+S2
         O3+RcGl0FHXiuTpkhoYpoICjARxzIcb30QKTlxhtqx6b0mVT4sxjyyQsOhZJ3n1UoNzH
         kHwjPHcYXjk+LQlgGX+Lpwh/hep2HMsGaDGjZPWhQcpnw+E84k+a8o3D04LCQXQpP/UE
         dyc1jNKZRLm3VOFz3EQJYxnOAIdaoYIMVB/za1/PcH/j1TRnzqx/McGiLLxecgnCqkY3
         8BVc6OKQ9zJrW8PBurtsHTIeAtLbTGDDVxpbBakorHm6juRT0zBkrC41B/aePa2pBXXj
         7cmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997261; x=1798602061;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rd7ey+PC78Zx97Kg3aRHaOp6fFP7B3cAW9OOOQeBugI=;
        b=s6VKMUhsb8cxrPBjZJ6z9KuPCnMymVn21Vc/JGGUU/FnFyjYhE6GiqOGSTzeri7JT/
         sXilro5/XgbI1XQ697IvSJ5rhkbOEHYJfY/OTeH/AGjgyD5Ba5XFEQcwJucDjORRj0gY
         DyOG7C6A04iasfepco+TyBGRysRBIKe545UZ45pB2SPU5MOeE4/+Ok4gfpFMCUMDU277
         1BHzmdi/YpZ0Djslb6xsH1A/Wjb6y6fzBiiz9rgHdSN72JSma5nUc5mExnS1omFrRN3G
         IKG9WrfBC9soPwW9F99knRcHZIDrqkShzeZDGczQhOzzfc26CIGoEi/n9Lk7JEiqE+rM
         4/DA==
X-Forwarded-Encrypted: i=1; AL+hErFyfDMlugg1j6QZPwdU1QyDkmcd205fErcdEV9XIpgd20F2ty1HOPN1Fe5oWWcbLx/lZVEfg9eGfWKwIPQSU/I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSdVX+kCPpWM1jhb6qh9TanMa1gRQVSN1Gqf7tNkftDWCFjW2K
	eVfJH9kSnhqSnnKc7GYInAPhM/YoYRheaba+Ge0WhqRNgXfyDg7vDJSwmNGSucH+yOU=
X-Gm-Gg: AZFdTZcI1t1PUD/BbehA9Wypn5VV4z7ViWPXupHk9zEGTSogdI09ohYm1UjTIsHsZKg
	XuBJ5LUXWdE/Uj9sndlMOktvlOqhIopZi7J0j3LHzA+NDf9p37j74qFYn+YWFJg12UbBBDHQEiB
	fxD3sX45hdC8omAzkQs/Ojxxb85oslgi7U2KCdhl56aFvzdCFYZxStw/4J3B+fqDTI8Qcg0FkQ+
	/N4WIHjOLHNrms9uzcum8xmT0Xq8R34MnVX205ohY6bBZEOGQw/7//LW7k/w8rvxdnPwBo9XgBt
	dxjUNGF/Fy21Omhe+noiB2/UmYzOPniB8y/YZu3Ne7XtaFbQkamf6++gOjgNBYISmFgkCe/2PA2
	3LRaK0DGjrofqpfpsPVkUu/nkwyYM+mootkwAT230hRFbbcGKy6PhUQekxF+oO/wPlTkxBKBaFq
	iR7/cp/qSoxU85p7Fc8O+JHcsKaJlzuc50sUdqxgjX39C0KegHAsnpKjbm2wPDcUOT/XEHg/+N9
	TwPOUSVLoKlbYKeEn4VclCfdAsyzD9c30rNjV968SMSPOqdb2QUMeX1sois6BVTQML76YSRFYLH
	lb2M6nKI+dBee8U7euPSihrpji9/xgiyezRJDMsJWeG4MC4pkgCMV0M4iWuGmC7oMKbYYNe2miq
	ciOzh1e+ywsgz
X-Received: by 2002:a05:6a00:18aa:b0:8f0:77d2:1bca with SMTP id d2e1a72fcca58-8f274dca1e1mr3786573b3a.23.1797997261441;
        Tue, 22 Dec 2026 19:41:01 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.40.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:41:01 -0800 (PST)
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
Subject: [RFC PATCH v2 09/25] arm_mpam: Build policy scopes for shared PARTID mapping tables
Date: Wed, 23 Dec 2026 11:39:04 +0800
Message-Id: <20261223033920.69380-10-cuiyunhui@bytedance.com>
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

A request mapping on an MSC applies to all its narrowing RISs.
Components linked by these mappings need a common internal index across
their MSCs, so manage them as one policy scope.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 48 +++++++++++++++++++++++++++++++++
 drivers/resctrl/mpam_internal.h |  3 +++
 2 files changed, 51 insertions(+)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index 6daf19914..c94dfcc98 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -2873,6 +2873,53 @@ static void mpam_enable_merge_features(struct list_head *all_classes_list)
 	}
 }
 
+static struct mpam_component *mpam_partid_scope_root(struct mpam_component *comp)
+{
+	while (comp->partid_scope != comp)
+		comp = comp->partid_scope;
+
+	return comp;
+}
+
+/*
+ * MPAMCFG_INTPARTID is shared by the narrowing RIS in an MSC. If a
+ * component uses more than one MSC, its mapping must agree in all of them.
+ * The resulting scope can therefore span more than one component and MSC.
+ */
+static void mpam_build_partid_scopes(struct list_head *classes,
+				     struct list_head *mscs)
+{
+	struct mpam_component *comp;
+	struct mpam_class *class;
+	struct mpam_msc *msc;
+
+	lockdep_assert_held(&mpam_list_lock);
+
+	list_for_each_entry(class, classes, classes_list)
+		list_for_each_entry(comp, &class->components, class_list)
+			comp->partid_scope = comp;
+
+	list_for_each_entry(msc, mscs, all_msc_list) {
+		struct mpam_component *scope = NULL;
+		struct mpam_msc_ris *ris;
+
+		list_for_each_entry(ris, &msc->ris, msc_list) {
+			if (!FIELD_GET(MPAMF_IDR_HAS_PARTID_NRW, ris->idr))
+				continue;
+
+			comp = mpam_partid_scope_root(ris->vmsc->comp);
+			if (scope)
+				comp->partid_scope = scope;
+			else
+				scope = comp;
+		}
+	}
+
+	list_for_each_entry(class, classes, classes_list)
+		list_for_each_entry(comp, &class->components, class_list)
+			comp->partid_scope = mpam_partid_scope_root(comp);
+}
+
 static char *mpam_errcode_names[16] = {
 	[MPAM_ERRCODE_NONE]			= "No error",
 	[MPAM_ERRCODE_PARTID_SEL_RANGE]		= "PARTID_SEL_Range",
@@ -3217,6 +3264,7 @@ static void mpam_enable_once(struct work_struct *work)
 	mutex_lock(&mpam_list_lock);
 	do {
 		mpam_enable_merge_features(&mpam_classes);
+		mpam_build_partid_scopes(&mpam_classes, &mpam_all_msc);
 
 		err = mpam_register_irqs();
 		if (err) {
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index c0f5f849a..53de5d3ba 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -377,6 +377,9 @@ struct mpam_component {
 	/* mpam_vmsc in this component */
 	struct list_head	vmsc;
 
+	/* Representative of components coupled by PARTID narrowing. */
+	struct mpam_component	*partid_scope;
+
 	cpumask_t		affinity;
 
 	/*
-- 
2.39.2 (Apple Git-143)

