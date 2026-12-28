Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441505;
	b=EM/ZjEKxWP1oBnxFsemyUGUjQUJm+4vaDio12iKWOppYTSizHO01WO1s/xeqaSMSc2O9
	 NdcYuiNrb3+2S7m1OV3l49wQjq1AbHW6MZDksLAs4hncztANqGCan1xXJZYaezJCXSgEP
	 24yAONHXPiFPFDXFysvju7wL7ICUdLrjs4u3TZYEYS3a6Aw61mbaLRniShJKJaHc0k3bc
	 0lZ+kMJMUJ8akyPsbJnMtxGbsYygGn2qdUzkjRzFERpCJwti/SG+or5LH7OqtAf8NfR9X
	 bUHaY0Y3Eafpliy5P/fNwfoGNSUUfhYgoTItTYXGMPBjFS7Azx93f/EPGzywRcqE5Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zL/Dt64UWec2QvUtHMX4doykW1XIdcbglS6LaRPxW9Q=;
	b=ryscbMTLP+B7moOdFBymwJ94rHCYnvNJxhl7pXnHX/A4IqJ0KzYqnI2psAc2zWdxB2uc
	 fhxvgRxz9ujZ7jcAiwzDksTV4JRBVDa6aO8M0sW9YlLTI5r8LZ/EC0l6uTQaz8a1MyWQh
	 4bnjDGsHlkUrmtfa+dKwAQYWTP2mRw4mFF6B/6b5foGiFxpYvaJhN0NbG2zTHAHddxGRw
	 i8XuXi4/IoW2wUiK22pXP9NtrvHx4hB9rwH206I5c1mkoLND4ejd1ylPIIJwfpkHmPcJz
	 qO/kwXrCBGydlsZTi4eEYPTmsUDWg38tvtNz9/zO8AhQkbUMA3J3WPFOZGQXLEEHxUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XG+6LUgg;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 023A5606A683
	for <linux-kselftest@vger.kernel.org>; Mon, 28 Dec 2026 07:05:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 023A5606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XG+6LUgg
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so45868275e9.2
        for <linux-kselftest@vger.kernel.org>; Sun, 27 Dec 2026 23:05:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798441503; x=1799046303; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zL/Dt64UWec2QvUtHMX4doykW1XIdcbglS6LaRPxW9Q=;
        b=XG+6LUggIhk6jH5Lp5F0HN+RYlDsoVZgGL6JVlzkAF2bDr/eiNDbYdPNygaMzeqhsd
         47TjuKph4b5kvmp+OA/nTSY3ZNGXM0+/aVma+8M588lY+OTq7pfGUUN0euA53vQ3YZep
         NvlCWSlR5qC66qu0P+O+yKvWtkDrkzZDLwGlryLMtqbdntWYZlFK3qPc8KqXbUYVxakQ
         gaxAOhnvjZRInK6v/zTaX12lmcixvZqr9Lx2MeGwsBABo7zkvM5eYx4leOeaddHB7D1A
         rE9hlCtR2cluM/3PeDRKMv8IicxWlBf2Cysf+++NcB4r614yc9E7JzENOPaN7q42uFq9
         5Ltg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798441503; x=1799046303;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zL/Dt64UWec2QvUtHMX4doykW1XIdcbglS6LaRPxW9Q=;
        b=Beq6Me/cwfPipfBpStslQkhQIjep3FZ54h3729Ep9nC/ZCS68F0K8E4t1V4SrB66Lc
         gXx4EGlcxAVQBCH5NtW87X/Nm0IunNiEwxByGR94ZciUlfz2cXp9HhfxZoMEFXns4B1r
         Tuf3i6OhAJtA+pX3PBI5GUbmoAzBNXVlQcoePRzUiykElgPxBvjOfzHvJaPhbQcCL8aA
         sO4/8hRyzwOVca6AEOnmzShITvzb0TgiKXYX6Nn5xAdeRkrXidyJAkeKWDjdN4aA8Wx7
         qS+H6nTOr9sonHgva9ZYSt13AXSG2RpDw0t2enh8V+nLC4NE4q19ULBOEKcMjgcKNden
         w6lQ==
