Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278553;
	b=U8MpvFZ5X3/CJc05N8HKpbpNCEZ09w/8r7LocbRx5/uuB9ee4tCLrRDiv1QdL9mvc19b
	 Senn0U7xU98JJPvrgGrl0fSw5Hp/y5LQg0reC/bPZf115APk6SKlMjFHLWpysXdjJh1lf
	 C0WAz1ui7Bjgy3pVfcN99i5ooLmgUfryk2Q6zc1ZVmVC2O3HRsqPAzIG/q9z+yPsKJO+T
	 BqRqxu0pIya6KkJSZ7WsJbINwNjzccm6UbJa6QGRaqi+w4H5UsilC7CJ0HqDWEh/IRfqQ
	 RSjSdD1s3CEKMjPh+SJYDXS/IsbxPWe+mJWgfOjh93l2NoQvKQXLt06iHhiJoElVE3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BJzs4ITi7A4WxYLt58tHt+kuBb26zhVzQYxn4w38pOw=;
	b=mrLpaBQj2Jq6EXBpQzyB+AXBKWkrEA+7JpHqTGEyPTKyv8LtcifPDWG0ONgeNg+I+6XI
	 xm2TUgBh5tVnyxikF6l5W+/fTjIKU/wU4XjJI1EryeEQZXRUYDdOVqQ8M2DKc2D/QJEsN
	 Oemgbgy4ub1W2TA+228cn5+h1p/jwBhlDr1tPRHBlyr0z7JmyAwLf/Aq57sO9yp20Nv9E
	 W4psLz8YIyI5g8igCO95D0L3IpqTU7Fh021emVG3k3v+tCNbBB9uj5dSjaCyJ2Vuv9hFz
	 r5ADlEkxjonA4HHNrLQHSETKJwQPxO2N9OwNiYwViZiVCCcHFpp9DPKQQwp1JzHbjQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i5R5XtiR;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D02F8606A31A
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 09:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D02F8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i5R5XtiR
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f776e574d7so35187965ad.2
        for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 01:49:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278552; x=1798883352; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BJzs4ITi7A4WxYLt58tHt+kuBb26zhVzQYxn4w38pOw=;
        b=i5R5XtiRrcBAoIYAtJ6DAL6Bq6QtL4Yl6zlZqNIO66yVYeyVEssdNtG4LBBuRUN4iF
         PcPNzckHzbf8anQMSIDkO7ScxPqLukbltkNHYfAlfshuv5i5lyB4uH9S7mXmep6cO2Es
         TkUw4Jgxd0CB3qeeMsuXDj4d6aDThic8OCUgWFAT7R+SUdD88lUQk6baItJWrG5Toe0L
         K0P11dpoHtkn7SzDqDbfOmD3PomdRstYJI/wCfhLMWwOO22oR9qrj53g7w3s2rojwRZo
         sS7DSzyz9I5pFCn0QLigBCQ0DZdwMxBIxj0EcQgeTKPE47izi+qqHJzICwY/nnoMpgER
         JqMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278552; x=1798883352;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BJzs4ITi7A4WxYLt58tHt+kuBb26zhVzQYxn4w38pOw=;
        b=TfTiYIPfJqMq9Zxrj84FFoQuklfyzVVGNYrrRHfNwoGjM9HUeHTAVO83ftYJ3knDiX
         DNWqLXtnxG9jiwo+YnO8qjkJtJk93oQPR0Fi6eoGeM8DyEEbR5QVI0UO7wNGC19nHEdj
         GUZihJjTVnXhY1gWjkRkYkBnTKRAxwflfBFUuiwrDnW1MWbbCiUN7oUS1VfuoBFm4Ei0
         pCR9iLCSi0G/DJOC3dREkEc+vRsO7fYLa+HBjy2w53XorgtEJLmmm+ZoUd3qdkKGvATj
         8Myvq/nNpMMtR4KhDFwCtvggF+I0rVK//5XyFzlDCPSNwKGnBg+CDX6LcRqQM3qGYHT9
         V1dQ==
X-Forwarded-Encrypted: i=1; AL+hErGDQX0IV+8A/1c//obg7KHXA1LRBWuw7DBEB59PgoCvmk9fI549T1wA6S8MZx7+p19On2HEsPnMeHBhwnQinwo=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7rxp8cC6ZGBVSmX/ZELv91bcSpS5NfwVjPQGkItgqBD1zluhh
	gN3FkuXR452BdG/i6XJHrZakjGmRWWTzfpH+ePLqenulEmp5Pwd3wP62/JglSb+D1Tw=
