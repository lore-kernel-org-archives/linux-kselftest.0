Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912050;
	b=tGreACFaf5Epk3SFzoG/giu+DRjj1TA6Wpp/XK6JI2DQu4NS+HPHia6oUczj304AfBAo
	 XJqBeHex+mWmS7jo+FsKN7C/Z19lbeSPpjsHcPtv1N/MXXwLPoZ45lbkU7NtASpTdWW8I
	 j9X4lYw+Ai+S+VLDE9dhsUBj63un/Y0p1lzXM1UAgEaGZlGFnLXsaXO3KAollb1yhOQzx
	 QFXoHMCK3UMbedO/Qsmnl+Nj7jV1Iss1kwIyn6PILuIpwoP+5sXCWKYyIvbf2KOV787Us
	 4R/mNaTCgh9WbaViTUhrAwul41LccjHIl4qNbGldVKMsfgq3nepMlvbkvQE/phUl0Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wmpoay+hHfLMFqsqOMdozADT803ZbLPk4xxpEatqilw=;
	b=29O15jri8jTULthdBcAiSNC8Xf/bVvG3tTwUl9M5ztpvkO/k9Es90mR6vBsmu7f6N5Mv
	 YVaC9xkwT0piQU2zyePRIH+g+Bli34TP4lEgVmXBboOunl/x542GRfrVdDZHL+0I3450S
	 ZESIKXkPsk4McUZZwBCZuhl+UaMujeFtxFTuqyOMTOG3btttY3oLsns/xttsWItCYL6B3
	 USTMjpUz0l0ccAcpqU6XwhDdfatfCUgFAE3B9kcbjiHXHTuJK6wiDT5FNDuGTNC89jFFA
	 +P5DbQ2kkUPjmy+srarQI5b8L5jeTTSPdhjyEENzb/5vn0ruraeXPl61jJ4o13QcAYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="diL6/xnJ";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BD55606A325
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 14:14:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BD55606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=diL6/xnJ
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc22955e6cso4058335e9.0
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 06:14:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912048; x=1797516848; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wmpoay+hHfLMFqsqOMdozADT803ZbLPk4xxpEatqilw=;
        b=diL6/xnJq1orrFGeVs1YAhewO0GM9PGFA4zL0bahVdycIE3o0FpfGD8iiJCrmYEboK
         o76LlaIpViAveFFtmublqMva8EZAHTnGsMQyG+X4TqrClnWsnl/VQq+jCohJpIPWCoHn
         LBU+Exmr6byYiFgLjCJlhdXoC9YqmnUaznrMsamBHej2T7BL8KfZj5Wz08+9lJcUbsFd
         smSpo3TdQ+KZU3lmHhyPd7gSbJFrRFU7YTf+bp6xgEV4gWxlbjj9r0UkIY+GPTOEeUvy
         aYerOq3LOlhIKM2Q7LiRY4wLtECaAW49rrtiB7Iwlt5dlVQAjHw4RJ0pPPAMfK2dTn79
         G4nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912048; x=1797516848;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wmpoay+hHfLMFqsqOMdozADT803ZbLPk4xxpEatqilw=;
        b=wGmJ+1dNFbGz+t8EEsQ1xly2SRtpG48KwhugDiPI4MlrmYIxt1Dz9jsrVYyNmmo3An
         3JaXwAyzQPGLdblPVX0klZv+l/Mk6pl6oUdx8VJ25LCYebPU5UEFksGw5iOAOi7Q1jyH
         iAUEXMySQX0BdPxOgSojxtMGoZ50fL1d3LYDUid3rGriwqFNjH0i0tnMdlHUgY7OjD5O
         e+Wz9ZNHjwyT2dpiKhjb0Encr3dM56RSHHYryIB4sj2dvBXTGC4dF7TMBurc7+2fHsfx
         szToTapMIJE4aQ6pzrReJWav8o1iMOoCTLSoVPHTFiiUVgDzKnSJI4VwQZox4RpS1T4L
         X3dw==
