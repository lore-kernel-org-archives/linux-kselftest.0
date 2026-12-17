Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541132;
	b=ezAqno2+/h+b8MFSHH8EjUZPEx4IX5jaxR58EIEVYFIdRQYVOGOMk/eac554V7t9tjoR
	 05hw/O4z5tG3lUTQcKO3FzdbZXEVp3LcxA2g/V1KL50e3Mw5HPs9uzzNoZd43NXptHtmx
	 HtrpiTvN/6hS7n+mdGWH851nE5Cn29GnCe46TZtC9/68sHTXAA2el3hpAm/Hj7pPn6bGX
	 W0HArIiSc/5VVoyvyfR6mn2k8yy+10U2rYT0pYI/RajtxaVwv4s5UFLuxmooY05aiGjUI
	 ajlab0WwCNS5gSeSIs4w4rDuigA2qn52umSa5lPsn67BuYbAnJhb6Plq8keKqW2ovIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UnOoEFPx/j4FKlKsYe0174KYzACKBexuAD1nr+BzKwo=;
	b=vJFJTC6Lw3q8p5soVgrzbRQzu81jSkGoOegqsqfEo+MkIGlibSl2n96lM8/2jlni30Jg
	 pwzir+7NzwgG+t2ceWrmEaVQXuOjYRrFWZWSK1Q0fmKkSM38rxzznYAebnFnBhkEp1wNT
	 CwXrKfjQRP7E3J8Y8tkEjV1U21KFLMZ43EtBjTccjFL5AW/ubEEdtHkFdAmgW3HqO51dc
	 7LM7VoVVNRDrnS/TZ5v93vIjrJ2yV1LRj4MQP4tbEv0fUzrVPjD6SAKJBvMrA0TwIeSxe
	 ffyia0u+ZHlnrEF9NX+2qdwBzE41bk5IZyVBIJQ7Ihu337/uOQ7/sG5WmfeBw/CDOgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jGTJZ1Tj;
	arc=none smtp.remote-ip=74.125.224.130
Received: from mail-yx2-f2.google.com (mail-yx2-f2.google.com [74.125.224.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 915CC606A329
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 20:58:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 915CC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jGTJZ1Tj
Received: by mail-yx2-f2.google.com with SMTP id 00721157ae682-8b72a042330so3859797b3.1
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 12:58:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541131; x=1798145931; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UnOoEFPx/j4FKlKsYe0174KYzACKBexuAD1nr+BzKwo=;
        b=jGTJZ1TjSs3CNg0ZOt/Cb8dUpORxS35QMyU01FydPpGM3kDbyiPDuApFlDYB5jupxV
         FGpg6kAgh/3NfOGuTNflbN7SGKWzI2VvAQ+BuRGdWKC6TvJTVFX9gTv6eynDcVnWnC0R
         4rqeF21ZsxsLmdXR6MTzn6abMB8F2IqthlL6gL2C1ejp1BjfNUZL505Wum7QE0QU3IPy
         pXtqeef2DRMtoXsh7wYJ9c0UZPFlkWst7hmLkP8nwG09JZrr43conyeEQMkCrdtrGrOO
         4yWf117jJa5SV8GCOuWV/1u+oljy0a3IEBw5IVFfRF+zbO40B4c/aIHFkAzj2WAQV2Kx
         qfTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541131; x=1798145931;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UnOoEFPx/j4FKlKsYe0174KYzACKBexuAD1nr+BzKwo=;
        b=qpWlDok3E9yYuFE/yKFLQ9b3b6I39YWfzuTXmd7LUrTM6TY6J+oCjvzN4/mZ5lW8mZ
         QCX0r9Ys1W2e9usyMWjpYRyp8grerdAOJ4iE9MSguYjj/S2AIhE6FGko3fdP/TnNvIef
         jBFG/uthWbHYsysE0atlwDmZJ5cm/ZD/fvHatY6SxjrxOpv0JQihla4/ab1asDSfuKVk
         pX/6VnlfUSsMsyEqD7NMY54RHbJWoG3xFseqhgCR0yOkv1y4rsmSbQcCvnKhi884OOSN
         VSbRW/isx1z4PGe7FEsFI834XQ9THZgJEo/Mqom/onm3SjvsC63rweePCcuGpLON7WfP
         nvlg==
X-Forwarded-Encrypted: i=1; AL+hErGx6cSrloV+bcQ/ITfKJlM86xyVLHoBK655PYAt3snqADXHfCu+Zi7SWZqZtrmLAlk/R19mDy+lwQvLpvTa8JA=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7TbsojEja5ulvA5d1GEiVn9xT8dr99oaEK/qyk84t/6lnek8x
	kV1SvdRDMCIyIwJQuzuerHPEdI3pLz/0rTROQ8uy7AspvJFW066MdQE=
X-Gm-Gg: AZFdTZdOJDrD10hHF9Gwfbq8nXLYVjnEswFusVsHInn/MncwmltUApHyEF7zR3fj/TR
	dtQZEMTAhOoPaWLU3zISbMTlPoYfUE83VqQfkRnJHHZyHcztFxk1WTDSbEaqL/gzeKfuOx1WYYv
	cgBB2fa+W0knvARH815uAq9KmiAQ41BExfSNzVA3mWI5rwm5xFs0ogzIj3zAcQB0NFkVBw6GgYO
	pkljGU2kzp4x5cuyc+Fa0AmaBRbc8OdPxJDbMFvonuJn91b2qQxpU+x5pw0OWK6Pj+Q8B+r7cGh
	E6L49N86x1qp63uFzgLyzZ3dZC2z8zEeS4fiMcK1bxznO+H/7pALuIxylxwQcQGh2ymwEvPRmYc
	6Uue7WWwUz+vNLMAZ4nMznE0sneG9ViY7AxuI+MeIinYLlbYxzz2ABYUvj5mZHeoURyKkd+N9m5
	JUgRQc942dXeyPLtbgB5+KVLqJ6qKH1+670qrY0bejvVw+FHmZy+wGc5sBtM9qzLErv73hAkaB6
	rKM3Y60pNigA8dbBe9C154z0sNtW4hiDzf/hy6n50STnh14dHmtFiGBLC3xN/Per8xa2EXK9DiC
	sh4Y1a9A/eq0Aq5XBNveiHDsWJBiFtk9I1Xq6hPBVfFCy7arOT8RaR0zWk/9zqQUIfH+pyIAMIH
	BkQOlQLJ9IR9ID97jBg==
X-Received: by 2002:a05:690e:450d:20b0:67c:ffe:aa06 with SMTP id 956f58d0204a3-680bd49d927mr1060302d50.55.1797541130676;
        Thu, 17 Dec 2026 12:58:50 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:24ea:629f:b005:f95b])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-680a76a7dcesm2435802d50.23.2026.12.17.12.58.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 12:58:50 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: sj@kernel.org,
	akpm@linux-foundation.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Subject: [PATCH 3/4] mm/damon: factor report queue helpers behind an explicit queue argument
