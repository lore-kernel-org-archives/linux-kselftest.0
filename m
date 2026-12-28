Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441513;
	b=iez23ubzUH7wHGqggXeerCl2AYD9fc8bzJtMv7IOCOED1qBvSDzPpkCaDDCzIYFqVHcs
	 Q1roTNw/HyEoT22Tr3ynXAcwaX8bn0rHKF4N8OOJFgXRvCVqV9mPgMcxtooS2dUC3XJlE
	 nWodFv3sirJ7tz4wDSUrPlOvUrndgDcUIm1aVQ7KxGqYB2RXg92gooJjTVZ/RUAPIamEw
	 zqItKGIvNvfzsFUKWWbdpkU2U6B3XibVXiCE6ScysS1v7H1yTERq886Dxv2W6Q2UgCkdF
	 lHEnJhw+YUJRAOp0KqxNgqaDhld3MEJVnY+LkBitrO3GDv57gVo/ShhTjnHBmrY31fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0bCCGGNWcmkYqB97t+4boTP5l8hb0Fsk4WtlhzkM6tk=;
	b=agOCQmBosbSK65ip8/9HhaB0cav8wGKXwTnsX7owqS4UG43hnXf0egC/wo9RK35TxvA1
	 upJNdS84TOqUbdnARh54VXvFnVTawBQbStXaXPkRov/NlyjFQRVTVeR5IXQBofxB/63xS
	 ReXJ+5Agqbn9IbTz09yRWlKKRp2/JIAauW/5JPfzpA2zkX3+LeAQbtLs7X50gvf4GfzAA
	 pCb4TDHgHlMffcS64sdS0a9eOoaitDa+wkT9EWMcSGZdxJL7rysfPEkP2GYLPod1o7RcE
	 6XmnUD6rVgTM2csj1+3BIIWQRL7MaiKWfhSOte5T2qg4dLOqtGPxzaC3rxXF2HmUEpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hxXok7KZ;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5BB3606A684
	for <linux-kselftest@vger.kernel.org>; Mon, 28 Dec 2026 07:05:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5BB3606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hxXok7KZ
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so38672335e9.1
        for <linux-kselftest@vger.kernel.org>; Sun, 27 Dec 2026 23:05:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798441511; x=1799046311; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0bCCGGNWcmkYqB97t+4boTP5l8hb0Fsk4WtlhzkM6tk=;
        b=hxXok7KZwrOKkYjH5K8D9XsrWsbbSNvSQUv+a2lf1WIVQn/g0/wR4Er4XVuerUbLYu
         k+R3ddmhG7RU+tts6bhaEdh5Z0p2D8kRemOtKb7FuiaWh+CjHMK31Hhv+Vh/GjNITxPx
         AC/zdUdEUwQuC/eGkRi6TUj0Lcpzar8SSdcxA9dsTKyGBoyoMSYbG8rgajFfrgCN4hxl
         8wOfvyBmTTs7zatcMGNJrPEMh7vyAeVVz8ZJWBdPBhyy/FLO20ot2atsmOCycTX6LhnG
         aBVcR9ITkMeR1iYrn2dcf25nqq4z0pqWxYFMm3wY7aSOTbcNQpcQLSIGRXt7sZ8byL4i
         x5nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798441511; x=1799046311;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0bCCGGNWcmkYqB97t+4boTP5l8hb0Fsk4WtlhzkM6tk=;
        b=st3h7ylxbN8U8gfdOUMs+T5u3BN/zDDBzItmndwAjfCzI4ZOJZphbrZSBqIAn+NzuC
         3HWf6NXQZ9A6J0hy722aSSjXoUdQZFHXaXSpEoOHXlQD7oYSRK7ek45n7//AyPd2jAeO
         x/9ihMIODFI2wJF/TNh1EudHniAD9md8OGtPt2rS7XkfzCejhY7WRSu8qq5mlcJ2fyKp
         pjGyi5oneDoJQ1r2v2LgFO4hNQti18x6UJgLF0gaOLW6VHHu0l1POb3ZtBW0D4RHqgiV
         smQOZUuHdepsBaprmJjoeaAiEXeMiuicHGIHOE5Zfaut49a8C5DzQQbavGpdL1yEEBWQ
         v7rw==
X-Forwarded-Encrypted: i=1; AL+hErEOsTxXYnN7oZNn8C8AbL1X4DGDaf0MIM97u8fKsOoYaFlJdG5WyNm/ZNobhGrhgpiis5LA5FVkokqoV4Lxi0U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMsWXZQI51pab2ti9W77yRXL/r7zf46yogF8q6Eiai9tV3HLkF
	wpcUVur7ltvfjBmzu5CTR0QV52hUcbEN6qqj0Nwyti8ggsQ0m0ilr869