X-Forwarded-Encrypted: i=1; AL+hErFfKGDG8kvXZHZvYsTcm6Ar9f4wyUIOWhif/oNRZnhm7NWKTifMryZaI7e/tomVxjaFsgm09NupUJu70Iguk4o=@vger.kernel.org
X-Gm-Message-State: APuU4Z8K/qo/O7CXlOVEBBPt+xLH583tT2QY5H/XHtoYtzXafxBEqVwb
	JdLi9+U4ukFhckqU/DMn57SX7zc5pICE6VO/tWTib/5nb6JPccil/q5p
X-Gm-Gg: AZFdTZcKMC0BtELRDoLO3VxwZDcFP2tFLPG6nFiyj9yIbz3DMNc84WCBfFR+r2lI3by
	r+6zMWpd6+b31CrmSkOxCBhudRaNqE/65Fuw/LA1aHCk3iQ+XIDdxyZT/QwFJ3kw2P5GyNfIlGA
	iIzRgAcUtwgPKru0tP1zqy2bs7WLiV36mt8nomhetosN9QSden7uBI+DsRCRC9ReQhzAP6DdLXF
	/CMkhmazcOrSZyssXQdW9Ln6b9QZmRPjr48gDtfTg4PYLcWN3NEGXnRdTifZTN2BK8nkXYL2kI4
	1nRxvBND4f9iJYPFR0j8qljtnfdG02RKxcXara6YjbrGhmyfaolZNfZ0oLRH96YuzPeYgZul0Rf
	djybKeIahWby7ntGEOlcp+r6i4gqtRi14zmaDhjONiLQoGUpJ7hqQOyeo4bfBKbOoXtvXE9Rz05
	KuKRyBVXHHu3oLnFJZPu4MkN6hqo9RiAc+LoSJCn6y82T40HgfBfjAo3+2FrMSTCOyMT2jz5HPW
	LfCz8ALoSlKLeFLuLQ9lYD2NCBUD+r6J/T8Kr0K2LIiFaWjD6NzjZdl7PCfOghKN+Yif2XrMjGS
	taqVj1l4yTNgmUPsnlfWAGv+4282AoyAPyj/WRF3gjZngEjnGTIt82MOy+M7IuJcr061igFnBFI
	yXBmA0z4+f7esegQTxNi57OufS2/lmA==
X-Received: by 2002:a05:600c:4e8a:b0:4a2:133:45e1 with SMTP id 5b1f17b1804b1-4bc0ed48385mr115817015e9.24.1796912048384;
        Thu, 10 Dec 2026 06:14:08 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([223.123.15.109])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1ab0f803sm26137395e9.3.2026.12.10.06.14.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:14:07 -0800 (PST)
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
Subject: [PATCH 5/5] KVM: selftests: arm64: Test the nested vtimer offset and an L2 timer
Date: Thu, 10 Dec 2026 19:13:28 +0500
Message-ID: <d876936c775d5a3f5f08427c174964212e72bb7e.1796901286.git.haseeb.ashraf@siemens.com>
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

The virtual timer of a guest hypervisor's guest is emulated by KVM
while the guest hypervisor runs, and the guest hypervisor changes the
counter of its guest through CNTVOFF_EL2: NV2 turns that into a memory
access that KVM does not see. Check what the guest hypervisor reads
back through the EL02 registers, which needs ECV to trap them:

 - A deadline UINT64_MAX counts away, or a minute ahead, is not met,
   and CVAL reads back as written.
 - Moving the counter past the deadline and back is seen by the next
   read of CTL, without CVAL and CTL being touched.

With a vGICv3, also enter an L2 guest with a non-zero virtual offset.
Check the counter, all-ones CVAL readback and status, and that a normal
deadline delivers the virtual timer interrupt no earlier than its
deadline. Skip this part if a vGICv3 is unavailable.

Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
 tools/testing/selftests/kvm/arm64/hello_el2.c | 160 +++++++++++++++++-
 1 file changed, 159 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/kvm/arm64/hello_el2.c b/tools/testing/selftests/kvm/arm64/hello_el2.c
