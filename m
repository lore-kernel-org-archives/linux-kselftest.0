Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912046;
	b=sNY4mrBEZzui/f1OPet4a+cniL+ToRCnpAScSASnIgaA3F3+SKNEICSgJjT3goRR+/6U
	 9AgqYSIVKqSrdbRh5CyFd0taZVv9Jecvr3EPwNHMg5WMfcaLRJpKaNty6AtGO6xn99BWu
	 EzV2IZxMVAwAEY272l3HFofVs0GtXqtktRVHM9/ReDGFs1aAOHnZsVX0/CIzc5SAlNMno
	 kN1/YonaIj6nL9xPM/xZ2F+AqXnK7ASQXTSy/CPTwx4EXrhgPLrO5hSur8h7crZQz1MoN
	 NDVQQQ+kho92agQoqho64+y0OYXRIcIV8s7c0pHxQHWNbY+KRffYFWpzrv/iRVrY7Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A2IUibF3zCYJeOgEyvWgGNxnGmZzviFRA295/h5AceE=;
	b=UoFMLTOA8ksygiqAF1GCpM32hokVubxyR0s5csDoOlimzMM2b4Hql5N5yWNCmlBR/wRE
	 ZEXRzJKhngqg8ixneV/t6RmUz+tFX1dTOKU1YC8YWK/b4Ig9apoksdodOZflREdFE4q4A
	 PZSPFLQERj8B7GG1zB3vUcYGAyjvc97aSi1xtYzDjOG3R+6Bm0MwQH0nXFw0otKqUqt9U
	 WKxpPZ/EPZIpwbJaNeWviK3MMmyOF3dVrCianq6HE8A9hCu8/cawyGDW8R1fXlWAsrA3q
	 ZWiZDyigvm2yB1N2GwJYztK4s/BA62oYd7t3gf4jcJhGMIGoX936TI+L98rq/YrtSgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CMw69Ew0;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE0C1606A327
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 14:14:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE0C1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CMw69Ew0
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso1605315e9.2
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 06:14:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912043; x=1797516843; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A2IUibF3zCYJeOgEyvWgGNxnGmZzviFRA295/h5AceE=;
        b=CMw69Ew0wCr2y8ailooOJxIKcT1alUk6TcM0bM1IPSyE31XW5ItNNoY0f1wvEzy54+
         cgTf8n6WW1m5mczH7EehdOZMtvDymo3i0eup9uXNQolTw8iFYg3Bmmc6U8vEF1XzlpdV
         2RUMeDCHNUMpk4ltGa5Tf+leutHLAcvbGhnXtp2VzAac+3HPHsfhMK11uWRZhJ3i6pJX
         V1R60kFN9MFlrktp2+2e/qg7bhJB7yYxzSZmbhv75XNBtd+Jhm71UvBo9vh9wfQ7NlS0
         1CNdSbMZ1RW058SMOb/q8bf6IEjEjY/kYXgGFZcR4yQGZzcIO5/Iecm8qMfUSZX+oGLW
         87ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912043; x=1797516843;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A2IUibF3zCYJeOgEyvWgGNxnGmZzviFRA295/h5AceE=;
        b=Ncqy7/qJj0PLJNRMD+9lSbgRl500NDCoVw2oLKoCeeqqXyEq1q8kYT8BKberYfptzu
         mnpmX86DUobZJxK2yEB2Ju2AEIsa9Ch89Rfr/0q3JR9mM78BLOHkKqa8TXoMRoQz4LZs
         S+t3CIrGNJfjYXKBlaD4QhCbHPPXsjPJ29+kryx5KB9zkI+50XUNgByBLYN0cBgtddBH
         twBcOV7UE0pG6y30ESZGHAZfZT5ki6Cm0V4nlQqqDXnLaQaV6w6e3Jod+LowwalY4AQC
         loUOgG+NqSe+w06sIaAqK2KyLfmSS8LY6Bk87Zn1nSoHjHRako28ge5492iU2AAIYYwn
         YY3A==
X-Forwarded-Encrypted: i=1; AL+hErFb8EbSNQo9k397WtIHu9kYtQU6hCtfSslFwl0tvpDv76o45EmeWh/m7GMLK51kOePniDEzJ0YH+V9UUtoZEPU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9COXwg9mvjCpY1vdea35Y6lOY4IDS/iiRwA0zn7ODqQffHGj2F
	06p37XyPxXZm02dvU4J/iMihs1VbN9bcmcEDFH9lhuQ6OHyvYr4f1Fqg
