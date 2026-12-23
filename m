Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997254;
	b=1fe9+h+xNAL7GTlrHK7GUUJ8I4NUUzjRZJXu6NJ/y+8pDhNebYmlr+bsruNp07zQViVt
	 c6POnyCeJbQLE/3F2Pt//GYyvQFvtQ7yi3yA6SWK8DRjfQqLEXKEwyJbUt5Sm6h2dbKaH
	 M6MYRKW7xyldA3ryGxdvG6EYoCwD/G5jAdHwv8MWn9oszsC0zUAq8dN92zZVLeHGySBlR
	 WNOdTeI+V9H7JgvFx2FFh45j0UGSUoPmfIVPETFjO7kuzl+y2+caP7KBSUF73EENPwvnq
	 MdmkUHmCcnu2Iec/LLOPVTp93Sngud6wXV14eFT+4LqnmQ8q+KVb6Xv3JDqLHA8mrLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xfmGM6dlWj6q8dN/MRiN8RV/v2hz1rhrVtK7qi2E2Ok=;
	b=VmoxwdpuvFZvq1/aniNWovJ025zInDnNV2AwZX6cLXuhin+nxtGP/YbnVrkYubMBqHwr
	 2XHWJXmSBfKwTVBO8+oVvdloKRmawEKQ9fJcBNksGT9BoMIoidg8s3DSx5cS8xx2X8NAg
	 Sblv0YLlJRXxu8Q3IEBzirqZJbOmPvNzcGbdfRHfGMvAKCg++uzmM4SJ+VTtsi5NPPmob
	 7rIp/BboQpj3zMTEbPi3CxtlJ4XnRDSk+19eIl/mLa73QFnwsZakOUkH36kDgag4O4HYx
	 wzk8DRVs7Nrw95n+qxF0g+v34dOvelVAIqOIrz0FfFsaKb8sQpBYlCk0KRROIb0kBwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=EBqQeVwY;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17640606A336
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 03:40:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17640606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=EBqQeVwY
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3bb70e0be6fso870066a91.2
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 19:40:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997252; x=1798602052; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xfmGM6dlWj6q8dN/MRiN8RV/v2hz1rhrVtK7qi2E2Ok=;
        b=EBqQeVwYVJKSC2z7AHmk6Alar+6knd+QDm602poZcAS1DhDGbkxLsEgiCzJI0tsI1S
         H5b0nggr7FsDOS4I0twFL+s2BSDgf7uVDeBEiGDD95rtTAV6/Ypa1mgMNB0sF2f3n85U
         b4ry9wbqKPlj7uu03hBYCumoyb6QIRzjrzIxPU6/T4OGQ1CWwBUjpkocqSwpFNPNHNLV
         E3pBaXWFlLqXajQQiMwdYdS2EbBoXJT6RU7m9MGcDGqste+eJ0KpAHj+rwbY2pcUiuEg
         KBclFxz6TvR+HE56J8zsPSzL648mBa7jnM3t4dDjEAYSSDpbskXOEZB5moNKGdLsH2qn
         1GRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997252; x=1798602052;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xfmGM6dlWj6q8dN/MRiN8RV/v2hz1rhrVtK7qi2E2Ok=;
        b=MjxoZF6I2B6Xr7mms6ek6f4MTOZE1ZnicwEcJmDQHtBaiT4uR0En2Ok8joLJgMxiGe
         X2qiHS6SJblHHg10S5F2fq79QxtZKWZ/HoDCPDcHL8Unu8zl70wx77bcJLSYAQyLwB9T
         rZjpizmHbFkIJx4/2Tj0tS5o7M7lx4Fj/Tae8ZJy0DEqk5A2B20Fyis94sp/xJsWDsGt
         lmfQpUrt4L2WXzW2ogqpqgqzYN8ELM9J84NID6olrPLTdBbIoQ48ywPmcwNXsvrg7PI2
         GW7d4EGzNNni5Bkx56kpidiQRdHF904rXDCrzDqDXoKBCkJumcHKgXJpY5YmRGydA2NL
         C61g==
X-Forwarded-Encrypted: i=1; AL+hErEQQYKNnZJxpSirhtWiE/9+z/4xjIsy7cYwZ7cEHObGe5QRl5movLO9QdzUfVn3DrpMZkq8ZMS3XC+a2nkP4II=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQK4DZlTtw44Eon7/5ZEkucHsZzwgaIvJtQu1hZuBer5NqE1Xt
	AFoKiTBOelNPtiO0ZYq+M+sIggKpXebIsADFrjYoy/7ua+bFe4CRsv6q2vUIqyKzOuY=
