Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013377;
	b=FSWMapJdDT2hRD9CDKxLZV1uQtJu+2NOCU7Md1CdrBQfHI9BljFkIRY/2YKft/0KjA60
	 BHX+TpbATGG6Re4ZDz0IuEG3A5fdMvfgAMDoKlpUOt2p0LdUmoMaNdA3xEhoWISXZkuBx
	 sCg2EONF3dOEFqs+txZdtpLyAjQUhm33EXFRVIsG6cgvgKfr+ozU5Uba8V37NFZP2/Xqc
	 DCtME7U/j8E3EdBLqNPikfpLVcSDdRB37Sn1IJzpaqIzIVVPO/W1ajvI1MHL9J3c+fPao
	 C1LQZ3O+hdm0pyItRQ7Q5EfT1wGXc24SU/7D7M5XBUS93B/vQGwE6yn/kzXhHabAGFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=SEqnhhs5zx+EmZ/BX1fsf67GD1lc7fxpun3dc/Mp1ng=;
	b=M+fBlUCw3HxoxRmR94rwzxW6EgsrnCQtykF1T5GNO4Javse4z8JRVUtMutkYw+W8p4v4
	 cx75XbgY12bvujmnnIjsmsG+PqoizC6Ia891lfmpWFgAzzzE6fYqqED5hcQ8RYsU6tKjO
	 jwuixlVXDIGt/YT/2WWPit6nZkYhFnMuO3TKZepV+Yax2o8MXg9ME9FIeMo5ymb4Uzzsu
	 cOeNoMQ1Mzk7EKOeCh4v8BaOwzYqauwh8krqAM7JNe1030CQaVGtU9+5gpoNQmmtH81mW
	 NzCPCLgXm4MjlEMmwid6/nr6x4M7n2CQz/RpFvrcaMr8ca0JtWSaA6nQhtGUsZQwepg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=L97GW9C+;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E770E606B53A
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 18:22:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E770E606B53A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=L97GW9C+
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-57f046962e9so973017b6e.1
        for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 10:22:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013376; x=1797618176; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SEqnhhs5zx+EmZ/BX1fsf67GD1lc7fxpun3dc/Mp1ng=;
        b=L97GW9C+1YNeenVdbXTj8vDh19YUdsdmltFsIVYk9tHcbQvM6sIu5NAld5JYgjVNMk
         hp/x4Yy8+7kxpqYIeu9uKGDEHV+Jk7MIXWI/2cnAOFppFh+mstHMFe1UBupIWr4aay0E
         UudgzVd/epcKKn/Br5eYDzBEFf5asOyt7fJI/ssWUjvuDLMGOhe1cYmyNTArUyuRD4Tc
         hREerlt4g5SiwveRLcYY3U96nTU295dCZTB+r+Y68xiMeMxNQWlSfr1hUQpqRIBVarJW
         bz0Rir4lyGKlFLQ6hE5fdVav/NWWxPSENMiYZFCzs9FhbglAAd5gPXsYNfQydhYzHb/E
         zHlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013376; x=1797618176;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SEqnhhs5zx+EmZ/BX1fsf67GD1lc7fxpun3dc/Mp1ng=;
        b=NlTSn7N139SjVOx5BgotxEaZPIkSI9Q5dMUXA/FYZf5ni3z3SiMML/yJU7jXU20Cbg
         PdhwsmoTgY/EjmAhr3ayaxW5+OMwTpED75AMP9Zs6wJYBAekQC/YYks7fnW9MlvHm1Js
         ousz+Z22SLiWy+7qZ8Ps8yhdBXkSF1uhanYD9AiFEwblYFziu2BAkQ0sOK3bh8lDRW8I
         qOlug+c1u3rIQ9WOGeerTN7zOJZcexgCntjqhw+IIyu08WYCKvdpoRyUxvjgmMwFMfTa
         74ii6VxVsFo4UBBegZBqQ9Kw0bW5gf339gcJtIrQ3Zmrhm7YLdPM1Jfrevs1nhvk8BfA
         TMzQ==
