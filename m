Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141949;
	b=uARdFGxaSphN0pPpp0r/Eq11crNGJ8I8GJ+Qo+TKhrjsdnt7eaGLNwjS1SocpQCCJcTn
	 xls3VRtJUuKHYJJ0YWcaNjlp1vXbWQW4NlLR3rEoDXDUgRG/+n+NAdeGzGzMlJkFdDZOV
	 hsd/YbifUo/AFgUYHliF1wyNfrY/GnSI1+nMp5GTk9fHgFlg6VFVp2tTDNjTaONW8JwIq
	 lanL0CZczKxCz5HQcAS77lMiOruzMPBajOSScGDbNheKI8/ctzggwDFCxSfHVqayT6Z7j
	 7S8oZd0ExG8uJi7Unib88tjD2rFDIxRzYvUfvCGvpDSgXMd1bhIZfap9+u4w35gwAEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e+/XaGFKuVhtZOSzsDvbJf+gvQUFHE4SbHBgsnt/hjU=;
	b=XS78yFRnbmlN1/JPYaFVZK2anikduv/e3pZOVoke66yfohXBQHLUDIot1O6xxDmGRJwa
	 YBfv5FNMtFgvldA7URCF8lXR8HkzY/9oE8aOxXfPi5iTJMu51DY1Mr69fw3ubMd7RDQFX
	 AZHvK0KtEhn14jV6GBrScwcMJU2wSYzBLt09zc+s5+XmDpIDYAX8o1/nV0MLUYf1qeEY9
	 2E+s8tR+AHepewNKfum6Arg3H7cxIkGNrjjhlVNaSgOPYnGA7kYj8pUrba2RAX6Hoz5Ko
	 tyDKb12QZbQ4ksZ8Edvl5LuHzIEvPTJ9TTFnXbZaLyo8q6Xtffc9a0G8b1z6nAAdPaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Ev5l/mk1";
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0D63606A6AD
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 16:19:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0D63606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ev5l/mk1
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386ab9ab619so17972708eec.1
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 08:19:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141947; x=1796746747; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e+/XaGFKuVhtZOSzsDvbJf+gvQUFHE4SbHBgsnt/hjU=;
        b=Ev5l/mk1BZYq/t/7et9JIdJqvhaIGSXTeVbqZkpP1f37KwBMVjbmgkEzjXIQFqyGti
         Cswu+88W9ms/9vlFQe9/BDkfooLj5XEXXK9MxYLXzdzkBeXFZirin0MdY5vD0QOKryZD
         /HE3YgC5tlafzVaUdDNNqLORTILLJlWg5El6J6jsEfKHlSnVcOCYaDcda/mhevrrZNrU
         9LD8ytkE3AazXYwZ3D+D1v0mjwzQe2PAH7jta4lnJAe//Gsm19IJpnlw3D/NGs8waLeg
         OvgBVAM0+VrlTuN2CkLuGVAnqmOSTg1LgGiQIxzCvzTvj8jXmQ7jHeAXaWI4ki7YWaP0
         bJEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141947; x=1796746747;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e+/XaGFKuVhtZOSzsDvbJf+gvQUFHE4SbHBgsnt/hjU=;
        b=gIkvG5wVC0aELt5Kv3l10mvAmNIKrcKIi1XdMqu2YyBJZrjzovfFMawQqDObg8i98A
         6NfdzCWOvvdM0hSnAG6ywaGGkTSbq9n3VmQcxTO7lMouYS/yk9N8tCvrS6Sbs29ov4U7
         XzZMvia8zSisjDZa1k0vew3YfWWK2dmePzXwQDq71UXKC5JqeCMjSrbWx2qiQNDtLNmK
         J9afO1aQet3b3ifMTyHnn2RnfuG1H5LE4XYRejkpMsKOqK8Uuz4cw8MQcgbZQmc8bdSG
         Q0oXOnKspak/4TArX3lB4CeFcvrNaKm9M68fTYQ5uiDJxWn09fG2gzqDnfBl6x8C9CiY
         BdYg==
X-Forwarded-Encrypted: i=1; AL+hErEp42x9KXdmiDMbjBFE/+MkUCEkEdk3X1gN1NNOgS8sK/vKIXOk7Ada3sZlKi89HI4WORoTf/YbE9mihXdxryk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9wKv4zjES2YSaBRGvooiwLaeeSF0Lw5xsP2qjAWxsrtAOFQ8A6
	DKI1hiyteAFtCJM49Kuf69Mo6Lns48h+qg12q2tlZ6DCd+kft98Vi7JN
