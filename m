Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622066;
	b=rj7BGvnb7VeK3y4glP3zPwage6jZ2AjOvDV60JPDmaUMupKINGtXaMLyikBRBjhxRDhh
	 3BDdtC8EeU8AsY2KGxcy/+6qjsTewASpUCgrDs/av/jfozvWX6PBCOTRLdjdfdr+V9auh
	 eqI1jaG022moh2P1m+JJq0E6KhS1xw0hquXlNGa5Bwt2m90Axp1+pbQqeMXt+1sY9GuRc
	 4bObfSCa1XjYS2bnQbu0u111GyXvQ22PRq+xY8mmpx23W751zTO+n+lwEFDnHGvzV0er+
	 AQ8GY/B2V0F1EJOoGT0HFCTI7TOt+bRokELs6jM4vgBZi+tMqyn7EIRpQjJ8DHKe9cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bubXTICFrrHQFox4pPHzvBCwF7XbaAp6BCMy8OSRJk0=;
	b=OeOX257Lsu/tylk0wz7pJgUAgqsLrCEGElmtO+eGaLYOcsQ4vwuvxWLDt0nM1K//JmCD
	 OmNHgcTEc7R4GckJSTgfYymRm37uWHpoQzIh60Egca6oajhDJjVrKnNGIb6ER6iBrAOhh
	 JGrEgh9HcckOaFnZN4fzLJ9xUDzgSQBGuI9zSWbdy8e6KquLWfipi8P3vTsRbW1VaIL9D
	 qT8Jqd72vFy/yFe5xX6CRNIMlUPrpKekQ0ZSxMBljOEd9q6KK8nw3oTu5aCVfjG/RfqG2
	 AyKUSUW5uIKrQbOpGrNxbyZzbFEELO57Ip9NX/IYjgy9CI6eQ5KILYuZL6pdQSMDn8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t1bP5lFz;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBB0C606A683
	for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 09:14:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBB0C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t1bP5lFz
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so45826365e9.3
        for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 01:14:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622064; x=1799226864; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bubXTICFrrHQFox4pPHzvBCwF7XbaAp6BCMy8OSRJk0=;
        b=t1bP5lFzpa2tsSJO/ITm8OaYx4MBuTWj7spkmWwvW/bXTBRiDxa4vvIF9z2PiRjFCt
         f6eMgm1G/ea78RvOYSALsaFx/G1Jcz8HaTx1OZGRi7pk19v8rLceNbVRLSyWxg04qKAQ
         rjhzwMZ6zQrjST3JfR/bq1zgU+JSX1X2wXnGKOdcAno40j5aGsIK7NUJNEuXCOZQ2rAR
         RxNt7iewQX+gDpiovhlivzyaWE8cwEmUPzaRHl895X26Mj5PEoxxXBCknuNSEYU0Nrlb
         xypw3B3+BBzlMeFGQQ4o15FwbSlOT71bzxn/rcpejkoi3T0BX6LCyYjopeIWuoqlMK+V
         ZZlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622064; x=1799226864;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bubXTICFrrHQFox4pPHzvBCwF7XbaAp6BCMy8OSRJk0=;
        b=hSs8Axz6YBmDIVQ6Fa3jMi+spOtUFf4UNFFFj3ReP6MZWHvaKchRYxmTode65wjVON
         zaRWV2970rGdcOqbICbWS34aKDCPKc6udPEOztSnBlfct/r+kSAdNdYAAhPoJ9t88v3a
         g9XfK7i0AFgA07SoqsSpHdLTk8HsGxLcITAGT+7ZuoEExvQ8WgI275hvKBR27WOumzXT
         4KlZwUjs9adC45MHHYaftbVMCM+ldChh850+7KNQEUsOq+SvrZhUgvfTkNVdeB38Fm0n
         sGdK9Ts8L/GJcj/3K7zFq0VIma+69zadLXlLKWAdwKxRCq3/gnTzO96Uxa9gZeeRPvFn
         Ykvw==
X-Forwarded-Encrypted: i=1; AL+hErGupXJF5YgCFBpokeDo322Htn9mzPCgS988HbtMW7LdW3K0MayaSSZGFB0aBACtH9wpxcKuJpSDXngKw4qbQww=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYI2NGGOSkrEQaCeXKf9TCm7MSH3VfuWRJ2EYMxt0ga/16oWRp
	pYGS43MaSY1cpIWAK4WF57ZCvFDQOh4i1ZgOFFGGcNcAnmeSRF1h2US5
X-Gm-Gg: AZFdTZeGYXz2A0Bx1YjRve9zGg7Aoaaae2c+KlcKSIrLqa2byLnEmct/CzpvYRA5nLD
	HzOrwrKBLJcqL7Wxp87fmQ1wPETWf6WcX7mEYUZYGP1VOSRImNCpbqOY8ndM/YAhbgRPShnv71k
	DPfl/o1WgD2gc/LEmXocfzP9XyLfHorRSRy2g42E92F7a/BvvGCZvcrU8CyXFgUOC7PqxSzx7U8
	fs128Gz8/nKnG2UgcWjnGIOaXTKWx8ejt7wwMwASrghIKebSo3rLLeXW42OYjxcYLnb5x1TMsOx
	m1XYr8zrj48+XMpqp4SlW1ToqdaWXj0RfPtsvSexKJ+kakj57m92DWirCa+888SmorcxCfdch0G
	vLAzC+CcFiLHnOLYTUKaUKvDiZnKNs7cKlEHwaohVjg2HJ6AseXpvS+scnIumg3iIWky73IMm3N
	yTrzucg1+Pd8PX0iY4LRlFFNrFgBorqyq1A2n+nwszLUYEw0pPQYzZGK/5imHuX+CaQn39RI2N5
	u4dA0WS24UCAKyarcy8nwLVL3EfCJ1m+u7lnzzjPxI3yySAhmUuffOHfPsMLvqp72/Sp8YMbFy0
	Sx/5+/OhFCwWjIPHYazSvooGuSmT9ShekDwu6VpjavgrfWZdDwxoj28MxcSxUBnTT2Mr/uzxXwZ
	0df4+1JDU3qHu59E=
