Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013381;
	b=KqAtSIVP4zRL0OArsjRjgTRc4bHmYVxow7vqzd75LXZlmXKVkDsdxaFcCC3ZtX2ITuud
	 gG8YgTPHvLydWPNO6j/mV2Lycq1dw5UZdOd4PC/2+W38o0J00k1nk2f5lOtZkPwBUA9Va
	 OzNQlck2nyf6o0QSeCXmIUCR3HYWoBIPKA1bKCqPZiHCp6VVfN9M9bl9peXw63ASHacTm
	 ylo/HjK7STWi37fxHoQIIXOTdpZAmxYex8GhnB9jqcecBJWszYCDMWTCJtsX+4IwOGtAt
	 W/ft3Cy4SktIH43eBt0c3B1fz3+grxcf1eb+TfOfbRn4JCJnflRr43ONhYgubSh4L4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=pw3oynXMXgmDkeqW5VerzjAztQMfLYNjaijovbpwRpA=;
	b=sm3j0O168YLZ6eT+NhA3enCLlJeZJtgUHooha16d/pYh7MIPq/oMPhNWOjVT6Xf2FiZF
	 eslH59JlNw8YgAvrFepgHfn/OrPfWYUY8CJlguzq4BWKKeJicO0ugY1MECu7TjxvD4np8
	 5VPi8kZan1tGEn/m7FVKqNQ/5X9b1xlbZvIyY9VsfCuhkrUfhPyK4jJ4W/EhfE25/5YH4
	 9R/A6MtFvQ3nd0X+earufjfYPXE4SbdmG2UhPBRlyrSSfyLvrMvfq3krDn5HNlC1DElyi
	 4l9wYAFmBJj6OEchDryFecy9gvTkaoq/RopPNrh5A0dl9DCyfYNs275CZRfkjEarFHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KJU36Y1J;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89D37606C795
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 18:23:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89D37606C795
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KJU36Y1J
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4dab94dc3e7so1780244b6e.0
        for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 10:23:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013380; x=1797618180; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pw3oynXMXgmDkeqW5VerzjAztQMfLYNjaijovbpwRpA=;
        b=KJU36Y1JSHUaOu4+mm0EmLkvJBBMAtEQP8QLJWfucAMeO9U/S5hlivlq30n1e654Ys
         ZrVMPxWct8pzeY3Ij4DFUcahFIGT7De+I77IU9rU0czDVFh4Ezq5O+xCPOTUv9xOqJDd
         iFlY+a2lr2nuN4hoGXtx7jLaq7Keltd+QoPnnWMdK7dI1yQJBQnuc2tMhCk1a8bM0mFM
         jpJwtmD7QqvNpQ6rrVhAb27orGcnj0nB7r3HnTbPUmgTe8fNDEDunNKY17b5n4D6wpN7
         O2zTCyVlQFPDwPsPWM8Fl6RpDUEH893kwQeF/yP/XySh8W4ZDmkceWk4pKmAzmx5DvUv
         HmlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013380; x=1797618180;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pw3oynXMXgmDkeqW5VerzjAztQMfLYNjaijovbpwRpA=;
        b=pJGN2DAR4gcpp3b6NMGJ4/Wm2eNYs6HskNbQTcliakpbVvnOyJOCHAbNfc4OvcrGGu
         9uEg9ICuPHJBFNX3i7ktGfJQri+IlEBfn2oacOk/JDta0PSxwsAHTH0P9p0bZGXQXTp1
         LDWDHZdcQB0ulRpV/Uqo39MQ2D9+oPXumEcFlPbjPw/rAFMTNu5HQkcyA12LbPkDHHwt
         yY2MxUh7c9KwWmcL3nLHVO3iXkPvR0CENgqjiJ2vUv+4KZG79JMhL11RfxiEVnr7T97V
         zvf4uOp1xCzAzXjBaclMI4HmLfOXCsoys3zPd9w2CFZkCttC37w/8Q3ApOFf/YEnLRYj
         kSGw==
X-Forwarded-Encrypted: i=1; AL+hErGADRLj3YOuzszuogGwlgnaJ7YN+JUx9tivh1+LgJMWaWzu0GlINdyLUSeBepLDNoHxPrkumNqcBYp3FArPCio=@vger.kernel.org
X-Gm-Message-State: APuU4Z+CjUeJP4bhvCmjueoFxxNC7K6a4X0GHcRGISJj7bV368SQ2Xrd
	Eu79c7ggRWkMQ21knwRTmcm8Ey3i68onXke8ynxKnHP/DdW8W/+8q+bNdwLqH00uOi4HM9n5aOM
	KV2tRVDILDAXJtb5qFGmqzHhEYQ==
X-Received: from iobbk17.prod.google.com ([2002:a05:6602:4011:b0:9c4:b80b:7605])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:6509:b0:57e:6f22:6430 with SMTP id 5614622812f47-57fc5eb5dc5mr4125049b6e.3.1797013379487;
 Fri, 11 Dec 2026 10:22:59 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:24 +0000