X-Gm-Gg: AZFdTZcuRJ8kMojGzmBHxR9eMSW7rGKikV/q9f7vf/248cgSZh3m1k51r/PqA4KXOob
	BjXnZpSW14ePkS48GXzKgTcEQ7xzZCIDT9fH2YS14YI7NAmMkgboVKwDtPr1KI1vKF8mg/4KO3Y
	e8xJGlW9f1tCTP9Fb4SFdiyFv+0CBBA3LauQT+lC993D//6ZbavzMtZGxyKhsNVG8BBLhATumyd
	dgqsk1+hLVl3DRPr8GhJQwbfuCUeH0S8CEuv8/vQgKY5dVnBlqnDfBMr75hwsayEUYgAR8mtR78
	DGDkPlPoatzFG+BgC2rDc6qHcFfLY003fuf/Cb+JKEuQ07o/z5vhbz3VFMXASe2KUEodmBwzNVJ
	XHUOLFih6usQY07EMTNRCfUrpHuifBcEXDmvwwPHaDleAlxguApz9P4Ttxe0pz/e8c8FBXn2rv4
	3kd6FylPKTPnFVQcs48ZlgZaPJZJRs9C9v78zciPXj7tcwUkZaEsjHuvznp6ct0GVZq0mO3bnzq
	k1Mmg8NSAYeYzs29O/scZCIyVUgXcEtBHz1YlMG/Zl4voVv9wFnp5xrTv1YsNaV7Tg6qwVpB78X
	OLmD47IYgnyS8uoWqcgvLgXmN7DGQ+1Bw2pWHTjHGyiBf+B8fTmxgV7dY5cTeL85UvbhxTdkGmB
	Hw2HunH0BYxgaI5YUUanIQvn4/llO
X-Received: by 2002:a05:693c:20c6:10b0:36a:15ee:c20e with SMTP id 5a478bee46e88-3869a150409mr33962433eec.33.1796141946166;
        Tue, 01 Dec 2026 08:19:06 -0800 (PST)
Received: from kernel.. ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm71632752eec.17.2026.12.01.08.18.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:19:05 -0800 (PST)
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
Subject: [PATCH 04/17] srcu: Check only the boot CPU callback queue in SMALL domains
Date: Wed,  2 Dec 2026 00:18:02 +0800
Message-ID: <20261201161815.1637481-5-kunwu.chan@gmail.com>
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

SMALL domains route callbacks through the boot CPU. Check only that
queue before attempting a caller-driven expedited GP.

In three earlier paired idle SMALL runs on 192-vCPU arm64 KVM, p50
fell from 15.25-15.26 to 14.26-14.30 us versus the all-CPU check.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 kernel/rcu/srcutree.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/kernel/rcu/srcutree.c b/kernel/rcu/srcutree.c
index d7773825e814..1588973432cb 100644
--- a/kernel/rcu/srcutree.c
+++ b/kernel/rcu/srcutree.c
@@ -1721,6 +1721,7 @@ static bool srcu_expedited_fastpath(struct srcu_struct *ssp)
 	unsigned long cookie, flags;
 	int cpu;
 	int ss_state;
+	struct srcu_data *sdp;
 	struct srcu_usage *sup = ssp->srcu_sup;
 
 	if (!srcu_init_done || rcu_scheduler_active != RCU_SCHEDULER_RUNNING ||
@@ -1728,9 +1729,18 @@ static bool srcu_expedited_fastpath(struct srcu_struct *ssp)
 		return false;
 
 	/* Pending callbacks are a hint to use the worker. */
-	for_each_possible_cpu(cpu)
-		if (rcu_segcblist_n_cbs(&per_cpu_ptr(ssp->sda, cpu)->srcu_cblist))
+	if (READ_ONCE(sup->srcu_size_state) == SRCU_SIZE_SMALL) {
+		/* SMALL uses the boot CPU in srcu_gp_start_if_needed(). */
+		sdp = per_cpu_ptr(ssp->sda, get_boot_cpu_id());
+		if (rcu_segcblist_n_cbs(&sdp->srcu_cblist))
 			return false;
+	} else {
+		for_each_possible_cpu(cpu) {
+			sdp = per_cpu_ptr(ssp->sda, cpu);
+			if (rcu_segcblist_n_cbs(&sdp->srcu_cblist))
+				return false;
+		}
+	}
 
 	/* Reader hint. Ordered scans follow GP start. */
 	if (srcu_readers_active(ssp))
-- 
2.43.0

