Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013373;
	b=QqlRI8e8HDKKK40mFSK9PVcE+tHLALTiMvtFZ8iNKXN9a+MPv0Ce8TaKeIOpKZz3+qSE
	 oYQNeIFhGki5/Rork9MCk+JjwFyqy/ZpQyZKyPa31ENlRxXWkUnUmvLsHwOjcRTqRIFpO
	 nsG2yZa6CPcDj/d98SiIdG6dtrP4pH/CYLE1P9vIux4/cuOIMjHZSqrminalrJheWHF7n
	 OmysAU1VR0QjhbE2YZWpqHXsOmm6yhOMEUMnvCYCTSTOJGRHoB0nDLqgSPWjrmvTUsD3U
	 RmWg9woZCsYNaqFVCHdLaL9Qy8nfUv/QUBPvd3bJO3yNyWcsOpMnaMy6LvRsztFW1NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ejgl9wZ0Pi4pTQQYIQUtH96aY4bADG045jRYdvWrw58=;
	b=mSv3JKbgkIhd63+4frtFVOhjizFbvmYX0bnAfOrwlQBltfAVtezTWT2twyOSOmWVDCcd
	 g8vOQS9fRBiZ0WBhFfbpfUeCS/7r6swPwmUDPpSnbr/7RzwY7kRbUXSeIIHLc6xrIoxGO
	 KA9VEC7jT8JPHPOudDDOpdu9gR0EmdfSWzOIh5ZvYub8CKV8f5Q5fLzRxVHWivdcRWa7V
	 ryo28yd4xON05U420uqIpD60CJUazHp2d4y820IZqMZVsoDlYPyHB3hDFk/n/X5JHP6Ym
	 fH8q0LlFu1Z6C/zv8jfyOpOVxgahKCyIYsbUTBS/a3TV1jDCZ4nB1Am9fdel114SLYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QOZgx46r;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B330660A2611
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 18:22:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B330660A2611
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QOZgx46r
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4fb73e868aaso1284688b6e.0
        for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 10:22:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013372; x=1797618172; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ejgl9wZ0Pi4pTQQYIQUtH96aY4bADG045jRYdvWrw58=;
        b=QOZgx46rceQY/4T3xdu1K8s8bYsBerHJ1OOssOIx6JwnIxrxJrAd9lYDHVFyC1TPfr
         IFXv1ryaemEnfNU8uzMDZk/MeiQPdOxNHnNUf1NlqEP+Tz3d0EFV5obkX9hw3QGCdZx9
         PBNdFNHuOExlglkDgRf88vQAKmMkFHKPx5BZ1kk6Uw+u/Qu9WfhkYsokqHf6VsIZHAHt
         Gt6SC9t8Ys/s+cy4JYUKnCWRuWHfRUMmsCjgP4Z0WCsVirETtiFU7lNaUiqhAhovaqeB
         C5gJnyUwCbv+XG0zm/z0QgO7WQy2f7ab+efDxbHZVfV199dkg2pGeDewyGVAlbrRI682
         8Fog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013372; x=1797618172;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ejgl9wZ0Pi4pTQQYIQUtH96aY4bADG045jRYdvWrw58=;
        b=nRySnfvIWHU6Acf67y9DV/xBLc2rY/QLuxwLQVx2EqAeoO+I/xuuBKi4NLjZp9AuAA
         0aZAEt2bfHr9+B8MeS2pp8fGexnxolocFVVapeReI0D4QIOhqJyhcmKygHHJrH9UrIe9
         CPOCrcli3j2M9yJ+39xB49rg7ALFUj3uM6xPkD60Y7F72zjPpvorrhQZ2qlRPvkNSrG2
         yJLJdkytMzyjx4zrZTNnbAAjyJwP9cQP6c9L+E+9CwAdQxq8FlG1sxYmwUX/qtONYHdj
         FZOxwJUvLf8XEQiMogb4JHKxbf/QrXL3gtZKwnMeHVb8AodWGM7vJES9PaHOaiZFVP+R
         p8rw==