X-Gm-Gg: AZFdTZd6EAIoqlDJKzQedfXse+K1akJEjlpzPIHJQrKmL2m4b9oMEnZXbeIerR4qrKN
	mDgzATKV/P+7jJRNtyhygH6VJvDoVfY5MKVzQJt8VD8N/1DpmpdLKm/onfVh3daqIGdddvbNbfh
	Y/rC1N8+CF1AVYw7d6r+YfdQx2KQHTqugqhZvhNE0LLtGNCi73BZ9LKrWwBajrn18H17NuUS017
	QF2Zdi96l9ok+2aPV6G3bvtDTUicq/Rh0fVfDG39lGN+d6hwDrUAWTWCJfbCrOO63rIvRdeCNtf
	hOnCZj1o5YImzWEJe3MMzS5ZFgTDolmac6g7I6+MZ9IJ/zEgD/36O5qlcDol1MjS21PP55xXBCX
	FF8pkSzKs/u5unqM5jBqN6Wwn6LMcsA2tHoy3qHjTH34pZdzbQWdkcecqJlFmxPzttLg38rwLHi
	lgIxtENOsyFPCXn4r2krk8KL+hVCBS2cAfiEiJIjiOrJ0CMltO2CO5tENGJhrsdsryhvp9IVMOn
	D5vvnBDdKt3B3Vl3pfgZFSn5xdUyeq3jIbsF5pVxjwzIsNwTRrljkaayyEuSq7kvL3AW5FLqkGg
	2aGfJ4UoMfB3/Bjq+ExWgHWdYFUq/hTJQEaU4Fcy9TtUH/H8sS6WmGUXD+hfacUNX0Rk0zE6eja
	lxwu/SluwoYH9DgNK1nHYZR9Xzcjn
X-Received: by 2002:a05:600c:828a:b0:4bc:2600:b6e6 with SMTP id 5b1f17b1804b1-4bc2600b8b9mr610705e9.31.1796912042990;
        Thu, 10 Dec 2026 06:14:02 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([223.123.15.109])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1ab0f803sm26137395e9.3.2026.12.10.06.13.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:14:02 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: maz@kernel.org,
	Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev
Cc: Haseeb Ashraf <haseeb.ashraf@siemens.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH 4/5] KVM: selftests: arm64: Test far away timer deadlines
Date: Thu, 10 Dec 2026 19:13:27 +0500
Message-ID: <23ef006479664dcf8634b52b89c45530eb6ed8bd.1796901286.git.haseeb.ashraf@siemens.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796901286.git.haseeb.ashraf@siemens.com>
References: <cover.1796901286.git.haseeb.ashraf@siemens.com>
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

From: Haseeb Ashraf <haseeb.ashraf@siemens.com>

Check that an enabled and unmasked timer stays unmet and signals
nothing when its deadline is UINT64_MAX, or 2^63 + 100 ms, 2^63 + 1 ms,
2^63 - 1 ms, 2^63 - 100 ms or 2^62 + 1 ms counts away from the
counter, for a counter at 0 and at 2^62, and that CVAL and CTL read
back as written, also after the vcpu was moved to another physical
CPU. The counter moves on between the read and the write of CVAL, so
the exact limits cannot be tested and the deadlines keep clear of them.

Also check that a vcpu that waits for an interrupt, with a far
deadline on one timer and a near one on the other, wakes up for the
near one, not before it and not for the far one. This is a functional
test; it does not prove that WFI blocked or that KVM did not rearm the
background timer early.

Some HW (AmpereOne AC04_CPU_14) inverts the timer condition for a
deadline that is 2^63 or more counts away: a guest that writes all
ones to disable a timer then gets an interrupt that never goes away.

Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
 .../kvm/arm64/arch_timer_edge_cases.c         | 99 +++++++++++++++++++
 1 file changed, 99 insertions(+)

diff --git a/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c b/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
index d46799ff91dc..6d216e73059c 100644
--- a/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
+++ b/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
@@ -587,6 +587,102 @@ static void test_timers_sanity_checks(enum arch_timer timer)
 	timers_sanity_checks(timer, true);
 }
 
