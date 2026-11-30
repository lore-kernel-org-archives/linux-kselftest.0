Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796005841;
	b=DirY6c323MjGK6ni1gLRsJt6rp+1h9g4qBHUabzBla3fPLciLRjvy3QJTAcH2EigX+7U
	 K4XSi+fKzKNjpAGwg511EjGC7A309UPP3Z6V92DDjoEsUkIv9aFBd7yQDLNxvmsldpO5N
	 scfR1TuMQ5NwvlOL68jDTZSKdlZaXh+SmKODWI/Skz8hDmB2k4bf2hDLQk9OgdGgsFi3K
	 TO5YYYZmWHJ9tvu1GBXc/rRjFC96W6a14xeVfQrdNp9GWbX0EcB1UldP2FZcoQuQ31bho
	 QFlGPAEU2GH8UwJM/JrB+ydfwqDVy8N7KmVpHnm7tzNQAd97m3D2gFexzu/fGQXDWlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796005841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VpU3VLMLWNv6zNMkFqzgjaAQqglVT2LJ7RyGNlycw0g=;
	b=d+KmFikOnu27eeM9QnDMX5nKFPZ5BXsecYAxap2l09ErO7zoJ7caIgG9nClR16D5sZdw
	 XkplnOnEpb1MgxcPmWO8XxvO20pccXQrk/TxOqSUFhRQYuPR24ynDwS+kcpH1+yncqqZp
	 21RhFOyN/zk1+CG5sfnot9cMIFWR2eh0FeNn2u1Dclg+76MdRO2Yr3p+9DOw0qpTfGjdP
	 dXxvi3yKkbtS+0cTuQekPZiuu6Xe5bgeePq7eeLqAvqYy0lt7B+4qnMhObgU2mWdUZ+ft
	 HShYSuyCkTCJHsHetSBvO45JFXntxhsU42rkWs0vdbZxMmbLnNk9DyAHpS7iE52XGXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b="HH/lmm6N";
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31B85606A31D
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 02:30:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31B85606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=HH/lmm6N
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cdb2e0062bbso3675072a12.1
        for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 18:30:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796005840; x=1796610640; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VpU3VLMLWNv6zNMkFqzgjaAQqglVT2LJ7RyGNlycw0g=;
        b=HH/lmm6NJGw22AB0fLJGMVgGBe81CvPbYrfk5UDqjGAXWYFeAGn35Be2V+xc2hz13U
         yXKDg70vMDikhYAwopeE3hSNoL7TSAK7jOApXXvNdQKhh9fI9D2RdN94GH7UeJTNFPFZ
         6iD3DRjsg0hZ+szHzi6wPAyHT5KW147M293Kb3z9RMQxZQFuMJ4c/FU2FiBlXLJYLCQt
         sDLM8z+hwY3XmLh6VkIaQ7kdXBKfkyXrnBVyV4kpRVnuTE3F6UGiBzM962sFYOlasczY
         KO2RR9qduZzON3Vj/B7UsclrNiEJ72uWsfco3nXqP8yEMP2pQKQYIPsS52hTtKhX04DZ
         LLeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796005840; x=1796610640;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VpU3VLMLWNv6zNMkFqzgjaAQqglVT2LJ7RyGNlycw0g=;
        b=PI4i/w4ZmJJ4S6fGuDrYAk+FUWDO/nUcRLo9t8hbuWCgRQmvjI7BYel/PG/R9D5/UZ
         sAL7JPp5JPUKAmwIJ3KzWQX94pIVd+V2MaB1UyD934NzQhbjqPV21gm/TzooQFLO2fVS
         tft6Q2KjU64HvUJHdjiFPAtO5F/QaM/iPdeTtU/3uVMx0hGr28ufeNMroa1A1QjFZdiJ
         ZEjXGCkByqZxzPrtFQNJ6MWKKTDkQUlGPZeotQWHIwBfkhPUea+pt3m8SVDSRLpQ0Vm6
         vI/iFJudBrFH9/OGhQEP5DyM6jKH44IdTYuj44qubCPYdoVNcLfulZNPGUnEZFicCyCx
         ppeA==
X-Forwarded-Encrypted: i=1; AL+hErGej54aRp6E5Hcnq8cSeNC1RtQRU3zieV00roFL16Y8vKwueWRqh9HT/6WiNgAjoISKmqe/S404GJzO3+nnHd4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9UeAjZzTKqeSQAPhVu4FeoRwYwtc3wEdsm4qN6LN9KwTxV/uVq
	ScRdpItTg+yvsafc4V9CZAwGTamgoSCCbRXggKKPInon4BR5VNom3Uel/yFZFda5eHc=