X-Gm-Gg: AZFdTZe4/t7KjKy0Trk44D+SvjgzS3r+bgBsEdC4KhPNAwrw03U4AlX3QlVJpLJ/7N9
	vk1QdhA7iCYZGfOTHGiMTB6X5Yf3JNo3oqNEv2xkHkA9phzC3bER64eWejSxBeu1uWLL3/xDVTo
	bBDbYnjWEPRY1DwJTViw7MELRzMcWup+NHDHwb5lOCHxENtPnuJJUDNAsaIyx6kqpeN1C7IDbDo
	dqwz2kebQlteHcwDBqZRKXLVWkjfhThdybkgecwQ7PUuwF21sHtoZGngqEeH21pUVADGOZp81a4
	eh2cQtHMB2aRXhcYOQGaKHr8JV2s+aavFk08cE7mKKPVnp4lvymsNNMV8LxznB5iLw+YV5YndVp
	tR6yQHZK7ajePlvs5lQ+XjSGx73GZyQfM/bH4WWuYj3DONVY3G2chUk/h4ODUNTW8AXFmAa+tWL
	YhuS8Q7iVrwdnVTVdN97CaG6g/xJHNciszX47c7k4yI9eq/dhQJ18S/W8if5On2mWKagEwe8aIr
	NUYaGrAHe/hpWjSf9oJ69Ex1VClB4cYUKHEimJJO79gdM2rFmW31vnVXh45d/+AQEQlwE4RT/s2
	ZW1tkJkMTRR+ky732h2Ca57SUEE8czdTCVmZfGm829DFgmcCThbQDqpFl09300tVVmn7cj2di1a
	tKfeN86GH8yqxbjQKi+NY/KiH0+exvaXtkxI=
X-Received: by 2002:a05:600c:354c:b0:4bb:60b1:4409 with SMTP id 5b1f17b1804b1-4bdcf8cf479mr330680975e9.19.1798441510986;
        Sun, 27 Dec 2026 23:05:10 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.54.245])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc9667de5sm354616215e9.3.2026.12.27.23.05.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:05:10 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: maz@kernel.org,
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
	linux-arm-kernel@lists.infradead.org,
	linux-doc@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v2 5/5] KVM: selftests: arm64: Test timer deadlines 2^63 counts ahead
Date: Mon, 28 Dec 2026 12:04:16 +0500
Message-ID: <cbf854461bd85937e08233dee065b9264fad9732.1798440271.git.haseeb.ashraf@siemens.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798440271.git.haseeb.ashraf@siemens.com>
References: <cover.1798440271.git.haseeb.ashraf@siemens.com>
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
and at all ones, with the counter at 0 and at DEF_CNT. Check that CVAL
reads back, that ISTATUS stays clear, and that no interrupt is taken
when the vCPU is migrated to another physical CPU and reloaded. The
condition is evaluated as soon as the timer is enabled, so the test
does not wait.

When the host supports NV, the selftest library runs the guest at EL2,
so this also covers the timers of a guest hypervisor.

Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
 .../kvm/arm64/arch_timer_edge_cases.c         | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c b/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
index d46799f..d55b94f 100644
--- a/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
+++ b/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
@@ -606,6 +606,53 @@ static void test_set_cnt_after_tval_max(enum arch_timer timer, irq_wait_method_t
 }
 
 /* Test timers set for: cval = now + TVAL_MAX + wait_ms / 2 */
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
+	u64 cnts[] = { 0, DEF_CNT };
+	int i, j;
+
+	for (i = 0; i < ARRAY_SIZE(cnts); i++) {
+		/* Counts ahead of the counter as read before writing CVAL */
+		u64 deltas[] = { BIT_ULL(63) - margin, BIT_ULL(63) + margin, 0 };
+
+		for (j = 0; j < ARRAY_SIZE(deltas); j++) {
+			u64 cval;
+
+			local_irq_disable();
+			reset_timer_state(timer, cnts[i]);
+			/* 0 stands for an all-ones CVAL */
+			cval = UINT64_MAX;
+			if (deltas[j])
+				cval = timer_get_cntct(timer) + deltas[j];
+			set_cval_irq(timer, cval, CTL_ENABLE);
+			isb();
+			GUEST_ASSERT_EQ(timer_get_cval(timer), cval);
+			GUEST_ASSERT(!(timer_get_ctl(timer) & CTL_ISTATUS));
+
+			/*
+			 * Exit and reload the timer on another physical CPU. A
+			 * HW timer that wrongly fired is injected on the way
+			 * back, and taken as soon as IRQs are unmasked.
+			 */
+			local_irq_enable();
+			userspace_migrate_vcpu();
+			isb();
+			assert_irqs_handled(0);
+			GUEST_ASSERT_EQ(timer_get_cval(timer), cval);
+			GUEST_ASSERT(!(timer_get_ctl(timer) & CTL_ISTATUS));
+			timer_set_ctl(timer, CTL_IMASK);
+		}
+	}
+}
+
 static void test_timers_above_tval_max(enum arch_timer timer)
 {
 	u64 cval;
@@ -831,6 +878,7 @@ static void guest_run_iteration(enum arch_timer timer)
 	test_timers_sanity_checks(timer);
 
 	test_timers_past_counter_wrap(timer);
+	test_timers_far_ahead(timer);
 	test_timers_above_tval_max(timer);
 	test_timers_in_the_past(timer);
 
-- 
2.43.0