X-Forwarded-Encrypted: i=1; AL+hErH57ZDqnEklyTJeo4f0Pva5T5UK36BU+1Q9c2SfjH8YYzCpycyJR1P8xEJUIJFPySIrdUSYsU/g1v6D88NTqBQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9b7b0dgS1/Kwbz6OutTAjdKuiYAKnogTUBQuISy6vEddWiS0pO
	BhH5Tip8a8qWRbE3caHIObbYPpUuGSrFm5XjFanKsIvYHahQB9ByxK8ky47r5Y0XW2wXaTNdUaK
	JiAL5kz3HJPx3jdRiwkvEb2s/TQ==
X-Received: from ilbea22-n2.prod.google.com ([2002:a05:6e02:4516:20b0:53c:2d10:3af1])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:159a:b0:55c:8ee:a9c4 with SMTP id 5614622812f47-57fc635577cmr3791845b6e.43.1797013375579;
 Fri, 11 Dec 2026 10:22:55 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:21 +0000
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
Message-ID: <20261211182238.2460233-15-coltonlewis@google.com>
Subject: [PATCH v11 14/31] KVM: arm64: Set up MDCR_EL2 to handle a Partitioned PMU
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

Configure MDCR_EL2 for a Partitioned PMU in kvm_arm_setup_mdcr_el2():
set HPME, HPMD, and HCCD (plus HLP on FEAT_PMUv3p5 so host counters
retain 64-bit overflow width), program HPMN to the guest's general
purpose counter count, and clear coarse-grained TPM and TPMCR traps when
FEAT_FGT is available. Protect MDCR_EL2 updates with local_daif_save()
so GICv3 pseudo-NMI PMU handlers toggling MDCR_EL2.HPME cannot race with
kvm_arm_setup_mdcr_el2().

Cache per-CPU FEAT_PMUv3p5 availability in kvm_init_host_debug_data()
(KVM_HOST_DATA_FLAG_HAS_PMUV3P5) instead of reading ID_AA64DFR0_EL1 on
every kvm_arm_setup_mdcr_el2() invocation, and publish per-CPU host PMU
enablement from armv8pmu_start(), armv8pmu_stop(), and armv8pmu_reset()
into KVM via kvm_pmu_host_start() and kvm_pmu_host_stop()
(KVM_HOST_DATA_FLAG_HOST_PMU_ENABLED), toggling MDCR_EL2.HPME directly
while a partitioned guest owns the PMU on that CPU.

Update kvm_nested_setup_mdcr_el2() for the two nested execution contexts:
- Nested guest context (is_nested_ctxt(vcpu), L2 at EL1/EL0):
  NV_MDCR_GUEST_INCLUDE already propagates L1's virtual TPM and TPMCR.
  When L1 sub-partitions its counters (vHPMN < nr_pmu_counters, so
  kvm_pmu_hyp_counter_mask(vcpu) is non-zero), physical MDCR_EL2.HPMN
  still equals nr_pmu_counters, so hardware alone cannot stop L2 from
  accessing L1's hypervisor counters (vHPMN..nr_pmu_counters-1) or
  reading nr_pmu_counters from PMCR_EL0.N. Force TPM and TPMCR so L0
  emulates 0..vHPMN-1 locally and forwards hypervisor counter traps to
  L1.
- Nested hypervisor context (else branch, L1): under VHE (E2H && TGE),
  is_hyp_ctxt(vcpu) covers both L1 vEL2 and L1's userspace (EL0 with
  HCR_EL2.TGE=1), and L1 can switch between them without exiting to L0
  (via kvm_hyp_handle_eret() or FEAT_NV3 on ERET, and natively on SVC).
  When L1's PMUSERENR_EL0 is 0, hardware traps EL0 PMU accesses directly
  to L1 vEL2, allowing TPM and TPMCR to stay clear for untrapped L1 vEL2
  access. When L1 enables EL0 access in PMUSERENR_EL0, propagate L1's
  virtual TPM/TPMCR (and set TPM/TPMCR if L1 sub-partitions counters) so
  L1's userspace cannot bypass L1's traps or vHPMN boundary.

Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 arch/arm/include/asm/arm_pmuv3.h  |  3 +
 arch/arm64/include/asm/kvm_host.h |  2 +
 arch/arm64/kvm/debug.c            | 54 +++++++++++++++++-
 arch/arm64/kvm/nested.c           | 57 +++++++++++++++----
 arch/arm64/kvm/pmu-direct.c       | 91 +++++++++++++++++++++++++++++++
 drivers/perf/arm_pmuv3.c          |  7 ++-
 include/kvm/arm_pmu.h             |  5 ++
 7 files changed, 203 insertions(+), 16 deletions(-)