X-Forwarded-Encrypted: i=1; AL+hErG+qpkSAftsuafl42wQby3OrEaPMa7uOicZS7k4X7z7cfnl2QNL3P9vEdXJ90PuDj5USMa86vQs3ELFJCyY8jI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfZuAYkE51isUH8qCVtteNS9cIwl8ZwaprjCDRdsEPrtzI8iJ2
	h1KBJW8JXRYoL6k+uTM78ryMHzfqQIBizaK/ZfcUw4AR7oYAUZlNFEbP
X-Gm-Gg: AZFdTZd4ueeJVIt+T6LcVnToJCovw6cM4V0ZKzjFLuqQ5GCbDG7kXyFDOEBC/EIT7bV
	xc4Fnk6L9WKYTxtqNbvcGlwpjnQA9l+8P5ll737x7Gfmw3gmaRPA399ZoNGWzZyMZlwTrZd+EG0
	CFwG+fahayh2xzO/MRmnbWhzBw7OywjuCLI4K6LDMuYxQ02FiuGXgp3CeF/QwwKB+uMvd0od36W
	TnKheulLUh8QdjbcA2n28AYn5MgIZSFaYaKiTXML5j7RhKWoYWiQXcSNsKIuySVQ6WqJJLgcPpv
	2KblYX9aNQ1H1r4bRrsQEK0qfUVbhnHckHg4XUvX/wmcER4ZX8QBapBLCwfuQ3nbOaFVOKRjndU
	OUpAjauRQsM775RZkDUbKWlZHAVz6BcyxtObUFze3edKrw0rIM4Pt8youSBP8GXuwVqda+4sfTr
	33wJgCeFpCqrC1JlbnAYSOex7bUszYKHfD9Qr00KFmUPpwxcHusT7mFtF9g5HTrNnw3CCFLZWk2
	7aSmF37MfcTuQ2GNF8rxa4cAJB1IiRJRe+5mcM7uZmc9pEADyCmi5aEfYgFdXJYQYOroYmWiPgw
	/otE6yTgFT/m58dUGdN811XJQpPKH9PoJVN0fKDUnHDBDHDqcZemxPBXMq6Wn2rYBIKnjMchzC4
	o3XD3qV50lW7rbA==
X-Received: by 2002:a05:600c:83c4:b0:4bd:cf7e:566e with SMTP id 5b1f17b1804b1-4bdcf8c03e3mr287285085e9.15.1798441503115;
        Sun, 27 Dec 2026 23:05:03 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.54.245])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc9667de5sm354616215e9.3.2026.12.27.23.04.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:05:02 -0800 (PST)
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
Subject: [PATCH v2 4/5] KVM: arm64: timer: Add KUnit tests for timer helpers
Date: Mon, 28 Dec 2026 12:04:15 +0500
Message-ID: <01d16e7f43f0c775ef51b5ef1a318d7f8812b858.1798440271.git.haseeb.ashraf@siemens.com>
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

Test the boundaries of the two helpers that far away deadlines rely on:
kvm_counter_cycles_to_ns() on both sides of the cyc2ns() overflow, when
it saturates and when a cycle is shorter than a nanosecond, and
timer_hw_cval() for expired deadlines and for deadlines just below, at
and far beyond 2^63 counts ahead.

Require KUNIT=y: arm64 KVM, and so arch_timer.o, is built into vmlinux,
and a bool depending on KUNIT alone could be set with KUNIT=m.

Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
 arch/arm64/kvm/Kconfig      | 12 +++++++
 arch/arm64/kvm/arch_timer.c | 68 +++++++++++++++++++++++++++++++++++++
 2 files changed, 80 insertions(+)

diff --git a/arch/arm64/kvm/Kconfig b/arch/arm64/kvm/Kconfig
index cecea08..85ef29f 100644
--- a/arch/arm64/kvm/Kconfig
+++ b/arch/arm64/kvm/Kconfig
@@ -57,6 +57,18 @@ config PTDUMP_STAGE2_DEBUGFS
 
 	  If in doubt, say N.
 
+config KVM_ARM_TIMER_KUNIT_TEST
+	bool "KUnit tests for KVM arm64 timers" if !KUNIT_ALL_TESTS
+	depends on KUNIT=y
+	default KUNIT_ALL_TESTS
+	help
+	  Test conversion of guest timer cycle deltas to nanoseconds, including
+	  overflow boundaries and saturation, and the hardware CVAL translation
+	  for AmpereOne erratum AC04_CPU_14.
+
+	  This is intended for developers testing KVM timer changes.
+	  If unsure, say N.
+
 config NVHE_EL2_DEBUG
 	bool "Debug mode for non-VHE EL2 object"
 	default n