X-Forwarded-Encrypted: i=1; AL+hErGYnw4/iuLZ+8WENUFq//uFlkZa7BHwPgZ4DJwDFzVRnJ1x+3a4Dyv7e27u5tEVpXDA/0gvrwdHZQpm4sMrMUg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8zY6JTmsxK7w6dyBaE/LlC0H6MCgMpflC9Z3tsb50B2FCH1TfK
	Vp5iWiqI+1o8xtllalPin2A+LX6FPdGEfq4RTgVvYA4x8YvsahBK05UM7a3fJ/QNAB0gfx4icKa
	Vt9cKHWd6QbzfcrvpFbkwmKW7Ig==
X-Received: from iong16.prod.google.com ([2002:a5d:8c90:0:b0:9b6:e72f:c47b])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:1583:b0:571:c073:74a1 with SMTP id 5614622812f47-57fc5e791b8mr3776390b6e.6.1797013371618;
 Fri, 11 Dec 2026 10:22:51 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:19 +0000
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
Message-ID: <20261211182238.2460233-13-coltonlewis@google.com>
Subject: [PATCH v11 12/31] KVM: arm64: Set up FGT for Partitioned PMU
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

In order to gain the best performance benefit from partitioning the
PMU, utilize fine grain traps (FEAT_FGT and FEAT_FGT2) to avoid
trapping common PMU register accesses by the guest to remove that
overhead.

Untrapped:
- PMCR_EL0
- PMUSERENR_EL0 (outside nested hypervisor context)
- PMSELR_EL0
- PMCCNTR_EL0
- PMCNTEN_EL0
- PMINTEN_EL1
- PMEVCNTRn_EL0

These are safe to untrap because writing MDCR_EL2.HPMN as this series
will do limits the effect of writes to any of these registers to the
partition of counters 0..HPMN-1. Reads from these registers will not
leak information from between guests as all these registers are
context swapped by a later patch in this series. Reads from these
registers also do not leak any information about the host's hardware
beyond what is promised by PMUv3.

Trapped:
- PMOVS_EL0
- PMEVTYPERn_EL0
- PMCCFILTR_EL0
- PMICNTR_EL0
- PMICFILTR_EL0
- PMCEIDn_EL0
- PMMIR_EL1
- PMUSERENR_EL0 (in nested hypervisor context: writes always, reads when
  guest MDCR_EL2.TPM is set)

PMOVS remains trapped so KVM can track overflow IRQs that will need to
be injected into the guest.

PMICNTR and PMICFILTR remain trapped because KVM is not handling them
yet.

PMEVTYPERn remains trapped so KVM can limit which events guests can
count, such as disallowing counting at EL2. PMCCFILTR and PMICFILTR
are special cases of the same.

PMCEIDn and PMMIR remain trapped because they can leak information
specific to the host hardware implementation.

Under nested virtualization, a VHE L1 hypervisor executes both vEL2 and
L1's userspace (EL0 with HCR_EL2.TGE=1) inside is_hyp_ctxt(vcpu) without
exiting to L0 across ERET and SVC transitions. Trap PMUSERENR_EL0 writes
via HDFGWTR_EL2 in is_hyp_ctxt() so L0 can recompute MDCR_EL2 traps
whenever L1 enables or disables EL0 PMU access, and trap PMUSERENR_EL0
reads via HDFGRTR_EL2 when guest MDCR_EL2.TPM is set so MRS PMUSERENR_EL0
from L1's userspace is forwarded to L1.

Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 arch/arm64/kvm/config.c | 58 ++++++++++++++++++++++++++++++++++++++---
 1 file changed, 55 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/kvm/config.c b/arch/arm64/kvm/config.c
index 6f668148ccc11..53b753e81de85 100644
--- a/arch/arm64/kvm/config.c
+++ b/arch/arm64/kvm/config.c
@@ -1893,12 +1893,64 @@ static void __compute_hfgwtr(struct kvm_vcpu *vcpu)
 		*vcpu_fgt(vcpu, HFGWTR_EL2) |= HFGWTR_EL2_TCR_EL1;
 }
 
