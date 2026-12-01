Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141933;
	b=i2vsTlm0BLImPHl3hGxcIaKtEN+864gd0zbQQuoo8nb+/UtxTxeHzktRDSswbrqxMXsG
	 mhDdRmPQkX3r3AfNgBfnexvO0KEHZcNx2jsKXlLpY3R6mOU4zSreVIHgtLfEqh3RE15I7
	 VlZg2Wc39KFnxiv3SlLcrDS+hshiOc/zQGHvXH1iA+0b4fJZxp3nGr/xdEAt/Yq6/r4kv
	 ZZSLm2c23YUonFy33sG6zRuo9L4uxj84HIj1+BhbGRjng8rhELUy8KMJCqu5stT6rQoWL
	 1BjfiHW9JFyUP1jpVrnZ1n34HhS8jxt83f/Lv2bi0RzkrQLUxz67CO7t9VL7fBoepnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141933;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JmurbYAKVqA5OFgczIUiHlrwb9oh5LFZmp25T45ZeBU=;
	b=nH0ClwdFDdW7JHpM9ZtLF9V3ArymsjsIm2dYAMTpq71lMdKPoaCsSVtM8AdrIYs9+d5A
	 Lz6jhD7reRJgALJdddSvGJBBiIFCREKYJ1/zRFWj61D79h2Hf2KxhgiQdwCwz4IUkwGEK
	 z9THFSFlqhAU3HcFQJiN6kphV2s3hylaczYUe2gk+moAVpz7XjmKHynIYsvxJgRl8AiHt
	 RNe9MBa7LcFhJ9M/djmvwQrFP9g5gB+BRZr2D3JGCHRv2epwdheYrGIcG8hdfAVzeNccd
	 H7sqRoirVaavidg1kyFSP+xE3nRShYBX7jkW0oeetepa7g9rGOXHwI9pAOg7CWB3O6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QQ7gi2K1;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26E66606A32D
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 16:18:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26E66606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QQ7gi2K1
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386c336eab8so9393523eec.0
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 08:18:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141932; x=1796746732; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JmurbYAKVqA5OFgczIUiHlrwb9oh5LFZmp25T45ZeBU=;
        b=QQ7gi2K1dNNC2VbSMgcHKcHkIDsmNsSNpMkjTbr+ObO8a4Z846UuTCJMoIzN/wBUrL
         cxv71K6gD+pMommx0Y8j6MgxxD0cqaHNAyrNcaZ9judOetZ9Ev/QLMyMbgBYxQBP1Fsy
         2VGtsnsmR3a9N0b2aX0ayVvK4fPpy3SFUM/USJ+Knh7bd0V7ZmG0Z0EgXDZhlMJ7i+NO
         oECR01kZp1sKthMOJYop+CoQsvFK/vI/I2zBNaEmSXNBHGsb/6+j3ssx9R4OHuai6RGD
         eJRWL6rClygK1w2vsRP9Xw1LUXotjhtORcz5YVMdPedB3C2N+bgrTRcW8ZaAZfm3V7gT
         lYxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141932; x=1796746732;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JmurbYAKVqA5OFgczIUiHlrwb9oh5LFZmp25T45ZeBU=;
        b=MqCI/8U6cJ6cEZCPSgY0qulIGoU8Y20HKj65ITOsqujwBsssu+EGDa+4k4JL3pYGMq
         p3UAut8LeBOvgiwCiaQzVfjRa/WXcLO1dw+jRXy06xhWdi5OIxGe/GkJMTcm425K0XGn
         eg4PpO7pHygGAw7wV1yEIvJNcG9g2u8enm1j6UDIRHVwysHDx7PgTdQxhvcITvFfvK0H
         Ocf6CqnbQHg71rtcYjAJr9MbCPAprSEWCPXxqtED6Zp8nfOkefj5c58i9/ZJpFKiR7k1
         BU9ltBChTsRAcpC6XdQz/U7AmascV+Ihz+ZVbXUuJ370zEfKcn0Wd9h8zUn6zS0ZYm/t
         S8kw==
X-Forwarded-Encrypted: i=1; AL+hErG1U4lD6QCi/b8hNDfUW0M5u7x6In9Fvo55eQdUUiOw8K1zjmz7IlO1O2C006c/jV74b5qiYcBLIVymt4vEvDU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+5qHpdP5tCw/zXcMbfd13CJnT5wxtZuzaAG4mdBq8S7wjhvvvm
	ty3L5xQKDNsxRjsMGfHpugSoCnSXOK0zH5+6PyfK3XJxYbT2vAMwj9fa
