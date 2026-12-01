Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142036;
	b=CkGQjcUiAvZWdcccCZsiNMMFqKTq2R8/iPPRM21LGPQ+plmG3vD6P5gCUV59CxtSRyce
	 OD+ML/LhoQSg/mwykUvHVCYtb6QPMwULDht5oMnqDhsFi/QYVY9oWskPQEbQc2tedBE0B
	 gSXa7FZOnOu1Y1qY+9qWJhX+u/FZgzFI308L+bGNCVaR1gxg3p8E4QzBxAs6BI0b/DKTV
	 TyhAChnt4laLh2eyQfaOA18FMt0+M7E2iots+WC7gt1XVuQ5/YoSpPDBjs4tWjaAS3bLj
	 a+CvV/ezKEw3TFWmV6l7grRqK8kQ00NcuXs9eh92tOaHsihvI/kF5DgL2nEDI7zDGAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v/2FXzQans2aBmyp+WY1CGmqNHUS26rhZmTJHWLfIhE=;
	b=n4er0p1BF2hZIJWTvyn5d4+6cCxlFRLGyjrE+leY9XkVfTbfod9AH2jSceJwjpWchg03
	 oyjRX7m3Pfkg9ZwC0Rt95SV8UvnKMfhPuFa1NG1XnSRxWoKxQVimiYgFsBKpNMyRUQSyl
	 8/lKNDMmEXILag3X+mWJGhrAV6YRHOGOxc08LUh79FlfMxeMRj01cF6yMhGdchVazZzUu
	 1iuQvdHf89cO6GqiyHapc/UjD98Qw+EF3ReilRQmcN2L6qNs1tS5dfO3R1qrv5GqLXQAy
	 STRCtgGgbccdWDlT3EcXG5t3cu1t5WtvaIHlvWZC8NH6TA5dT7sZpxonTDVKuFQdCYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VdWe79bc;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 861E6606A6B1
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 16:20:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 861E6606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VdWe79bc
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38190551625so22418362eec.1
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 08:20:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796142036; x=1796746836; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v/2FXzQans2aBmyp+WY1CGmqNHUS26rhZmTJHWLfIhE=;
        b=VdWe79bcyqaQRdSjmEy07mj0jNGPV1vNwE1qfT43nSdj9bFZzLHkF/Cef5c8VLx5CD
         O121rmKff9J5m7dT92yDosKpzjkCW1+0Mfv9CT9UggHAfeLP6JnFuBTcDwSCQCXFnlCu
         plJ0WL9Dij8MaTms7iA21dKTKyKt4cuV8CiP2kLH+OkLS0ZgYEaxWk6EaxUeqwc3MlwI
         7tDSTeZyMxspdfAeymJ0tWoJ8w9iJNj/pEjwXWu9s21BqNLGvZjpjJe9ausAWxaHCuRA
         8BYbJV79d91SGAHSSd5ppekl6Gk+I7kTGhBVFZvXVFTQ9eCGP4AF9TA87CJwW5bcBPXM
         v0Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796142036; x=1796746836;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v/2FXzQans2aBmyp+WY1CGmqNHUS26rhZmTJHWLfIhE=;
        b=1D7MlGY/Ph8OlF6LYvmOdvOJCp6nkI8GdtaRg70oM7xuqGYAqSCf/THFBNh3dnXgYS
         SeVCR/LSW4QPf/jH1MlGNNf66g8N2PnQTqPHKJ3bpA+Bo0fIOL7PZoqBk6Usg2Kfpl3h
         mw70RtpvXV13v5Q2IA+KNJ5apE0Rv4gmiKGF4Rcodrz5fY+8Uq1dz4/eva5faU9zt1TQ
         X1aPAlladFkIo1NU9U/WhpPUJ7EZPH9v/aF3qknbjuYty+JwLF0dbcBH3uB2VSujFuCS
         LwTE0j9dhcYyFhStHXamsF1/IUo238qxIvkVr63RxdJ2G/g5EU54ISuFSUEUPdc6Cd6u
         7g7A==
X-Forwarded-Encrypted: i=1; AL+hErGWwn0Ek1BFN+utqQWIoCdIji2Vh/Ev6ORntxj/3qbDVypJcK96C5m2sBnvguHqHgpULhzNy0bZyw7IxpWuseE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8HT6TWYSp3gS7WXjkSrGPPDpzRBPGjwrhfhPqKn4SXiumtTSSz
	H9ZJRAYjxlG7nAP4T/0qKB4a6NYfnA1AMdF0TPZbNoZNe9KxIDdB7bi1
