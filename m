Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796005824;
	b=ndtZ7ypwkoBDv4N0IVBQhjUHDb64LFwg/4oCRMAoVu/vqhNfTCPJyNHa0AZrz5J2DJiq
	 XdyRly99Yjye5lgqS3SZHFbIMYCw0oe+TgEDe1DtMyNDe3uAgr5JEQgOvxihkwBxwnj/S
	 bym2RRMP80tzI6wm1RH3MejvQXvx+Ag+Ug+ODKRNtp/HXuQcNMdPakHFQceBvHQBdEJuz
	 jJ2YCYL2aQV5+KBstYDSLnpWWNGHUI+gSvuF1xWFYKQ/FmZfIidONE/Z4x5aL+3GYerSt
	 WcqLgz8La2DC/sP4ySbj/sPJ3HGwCBDuirRuG3TIB/we54l+ZchV2sVhPrSofcXdpYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796005824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1yM3ISVL9GDMgvESF1qUH71o7KabbkmOfn3qrqKYrQk=;
	b=oYSpUFPAcieN/388B66n4M5A/25oMd5XH7SR0kqUVi0wcM5FrpBNVpbbIgmJZiUjDINa
	 EFleN7msHwA3jeoz+gVhiIJdI8LZ6xlIQKd6nj8r/n4Q9Z2tU9W+tW4QI18Vy7FvwIW4u
	 y70s6+Ss7AMoRxhMiFoHsYQLo96oFYhDU7fvu1aMmhd/e02zRrnGnjgyf26s60ShGKpNh
	 8UYTrwR9KONwHfYUEtqePngZcdBGED+S1c7YiVjcxA6x0oyYuUaEOtNt5MXK5LDiywkVd
	 Ru4cJxzfBalcvYkm7JygwCcXL65QNG9XtFPBOCyvxQEhvRYvMiCWBv/hiCQQy5Gvn5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Ma9VNyyT;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 572DD606A31C
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 02:30:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 572DD606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Ma9VNyyT
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso1084400a91.1
        for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 18:30:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796005823; x=1796610623; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1yM3ISVL9GDMgvESF1qUH71o7KabbkmOfn3qrqKYrQk=;
        b=Ma9VNyyTPDYmNKwWjOV79b20TKdX2FlvVcwUSx6gWZC2SP/sXCl/3icHEuZLAZ642N
         +pVbVit7APda77TyPoRx8AtzawEOM2/fpA4NuQmZwHUJPIM1K0Kwbx1D39+H14lsYqpx
         TkZvBKJCQCNVqHpKShtQKaO82ikAFuoECyZGsodhfFD9BrKmGFNaClNCXAVSPdkjzVSj
         V5cD95kI/mM1gsbzTLNsMRgQ2GtFsC5S1SkFBGaM8ooRLO0AS9A6OpI2aI6ApbX1xOQb
         dT5SmbGZYxHlOYb4IH6jebKX4uOQOUU75zRBTXw8upIEt6lAhRNAPGnxD9WcX35xJ1Fy
         wFjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796005823; x=1796610623;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1yM3ISVL9GDMgvESF1qUH71o7KabbkmOfn3qrqKYrQk=;
        b=Ii+8yDzJc+6mCCMXZOLJmSUw1e8yk2IHly3Pja0Rv7vKFO4iX0zk6g/+noCnNW8L/Q
         OEAx48zE/W4E7Cw3Ejn6hr7usKvOE/GFDJ1NYJlTqfOV1VB78yTIqYa1BWesFt+55wFG
         RTPE6lcDa0f2A7um6pu+00o6kvhcD32O9XGegNIlAo3sBxmfHRF6IcaAQFo4YyjPEnst
         cFrhg0z/5AXGm/hsyPTftBOHQTB5cL0nmAZu8YDWnyVTEc3VKXQYo6AQGeRO/szwdy2u
         S8MjwQxF9YM7xR3Da9RhwBR1dDK3Ce4BQ3t9JoJPVAY4H5lry4s5crCBnCMHMyjqIIn7
         aHuQ==
