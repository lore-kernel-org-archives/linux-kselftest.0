Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013367;
	b=NZMegDPqFa8M2vD+3VVDKT4p4bLY8WIZEBDabbd+Q1qL6jMb6TYIV1AMn6zu+NeYe/xL
	 D/rzk6RAC0LHKmTIhNoZ9nHkoJkCwl6lF4ec3dll4Z/0Y35vZYmePHqz727YidokEiGbz
	 7TWYvvwAHLJEYcvIJqQ/0SxKH7hOHCyG8TxuB7V8jFX9cXXL1InSvdKAe0RnTX1SSy8k4
	 qQ+5VvxFX7hk8Jee8mqtaEqarRtqttPJ9iTdMknOtkaiK52MfvYIlpSaPEemr9KT7zFPc
	 4GBaa/T74Sww1GDnyYBasj3OARJyDpHtIDv22udYid+zpO7jIoNH+pjpDxk0duH9p1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ygY/oXU6OcGQESii4IKYIUaPmAWnJbL9VmMQz8BPumI=;
	b=HvISeNjiKf8aGoBj8RE619p2NRyu71QDmJ0v6r5NeIpg0VSRAtXTDuhCRJtBmZnaECea
	 Xme2ofVNoEuVfF1gbIK14zppFO/x1RUyLeSy98iKhmwUSy6SPA8pKlfz6q0Tp3uoB/rgQ
	 PmpaE4mldDchEa++8RJNaPf6+k8+o2EJ5DiJPonmy4YPSG74VNSVhnlfsleIZkcKZqWa7
	 AhlY2sbyRM8tzDCtbkMsy1EzGoHKiT07+uZeAHkfCfjISdoEI1ee1ivdyHW/eky5NPRTF
	 j/gK1zOO2laOd+Nsh1M0Fs8VPoNfZ9Or7nhHAMRs3KvX7ME0HY7BcHNWbGvujU9fdhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=E84qFM8i;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47AF060A380B
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 18:22:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47AF060A380B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=E84qFM8i
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4e778acdbc6so1320093b6e.3
        for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 10:22:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013366; x=1797618166; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ygY/oXU6OcGQESii4IKYIUaPmAWnJbL9VmMQz8BPumI=;
        b=E84qFM8ihdw8Uu0GGMsJcWbv6OLPN5fb00QusgtLOJnVZ3r9N7OTiPMR08mWQsi8Kq
         kjtJnGJwERsR31m4EnUuXyIDK/xdsXJ3h886ewRljfUcbbf9QsWvarrmFbLX0k+Q2tuf
         u0R5EyuFZ/am1w2OrrkwK4lqjVLmY27ZVnIp8GS75Ewfrnp2Q+oZIG8IP7KPXxhQu8F7
         FI5qNP5RI2admYL4Dg7x6SVaKSP3r6SAahuIsA20Pvc7cjXP2QTsm60phGLn9xmZ5MCU
         PM5ASPsxyihLtfgLvGs/pC7CZrzsXm97S55W7dpJ9iXcaoXVS3DAsu3Xa0B9f1iI8fko
         dc2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013366; x=1797618166;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ygY/oXU6OcGQESii4IKYIUaPmAWnJbL9VmMQz8BPumI=;
        b=pOlZwG6vUo47tZ+gl0F+0Y7RL0yEPP/3DaOJ3zo9lDxBGP4d132AY1gYXCZyfcqgd3
         o/8xi5QX2PvBoOkinraVFTc6JBbekY8sMw4wa0Z++gDU8h7badW7Mx5wFfvGckIBmadj
         hV96sKIlr6qxJxb6jEVWX9NNSlZek0aaAZAOJJEpwex3j7O8dCd4cJbeyNiUDPzuKaeP
         iD1Zc93u3N/5v1XTx290guKvr+n4AhGz3JWDXAXbiGY18TSBlwrQvrQApv6ZqPyL2cfn
         tcAcs70nqiLDeL+d1IT8BrS4aQLw3Y/CJxo5cP6oxX1+daH+tg1c6J/sejD5SwfdtJy3
         joEA==
X-Forwarded-Encrypted: i=1; AL+hErEI3K1wGmXItUZkypyMG8U0ixE509rdqXpLdR6POSUI9/t2LQH8pX2W0bRUdUkXvnn+yt7/LOviTE3ooJpllmI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+yr8sHB/Ez6u8e98rPzqHlmvgFKit2szw51FwxQ5rWRBVeWbFO
	Aa6OFfLsrCtwN4qDIztYWWH/tLCpuUjWgqVzL0y2VUXjqIgwTMdMkggovOfPVUbXzq6AUCqX7Im
	1nZzzbvKDjGRR3TEZXZ79Bw+FwQ==