X-Received: by 2002:a05:600c:474c:b0:4bd:9564:39cc with SMTP id 5b1f17b1804b1-4bdcf8b197emr386911975e9.20.1798622063920;
        Wed, 30 Dec 2026 01:14:23 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.39.253])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bddfe1fc2fsm346351305e9.0.2026.12.30.01.14.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:14:22 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev
Cc: Haseeb Ashraf <haseeb.ashraf@siemens.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Quentin Perret <qperret@google.com>,
	Mark Rutland <mark.rutland@arm.com>,
	D Scott Phillips <scott@os.amperecomputing.com>,
	Zaid Alali <zaidal@os.amperecomputing.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Sean Christopherson <seanjc@google.com>,
	linux-doc@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v3 4/4] KVM: selftests: arm64: Test timer deadlines 2^63 counts ahead
Date: Wed, 30 Dec 2026 14:13:47 +0500
Message-ID: <20261230091347.346701-5-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230091347.346701-1-haseebashraf091@gmail.com>
References: <20261230091347.346701-1-haseebashraf091@gmail.com>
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

CVAL is compared with the counter as an unsigned 64-bit value, so a
deadline is not met before the counter reaches it, however far away it
is. AmpereOne erratum AC04_CPU_14 inverts the condition when CVAL is
2^63 or more counts ahead, so that, for example, an all-ones CVAL fires
at once.

Program enabled, unmasked timers just below and above 2^63 counts ahead
and at all ones, with the counter at 0 and at 2^55. Check that CVAL
reads back, that ISTATUS stays clear, and that no interrupt is taken
when the vCPU is migrated to another physical CPU and reloaded. The
condition is evaluated as soon as the timer is enabled, so the test
does not wait.

When the host supports NV, the selftest library runs the guest at EL2,
so this also covers the timers of a guest hypervisor.

Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
 .../kvm/arm64/arch_timer_edge_cases.c         | 58 +++++++++++++++++++
 1 file changed, 58 insertions(+)

diff --git a/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c b/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
index d46799f..0681e8d 100644
--- a/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
+++ b/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
@@ -605,6 +605,63 @@ static void test_set_cnt_after_tval_max(enum arch_timer timer, irq_wait_method_t
 	local_irq_enable();
 }
 
+/* Enable the timer with 'cval', which must not be met, and check it holds */
+static void check_cval_unmet(enum arch_timer timer, u64 cval)
+{
+	set_cval_irq(timer, cval, CTL_ENABLE);
+	isb();
+	GUEST_ASSERT_EQ(timer_get_cval(timer), cval);
+	GUEST_ASSERT(!(timer_get_ctl(timer) & CTL_ISTATUS));
+
+	/*
+	 * Exit and reload the timer on another physical CPU. A HW timer that
+	 * wrongly fired is injected on the way back, and taken as soon as IRQs
+	 * are unmasked.
+	 */
+	local_irq_enable();
+	userspace_migrate_vcpu();
+	isb();
+	assert_irqs_handled(0);
+	GUEST_ASSERT_EQ(timer_get_cval(timer), cval);
+	GUEST_ASSERT(!(timer_get_ctl(timer) & CTL_ISTATUS));
+	timer_set_ctl(timer, CTL_IMASK);
+}
+
+/*
+ * CVAL is compared with the counter as an unsigned 64-bit value, so a
+ * deadline is not met before the counter reaches it, however far away it
+ * is. Some HW (AmpereOne AC04_CPU_14) inverts the condition when CVAL is
+ * 2^63 or more counts ahead. That is visible as soon as the timer is
+ * enabled, so nothing needs to wait here.
+ */
+static void test_timers_far_ahead(enum arch_timer timer)
+{
+	u64 margin = msec_to_cycles(1000);
+	/* Valid counter values for any counter width */
+	u64 cnts[] = { 0, BIT_ULL(55) };
+	u64 cval;
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(cnts); i++) {
+		/* Just below 2^63 counts ahead */
+		local_irq_disable();
+		reset_timer_state(timer, cnts[i]);
+		cval = timer_get_cntct(timer) + BIT_ULL(63) - margin;
+		check_cval_unmet(timer, cval);
+
+		/* Just above */
+		local_irq_disable();
+		reset_timer_state(timer, cnts[i]);
+		cval = timer_get_cntct(timer) + BIT_ULL(63) + margin;
+		check_cval_unmet(timer, cval);
+
+		/* All ones */
+		local_irq_disable();
+		reset_timer_state(timer, cnts[i]);
+		check_cval_unmet(timer, UINT64_MAX);
+	}
+}
+
 /* Test timers set for: cval = now + TVAL_MAX + wait_ms / 2 */
 static void test_timers_above_tval_max(enum arch_timer timer)
 {
@@ -831,6 +888,7 @@ static void guest_run_iteration(enum arch_timer timer)
 	test_timers_sanity_checks(timer);
 
 	test_timers_past_counter_wrap(timer);
+	test_timers_far_ahead(timer);
 	test_timers_above_tval_max(timer);
 	test_timers_in_the_past(timer);
 
-- 
2.43.0