X-Forwarded-Encrypted: i=1; AL+hErH654qsJZMT6NNskS3Ya/JaR5pANj/gRkn5mF0oZkWYy6nGz7X/MWQHBKhvreXkK3mWjuTG5x22hgCUqjN5eBY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9owN6xlo/1nz2++huvD1gzuiINsJPMQXUehSoMenNSo+sfCa8P
	IoJVsm2z5tCJinot+qun15IdspJNsv4kCkpS+t2clOQkqpDj78HSEF5wN1SNc9X/Tt3A7JWuIIH
	yWcVWDLY=
X-Gm-Gg: AZFdTZfw6vmc5oQdSCNXbnkbiXNIEr18iZFuBhT2SsW06V/TKwJQGBQuBbWZw5rbGGI
	Zxh8kzwhQgip4L+7BcXhIBJJNFZsAK+4hMvhlQtp8IePbtySCia2FGKJpJPbgz/UnqQbZXnricU
	FUSwnZ9/lcqqQRCxJNp/k6h9is4h5jF8SBf+nuyvzra5oySf+dlfnxR/LtzmuCvMD+ITrNyKL76
	iL3BR/G9o6iNlUYBv4/ANEjPndqHaVz8JaNsQs8cBQ50T1P7c/enTDLC4xIxfx03xn9uxqlg3Tm
	9x+nN1wMzIVKf7QxouMCe8ay8cQb6N6LbWyF5vka1Hc0O2FqtnaCEq5K08/c5W1JjV1wrn2ljiB
	nJfa7KjipPw0NnBSdfw04vMOknHyEOvJ9Oh4n38JYyxMz1kdU8QFSFj/K89HFbDU1u3lF8VYR01
	UXS6F+2UVU9o6E0tmhryLTiKOjdWzoIB7WCoO5P4iSk2A9eJoLG7QdzbI8xKwRM3yo2tOdeN35m
	WiYdSbGuSW46v/aQQPDkos/MzhEpM8xwlUOUUzcIJUPeTStaQw/nnq9QF7i1QHJik1wfk9vfIos
	nELTymEZyH37SksukeXGmDGDBf2CWbJ/gA5DbbsBSo0SFbKjs5q1nS9U9sggKhqPKrxm
X-Received: by 2002:a17:90b:4ad0:b0:3b3:cae0:2b68 with SMTP id 98e67ed59e1d1-3b41c95e7cbmr33004433a91.48.1796005822396;
        Sun, 29 Nov 2026 18:30:22 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.228])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b495035339sm37055744a91.0.2026.11.29.18.30.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 18:30:22 -0800 (PST)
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
Subject: [RFC PATCH 02/13] resctrl: Add prepare, commit and abort hooks for control updates
Date: Mon, 30 Nov 2026 10:29:18 +0800
Message-Id: <20261130022929.71748-3-cuiyunhui@bytedance.com>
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

A schemata write may update several controllers, and allocating entries
while each controller is programmed can leave a partial update if a
later allocation fails. Add prepare, commit and abort hooks so mapping
backends can reserve all required entries before programming policies,
publish mappings after the updates succeed, and discard reservations on
failure. Identity backends use no-op hooks.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/x86/kernel/cpu/resctrl/ctrlmondata.c | 14 +++++++++++++
 drivers/resctrl/mpam_resctrl.c            | 14 +++++++++++++
 fs/resctrl/ctrlmondata.c                  | 24 +++++++++++++++++++++--
 include/linux/resctrl.h                   |  7 +++++++
 4 files changed, 57 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kernel/cpu/resctrl/ctrlmondata.c b/arch/x86/kernel/cpu/resctrl/ctrlmondata.c
index 1c2b20f623a37..f6ecbf10ca700 100644
--- a/arch/x86/kernel/cpu/resctrl/ctrlmondata.c
+++ b/arch/x86/kernel/cpu/resctrl/ctrlmondata.c
@@ -104,6 +104,20 @@ int resctrl_arch_update_io_alloc(struct rdt_resource *r, u32 physical_ctrl_id)
 	return resctrl_arch_update_domains_id(r, physical_ctrl_id);
 }
 
