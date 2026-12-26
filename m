Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278599;
	b=oD0n9VxeIPdC3uC+KeJPo9lRsb7tnLBmvVwkxjUIJMCkgw1I/FlI491SzlGBw146rloB
	 tBre/IaoPxrEe8+UHnrFqHtjTa0hEB3XW7VdPd02zV1t6CJwuRzYTaBKHCv07mHlG0N56
	 6tMG8SorF3oJwCmK7IoHgOGXn0azBmBwMVd/SqxHYvtlXHlll/UQyWdio6me225OUUZ5V
	 sM/0Ey49ETwGI2hx5EsGJuchfkrmQ2YKlGpUJicwrBCuU7+HVEIwdUmkcetyL1dGCVw/1
	 Ap1Ci5+9tHmD8QQGzrc+yCTD1x4lKmpKOepP+c5SQ4TgxdTaJAxLY1HK+HGGHjHS8Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dbCaL3Ec5zEirmLjzzGx7khvrSl7qZN0P28jNs3FM7c=;
	b=HWIQTklBiBTYANWKim0rvOGVCP/6GELWdCtzpePx8OQErBP0OuHmez4o9n1G/INInJuE
	 +Cawu7fEyxzhOAqZYHxnuAR1ombbRberLaFZ3nH87Y6bxl9A+NrATiJoZc5zJhJ2c5b1b
	 x3UQxZkhemBCdfpnkW6uZo3vxNfgFuWkpY+SZSYD38N+CZWEibbWqVXzeWQG4gn98JE/K
	 nqz3ibqaujBuhhkZZH4rhUURUn3el2nsCvBVf0svXgRMEn/7SbLy3KMqmvdZSdLG3cTkf
	 HWAUJTPspowrc7mndWBQso15eWtefzlLolTd7K6Joc5Zm2JsmVVeul96MK0k8H6qcTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T37+wA7l;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5011606A31F
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 09:49:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5011606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T37+wA7l
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f7c08fa3bdso6956025ad.0
        for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 01:49:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278598; x=1798883398; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dbCaL3Ec5zEirmLjzzGx7khvrSl7qZN0P28jNs3FM7c=;
        b=T37+wA7lntF0igqTCV3HGbqIJmBCC/nnV9kXhU9Q0q4SkI8r4b2SOt0cnc9Y68MKPe
         YS3MhJKy0gU1q9qpLsla9VXzn3A72wzlt0Wo6FRhloBh3fQlyn+yEEpruGiobpjpSPG2
         ZfcKclGVe62XPPI6V/AlapmIeu5arkX1P0Q0NJWzcBM2z1rV8GFqII/eKQuzkutAya0m
         YkVHXIChAfNzmu42I/0j93xM+se6ucu+JPcWs0J7P2KvaOh3DbpictQlJsvAg98NFIFG
         WZ5rhq1Youd7XlWL0dDyZw2mrfNVdg280E50pLdAfvnkbrCQ27VIPEgwNWKTPq9Svi+h
         leLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278598; x=1798883398;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dbCaL3Ec5zEirmLjzzGx7khvrSl7qZN0P28jNs3FM7c=;
        b=JIBeqVF00kDCvRknhce3mt3y80KL23aVbsHAu9QEQ8DAwNESeoduCwfN6cXChqC2yv
         hKUR3lG49QQNKsP1iINq0vrstLlk1wXF9IRASSTQHImG88L9Il50JtBC7EnPNd9f58tq
         N8oY22BzppW6yUYuYP6GoEyiemBH3AkgKrWIkJA0o/dxmbtQayqRaIVv7ivkop8JNRj8
         6l/t1Xv3IIwWBxl7ianmyK+uOwKriY2rhMgyqkdBUU9cPsK3Edq5hZYa3XIezYlYkZzq
         7MgXEUN6qugAqJlLp0H0STT78aUOkCjLayQCaUCBHds1/RPt6YsG3j+yWMkdgaYwVJL7
         7CDg==
X-Forwarded-Encrypted: i=1; AL+hErHY5em8ZhWuOH3UFdqaj3EZ0LPV9TbH6CWBKkpGIBf1OtvpY1yD/wPqTwXhIFBWKWl2j0MUd6+kIUbNNXodCTM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHW7VWUNe0fHct2+LFcql2RUr1qbozrKd2fYF3OH4/K46FtfN7n
	q1ScB45Fjsvz+kAjwR2x7sdnYV6XrQPdPux/K/AXruZ4bTioEqAGGjv3