index 3bd3596f5fb1..793cc3065cfa 100644
--- a/tools/testing/selftests/kvm/arm64/hello_el2.c
+++ b/tools/testing/selftests/kvm/arm64/hello_el2.c
@@ -8,9 +8,130 @@
 #include "processor.h"
 #include "test_util.h"
 #include "ucall.h"
+#include "arch_timer.h"
+#include "gic.h"
+#include "gic_v3.h"
 
 #include <asm/sysreg.h>
 
+static bool has_vgic;
+static u32 l2_vtimer_irq;
+static u32 l2_timer_irqs;
+static u64 l2_irq_time;
+
+static void l2_irq_handler(struct ex_regs *regs)
+{
+	u32 intid = gic_get_and_ack_irq();
+
+	GUEST_ASSERT_EQ(intid, l2_vtimer_irq);
+	WRITE_ONCE(l2_irq_time, timer_get_cntct(VIRTUAL));
+	timer_set_ctl(VIRTUAL, CTL_IMASK);
+	WRITE_ONCE(l2_timer_irqs, READ_ONCE(l2_timer_irqs) + 1);
+	gic_set_eoi(intid);
+}
+
+static void guest_l2_code(void)
+{
+	u64 margin = msec_to_cycles(1000);
+	u64 before, counter, after, deadline;
+
+	GUEST_ASSERT_EQ(get_current_el(), 1);
+	gic_init(GIC_V3, 1);
+	gic_irq_enable(l2_vtimer_irq);
+	local_irq_enable();
+
+	before = timer_get_cntct(PHYSICAL);
+	counter = timer_get_cntct(VIRTUAL);
+	after = timer_get_cntct(PHYSICAL);
+	GUEST_ASSERT(before <= UINT64_MAX - margin);
+	GUEST_ASSERT(after <= UINT64_MAX - margin);
+	GUEST_ASSERT(counter >= before + margin);
+	GUEST_ASSERT(counter <= after + margin);
+	GUEST_ASSERT(counter < UINT64_MAX - msec_to_cycles(3000));
+
+	timer_set_cval(VIRTUAL, UINT64_MAX);
+	timer_set_ctl(VIRTUAL, CTL_ENABLE);
+	GUEST_ASSERT_EQ(timer_get_cval(VIRTUAL), UINT64_MAX);
+	GUEST_ASSERT_EQ(timer_get_ctl(VIRTUAL) & CTL_ISTATUS, 0);
+	deadline = timer_get_cntct(VIRTUAL) + msec_to_cycles(100);
+	while (timer_get_cntct(VIRTUAL) < deadline)
+		cpu_relax();
+	GUEST_ASSERT_EQ(READ_ONCE(l2_timer_irqs), 0);
+	GUEST_ASSERT_EQ(timer_get_ctl(VIRTUAL) & CTL_ISTATUS, 0);
+
+	deadline = timer_get_cntct(VIRTUAL) + msec_to_cycles(50);
+	timer_set_cval(VIRTUAL, deadline);
+	while (!READ_ONCE(l2_timer_irqs) &&
+	       timer_get_cntct(VIRTUAL) < deadline + msec_to_cycles(1000))
+		cpu_relax();
+	GUEST_ASSERT_EQ(READ_ONCE(l2_timer_irqs), 1);
+	GUEST_ASSERT(READ_ONCE(l2_irq_time) >= deadline);
+
+	GUEST_DONE();
+}
+
+static void enter_l2(void)
+{
+	u64 hcr = read_sysreg(hcr_el2);
+
+	write_sysreg(-msec_to_cycles(1000), cntvoff_el2);
+	write_sysreg(BIT(10) | BIT(11), cnthctl_el2);
+	write_sysreg_s(ICC_SRE_EL2_ENABLE | ICC_SRE_EL2_SRE, SYS_ICC_SRE_EL2);
+	write_sysreg(hcr & ~(HCR_EL2_TGE | HCR_EL2_IMO | HCR_EL2_FMO), hcr_el2);
+	write_sysreg((u64)guest_l2_code, elr_el2);
+	write_sysreg(PSR_MODE_EL1h | PSR_I_BIT | PSR_F_BIT, spsr_el2);
+	isb();
+	asm volatile("eret");
+	__builtin_unreachable();
+}
+
+/*
+ * The virtual timer of a guest hypervisor's guest is emulated by KVM while
+ * the guest hypervisor runs, and the guest hypervisor changes the counter of
+ * its guest through CNTVOFF_EL2, which NV2 turns into a memory access that
+ * KVM does not see. Check what the guest hypervisor reads back: a deadline
+ * far away stays unmet, and moving the counter past the deadline and back is
+ * seen by the next read, without CVAL and CTL being touched.
+ */
+static void test_timer_offset(void)
+{
+	u64 offset = read_sysreg(cntvoff_el2);
+	u64 margin = msec_to_cycles(60000);
+	u64 now = timer_get_cntct(PHYSICAL);
+	u64 cval = now + margin;
+
+	GUEST_ASSERT(now < INT64_MAX - margin);
+
+	/* An all-ones deadline is not met, and reads back */
+	write_sysreg_s(CTL_IMASK, SYS_CNTV_CTL_EL02);
+	write_sysreg(0, cntvoff_el2);
+	write_sysreg_s(UINT64_MAX, SYS_CNTV_CVAL_EL02);
+	write_sysreg_s(CTL_ENABLE | CTL_IMASK, SYS_CNTV_CTL_EL02);
+	isb();
+	GUEST_ASSERT_EQ(read_sysreg_s(SYS_CNTV_CVAL_EL02), UINT64_MAX);
+	GUEST_ASSERT_EQ(read_sysreg_s(SYS_CNTV_CTL_EL02) & CTL_ISTATUS, 0);
+
+	/* So is a deadline a minute ahead */
+	write_sysreg_s(cval, SYS_CNTV_CVAL_EL02);
+	isb();
+	GUEST_ASSERT_EQ(read_sysreg_s(SYS_CNTV_CVAL_EL02), cval);
+	GUEST_ASSERT_EQ(read_sysreg_s(SYS_CNTV_CTL_EL02) & CTL_ISTATUS, 0);
+
+	/* Move the counter past the deadline, and back: CVAL and CTL are untouched */
+	write_sysreg(-2 * margin, cntvoff_el2);
+	isb();
+	GUEST_ASSERT(read_sysreg_s(SYS_CNTV_CTL_EL02) & CTL_ISTATUS);
+	GUEST_ASSERT_EQ(read_sysreg_s(SYS_CNTV_CVAL_EL02), cval);
+	write_sysreg(0, cntvoff_el2);
+	isb();
+	GUEST_ASSERT_EQ(read_sysreg_s(SYS_CNTV_CTL_EL02) & CTL_ISTATUS, 0);
+	GUEST_ASSERT_EQ(read_sysreg_s(SYS_CNTV_CVAL_EL02), cval);
+
+	write_sysreg_s(0, SYS_CNTV_CTL_EL02);
+	write_sysreg(offset, cntvoff_el2);
+	isb();
+}
+
 static void guest_code(void)
 {
 	u64 mmfr0 = read_sysreg_s(SYS_ID_AA64MMFR0_EL1);
@@ -36,6 +157,13 @@ static void guest_code(void)
 	else
 		GUEST_ASSERT_EQ(e2h0, ID_AA64MMFR4_EL1_E2H0_NI_NV1);
 
+	/* Trapping the EL02 timer registers, so that reads are exact, needs ECV */
+	if (SYS_FIELD_GET(ID_AA64MMFR0_EL1, ECV, mmfr0))
+		test_timer_offset();
+
+	if (has_vgic)
+		enter_l2();
+
 	GUEST_DONE();
 }
 