diff --git a/arch/arm/include/asm/arm_pmuv3.h b/arch/arm/include/asm/arm_pmuv3.h
index 71cf03ab58cbb..46bdf452b1844 100644
--- a/arch/arm/include/asm/arm_pmuv3.h
+++ b/arch/arm/include/asm/arm_pmuv3.h
@@ -232,6 +232,9 @@ static inline u64 kvm_pmu_guest_counter_mask(void)
 	return 0;
 }
 
+static inline bool kvm_pmu_host_start(void) { return false; }
+static inline bool kvm_pmu_host_stop(void) { return false; }
+
 /* PMU Version in DFR Register */
 #define ARMV8_PMU_DFR_VER_NI        0
 #define ARMV8_PMU_DFR_VER_V3P1      0x4
diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
index 9e31b3436ae1a..ec5a29453223c 100644
--- a/arch/arm64/include/asm/kvm_host.h
+++ b/arch/arm64/include/asm/kvm_host.h
@@ -844,6 +844,8 @@ struct kvm_host_data {
 #define KVM_HOST_DATA_FLAG_VCPU_IN_HYP_CONTEXT		4
 #define KVM_HOST_DATA_FLAG_L1_VNCR_MAPPED		5
 #define KVM_HOST_DATA_FLAG_HAS_BRBE			6
+#define KVM_HOST_DATA_FLAG_HAS_PMUV3P5			7
+#define KVM_HOST_DATA_FLAG_HOST_PMU_ENABLED		8
 	unsigned long flags;
 
 	struct kvm_cpu_context host_ctxt;
diff --git a/arch/arm64/kvm/debug.c b/arch/arm64/kvm/debug.c
index f4d7b12045e8f..a4af5b9573a1d 100644
--- a/arch/arm64/kvm/debug.c
+++ b/arch/arm64/kvm/debug.c
@@ -11,6 +11,7 @@
 #include <linux/hw_breakpoint.h>
 
 #include <asm/arm_pmuv3.h>
+#include <asm/daifflags.h>
 #include <asm/debug-monitors.h>
 #include <asm/kvm_asm.h>
 #include <asm/kvm_arm.h>
@@ -37,7 +38,14 @@ static int cpu_has_spe(u64 dfr0)
  */
 static void kvm_arm_setup_mdcr_el2(struct kvm_vcpu *vcpu)
 {
-	preempt_disable();
+	bool mask_daif = has_vhe() && kvm_pmu_is_partitioned(vcpu->kvm);
+	bool bugged = false;
+	unsigned long daif = 0;
+
+	if (mask_daif)
+		daif = local_daif_save();
+	else
+		preempt_disable();
 
 	/*
 	 * This also clears MDCR_EL2_E2PB_MASK and MDCR_EL2_E2TB_MASK
@@ -52,6 +60,38 @@ static void kvm_arm_setup_mdcr_el2(struct kvm_vcpu *vcpu)
 				MDCR_EL2_TDRA |
 				MDCR_EL2_TDOSA);
 
+	if (kvm_pmu_is_partitioned(vcpu->kvm) &&
+	    cpumask_test_cpu(smp_processor_id(),
+			     vcpu->kvm->arch.supported_cpus)) {
+		u8 nr_host_cntr = *host_data_ptr(nr_event_counters);
+		u8 nr_guest_cntr = vcpu->kvm->arch.nr_pmu_counters;
+
+		if (nr_guest_cntr >= nr_host_cntr) {
+			bugged = true;
+		} else if (cpus_have_final_cap(ARM64_HAS_HPMN0) ||
+			   nr_guest_cntr > 0) {
+			vcpu->arch.mdcr_el2 |= MDCR_EL2_HPMD;
+			if (host_data_test_flag(HAS_PMUV3P5))
+				vcpu->arch.mdcr_el2 |= MDCR_EL2_HLP |
+						       MDCR_EL2_HCCD;
+			if (host_data_test_flag(HOST_PMU_ENABLED))
+				vcpu->arch.mdcr_el2 |= MDCR_EL2_HPME;
+
+			/*
+			 * Take out the coarse grain traps if we are using
+			 * fine grain traps and enforce counter access with
+			 * HPMN.
+			 */
+			vcpu->arch.mdcr_el2 &= ~MDCR_EL2_HPMN;
+			vcpu->arch.mdcr_el2 |= FIELD_PREP(MDCR_EL2_HPMN,
+							  nr_guest_cntr);
+
+			if (cpus_have_final_cap(ARM64_HAS_FGT))
+				vcpu->arch.mdcr_el2 &= ~(MDCR_EL2_TPM |
+							 MDCR_EL2_TPMCR);
+		}
+	}
+
 	/* Is the VM being debugged by userspace? */
 	if (vcpu->guest_debug)
 		/* Route all software debug exceptions to EL2 */