X-Gm-Gg: AZFdTZfgg51Qw95xFVtCCiJ3bRf5ZPVsRPAqR93xVy7tVVO6ML64bu1gryQvid9jJlc
	mPyxHtrCcXnR/atqe4ZE+YIvuo+ktO6MmQ1xrqOd5urA2uUzgzl4i5sOCv6geqZwIq2zg1nNv1u
	8ETpH0SopryJcQRax3LCS/cVTbnfncJq8jyfXSbkSxA91+oXhihVIKqH4uzApjniXWzv/Oz9tdz
	YhTl/4YP9VlVBzFabnJrJuaUBhP7v5PHbZ7Bwzl/S7gU/LD0SP/wnwQYAFdY/55oCvHGYNSoVns
	mfrXCnGITQibmSyRZqKes4FxqLiIdlzb++ev6qEt4gL9FkubFZ+jqrIEsaWy0C8KVYzMOlmCfWe
	DGbZNOdh6LTSDw5bXrdgkkUiiA6KqXbTkal1AsEo1VaA+dtIO+8kAtFFuNvQ3MUs7zsi5o23S9A
	9fK4ViDJX93nu4p4RMIk7cn1ESzyrkC0vdcps4JZwvOQxnrtGDqPKx9T5SBKfLFQuOptwZLXhuB
	Qu5uP2G54iI5SOjbCf0at9mO/7luQt06aIBlUPV1CrSnQriiN1KggGmun46AVEac2tOXp1nn9u8
	I+jnvL/X1X/cp3taLK++uQfCPOCDv7lRFB80pzzr3sB2x4IZiwNlGl0SRJaTr0otqQ8AOP2hb8R
	pR3eJosOD4sHaWek8lH6syUClGXSh1QmQyPFKLs9epr5Qf+KdSHqa3omfkh2CrVXr
X-Received: by 2002:a17:903:2a85:b0:2f7:130b:3e2f with SMTP id d9443c01a7336-2f77210e1afmr120630365ad.20.1798278552241;
        Sat, 26 Dec 2026 01:49:12 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afe41d3sm108568085ad.41.2026.12.26.01.49.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:49:11 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: "Paul E . McKenney" <paulmck@kernel.org>
Cc: Davidlohr Bueso <dave@stgolabs.net>,
	Josh Triplett <josh@joshtriplett.org>,
	Joel Fernandes <jfern@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	Puranjay Mohan <puranjay@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	rcu@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH v3 10/17] rcutorture: Use writer wait counts in kernel stall diagnostics
Date: Sat, 26 Dec 2026 17:47:58 +0800
Message-ID: <20261226094805.1081268-8-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261226091355.1070781-1-kunwu.chan@gmail.com>
References: <20261226091355.1070781-1-kunwu.chan@gmail.com>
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

Use the version and completed-wait counters sampled for the console
statistics when checking for a writer stall. A burst can complete
waits between samples without advancing the version.

Require a current object in both samples. Otherwise the writer can
publish its first object during stats printing and make two idle
counter samples look like a stall. Keep the live pointer check to
suppress the diagnostic once the current object has been removed.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
Changes in v2:
  - Require a current object in both statistics samples before reporting
    a writer stall. This avoids a false report if the writer publishes its
    first object while statistics are being printed.
  - Drop Paul's v1 Tested-by and Reviewed-by tags because the stall
    detection condition changed.

 kernel/rcu/rcutorture.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
index 8b53a68865fab..9781b7164b94d 100644
--- a/kernel/rcu/rcutorture.c
+++ b/kernel/rcu/rcutorture.c
@@ -3318,7 +3318,9 @@ rcu_torture_stats_print(void)
 	struct rcu_torture *rtcp;
 	unsigned long version;
 	unsigned long writer_gp;
-	static unsigned long rtcv_snap = ULONG_MAX;
+	static unsigned long rtcv_snap;
+	static unsigned long writer_gp_snap;
+	static bool writer_snap_valid;
 	static bool splatted;
 	struct task_struct *wtp;
 
@@ -3433,7 +3435,8 @@ rcu_torture_stats_print(void)
 
 	if (cur_ops->stats)
 		cur_ops->stats();
-	if (rtcv_snap == rcu_torture_current_version &&
+	if (writer_snap_valid && rtcp &&
+	    rtcv_snap == version && writer_gp_snap == writer_gp &&
 	    rcu_access_pointer(rcu_torture_current) &&
 	    !rcu_stall_is_suppressed() &&
 	    rcu_inkernel_boot_has_ended()) {
@@ -3456,7 +3459,9 @@ rcu_torture_stats_print(void)
 			cur_ops->gp_kthread_dbg();
 		rcu_ftrace_dump(DUMP_ALL);
 	}
-	rtcv_snap = rcu_torture_current_version;
+	rtcv_snap = version;
+	writer_gp_snap = writer_gp;
+	writer_snap_valid = rtcp != NULL;
 }
 
 /*
-- 
2.43.0
