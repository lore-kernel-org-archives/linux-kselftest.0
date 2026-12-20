Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795440;
	b=dFkkSpalSE6gRw0DWvHIseD6Ic+J7D/7YeK64VChwmT2jthD3SgqNkQCtdvmcrDPzy/R
	 s5mMM50zQdAFR4XsBcN7iFUTdrfAoO/U/c/eCzGHvEjQPO9Yn0IPtDs19g09ce9/p6b8Z
	 qm1ObCQRx3LIXHa5Rckr52GQwJ6uOD/mHKlahu5nwubJb7A+giyAetV/PAQjELQOpz97n
	 mnqz9w6GCxVwBUVm2Xg28O8zcfzbw0/XQH8dNfVJzBDy6///y+Cwx8syibokvnuKCn8LA
	 jaiRLI62Tfta7TMZr9oT9YPTGPPDWYfhcF9cAZx6iMdhCEf7j2n6GBReVsDn+MaY7Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ox6ElnBhcGjx5k9Z1loOzMxPXSC0YFkuExfP7NZGFqY=;
	b=zdFTWJaLqdt86f4Z7PoMh98/hhTQkPCmugyG5TKMDOtRQcZFLTs5E13kiJwehXQ4GTFR
	 3gqnd9RksHo0nJyakMHES1mTKB9lc5cEwi2aPWkvKAGJ+k+rhVtBHqfHOVSOgv1K+Sga+
	 iBxUoPnxhHo94V2gCcqHbFOcf2abO7I0Z/A+99vdDRqfLhWmdmj5KQ9Co+WuX6/UrIkvq
	 UKyQPzcAoDycXgp5CRHSVeFXCbZ1ZQbN+Yd+v3XHw+JQWLMXtehbhs5G1fnlAcxwriYsp
	 gfv+gjjmN9XyXTfzjtDDmzvSvL7KlO6GxGYQrp6rRH907t8dJI37fvkwxkRr5K4hMXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DM3JZAwU;
	arc=none smtp.remote-ip=74.125.224.139
Received: from mail-yx2-f11.google.com (mail-yx2-f11.google.com [74.125.224.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B745606A31A
	for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 19:37:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B745606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DM3JZAwU
Received: by mail-yx2-f11.google.com with SMTP id 956f58d0204a3-681dae74a85so547726d50.1
        for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 11:37:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795439; x=1798400239; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ox6ElnBhcGjx5k9Z1loOzMxPXSC0YFkuExfP7NZGFqY=;
        b=DM3JZAwU9yCbyo56VSgYBgk1ykWENUAYl0egw5mCJJ2VepL+7cxNQKh8F5/Rv71v63
         Xyllb/YETN4uVNKfXomEpdBDxHzHiec3U2BVdZ29QEuX8Tx8E9DNFHAF2Te3ok57FfUn
         0zlCoCaN9EpAYSX/rkeJ73YJ0aR/maXYqZtFLMTiKqlahrojZtsCiz7uRX88nUYHU7T3
         bNOR2rKKLplXGNakksMEyLfolZKLdHr5St0NWEEcmq+5zhPtOJLciGsWQeAxc7BQ0iG/
         Mpxrixxcuvat1JfjbTnFDgr2uiE/aWj+aiaySCR3UmtnjrOtspbXMXFVUnFqNe54F0mv
         r/Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795439; x=1798400239;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ox6ElnBhcGjx5k9Z1loOzMxPXSC0YFkuExfP7NZGFqY=;
        b=hancia9/NMP8jZfS7YT/TIrEMzmnyCMfFha1rJYdEapf1F5crHczYHg74Gnj1FHdcP
         qO9E7kBf2LIEG52XmGyG23cWEjapJygX/F+1FCtiYN7EMbqu7wKzxtXG+9KN/Wnn9nZS
         7JQ222RDkpC+LhYGP+bLMWG12wtoznOqSm5vc5NmLRmz4xpyOqZqg9UecEuS77S1KVBL
         OEPXCgYB1rFQm/3rPYZmVzV/2LRMRJyyBxtjGZTwsNVi25aAlTqP6WL7Iushrnxhz+Dy
         lziTGD8+CQJ3TgJCm/EmNvmN9RSzT1vfZiUS59wV2qj0CXRBmLKMynH6+do39XL4qqIO
         MaNQ==
X-Forwarded-Encrypted: i=1; AL+hErEgYMQNKGDXNfv6uHtGPKOjDvQvXATA5SdopaWK0YYnU2e4YXP+nvyYf1VdZVRxJfX4rNMC8LbS6Aoox9nH/UY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFj7SQXb1Tr7wpaLE5Fh21oaFlZoUk1PnuipLZ+VvmGog9lqTwS
	U3PiWeYXmD1S2oK7swlVElPd/MeJZ2SoKJ2FrqYA5X8ayOm/NywAph0=
X-Gm-Gg: AZFdTZePRdDalaGtKeZKztlyI43w8JUelqTRiW5oQp4g3a6BWYDpRFK1UK6MUwLXVYM
	K3r3XiumDyI8+eoKSaBRm/GJGp/nKGRLMYwEvgFzE4p9rLNwRlB8fw4qIuISYu+bastiLpGeqDk
	Fg496Rsytce8O5F0uzAhNgb2v1urVhlXPvRNQWoHpvMIz3gZxoG91Isqzi3jsUZs+iXsksIaCpH
	a0pqoHntu6hP/LG+0zqWeeX3sEJ4k0AdcmvgYc9H50JmNAr2eba6CBqrmSzy22gVicKl8/qAII+
	y22tGzqvClUN4BjTt6/qWYPD0tQGumpnUpRvdERw0mHZ7R3J5MUsBUEPUo671A3l0WCRS7PEgiL
	kJu+zQpUmDEt5ybnhCO/W0xZS7NPUXRH0HYIsFfEWsXUTFVkLRnvohwReHb5XJNwxX9lz46Wh1X
	GyEuHrQXiQU+gQLHwL3lX1aiFiajd6D9eUklel/DR8ND90T76U98f4J/1aPoYRfgeCwJ/z9uOt7
	rLEkCuUnYHVErTIpjFZpct4I2Gz5rqIXNyGmSkgd184tmz9Gliczo5oG/xt00ZjFjuXOIMrBiqs
	nLQa04VJylSfGjPfPOcOwWIjecFNfn3HQ6xO7VXnZJFKuUJ6fjsWU5gXNjvAQUgwrGQl0DElNGB
	Fy3L5rDlusg2OnH4/SFS5lBYcmHbAfBytJNC/c58=
X-Received: by 2002:a05:690e:1202:b0:680:abe4:d19f with SMTP id 956f58d0204a3-681d9ef150fmr1992105d50.58.1797795439184;
        Sun, 20 Dec 2026 11:37:19 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:7817:66f8:a09f:a372])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681e6d0e23fsm1226029d50.14.2026.12.20.11.37.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 11:37:18 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: sj@kernel.org,
	akpm@linux-foundation.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Subject: [PATCH v3 1/2] mm/damon: factor report queue helpers behind an explicit queue argument