@@ -70,7 +110,12 @@ static void kvm_arm_setup_mdcr_el2(struct kvm_vcpu *vcpu)
 	if (has_vhe())
 		write_sysreg(vcpu->arch.mdcr_el2, mdcr_el2);
 
-	preempt_enable();
+	if (mask_daif)
+		local_daif_restore(daif);
+	else
+		preempt_enable();
+
+	KVM_BUG_ON(bugged, vcpu->kvm);
 }
 
 void kvm_init_host_debug_data(void)
@@ -79,9 +124,12 @@ void kvm_init_host_debug_data(void)
 	unsigned int pmuver = cpuid_feature_extract_unsigned_field(dfr0,
 								   ID_AA64DFR0_EL1_PMUVer_SHIFT);
 
-	if (pmuv3_implemented(pmuver))
+	if (pmuv3_implemented(pmuver)) {
 		*host_data_ptr(nr_event_counters) = FIELD_GET(ARMV8_PMU_PMCR_N,
 							      read_sysreg(pmcr_el0));
+		if (is_pmuv3p5(pmuver))
+			host_data_set_flag(HAS_PMUV3P5);
+	}
 
 	*host_data_ptr(debug_brps) = SYS_FIELD_GET(ID_AA64DFR0_EL1, BRPs, dfr0);
 	*host_data_ptr(debug_wrps) = SYS_FIELD_GET(ID_AA64DFR0_EL1, WRPs, dfr0);
diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
index 78d5b18dbd2d6..b8f6f5f619438 100644
--- a/arch/arm64/kvm/nested.c
+++ b/arch/arm64/kvm/nested.c
@@ -2264,16 +2264,51 @@ void kvm_nested_setup_mdcr_el2(struct kvm_vcpu *vcpu)
 {
 	u64 guest_mdcr = __vcpu_sys_reg(vcpu, MDCR_EL2);
 
-	if (is_nested_ctxt(vcpu))
+	if (is_nested_ctxt(vcpu)) {
 		vcpu->arch.mdcr_el2 |= (guest_mdcr & NV_MDCR_GUEST_INCLUDE);
-	/*
-	 * In yet another example where FEAT_NV2 is fscking broken, accesses
-	 * to MDSCR_EL1 are redirected to the VNCR despite having an effect
-	 * at EL2. Use a big hammer to apply sanity.
-	 *
-	 * Unless of course we have FEAT_FGT, in which case we can precisely
-	 * trap MDSCR_EL1.
-	 */
-	else if (!cpus_have_final_cap(ARM64_HAS_FGT))
-		vcpu->arch.mdcr_el2 |= MDCR_EL2_TDA;
+		/*
+		 * MDCR_EL2.HPMN does not nest in hardware. When L1
+		 * sub-partitions its counters (vHPMN < nr_pmu_counters),
+		 * physical MDCR_EL2.HPMN stays at nr_pmu_counters, so force
+		 * TPM and TPMCR to trap L2 accesses and emulate L1's virtual
+		 * HPMN boundary (handling 0..vHPMN-1 locally and forwarding
+		 * hypervisor counters vHPMN..nr_pmu_counters-1 to L1).
+		 */
+		if (kvm_pmu_is_partitioned(vcpu->kvm) &&
+		    kvm_pmu_hyp_counter_mask(vcpu))
+			vcpu->arch.mdcr_el2 |= MDCR_EL2_TPM | MDCR_EL2_TPMCR;
+	} else {
+		/*
+		 * In yet another example where FEAT_NV2 is fscking broken,
+		 * accesses to MDSCR_EL1 are redirected to the VNCR despite
+		 * having an effect at EL2. Use a big hammer to apply sanity.
+		 *
+		 * Unless of course we have FEAT_FGT, in which case we can
+		 * precisely trap MDSCR_EL1.
+		 */
+		if (!cpus_have_final_cap(ARM64_HAS_FGT))
+			vcpu->arch.mdcr_el2 |= MDCR_EL2_TDA;
+
+		/*
+		 * Under VHE (E2H && TGE), is_hyp_ctxt(vcpu) covers both L1
+		 * vEL2 and L1's userspace (EL0 with HCR_EL2.TGE=1), and L1 can
+		 * switch between them without exiting to L0 (via
+		 * kvm_hyp_handle_eret() or FEAT_NV3 on ERET, and natively on
+		 * SVC). When PMUSERENR_EL0 is 0, hardware traps EL0 PMU
+		 * accesses directly to L1 vEL2; once L1 enables EL0 access in
+		 * PMUSERENR_EL0, propagate L1's virtual TPM/TPMCR (and force
+		 * TPM/TPMCR if L1 sub-partitions counters) so L1's userspace
+		 * cannot bypass L1's traps (BEHAVE_FORWARD_IN_HOST_EL0) or
+		 * virtual HPMN boundary.
+		 */
+		if (kvm_pmu_is_partitioned(vcpu->kvm) &&
+		    (__vcpu_sys_reg(vcpu, PMUSERENR_EL0) &
+		     ARMV8_PMU_USERENR_MASK)) {
+			vcpu->arch.mdcr_el2 |= guest_mdcr &
+					       (MDCR_EL2_TPM | MDCR_EL2_TPMCR);
+			if (kvm_pmu_hyp_counter_mask(vcpu))
+				vcpu->arch.mdcr_el2 |= MDCR_EL2_TPM |
+						       MDCR_EL2_TPMCR;
+		}
+	}
 }