X-Gm-Gg: AZFdTZfKRiG/CHB/z905U+LYrCFpKiQD1lXPPJuzTt6CLtPHyN0NEUQhvOVZOX2b7Ya
	CvH0ZLEQJEChNuW17W+r2398iH1qIMUq9bNIFFDkYuh0yKOwfBmmoKMumlpyxabZZR3CsoRWjIo
	KpSfDrgytFcH+Tg0nzlVXWsxC4o6c3gpTIsq/NqhH0mqbRGxLWTfiIEWBH6GqGk2nklvxqcIh/r
	gkJg2s4olA3wVcKCtJ2NgdkEDwZgFCsscC+ORSsEVd4Tcr6+SX2pQ1mQ706apO/csiLmGfouezj
	CNKYY3D4I0haTohz/017Jjmw3zgCaZTQjVqRYOdWprJJymCgW0833RQjg8mrPUIKE97DuBYfTHC
	KyAWaOYVuXmwvI4fEIWpXJAjJ+0IpCgbYM41ZZjrbtHR59y7st52lZjJwaJlCPOIjpQw6LpmXHx
	e6pk++oqNcXt87JRGegz7076UR5B404NxskTevgFY9Aymh5CNrzMk9Th/IykTNo5fGk1itAvuZD
	8va005TPvMwjUaCB2/m5Ffv/Iu0rvHUmF7fmorhHbruwaf3dT/W4a+LZxfEJNl9vPiOOlRZOW0m
	sBfEIS1F5ImJVbDj4h+X4dIQrsfCJB77H2YYqlYhBKa2TmnTSNFDp5wJPHx8SeIYMIUZMGhEcvb
	eJISZ3aM=
X-Received: by 2002:a05:693c:8084:b0:386:c5d3:72fe with SMTP id 5a478bee46e88-386c5d37550mr22476924eec.0.1796141931553;
        Tue, 01 Dec 2026 08:18:51 -0800 (PST)
Received: from kernel.. ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm71632752eec.17.2026.12.01.08.18.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:18:51 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: paulmck@kernel.org,
	rcu@vger.kernel.org
Cc: dwmw2@infradead.org,
	jiangshanlai@gmail.com,
	josh@joshtriplett.org,
	work@onurozkan.dev,
	rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	dave@stgolabs.net,
	jfern@kernel.org,
	frederic@kernel.org,
	neeraj.upadhyay@kernel.org,
	boqun@kernel.org,
	urezki@gmail.com,
	qiang.zhang@linux.dev,
	puranjay@kernel.org,
	shuah@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH 02/17] srcu: Let GP completion take a size-state snapshot
Date: Wed,  2 Dec 2026 00:18:00 +0800
Message-ID: <20261201161815.1637481-3-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201161815.1637481-1-kunwu.chan@gmail.com>
References: <20261201161815.1637481-1-kunwu.chan@gmail.com>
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

Allow callers holding both mutexes to pass a SMALL or BIG size state.
The existing wrapper requests a size-state load during completion.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 kernel/rcu/srcutree.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/kernel/rcu/srcutree.c b/kernel/rcu/srcutree.c
index 1ab5a1cdc163..16b1a6b677e1 100644
--- a/kernel/rcu/srcutree.c
+++ b/kernel/rcu/srcutree.c
@@ -974,6 +974,9 @@ static void srcu_schedule_cbs_snp(struct srcu_struct *ssp, struct srcu_node *snp
 			srcu_schedule_cbs_sdp(per_cpu_ptr(ssp->sda, cpu), delay);
 }
 
+/* GP-end sentinel, outside the size-state range. */
+#define SRCU_GP_END_CURRENT_SIZE (-1)
+
 /*
  * Note the end of an SRCU grace period.  Initiates callback invocation
  * and starts a new grace period if needed.
@@ -982,8 +985,11 @@ static void srcu_schedule_cbs_snp(struct srcu_struct *ssp, struct srcu_node *snp
  * instead prevents more than one grace period from starting while we
  * are initiating callback invocation.  This allows the ->srcu_have_cbs[]
  * array to have a finite number of elements.
+ *
+ * SRCU_GP_END_CURRENT_SIZE reads the current size here. The fastpath
+ * samples SMALL or BIG under both mutexes to avoid allocation.
  */
-static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
+static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic, int ss_state)
 {
 	unsigned long cbdelay = 1;
 	bool cbs;
@@ -996,7 +1002,6 @@ static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
 	struct srcu_data *sdp;
 	unsigned long sgsne;
 	struct srcu_node *snp;
-	int ss_state;
 	struct srcu_usage *sup = ssp->srcu_sup;
 
 	if (!is_atomic) {
@@ -1022,7 +1027,8 @@ static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
 	/* A new grace period can start at this point.  But only one. */
 
 	/* Initiate callback invocation as needed. */
-	ss_state = smp_load_acquire(&sup->srcu_size_state);
+	if (ss_state < 0)
+		ss_state = smp_load_acquire(&sup->srcu_size_state); /* Size-state publication. */
 	if (!is_atomic && ss_state < SRCU_SIZE_WAIT_BARRIER) {
 		srcu_schedule_cbs_sdp(per_cpu_ptr(ssp->sda, get_boot_cpu_id()),
 					cbdelay);
@@ -1095,7 +1101,7 @@ static void srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
 	/* Prevent more than one additional grace period. */
 	if (!is_atomic)
 		mutex_lock(&ssp->srcu_sup->srcu_cb_mutex);
-	__srcu_gp_end(ssp, is_atomic);
+	__srcu_gp_end(ssp, is_atomic, SRCU_GP_END_CURRENT_SIZE);
 }
 
 /*
-- 
2.43.0