+int resctrl_arch_prepare_ctrl_update(u32 logical_ctrl_id)
+{
+	return 0;
+}
+
+int resctrl_arch_commit_ctrl_update(u32 logical_ctrl_id)
+{
+	return 0;
+}
+
+void resctrl_arch_abort_ctrl_update(u32 logical_ctrl_id)
+{
+}
+
 u32 resctrl_arch_get_config(struct rdt_resource *r, struct rdt_ctrl_domain *d,
 			    u32 closid, enum resctrl_conf_type type)
 {
diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index 2cb098eaf22a1..9d34b1c214d32 100644
--- a/drivers/resctrl/mpam_resctrl.c
+++ b/drivers/resctrl/mpam_resctrl.c
@@ -1548,6 +1548,20 @@ int resctrl_arch_update_io_alloc(struct rdt_resource *r, u32 physical_ctrl_id)
 	return resctrl_arch_update_domains_id(r, physical_ctrl_id);
 }
 
+int resctrl_arch_prepare_ctrl_update(u32 logical_ctrl_id)
+{
+	return 0;
+}
+
+int resctrl_arch_commit_ctrl_update(u32 logical_ctrl_id)
+{
+	return 0;
+}
+
+void resctrl_arch_abort_ctrl_update(u32 logical_ctrl_id)
+{
+}
+
 void resctrl_arch_reset_all_ctrls(struct rdt_resource *r)
 {
 	struct mpam_resctrl_res *res;
diff --git a/fs/resctrl/ctrlmondata.c b/fs/resctrl/ctrlmondata.c
index eb3248350254b..4e95f5ded87cb 100644
--- a/fs/resctrl/ctrlmondata.c
+++ b/fs/resctrl/ctrlmondata.c
@@ -349,6 +349,12 @@ ssize_t rdtgroup_schemata_write(struct kernfs_open_file *of,
 			goto out_clear_staged;
 	}
 
+	ret = resctrl_arch_prepare_ctrl_update(rdtgrp->closid);
+	if (ret) {
+		rdt_last_cmd_printf("Failed to prepare control update: %d\n", ret);
+		goto out_clear_staged;
+	}
+
 	list_for_each_entry(s, &resctrl_schema_all, list) {
 		r = s->res;
 
@@ -360,8 +366,17 @@ ssize_t rdtgroup_schemata_write(struct kernfs_open_file *of,
 			continue;
 
 		ret = resctrl_arch_update_domains(r, rdtgrp->closid);
-		if (ret)
-			goto out_clear_staged;
+		if (ret) {
+			rdt_last_cmd_printf("Failed to update resource %s: %d\n",
+					    r->name, ret);
+			goto out_abort_update;
+		}
+	}
+
+	ret = resctrl_arch_commit_ctrl_update(rdtgrp->closid);
+	if (ret) {
+		rdt_last_cmd_printf("Failed to commit control update: %d\n", ret);
+		goto out_abort_update;
 	}
 
 	if (rdtgrp->mode == RDT_MODE_PSEUDO_LOCKSETUP) {
@@ -374,6 +389,11 @@ ssize_t rdtgroup_schemata_write(struct kernfs_open_file *of,
 		ret = rdtgroup_pseudo_lock_create(rdtgrp);
 	}
 
+	goto out_clear_staged;
+
+out_abort_update:
+	resctrl_arch_abort_ctrl_update(rdtgrp->closid);
+
 out_clear_staged:
 	rdt_staged_configs_clear();
 out_unlock:
diff --git a/include/linux/resctrl.h b/include/linux/resctrl.h
index a5e3e4b3fd836..db6558a8f47eb 100644
--- a/include/linux/resctrl.h
+++ b/include/linux/resctrl.h
@@ -417,6 +417,13 @@ int resctrl_arch_update_domains(struct rdt_resource *r, u32 logical_ctrl_id);
 
 int resctrl_arch_update_io_alloc(struct rdt_resource *r, u32 physical_ctrl_id);
 
+/* Failed prepare unwinds its reservations; later failures call abort. */
+int resctrl_arch_prepare_ctrl_update(u32 logical_ctrl_id);
+
+int resctrl_arch_commit_ctrl_update(u32 logical_ctrl_id);
+
+void resctrl_arch_abort_ctrl_update(u32 logical_ctrl_id);
+
 bool resctrl_enable_mon_event(enum resctrl_event_id eventid, bool any_cpu,
 			      unsigned int binary_bits, void *arch_priv);
 
-- 
2.39.2 (Apple Git-143)