diff --git a/arch/arm64/kvm/pmu-direct.c b/arch/arm64/kvm/pmu-direct.c
index 2c747a750e2b8..6b4119c1b15cb 100644
--- a/arch/arm64/kvm/pmu-direct.c
+++ b/arch/arm64/kvm/pmu-direct.c
@@ -11,6 +11,7 @@
 #include <linux/perf/arm_pmuv3.h>
 
 #include <asm/arm_pmuv3.h>
+#include <asm/daifflags.h>
 #include <asm/kvm_emulate.h>
 #include <asm/virt.h>
 
@@ -363,3 +364,93 @@ u64 kvm_pmu_guest_counter_mask(void)
 {
 	return kvm_vcpu_pmu_guest_counter_mask(kvm_get_running_vcpu());
 }
+
+/**
+ * kvm_pmu_host_start() - Publish host PMU enablement and enable host counters
+ *
+ * On VHE hosts, record per-CPU host PMU enablement in kvm_host_data and enable
+ * host counters atomically under DAIF masking so GICv3 pseudo-NMIs cannot leave
+ * HOST_PMU_ENABLED out of sync with hardware. Toggle MDCR_EL2.HPME when a
+ * partitioned guest owns the PMU on this CPU, or PMCR_EL0.E otherwise.
+ *
+ * Return: True if handled by KVM, false if caller should update PMCR_EL0.E
+ */
+bool kvm_pmu_host_start(void)
+{
+	struct kvm_vcpu *vcpu;
+	unsigned long daif = 0;
+	bool nmi;
+
+	if (!has_vhe())
+		return false;
+
+	nmi = in_nmi();
+	if (!nmi)
+		daif = local_daif_save();
+
+	host_data_set_flag(HOST_PMU_ENABLED);
+
+	vcpu = kvm_get_running_vcpu();
+	if (vcpu && kvm_pmu_part_on_cpu(vcpu)) {
+		vcpu->arch.mdcr_el2 |= MDCR_EL2_HPME;
+		isb();
+		write_sysreg(vcpu->arch.mdcr_el2, mdcr_el2);
+		isb();
+	} else {
+		u64 pmcr = (read_pmcr() & ARMV8_PMU_PMCR_MASK) |
+			   ARMV8_PMU_PMCR_E;
+
+		isb();
+		write_pmcr(pmcr);
+		isb();
+	}
+
+	if (!nmi)
+		local_daif_restore(daif);
+	return true;
+}
+
+/**
+ * kvm_pmu_host_stop() - Clear host PMU enablement and disable host counters
+ *
+ * On VHE hosts, clear per-CPU host PMU enablement in kvm_host_data and disable
+ * host counters atomically under DAIF masking so GICv3 pseudo-NMIs cannot leave
+ * HOST_PMU_ENABLED out of sync with hardware. Clear MDCR_EL2.HPME when a
+ * partitioned guest owns the PMU on this CPU, or PMCR_EL0.E otherwise.
+ *
+ * Return: True if handled by KVM, false if caller should update PMCR_EL0.E
+ */
+bool kvm_pmu_host_stop(void)
+{
+	struct kvm_vcpu *vcpu;
+	unsigned long daif = 0;
+	bool nmi;
+
+	if (!has_vhe())
+		return false;
+
+	nmi = in_nmi();
+	if (!nmi)
+		daif = local_daif_save();
+
+	host_data_clear_flag(HOST_PMU_ENABLED);
+
+	vcpu = kvm_get_running_vcpu();
+	if (vcpu && kvm_pmu_part_on_cpu(vcpu)) {
+		vcpu->arch.mdcr_el2 &= ~MDCR_EL2_HPME;
+		isb();
+		write_sysreg(vcpu->arch.mdcr_el2, mdcr_el2);
+		isb();
+	} else {
+		u64 pmcr = (read_pmcr() & ARMV8_PMU_PMCR_MASK) &
+			   ~ARMV8_PMU_PMCR_E;
+
+		isb();
+		write_pmcr(pmcr);
+		isb();
+	}
+
+	if (!nmi)
+		local_daif_restore(daif);
+	return true;
+}
diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
index 1676f13cc7c38..ff86dcf48c1cc 100644
--- a/drivers/perf/arm_pmuv3.c
+++ b/drivers/perf/arm_pmuv3.c
@@ -878,7 +878,8 @@ static void armv8pmu_start(struct arm_pmu *cpu_pmu)
 		brbe_enable(cpu_pmu);
 
 	/* Enable all counters */