X-Gm-Gg: AZFdTZfn5QyOpt/Ri433dwIE3iFwrNDFUjBuvB8JPMrH0fst9To9GgS9oGAcvbkF5YB
	euXdEj3yEpdAjZyKeFKzW5oKglxk9RaPY79YC9RToJVLCoFXTd95/nUhx68Y4wPR6nauTx1sj/b
	8HtSq+Y/pPJiF6aLiL6grIZkXmEI0S5ggu2p7TQiQlBx4NBVZeaypmRR0K8/rD9OQnHAUlVuEl1
	MOXDj93HyktJGslAH7Rq6/bQ9SmJ6HPv/f1o5xPksR0E3maD9dSwcsU8Glj3TLuFWbla8+rNe04
	CppL6XbhdKtLUop4LrAISqsdeDmJWwtuiKrmKHJ1umf2mc6ujv2QmYBQdQly4i/vhFslpxn/8nP
	V5RODxI2zJ/LYkzr0yCe7wUL9FThOJbx62IxNHtYKd3q+UoTvMVe7IvutoNR6GmnWLOY+h2NnHj
	yCKMYE4UZMIe/OTd14co6ltptD4fQl7vXqkmtBx44wP+4KHPdMUiqgjOzES7lY/TaQ5n3oOoTXO
	ejfkGGARr0dRMC+MUJo07dsQRFtX3tpEheLl/uKo+vxuohG0FMkf+fCIlyEdxB/s+t70CH9B54f
	CgYw5tdURTSLmAMc9W7UydIfWUUoHxQj0bKKsacJ006CWe4gddVVuMf4/ojjyIBPHDyiSz7/pkk
	oGhUeacQLxDHUHS3YpFUSaXi2m+m6
X-Received: by 2002:a05:693c:69dc:b0:386:aff0:6109 with SMTP id 5a478bee46e88-386aff061f8mr28209086eec.2.1796142035146;
        Tue, 01 Dec 2026 08:20:35 -0800 (PST)
Received: from kernel.. ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm71632752eec.17.2026.12.01.08.20.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:20:34 -0800 (PST)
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
Subject: [PATCH 17/17] rcutorture: Document directed SRCU NMI tests
Date: Wed,  2 Dec 2026 00:18:15 +0800
Message-ID: <20261201161815.1637481-18-kunwu.chan@gmail.com>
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

Describe the idle and loaded workloads and reader-flavor matrix.
Explain how to read ver and wgps in a burst. Note that irqsave
readers require task context and are not exercised from NMI.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 Documentation/RCU/torture.rst | 49 +++++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/Documentation/RCU/torture.rst b/Documentation/RCU/torture.rst
index d6fcc900ccab..791774698440 100644
--- a/Documentation/RCU/torture.rst
+++ b/Documentation/RCU/torture.rst
@@ -349,6 +349,55 @@ console log for close-call analysis.
 Observe fastpath hits separately.  To check autonomous callback
 progress, observe completion before the cleanup barrier.
 
+For a synchronous expedited update, ``rcutorture.gp_exp_burst=N`` is
+the per-iteration limit of waits when the writer selects the
+synchronous expedited operation.  ``ver`` counts completed update
+iterations and ``wgps`` counts completed synchronous waits.  Choose a
+statistics interval that accommodates stutter and slow readers.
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
+Keep task readers enabled to exercise the irqsave variant.  NMI
+readers always use the plain atomic API.  A ``readers`` PASS with
+no task readers validates only the NMI atomic reader, not the
+irqsave variant.
+
+On x86, toggle ``CONFIG_FORCE_NEED_SRCU_NMI_SAFE`` to exercise
+``this_cpu_inc()`` and atomic increments.  Verify ``CONFIG_NEED_SRCU_NMI_SAFE``
+in the built configuration.  FAST readers have a different ordering
+contract and fall back to the worker.
+
 For the PMU-off control, rerun kvm.sh with ``-cpu host,pmu=off`` and a
 fresh ``--datestamp``.  If torture reports SUCCESS, expect a zero-count
 summary and SKIP from the coverage checker.
-- 
2.43.0