X-Gm-Gg: AZFdTZcYSR2KLoSzhpGXS9usmVxvO1c2xslyGHg6f9vQ94M1GZi3a7gjVtxK3NeO2D4
	AcR1M3EJ+qJYNps7gYp7nUHZTiLJvpSdIWBwFvJob+mCW0ayLHsgrYH5JNcuF+0zi/ad2MDZcBe
	slW6G3n60+wj+FKte0L32WJWamb2HBv2IOX2rswGzVVNCig2pvL8FoafVTyQFJvF8z8Mz/La+//
	/1Jv2nz5G9RxYOId9yCccNcz9UM9lymetVmoEKRL3PGLX4k5yYQq6LUowky4giHhIjnwgvzkya9
	xLLtEZqJauRDyu12x7oct0UK+z5c93zhoRz8L/yNdPLu/iMEwKmNlqKgxiYDFyimoGFLK4a9vTr
	7jfaFRoKdQGX03mSmfqSzFadNxWbeLEVXV141r5NqU7LC0R6UH5Z/pJuduWjBxkf6s+PArzxtBc
	NCKVDlGuHI2OTiDxL1myof4SjfVZPGXS7n9hYKtfBY45m2yBWpBDsD+EYk9ye45gQTHH3vAG0cx
	2AfhO43hWJEHq28SrGAkY0XUL5d0KP3fFgX/I4w944eX7nbLVwc3pTv59f2AY4LptJcG6cD9Adg
	C3VxNE2hMD4fb6ZV24FAK1MbAPEkivCNuxeCO1zqz+WnAGegBXRrxT+bh9b9on6wJpHc+E3JbeX
	qRmlkuvSw3UwIOfW00LOZ37+4wsBxi7SwcknxU0Fj2W3y5hk6jFLy+bItFB4rtCt/
X-Received: by 2002:a17:903:3787:b0:2f0:22fe:65e5 with SMTP id d9443c01a7336-2f772385b1dmr154582575ad.60.1798278598193;
        Sat, 26 Dec 2026 01:49:58 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afe41d3sm108568085ad.41.2026.12.26.01.49.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:49:56 -0800 (PST)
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
Subject: [PATCH v3 17/17] rcutorture: Document directed SRCU NMI tests
Date: Sat, 26 Dec 2026 17:48:05 +0800
Message-ID: <20261226094805.1081268-15-kunwu.chan@gmail.com>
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

Describe the idle and loaded workloads and the reader-flavor matrix.
Explain how the writer chooses its burst length and how to interpret
ver and wgps. In the atomic tests, NMI readers use the plain atomic
API. Keep task readers enabled to exercise the irqsave variant.
Describe how to disable PROVE_RCU for the FAST runs.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
Changes in v2
  - Document randomized bursts and what wgps counts.
  - Explain how to configure the FAST runs and exercise atomic irqsave
    with task readers.

 Documentation/RCU/torture.rst | 54 +++++++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)

diff --git a/Documentation/RCU/torture.rst b/Documentation/RCU/torture.rst
index f2e522be74395..e3b49e5527999 100644
--- a/Documentation/RCU/torture.rst
+++ b/Documentation/RCU/torture.rst
@@ -352,6 +352,60 @@ console log for close-call analysis.
 Observe fastpath hits separately.  To check autonomous callback
 progress, observe completion before the cleanup barrier.
 
+When the writer selects the synchronous expedited operation and
+``rcutorture.gp_exp_burst=N`` is positive, it randomly chooses from one
+to N wait operations for that iteration.  ``ver`` counts completed writer
+iterations.
+``wgps`` advances once per completed ``do_rtws_sync()`` operation, so it
+can advance while ``ver`` stays fixed during a burst.  Choose a statistics
+interval that accommodates stutter and slow readers.
+
+An idle-biased NMI reader run can add the following boot arguments to the
+ordinary expedited example::
+
+    rcutorture.gp_exp_burst=64 rcutorture.nreaders=0
+    rcutorture.nfakewriters=0 rcutorture.n_up_down=0
+    rcutorture.read_exit_burst=0 rcutorture.fwd_progress=0
+    rcutorture.irqreader=0 rcutorture.stutter=0 rcutorture.n_barrier_cbs=0
+
+Keep a loaded run with task readers and callbacks enabled.  Test reader
+flavors separately.  The atomic cases exercise a separate updater.
+
+.. list-table:: Directed SRCU NMI coverage
+   :header-rows: 1
+
+   * - Case
+     - Configuration and workload
+     - NMI checker mode
+   * - Ordinary expedited
+     - Flavor 0x2; SMALL and BIG; NEED_SRCU_NMI_SAFE disabled and enabled
+     - both
+   * - FAST fallback
+     - Flavor 0x4; PROVE_RCU disabled; synchronous expedited updates
+     - both
+   * - FAST_UPDOWN fallback
+     - Flavor 0x8; PROVE_RCU disabled; NMI readers unsupported
+     - calls
+   * - Atomic regression
+     - Flavor 0x10; atomic_irqsave=0 and 1; both counter implementations
+     - readers
+   * - Tiny atomic regression
+     - SRCU-T; flavor 0x10; atomic_irqsave=1; PREEMPTION enabled
+     - readers
+
+For the atomic cases, keep task readers enabled to exercise the irqsave
+variant.  NMI readers always use the plain atomic API, so a ``readers``
+PASS establishes coverage of that API only.
+
+For Tree SRCU on x86, toggle ``CONFIG_FORCE_NEED_SRCU_NMI_SAFE`` to
+exercise ``this_cpu_inc()`` and atomic increments.  Verify
+``CONFIG_NEED_SRCU_NMI_SAFE`` in the built configuration.
+
+For the FAST and FAST_UPDOWN runs, add ``CONFIG_PROVE_LOCKING=n`` to
+SRCU-P's ``--kconfig`` argument and check that ``CONFIG_PROVE_RCU`` is
+disabled in the built ``.config``.  These readers have a different
+ordering contract and fall back to the worker.
+
 For the PMU-off control, rerun kvm.sh with ``-cpu host,pmu=off`` and a
 fresh ``--datestamp``.  If torture reports SUCCESS, expect a zero-count
 summary and SKIP from the coverage checker.
-- 
2.43.0