X-Received: from iofz11-n1.prod.google.com ([2002:a05:6602:850b:10b0:9ca:bcca:dd8b])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:4f0d:b0:4d6:93c3:1af4 with SMTP id 5614622812f47-57fc62f65c9mr3538309b6e.63.1797013366026;
 Fri, 11 Dec 2026 10:22:46 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:13 +0000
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
Message-ID: <20261211182238.2460233-7-coltonlewis@google.com>
Subject: [PATCH v11 06/31] perf: arm_pmuv3: Generalize counter bitmasks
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

The OVSR bitmasks are valid for enable and interrupt registers as well as
overflow registers. Generalize the names.

Acked-by: Mark Rutland <mark.rutland@arm.com>
Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 drivers/perf/arm_pmuv3.c       |  4 ++--
 include/linux/perf/arm_pmuv3.h | 14 +++++++-------
 tools/include/perf/arm_pmuv3.h | 12 +++++++-----
 3 files changed, 16 insertions(+), 14 deletions(-)

diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
index fbd631ec71a65..4a6c1f3bcea1f 100644
--- a/drivers/perf/arm_pmuv3.c
+++ b/drivers/perf/arm_pmuv3.c
@@ -535,7 +535,7 @@ static void armv8pmu_pmcr_write(u64 val)
 
 static int armv8pmu_has_overflowed(u64 pmovsr)
 {
-	return !!(pmovsr & ARMV8_PMU_OVERFLOWED_MASK);
+	return !!(pmovsr & ARMV8_PMU_CNT_MASK_ALL);
 }
 
 static int armv8pmu_counter_has_overflowed(u64 pmnc, int idx)
@@ -771,7 +771,7 @@ static u64 armv8pmu_getreset_flags(void)
 	value = read_pmovsclr();
 
 	/* Write to clear flags */
-	value &= ARMV8_PMU_OVERFLOWED_MASK;
+	value &= ARMV8_PMU_CNT_MASK_ALL;
 	write_pmovsclr(value);
 
 	return value;
diff --git a/include/linux/perf/arm_pmuv3.h b/include/linux/perf/arm_pmuv3.h
index d698efba28a27..fd2a34b4a64d1 100644
--- a/include/linux/perf/arm_pmuv3.h
+++ b/include/linux/perf/arm_pmuv3.h
@@ -224,14 +224,14 @@
 				 ARMV8_PMU_PMCR_LC | ARMV8_PMU_PMCR_LP)
 
 /*
- * PMOVSR: counters overflow flag status reg
+ * Counter bitmask layouts for overflow, enable, and interrupts
  */
-#define ARMV8_PMU_OVSR_P		GENMASK(30, 0)
-#define ARMV8_PMU_OVSR_C		BIT(31)
-#define ARMV8_PMU_OVSR_F		BIT_ULL(32) /* arm64 only */
-/* Mask for writable bits is both P and C fields */
-#define ARMV8_PMU_OVERFLOWED_MASK	(ARMV8_PMU_OVSR_P | ARMV8_PMU_OVSR_C | \
-					ARMV8_PMU_OVSR_F)
+#define ARMV8_PMU_CNT_MASK_P		GENMASK(30, 0)
+#define ARMV8_PMU_CNT_MASK_C		BIT(31)
+#define ARMV8_PMU_CNT_MASK_F		BIT_ULL(32) /* arm64 only */
+#define ARMV8_PMU_CNT_MASK_ALL		(ARMV8_PMU_CNT_MASK_P | \
+					 ARMV8_PMU_CNT_MASK_C | \
+					 ARMV8_PMU_CNT_MASK_F)
 
 /*
  * PMXEVTYPER: Event selection reg
diff --git a/tools/include/perf/arm_pmuv3.h b/tools/include/perf/arm_pmuv3.h
index 1e397d55384ed..d045b0f3b93fe 100644
--- a/tools/include/perf/arm_pmuv3.h
+++ b/tools/include/perf/arm_pmuv3.h
@@ -226,12 +226,14 @@
 				 ARMV8_PMU_PMCR_LC | ARMV8_PMU_PMCR_LP)
 
 /*
- * PMOVSR: counters overflow flag status reg
+ * Counter bitmask layouts for overflow, enable, and interrupts
  */
-#define ARMV8_PMU_OVSR_P		GENMASK(30, 0)
-#define ARMV8_PMU_OVSR_C		BIT(31)
-/* Mask for writable bits is both P and C fields */
-#define ARMV8_PMU_OVERFLOWED_MASK	(ARMV8_PMU_OVSR_P | ARMV8_PMU_OVSR_C)
+#define ARMV8_PMU_CNT_MASK_P		GENMASK(30, 0)
+#define ARMV8_PMU_CNT_MASK_C		BIT(31)
+#define ARMV8_PMU_CNT_MASK_F		BIT_ULL(32) /* arm64 only */
+#define ARMV8_PMU_CNT_MASK_ALL		(ARMV8_PMU_CNT_MASK_P | \
+					 ARMV8_PMU_CNT_MASK_C | \
+					 ARMV8_PMU_CNT_MASK_F)
 
 /*
  * PMXEVTYPER: Event selection reg
-- 
2.56.1.987.g2ec0ab4260-goog