+static void check_far_deadline(enum arch_timer timer, uint64_t cval)
+{
+	uint32_t ctl = timer_get_ctl(timer);
+
+	GUEST_ASSERT_EQ(timer_get_cval(timer), cval);
+	GUEST_ASSERT_EQ(ctl & (CTL_ENABLE | CTL_IMASK | CTL_ISTATUS), CTL_ENABLE);
+}
+
+/*
+ * A deadline 2^63 counts or more away must not be met, and must not
+ * signal anything, whatever the counter. Some HW (AmpereOne AC04_CPU_14)
+ * gets this wrong. Deadlines are relative to the counter, and on both
+ * sides of the limit.
+ */
+static void test_far_deadlines(enum arch_timer timer)
+{
+	uint64_t slack = msec_to_cycles(100);
+	uint64_t fine = msec_to_cycles(1);
+	uint64_t cnts[] = { 0, BIT_ULL(62) };
+	/*
+	 * Counts from the counter, read before CVAL is written: the counter moves
+	 * on in between, so the exact limits cannot be hit and the deadlines stay
+	 * clear of them. UINT64_MAX stands for an absolute deadline.
+	 */
+	uint64_t deltas[] = {
+		UINT64_MAX,
+		BIT_ULL(63) + slack,
+		BIT_ULL(63) + fine,
+		BIT_ULL(63) - fine,
+		BIT_ULL(63) - slack,
+		BIT_ULL(62) + fine,
+	};
+	uint64_t cval;
+	int i, j;
+
+	for (i = 0; i < ARRAY_SIZE(cnts); i++) {
+		for (j = 0; j < ARRAY_SIZE(deltas); j++) {
+			local_irq_disable();
+			reset_timer_state(timer, cnts[i]);
+
+			cval = deltas[j];
+			if (cval != UINT64_MAX)
+				cval += timer_get_cntct(timer);
+
+			set_cval_irq(timer, cval, CTL_ENABLE);
+			local_irq_enable();
+			isb();
+
+			check_far_deadline(timer, cval);
+			userspace_migrate_vcpu();
+			check_far_deadline(timer, cval);
+
+			/* An unmasked timer that fires early shows up as an IRQ */
+			sleep_poll(timer, TIMEOUT_NO_IRQ_US);
+			check_far_deadline(timer, cval);
+			assert_irqs_handled(0);
+
+			timer_set_ctl(timer, CTL_IMASK);
+		}
+	}
+}
+
+/*
+ * A vcpu that waits for an interrupt with a far deadline on one timer and a
+ * near one on the other must eventually receive the near interrupt, not the
+ * far one. This does not prove that the vCPU blocked or that its background
+ * timer was never rearmed early.
+ */
+static void test_far_deadline_wfi(enum arch_timer timer)
+{
+	enum arch_timer near_timer = timer == VIRTUAL ? PHYSICAL : VIRTUAL;
+	uint64_t delay = msec_to_cycles(30);
+	uint64_t start;
+
+	local_irq_disable();
+	atomic_set(&shared_data.handled, 0);
+	atomic_set(&shared_data.spurious, 0);
+
+	timer_set_cval(timer, UINT64_MAX);
+	timer_set_ctl(timer, CTL_ENABLE);
+
+	start = timer_get_cntct(near_timer);
+	timer_set_cval(near_timer, start + delay);
+	timer_set_ctl(near_timer, CTL_ENABLE);
+
+	wait_for_non_spurious_irq();
+
+	GUEST_ASSERT(timer_get_cntct(near_timer) - start >= delay);
+	assert_irqs_handled(1);
+	check_far_deadline(timer, UINT64_MAX);
+
+	timer_set_ctl(timer, CTL_IMASK);
+	timer_set_ctl(near_timer, CTL_IMASK);
+	local_irq_enable();
+}
+
 static void test_set_cnt_after_tval_max(enum arch_timer timer, irq_wait_method_t wm)
 {
 	local_irq_disable();
@@ -864,6 +960,9 @@ static void guest_code(enum arch_timer timer)
 		guest_run_iteration(timer);
 	}
 
+	test_far_deadlines(timer);
+	test_far_deadline_wfi(timer);
+
 	test_long_timer_delays(timer);
 	GUEST_DONE();
 }
-- 
2.43.0