X-Gm-Gg: AZFdTZcCx/kNUYvSBnu+/YgwpOMrsPyPVtmM75NtQjbzeyIAheywOG/TibXU4CTUN/4
	XuwNvSkzbqDR93bkr3IHbWJKjM6CnT/6tiHlkKloUdzX8emv3SJShQsrd9KkWV6jxCmg4rZYfSa
	Nr9TIeaTgctZ+WhMXSFBOnkNJzCEm2wHoYTGIFC8mPBqsKcmm78cGxieM5/ufBePneIitfRBkyB
	0P6uDO5iedY0kk5NMvXYT9grOxA5MLG0O8N58/0KYI/VZJHYGfVDUf/nCb8K4l+KL9ia2TwPmz8
	wxhTJe/lRklkBFb6+Y99OEwDLUhCG0HUQOI+ZY1nf67vO7igAPupllnkBObqfXLl5p4+hg0Zrq9
	zT7Dhgbr6Gs/BKXBkuhkcksRYRp5gJRi56nfZ1RUwXRzJkmb5TEmd+zziv8tJPm3s2Ve8X8tGJm
	I4AONoBQCbJ91F7plZ+GtIiniNw8+E0Q78xot3bv/NY8CqcyDW+DyucQ1HkLa2iy+JqLJe9hBPz
	lZYUlyUbMveHFIVQ//qptLmx7xx83AArYQXrmiIiqg9ESeHZjDLlj5Qdh2VPVvTU5Z7j73KGCHF
	Og1EKmkm22zWDmdSryOpMQKS/0DAtjaPqvVacUd46Wnk6/rLCXdJ0hx/HgUEXmFMO1/WWSbR8HE
	XYhsRQuu2mFiA
X-Received: by 2002:a17:90b:5109:b0:3bb:96bb:d146 with SMTP id 98e67ed59e1d1-3bbbbbd6d7cmr3775238a91.67.1797997252236;
        Tue, 22 Dec 2026 19:40:52 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.40.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:40:51 -0800 (PST)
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
Subject: [RFC PATCH v2 08/25] arm_mpam: Record MSC request PARTID limits and RIS entry counts
Date: Wed, 23 Dec 2026 11:39:03 +0800
Message-Id: <20261223033920.69380-9-cuiyunhui@bytedance.com>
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

An MSC can accept more request PARTIDs than a narrowing RIS has entries.
Record the limits separately so policy groups can use the larger request
range and identity mappings fit the internal range.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 23 ++++++++++++++---------
 drivers/resctrl/mpam_internal.h |  5 +++++
 2 files changed, 19 insertions(+), 9 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index 02ae535be..6daf19914 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -1140,24 +1140,20 @@ static int mpam_ris_hw_probe(struct mpam_msc_ris *ris)
 	}
 
 	/*
-	 * RIS with PARTID narrowing don't have enough storage for one
-	 * configuration per PARTID. If these are in a class we could use,
-	 * reduce the supported partid_max to match the number of intpartid.
-	 * If the class is unknown, just ignore it.
+	 * Record internal PARTID (physical) capacity for usable narrowing
+	 * RIS. The MSC retains its separate request PARTID (logical) limit.
 	 */
 	if (FIELD_GET(MPAMF_IDR_HAS_PARTID_NRW, ris->idr) &&
 	    class->type != MPAM_CLASS_UNKNOWN) {
-		u16 partid_max;
 		u32 nrwidr;
 
 		err = mpam_read_partsel_reg(msc, PARTID_NRW_IDR, &nrwidr);
 		if (err)
 			return err;
 
-		partid_max = FIELD_GET(MPAMF_PARTID_NRW_IDR_INTPARTID_MAX, nrwidr);
-
+		ris->nr_intpartids =
+			FIELD_GET(MPAMF_PARTID_NRW_IDR_INTPARTID_MAX, nrwidr) + 1;
 		mpam_set_feature(mpam_feat_partid_nrw, props);
-		msc->partid_max = min(msc->partid_max, partid_max);
 	}
 
 	return 0;
@@ -1165,6 +1161,7 @@ static int mpam_ris_hw_probe(struct mpam_msc_ris *ris)
 
 static int mpam_msc_hw_probe(struct mpam_msc *msc)
 {
+	u16 intpartid_max = U16_MAX;
 	int ret;
 	u64 idr;
 	u16 partid_max;
@@ -1231,6 +1228,10 @@ static int mpam_msc_hw_probe(struct mpam_msc *msc)
 			if (ret)
 				return ret;
 		}
+
+		if (ris->nr_intpartids)
+			intpartid_max = min_t(u16, intpartid_max,
+					      ris->nr_intpartids - 1);
 	}
 
 	/* Clear any stale errors */
@@ -1239,7 +1240,11 @@ static int mpam_msc_hw_probe(struct mpam_msc *msc)
 		return ret;
 
 	spin_lock(&partid_max_lock);
-	mpam_partid_max = min(mpam_partid_max, msc->partid_max);
+	/*
+	 * Legacy controls use the same number for the request PARTID
+	 * (logical) and the internal PARTID (physical).
+	 */
+	mpam_partid_max = min3(mpam_partid_max, msc->partid_max, intpartid_max);
 	mpam_pmg_max = min(mpam_pmg_max, msc->pmg_max);
 	spin_unlock(&partid_max_lock);
 
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index 774df774a..c0f5f849a 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -93,6 +93,9 @@ struct mpam_msc {
 	 */
 	struct mutex		probe_lock;
 	bool			probed;
+	/*
+	 * Maximum request PARTID (logical) accepted by the MSC and its RIS.
+	 */
 	u16			partid_max;
 	u8			pmg_max;
 	unsigned long		ris_idxs;
@@ -412,6 +415,8 @@ struct mpam_vmsc {
 struct mpam_msc_ris {
 	u8			ris_idx;
 	u64			idr;
+	/* Number of internal PARTIDs (physical) provided by narrowing. */
+	u32			nr_intpartids;
 	struct mpam_props	props;
 	bool			in_reset_state;
 
-- 
2.39.2 (Apple Git-143)