Date: Sun, 20 Dec 2026 11:37:12 -0800
Message-ID: <20261220193713.65239-2-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261220193713.65239-1-ravis.opensrc@gmail.com>
References: <20261217205845.42772-1-ravis.opensrc@gmail.com>
 <20261220193713.65239-1-ravis.opensrc@gmail.com>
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

Report submission and lookup operate directly on the global
damon_report_queue instance.  Unit tests need to exercise queue
ordering and wraparound without disturbing active producers.

Extract damon_submit_report_to() and damon_report_exist_in()
helpers that accept a struct damon_report_queue pointer.  Keep
the public functions as wrappers around the global queue without
changing submission or lookup behavior.

Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 mm/damon/core.c | 48 +++++++++++++++++++++++++++++-------------------
 1 file changed, 29 insertions(+), 19 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index f0506aa22b28..bc0ed0b9939f 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -2697,22 +2697,13 @@ struct damon_report_queue {
 
 static struct damon_report_queue damon_report_queue;
 
-/**
- * damon_submit_report() - Enqueue a given report to DAMON internal buffer.
- * @report:	The report to enqueue.
- *
- * This function can be called from any context including the NMI context.
- *
- * Return: 0 on success, negative error code otherwise.
- */
-int damon_submit_report(struct damon_report *report)
+static int damon_submit_report_to(struct damon_report_queue *queue,
+		struct damon_report *report)
 {
-	struct damon_report_queue *queue;
 	struct damon_report *dst_report;
 	int lock_old_val;
 	unsigned int tail;
 
-	queue = &damon_report_queue;
 	report->jiffies = jiffies;
 	lock_old_val = atomic_cmpxchg(&queue->lock, 0, 1);
 	if (lock_old_val)
@@ -2731,23 +2722,26 @@ int damon_submit_report(struct damon_report *report)
 }
 
 /**
- * damon_report_exist() - Find if a report of a given condition exists.
+ * damon_submit_report() - Enqueue a given report to DAMON internal buffer.
+ * @report:	The report to enqueue.
  *
- * @report_type:	Type of the report.
- * @addr_range:		Address range of the report.
- * @jiffies_old:	Oldest jiffies to find the report for.
+ * This function can be called from any context including the NMI context.
  *
- * Returns true if the report is found, false otherwise.
+ * Return: 0 on success, negative error code otherwise.
  */
-bool damon_report_exist(enum damon_report_type report_type,
+int damon_submit_report(struct damon_report *report)
+{
+	return damon_submit_report_to(&damon_report_queue, report);
+}
+
+static bool damon_report_exist_in(struct damon_report_queue *queue,
+		enum damon_report_type report_type,
 		struct damon_addr_range *addr_range, unsigned long jiffies_old)
 {
-	struct damon_report_queue *queue;
 	unsigned int idx, nr_read, seq;
 	struct damon_report *report;
 	bool found = false;
 
-	queue = &damon_report_queue;
 	idx = atomic_read(&queue->tail) % queue->size;
 	for (nr_read = 0; nr_read < queue->size; nr_read++) {
 		if (idx)
@@ -2776,6 +2770,22 @@ bool damon_report_exist(enum damon_report_type report_type,
 	return found;
 }
 
+/**
+ * damon_report_exist() - Find if a report of a given condition exists.
+ *
+ * @report_type:	Type of the report.
+ * @addr_range:		Address range of the report.
+ * @jiffies_old:	Oldest jiffies to find the report for.
+ *
+ * Returns true if the report is found, false otherwise.
+ */
+bool damon_report_exist(enum damon_report_type report_type,
+		struct damon_addr_range *addr_range, unsigned long jiffies_old)
+{
+	return damon_report_exist_in(&damon_report_queue, report_type,
+			addr_range, jiffies_old);
+}
+
 /*
  * Reset the aggregated monitoring results ('nr_accesses' of each region).
  */