@@ -45,7 +173,7 @@ int main(void)
 	struct kvm_vcpu *vcpu;
 	struct kvm_vm *vm;
 	struct ucall uc;
-	u64 hcr;
+	u64 hcr, stack, tcr, tcr_mask;
 
 	TEST_REQUIRE(kvm_check_cap(KVM_CAP_ARM_EL2));
 
@@ -54,6 +182,36 @@ int main(void)
 	kvm_get_default_vcpu_target(vm, &init);
 	init.features[0] |= BIT(KVM_ARM_VCPU_HAS_EL2);
 	vcpu = aarch64_vcpu_add(vm, 0, &init, guest_code);
+
+	has_vgic = vm->arch.has_gic;
+	if (has_vgic) {
+		vcpu_device_attr_get(vcpu, KVM_ARM_VCPU_TIMER_CTRL,
+				     KVM_ARM_VCPU_TIMER_IRQ_VTIMER, &l2_vtimer_irq);
+		vm_init_descriptor_tables(vm);
+		vm_install_exception_handler(vm, VECTOR_IRQ_CURRENT, l2_irq_handler);
+		vcpu_init_descriptor_tables(vcpu);
+		stack = vm_alloc(vm, 4 * vm->page_size, KVM_UTIL_MIN_VADDR);
+		vcpu_set_reg(vcpu, ARM64_CORE_REG(sp_el1), stack + 4 * vm->page_size);
+		vcpu_set_reg(vcpu, KVM_ARM64_SYS_REG(SYS_VBAR_EL1),
+			     vcpu_get_reg(vcpu, KVM_ARM64_SYS_REG(SYS_VBAR_EL2)));
+		vcpu_set_reg(vcpu, KVM_ARM64_SYS_REG(SYS_TTBR0_EL1),
+			     vcpu_get_reg(vcpu, KVM_ARM64_SYS_REG(SYS_TTBR0_EL2)));
+		tcr_mask = GENMASK_ULL(5, 0) | TCR_IRGN0_MASK | TCR_ORGN0_MASK |
+			   TCR_SH0_MASK | TCR_TG0_MASK | TCR_IPS_MASK | TCR_DS;
+		tcr = vcpu_get_reg(vcpu, KVM_ARM64_SYS_REG(SYS_TCR_EL1)) & ~tcr_mask;
+		tcr |= vcpu_get_reg(vcpu, KVM_ARM64_SYS_REG(SYS_TCR_EL2)) & tcr_mask;
+		vcpu_set_reg(vcpu, KVM_ARM64_SYS_REG(SYS_TCR_EL1), tcr);
+		vcpu_set_reg(vcpu, KVM_ARM64_SYS_REG(SYS_MAIR_EL1),
+			     vcpu_get_reg(vcpu, KVM_ARM64_SYS_REG(SYS_MAIR_EL2)));
+		vcpu_set_reg(vcpu, KVM_ARM64_SYS_REG(SYS_SCTLR_EL1),
+			     vcpu_get_reg(vcpu, KVM_ARM64_SYS_REG(SYS_SCTLR_EL1)) |
+			     SCTLR_ELx_M | SCTLR_ELx_C | SCTLR_ELx_I);
+		vcpu_set_reg(vcpu, KVM_ARM64_SYS_REG(SYS_CPACR_EL1), 3 << 20);
+	} else {
+		printf("SKIP: L2 timer test requires a vGICv3\n");
+	}
+	sync_global_to_guest(vm, has_vgic);
+	sync_global_to_guest(vm, l2_vtimer_irq);
 	kvm_arch_vm_finalize_vcpus(vm);
 
 	vcpu_run(vcpu);
-- 
2.43.0