diff --git a/arch/arm64/kvm/arch_timer.c b/arch/arm64/kvm/arch_timer.c
index 315d112..6c20ce2 100644
--- a/arch/arm64/kvm/arch_timer.c
+++ b/arch/arm64/kvm/arch_timer.c
@@ -21,6 +21,10 @@
 #include <kvm/arm_vgic.h>
 #include <kvm/arm_arch_timer.h>
 
+#if IS_ENABLED(CONFIG_KVM_ARM_TIMER_KUNIT_TEST)
+#include <kunit/test.h>
+#endif
+
 #include "trace.h"
 
 static struct timecounter *timecounter;
@@ -1836,3 +1840,67 @@ int kvm_vm_ioctl_set_counter_offset(struct kvm *kvm,
 
 	return ret;
 }
+
+#if IS_ENABLED(CONFIG_KVM_ARM_TIMER_KUNIT_TEST)
+static void kvm_timer_cycles_to_ns_test(struct kunit *test)
+{
+	/* 2 ns per cycle */
+	struct cyclecounter cc = { .mult = BIT(31), .shift = 30 };
+	struct timecounter tc = { .cc = &cc, .mask = BIT_ULL(30) - 1 };
+	struct arch_timer_context ctx = {};
+	u64 max = div_u64(U64_MAX - tc.mask, cc.mult);
+
+	/* cyc2ns() up to its overflow point, the wide multiplication after it */
+	KUNIT_EXPECT_EQ(test, kvm_counter_cycles_to_ns(&ctx, 1, &tc, max), 2ULL);
+	KUNIT_EXPECT_EQ(test, kvm_counter_cycles_to_ns(&ctx, max, &tc, max), max * 2);
+	KUNIT_EXPECT_EQ(test, kvm_counter_cycles_to_ns(&ctx, max + 1, &tc, max),
+			(max + 1) * 2);
+	/* Saturated, so that it can be added to the current time */
+	KUNIT_EXPECT_EQ(test, kvm_counter_cycles_to_ns(&ctx, U64_MAX, &tc, max),
+			(u64)KTIME_MAX / 2);
+
+	/* 1/8 ns per cycle: an unexpired timer is never 0 ns away */
+	cc.mult = 1;
+	cc.shift = 3;
+	tc.mask = 7;
+	ctx.ns_frac = 0;
+	KUNIT_EXPECT_EQ(test, kvm_counter_cycles_to_ns(&ctx, 1, &tc, U64_MAX), 1ULL);
+}
+
+static void kvm_timer_hw_cval_test(struct kunit *test)
+{
+	static const struct {
+		u64 cval, now, hw;
+	} cases[] = {
+		/* Expired: the counter */
+		{ 100, 100, 100 },
+		{ 0, BIT_ULL(63), BIT_ULL(63) },
+		/* Less than 2^63 counts ahead: the guest's CVAL */
+		{ 101, 100, 101 },
+		{ 100 + BIT_ULL(63) - 1, 100, 100 + BIT_ULL(63) - 1 },
+		{ U64_MAX, U64_MAX - 1, U64_MAX },
+		/* 2^63 or more counts ahead: counter + 2^63 - 1 */
+		{ 100 + BIT_ULL(63), 100, 100 + BIT_ULL(63) - 1 },
+		{ U64_MAX, 0, BIT_ULL(63) - 1 },
+	};
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(cases); i++)
+		KUNIT_EXPECT_EQ_MSG(test, timer_hw_cval(cases[i].cval, cases[i].now),
+				    cases[i].hw, "cval %#llx now %#llx",
+				    cases[i].cval, cases[i].now);
+}
+
+static struct kunit_case kvm_timer_test_cases[] = {
+	KUNIT_CASE(kvm_timer_cycles_to_ns_test),
+	KUNIT_CASE(kvm_timer_hw_cval_test),
+	{}
+};
+
+static struct kunit_suite kvm_timer_test_suite = {
+	.name = "kvm-arm64-timer",
+	.test_cases = kvm_timer_test_cases,
+};
+
+kunit_test_suite(kvm_timer_test_suite);
+#endif /* CONFIG_KVM_ARM_TIMER_KUNIT_TEST */
-- 
2.43.0