+static void __compute_hdfgrtr(struct kvm_vcpu *vcpu)
+{
+	__compute_fgt(vcpu, HDFGRTR_EL2);
+
+	if (kvm_pmu_is_partitioned(vcpu->kvm)) {
+		u64 set = HDFGRTR_EL2_PMOVS |
+			  HDFGRTR_EL2_PMCCFILTR_EL0 |
+			  HDFGRTR_EL2_PMEVTYPERn_EL0 |
+			  HDFGRTR_EL2_PMCEIDn_EL0 |
+			  HDFGRTR_EL2_PMMIR_EL1;
+
+		if (is_hyp_ctxt(vcpu) &&
+		    (__vcpu_sys_reg(vcpu, MDCR_EL2) & MDCR_EL2_TPM))
+			set |= HDFGRTR_EL2_PMUSERENR_EL0;
+
+		*vcpu_fgt(vcpu, HDFGRTR_EL2) |= set;
+	}
+}
+
 static void __compute_hdfgwtr(struct kvm_vcpu *vcpu)
 {
 	__compute_fgt(vcpu, HDFGWTR_EL2);
 
 	if (is_hyp_ctxt(vcpu))
 		*vcpu_fgt(vcpu, HDFGWTR_EL2) |= HDFGWTR_EL2_MDSCR_EL1;
+
+	if (kvm_pmu_is_partitioned(vcpu->kvm)) {
+		u64 set = HDFGWTR_EL2_PMOVS |
+			  HDFGWTR_EL2_PMCCFILTR_EL0 |
+			  HDFGWTR_EL2_PMEVTYPERn_EL0;
+
+		if (is_hyp_ctxt(vcpu))
+			set |= HDFGWTR_EL2_PMUSERENR_EL0;
+
+		*vcpu_fgt(vcpu, HDFGWTR_EL2) |= set;
+	}
+}
+
+static void __compute_hdfgrtr2(struct kvm_vcpu *vcpu)
+{
+	__compute_fgt(vcpu, HDFGRTR2_EL2);
+
+	if (kvm_pmu_is_partitioned(vcpu->kvm)) {
+		*vcpu_fgt(vcpu, HDFGRTR2_EL2) &=
+			~(HDFGRTR2_EL2_nPMICFILTR_EL0 |
+			  HDFGRTR2_EL2_nPMICNTR_EL0);
+	}
+}
+
+static void __compute_hdfgwtr2(struct kvm_vcpu *vcpu)
+{
+	__compute_fgt(vcpu, HDFGWTR2_EL2);
+
+	if (kvm_pmu_is_partitioned(vcpu->kvm)) {
+		*vcpu_fgt(vcpu, HDFGWTR2_EL2) &=
+			~(HDFGWTR2_EL2_nPMICFILTR_EL0 |
+			  HDFGWTR2_EL2_nPMICNTR_EL0);
+	}
 }
 
 static void __compute_ich_hfgrtr(struct kvm_vcpu *vcpu)
@@ -1935,7 +1987,7 @@ void kvm_vcpu_load_fgt(struct kvm_vcpu *vcpu)
 	__compute_fgt(vcpu, HFGRTR_EL2);
 	__compute_hfgwtr(vcpu);
 	__compute_fgt(vcpu, HFGITR_EL2);
-	__compute_fgt(vcpu, HDFGRTR_EL2);
+	__compute_hdfgrtr(vcpu);
 	__compute_hdfgwtr(vcpu);
 	__compute_fgt(vcpu, HAFGRTR_EL2);
 
@@ -1943,8 +1995,8 @@ void kvm_vcpu_load_fgt(struct kvm_vcpu *vcpu)
 		__compute_fgt(vcpu, HFGRTR2_EL2);
 		__compute_fgt(vcpu, HFGWTR2_EL2);
 		__compute_fgt(vcpu, HFGITR2_EL2);
-		__compute_fgt(vcpu, HDFGRTR2_EL2);
-		__compute_fgt(vcpu, HDFGWTR2_EL2);
+		__compute_hdfgrtr2(vcpu);
+		__compute_hdfgwtr2(vcpu);
 	}
 
 	if (cpus_have_final_cap(ARM64_HAS_GICV5_CPUIF)) {
-- 
2.56.1.987.g2ec0ab4260-goog