X-Gm-Gg: AZFdTZfTqjXkfokahXAEvQJe4W/gyZK54RaiNTPAuBXlbw5jd1Mi/fjDnJDSl7x2Wp3
	tsJvD6gSqRjS9ImqJywsegkDNrN1dMHBw4Z0Cpc+TYDouxjCAk4rkG+nhdoofQ/k5eiUgiL0vI3
	XJaVkNAw27Zo4jfvHQw8WbmzgZaQRodNncJBD+k405xYAz/G0jumEAjn70ZVubTHubsxmbXYcZb
	jlp8vOwif1J7uU/VNsuxxApDSsMWggFnw40+smW/wJ+sToKi6oiOB6Dm3K6ecYzqnUd2v/VZIGJ
	i3IVDSzYbmnimQxj4TwqW7GBzALqkZFObTaBO/aBq+Oa9cOlZxWeUw8IAv/yFb4t1mcj5SE7nRN
	VCPp4y9RVBY5izhqqW1EemXdU7oPqUjxQttheVJOD2/ppOAn7AWlE1eIsomDAUOO1C3RZ9vr9lL
	D6tkATuQ3hbLEJurLcQZLeM9XYzgVbv+FdDApxsv/+NXNu2v75ajZZUUWX9mYSfc4OOkKlwCdLK
	p7UQ+LaI5Ob0Y7JhVM0+m9w9nwmeG1HSXRl9DYd4dkquZORs8wwmoz3BqDmjnJIgP/aec2uywbo
	iW8ckqdVfB2kvB5FwoZxDHpwvGTuKUyAY+7LM8plVDoqOBzVWNwemR1MtDqmCaPdSXpE
X-Received: by 2002:a17:90b:2701:b0:3b4:184c:c20e with SMTP id 98e67ed59e1d1-3b41c7b6809mr28557514a91.4.1796005840346;
        Sun, 29 Nov 2026 18:30:40 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.228])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b495035339sm37055744a91.0.2026.11.29.18.30.32
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 18:30:40 -0800 (PST)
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
Subject: [RFC PATCH 04/13] arm_mpam: Record PARTID narrowing capacity per MSC
Date: Mon, 30 Nov 2026 10:29:20 +0800
Message-Id: <20261130022929.71748-5-cuiyunhui@bytedance.com>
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

PARTID_NRW_IDR reports the number of internal PARTIDs provided by an MSC
and is not selected by RIS, so every RIS in an MSC sees the same
capacity. Record the internal PARTID count when the first usable
narrowing RIS is probed and use it for the existing request PARTID limit
instead of reading the same register for each RIS. No functional change
is intended.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 25 +++++++++++--------------
 drivers/resctrl/mpam_internal.h |  1 +
 2 files changed, 12 insertions(+), 14 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index 27abf60f4d675..e2791d5368765 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -1131,25 +1131,22 @@ static int mpam_ris_hw_probe(struct mpam_msc_ris *ris)
 		}
 	}
 
-	/*
-	 * RIS with PARTID narrowing don't have enough storage for one
-	 * configuration per PARTID. If these are in a class we could use,
-	 * reduce the supported partid_max to match the number of intpartid.
-	 * If the class is unknown, just ignore it.
-	 */
+	/* Cache the MSC-wide limit without probing unused resource classes. */
 	if (FIELD_GET(MPAMF_IDR_HAS_PARTID_NRW, ris->idr) &&
 	    class->type != MPAM_CLASS_UNKNOWN) {
-		u16 partid_max;
 		u32 nrwidr;
 
-		err = mpam_read_partsel_reg(msc, PARTID_NRW_IDR, &nrwidr);
-		if (err)
-			return err;
-
-		partid_max = FIELD_GET(MPAMF_PARTID_NRW_IDR_INTPARTID_MAX, nrwidr);
-
+		if (!msc->nr_intpartids) {
+			err = mpam_read_partsel_reg(msc, PARTID_NRW_IDR, &nrwidr);
+			if (err)
+				return err;
+			msc->nr_intpartids =
+				FIELD_GET(MPAMF_PARTID_NRW_IDR_INTPARTID_MAX,
+					  nrwidr) + 1;
+		}
 		mpam_set_feature(mpam_feat_partid_nrw, props);
-		msc->partid_max = min(msc->partid_max, partid_max);
+		msc->partid_max = min_t(u32, msc->partid_max,
+					msc->nr_intpartids - 1);
 	}
 
 	return 0;
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index 1f86cc158100b..90430bd208ee8 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -94,6 +94,7 @@ struct mpam_msc {
 	struct mutex		probe_lock;
 	bool			probed;
 	u16			partid_max;
+	u32			nr_intpartids;
 	u8			pmg_max;
 	unsigned long		ris_idxs;
 	u32			ris_max;
-- 
2.39.2 (Apple Git-143)