-	armv8pmu_pmcr_write(armv8pmu_pmcr_read() | ARMV8_PMU_PMCR_E);
+	if (!kvm_pmu_host_start())
+		armv8pmu_pmcr_write(armv8pmu_pmcr_read() | ARMV8_PMU_PMCR_E);
 }
 
 static void armv8pmu_stop(struct arm_pmu *cpu_pmu)
@@ -889,7 +890,8 @@ static void armv8pmu_stop(struct arm_pmu *cpu_pmu)
 		brbe_disable();
 
 	/* Disable all counters */
-	armv8pmu_pmcr_write(armv8pmu_pmcr_read() & ~ARMV8_PMU_PMCR_E);
+	if (!kvm_pmu_host_stop())
+		armv8pmu_pmcr_write(armv8pmu_pmcr_read() & ~ARMV8_PMU_PMCR_E);
 }
 
 static void read_branch_records(struct pmu_hw_events *cpuc,
@@ -1217,6 +1219,7 @@ static void armv8pmu_reset(void *info)
 	if (armv8pmu_has_long_event(cpu_pmu))
 		pmcr |= ARMV8_PMU_PMCR_LP;
 
+	kvm_pmu_host_stop();
 	armv8pmu_pmcr_write(pmcr);
 }
 
diff --git a/include/kvm/arm_pmu.h b/include/kvm/arm_pmu.h
index 3597accacaae3..3c70b7ab59bc2 100644
--- a/include/kvm/arm_pmu.h
+++ b/include/kvm/arm_pmu.h
@@ -104,6 +104,8 @@ u64 kvm_pmu_direct_reg_read(struct kvm_vcpu *vcpu, unsigned int reg);
 void kvm_pmu_direct_reg_write(struct kvm_vcpu *vcpu, unsigned int reg,
 			      u64 val, bool set);
 u64 kvm_pmu_guest_counter_mask(void);
+bool kvm_pmu_host_start(void);
+bool kvm_pmu_host_stop(void);
 /*
  * Updates the vcpu's view of the pmu events for this cpu.
  * Must be called before every vcpu run after disabling interrupts, to ensure
@@ -267,6 +269,9 @@ static inline u64 kvm_pmu_guest_counter_mask(void)
 	return 0;
 }
 
+static inline bool kvm_pmu_host_start(void) { return false; }
+static inline bool kvm_pmu_host_stop(void) { return false; }
+
 static inline bool has_kvm_pmu_partition_support(void)
 {
 	return false;
-- 
2.56.1.987.g2ec0ab4260-goog