In-Reply-To: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211182238.2460233-18-coltonlewis@google.com>
Subject: [PATCH v11 17/31] perf: Add perf_pmu_resched_update()
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, Jonathan Corbet <corbet@lwn.net>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Colton Lewis <coltonlewis@google.com>
Content-Type: text/plain; charset="UTF-8"

To modify PMU guest counter reservations dynamically, the per-CPU
available counter mask must be updated while host perf events are
temporarily scheduled out.

Introduce perf_pmu_resched_update() to update PMU state while holding
cpuctx->ctx.lock in between scheduling perf events out and scheduling
them back in. It accepts a callback invoked between ctx_sched_out() and
perf_event_sched_in(), accomplishing atomic counter mask updates with
minimal perf API expansion.

Refactor ctx_resched() into __ctx_resched() to invoke the callback at
the appropriate point.

Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 include/linux/perf_event.h |  3 +++
 kernel/events/core.c       | 45 +++++++++++++++++++++++++++++++++++---
 2 files changed, 45 insertions(+), 3 deletions(-)

diff --git a/include/linux/perf_event.h b/include/linux/perf_event.h
index b52348eca6ef1..395c005be2ab2 100644
--- a/include/linux/perf_event.h
+++ b/include/linux/perf_event.h
@@ -1243,6 +1243,9 @@ extern int perf_event_task_disable(void);
 extern int perf_event_task_enable(void);
 
 extern void perf_pmu_resched(struct pmu *pmu);
+extern void perf_pmu_resched_update(struct pmu *pmu,
+				    void (*update)(struct pmu *, void *),
+				    void *data);
 
 extern int perf_event_refresh(struct perf_event *event, int refresh);
 extern void perf_event_update_userpage(struct perf_event *event);
diff --git a/kernel/events/core.c b/kernel/events/core.c
index 4ab3919ac78e9..c8d78cc64e697 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -3016,9 +3016,10 @@ static void perf_event_sched_in(struct perf_cpu_context *cpuctx,
  * event_type is a bit mask of the types of events involved. For CPU events,
  * event_type is only either EVENT_PINNED or EVENT_FLEXIBLE.
  */
-static void ctx_resched(struct perf_cpu_context *cpuctx,
-			struct perf_event_context *task_ctx,
-			struct pmu *pmu, enum event_type_t event_type)
+static void __ctx_resched(struct perf_cpu_context *cpuctx,
+			  struct perf_event_context *task_ctx,
+			  struct pmu *pmu, enum event_type_t event_type,
+			  void (*update)(struct pmu *, void *), void *data)
 {
 	bool cpu_event = !!(event_type & EVENT_CPU);
 	struct perf_event_pmu_context *epc;
@@ -3054,6 +3055,9 @@ static void ctx_resched(struct perf_cpu_context *cpuctx,
 	else if (event_type & EVENT_PINNED)
 		ctx_sched_out(&cpuctx->ctx, pmu, EVENT_FLEXIBLE);
 
+	if (update)
+		update(pmu, data);
+
 	perf_event_sched_in(cpuctx, task_ctx, pmu, 0);
 
 	for_each_epc(epc, &cpuctx->ctx, pmu, 0)
@@ -3065,6 +3069,41 @@ static void ctx_resched(struct perf_cpu_context *cpuctx,
 	}
 }
 
+static void ctx_resched(struct perf_cpu_context *cpuctx,
+			struct perf_event_context *task_ctx,
+			struct pmu *pmu, enum event_type_t event_type)
+{
+	__ctx_resched(cpuctx, task_ctx, pmu, event_type, NULL, NULL);
+}
+
+/**
+ * perf_pmu_resched_update() - Reschedule a PMU on the current CPU with a callback
+ * @pmu: PMU to reschedule on the current CPU
+ * @update: Optional callback invoked after scheduling events out and before
+ *          scheduling them back in
+ * @data: Opaque pointer passed to @update
+ *
+ * Operates only on the current CPU. @update runs with local IRQs disabled and
+ * the perf context raw spinlocks held, so it must not sleep, acquire non-raw
+ * spinlocks, or re-enter perf context locking. perf_pmu_disable(@pmu) is only
+ * invoked if @pmu has an active event context on the current CPU.
+ */
+void perf_pmu_resched_update(struct pmu *pmu, void (*update)(struct pmu *, void *), void *data)
+{
+	struct perf_cpu_context *cpuctx;
+	struct perf_event_context *task_ctx;
+	unsigned long flags;
+
+	local_irq_save(flags);
+	cpuctx = this_cpu_ptr(&perf_cpu_context);
+	task_ctx = cpuctx->task_ctx;
+	perf_ctx_lock(cpuctx, task_ctx);
+	__ctx_resched(cpuctx, task_ctx, pmu, EVENT_ALL | EVENT_CPU, update, data);
+	perf_ctx_unlock(cpuctx, task_ctx);
+	local_irq_restore(flags);
+}
+EXPORT_SYMBOL_GPL(perf_pmu_resched_update);
+
 void perf_pmu_resched(struct pmu *pmu)
 {
 	struct perf_cpu_context *cpuctx = this_cpu_ptr(&perf_cpu_context);
-- 
2.56.1.987.g2ec0ab4260-goog