Date: Thu, 17 Dec 2026 12:58:44 -0800
Message-ID: <20261217205845.42772-4-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217205845.42772-1-ravis.opensrc@gmail.com>
References: <20261217205845.42772-1-ravis.opensrc@gmail.com>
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

Report submission and lookup currently operate directly on the global
damon_report_queue instance.  Unit tests need to exercise queue
ordering, wraparound, and busy accounting without disturbing active
producers on the global queue.

Extract damon_report_queue_submit() and damon_report_queue_exist()
helpers that accept a struct damon_report_queue pointer, and implement
damon_submit_report() and damon_report_exist() as wrappers around the
global queue with no behavior change.

Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 mm/damon/core.c | 60 +++++++++++++++++++++++++++++--------------------
 1 file changed, 36 insertions(+), 24 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index 9e3dfbc54753..6f098a60860c 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -2365,23 +2365,14 @@ struct damon_report_queue {
 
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
+static int damon_report_queue_submit(struct damon_report_queue *queue,
+				     struct damon_report *report)
 {
-	struct damon_report_queue *queue;
 	int lock_old_val;
 
 	if (report->addr_range.end <= report->addr_range.start)
 		return -EINVAL;
 
-	queue = &damon_report_queue;
 	report->jiffies = jiffies;
 	lock_old_val = atomic_cmpxchg(&queue->lock, 0, 1);
 	if (lock_old_val) {
@@ -2400,6 +2391,19 @@ int damon_submit_report(struct damon_report *report)
 	return 0;
 }
 
+/**
+ * damon_submit_report() - Enqueue a given report to DAMON internal buffer.
+ * @report:	The report to enqueue.
+ *
+ * This function can be called from any context including the NMI context.
+ *
+ * Return: 0 on success, negative error code otherwise.
+ */
+int damon_submit_report(struct damon_report *report)
+{
+	return damon_report_queue_submit(&damon_report_queue, report);
+}
+
 /**
  * damon_report_drops_count() - Read the number of busy report submissions.
  *
@@ -2410,25 +2414,16 @@ unsigned long damon_report_drops_count(void)
 	return (unsigned long)atomic_long_read(&damon_report_queue.drops);
 }
 
-/**
- * damon_report_exist() - Find if a report of a given condition exists.
- *
- * @report_type:	Type of the report.
- * @addr_range:		Address range of the report.
- * @jiffies_old:	Oldest jiffies to find the report for.
- *
- * Returns true if the report is found, false otherwise.
- */
-bool damon_report_exist(enum damon_report_type report_type,
-		struct damon_addr_range *addr_range, unsigned long jiffies_old)
+static bool damon_report_queue_exist(struct damon_report_queue *queue,
+				     enum damon_report_type report_type,
+				     struct damon_addr_range *addr_range,
+				     unsigned long jiffies_old)
 {
-	struct damon_report_queue *queue;
 	int lock_old_val;
 	unsigned int idx, nr_read;
 	struct damon_report *report;
 	bool found = false;
 
-	queue = &damon_report_queue;
 	lock_old_val = atomic_cmpxchg(&queue->lock, 0, 1);
 
 	if (lock_old_val)
@@ -2456,6 +2451,23 @@ bool damon_report_exist(enum damon_report_type report_type,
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
+			struct damon_addr_range *addr_range,
+			unsigned long jiffies_old)
+{
+	return damon_report_queue_exist(&damon_report_queue, report_type,
+			addr_range, jiffies_old);
+}
+
 /*
  * Reset the aggregated monitoring results ('nr_accesses' of each region).
  */
-- 
2.56.1

