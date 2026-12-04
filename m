Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374105;
	b=uN9jxYOJg6HTAfNjSKTJYg7uBJTWB+DG94Eq2820BOeqGSc26DwktilnHc8FYtJqTGnQ
	 VKbYXPbnXOB2hF+Hy6CtjetMwIumduEdjjxBr2GgRZYguR5uvaH20WkeQFp5IlYYX481O
	 nirq5qtj3kJcFnh3mEouWCFVALPvhRAALJhudoX+SPcOV2e3owa2BL8roIlR9LmJTduLp
	 xf/oTgK4pyRv1a3Wy2KvpOoHgnRfadvBv/St9gO5gqE/wOnT+RmblpPSkkN1pqivSsVnh
	 HI6O5jaBggSAnRr5E5KuFEaZ/Ph2s9GIYQUu3Cg/XADIYxw2pigjjKsN//c159xODug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=NM03CoAmd2dQWjQu6VHT/nNl5Qn/P3/wF6ymXHA0faA=;
	b=XbgJfCK+KndcWRClHNkfvHY4UvuJtluG8GoJBmtFxYsqmANrniFG2qgJ1rMiZ3yEbyos
	 h8NeiiuineckPgACuKIjCGwnDlbs5pWECU9KDRB86CRvREhtI9seCai8LIC6HpyOnuPed
	 7ov5bOuoDiNWF2ERIs1KhPvG9XdD2GeHT0TolkIUL9gPN87lUOKzk/nr8fIFiJqIhveWV
	 AkXOp9pfYQC3gpuufcLqroBxnMcCpuH04irmmeUKKS77Y0W3f0xzK1QF1ycyGZ9r5N34p
	 p0Nsv/RkXZ1kiQmFRq0yIV+A+Fmnn6YyoNmBsiYink+x4QLNtzL1rT0Pn/J2ozk1J8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=WWvn1VzC;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E0B2606A69B
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 08:48:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E0B2606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=WWvn1VzC
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so2923075e9.3
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 00:48:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796374104; x=1796978904; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NM03CoAmd2dQWjQu6VHT/nNl5Qn/P3/wF6ymXHA0faA=;
        b=WWvn1VzCdQvQ7u3sggX3funaUwVc8/nBceG6G37qvJv250BUu1L/6+DI2BPsc4kGHC
         3DMKdxwuam+jYSaeNJTXAbz4FF58e4o2WcRQbf365GthiF8wHWUEqXbCVJa3CKbGCgco
         F7WffMcOMw6qUdTV5gryZ6NXbHr9zc2aR5WGhovA4DxJftzbQcT4GPtv26savgC35I2R
         8Uodjh5kv6Eh12nwUmIqDPpR5LXHsnx2BYaJSDVCF7C0tCGL465H99o5yr/HxZx1wPgb
         iJKWeJbbk+sbkqcg67GWw70kwsbn4X8CgQSGicSlktVv73MtOitGFtPymUDBh08E1oNJ
         G8jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374104; x=1796978904;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NM03CoAmd2dQWjQu6VHT/nNl5Qn/P3/wF6ymXHA0faA=;
        b=IPFcgR4tKbHxOtam3NB5WWHMo8tF3/txY7f7XuCyJwY5j0EpXPZEJW/AqXJyC1MtW/
         GDaLb+J2vItOvABS/uiwl8ouHIbJllMRYyuMTpgj54PfLXlNfU9WHNqIPUDtV3ahmHCi
         yzJjVswGsfv8l/CoSTIJMO7OPxIY8RKFAiRGavj6my2921fanignNNxSw0WWl5diUjzd
         tdqWUb4ZePyqd0V9XhlFxqcrXt7yh/4w+ISlrN/jd61+hH6ywbQmnVeg5EwMaQTADH5S
         h1hCdNwDQL7KB5KT1VoCSGExp0oHkNvFioHO4/SJRgLrWQpJ9yucG3qBCIqpQaPrKPfk
         0svA==
X-Forwarded-Encrypted: i=1; AL+hErGlFAyoUYUgPdLgnNVv/h+h/9VpFSTzk1C2sgJC3irxPsxy1KwxPHPAW1CVsuh2RfPyeE54HWHfXSkYg/yakr8=@vger.kernel.org
X-Gm-Message-State: APuU4Z994J+hem772BVgEqcnLd0yxF+EXUg/idR2oG46s+pvqjCKbxzy
	gQE6UqAJtYgiAl/tgpHrr0PjcwVJ3ogWNuOIb10udFZrkh5MM9xHfSkGt+FUHAGRrPw=
X-Gm-Gg: AZFdTZdE3jfyupLD5dhHQ9I/vClvCgX9iHzA/OrLggj2BAdHzF5zKFXHu/4R2aF0Qx4
	bPhrntDpPYBY7zerNweG4MmGdwwsOyAD4uQ0pvBIO+hUus9cfLrKrIBlY+q8levX9g+mFWEC7eb
	QmhBsL6CtzRJBzncio0LEBOkKsskdzd0OG29lhWpvR/QoCzgvkQ7qmFdyVIyQdKtstO11QpEwwU
	eH6ZqpQSCGvTvlqvNdBans90FvujI+SfsY9jxmTU01StPRICtpxOJB8HDx4PzlJY3FD+JHj/5QT
	Luqjl/KQoMT3ki6a4Yu7PWb59l0r7tTsYZhhNEM2kjifX7kViVieprMbezdGxiuxn8Njd8hCS8W
	IOx3FeEb2Lmo9Sh+VJTdNpKtZJGRe40Q57V0a5Fta1nmubwOimHEvA+GCueYxohu3ISz0ShyXA5
	TnPdEapmL28MmNKcaRxqGW0Nj3C3ECprAh//nVqm03NrPbybWXLk1bYxssrl+R/uOVU7K8K5INK
	dA86joyHbh+8zuaXWexUK7lTtWXx9oSV+7YNQz5EUxjI1opGCy/LLwrCoFq/9UzBLvVakomHh6E
	JrcbmO9xqSDz3XJor2U=
X-Received: by 2002:a05:600c:a4b:b0:4a7:8fe8:130c with SMTP id 5b1f17b1804b1-4bbeb8d0de5mr20720805e9.28.1796374103631;
        Fri, 04 Dec 2026 00:48:23 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2ac245sm34676285e9.13.2026.12.04.00.48.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:48:23 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 04 Dec 2026 11:48:07 +0300
Subject: [PATCH v4 3/9] KVM: arm64: Reset SP_EL1, ELR_EL1 and SPSR_EL1 when
 resetting a vcpu
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-double_exception_v4-v4-3-523921511673@pereq.eu>
References: <20261204-double_exception_v4-v4-0-523921511673@pereq.eu>
In-Reply-To: <20261204-double_exception_v4-v4-0-523921511673@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Marcelo Tosatti <mtosatti@redhat.com>, 
 Rusty Russell <rusty@rustcorp.com.au>, James Morse <james.morse@arm.com>, 
 Eric Auger <eric.auger@redhat.com>, Sebastian Ott <sebott@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Dan Carpenter <dan@pereq.eu>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0

Resetting a vcpu keeps the old values of SP_EL1, ELR_EL1 and SPSR_EL1.
Commit e47c2055c68e ("KVM: arm64: Make struct kvm_regs userspace-only")
changed the reset to only clear the general purpose registers, SP, PC
and PSTATE, and later commits moved these three registers to the system
register array without a reset value.  Commit 85d703746154 ("KVM: arm64:
Fully zero the vcpu state on reset") fixed the FP registers and the
32-bit SPSRs the same commit missed, but not these three.

The impact is that the guest that boots next can read the previous
kernel's stack pointer and exception return address.  KVM_GET_ONE_REG
also returns the old values to userspace, and a rebooted VM doesn't
start in the same state as a new one.

Zero them in kvm_reset_vcpu_core(), which pkvm_reset_vcpu() also uses
when a protected vcpu is turned on with PSCI CPU_ON.

Fixes: e47c2055c68e ("KVM: arm64: Make struct kvm_regs userspace-only")
Fixes: 9d4ec80be2eb ("KVM: arm64: Handle PSCI calls for protected VMs at EL2")
Cc: stable@vger.kernel.org
Reviewed-by: Steffen Eiden <seiden@linux.ibm.com>
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v4: Drop the "NULL on s390" comment (Steffen Eiden)
v3: Suzuki K Poulose pointed out this should be done in
    kvm_reset_vcpu_core() instead of kvm_reset_vcpu().
v2: new patch
---
 arch/arm64/include/asm/kvm_emulate.h | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/include/asm/kvm_emulate.h b/arch/arm64/include/asm/kvm_emulate.h
index 2d7c82cfb8a4..b66689818515 100644
--- a/arch/arm64/include/asm/kvm_emulate.h
+++ b/arch/arm64/include/asm/kvm_emulate.h
@@ -777,6 +777,8 @@ static inline void kvm_reset_fpsimd(struct kvm_vcpu *vcpu)
 /* Reset a vcpu's core registers. */
 static inline void kvm_reset_vcpu_core(struct kvm_vcpu *vcpu)
 {
+	u64 *elr_el1 = __ctxt_sys_reg(&vcpu->arch.ctxt, ELR_EL1);
+	u64 *spsr_el1 = __ctxt_sys_reg(&vcpu->arch.ctxt, SPSR_EL1);
 	u32 pstate;
 
 	if (vcpu_el1_is_32bit(vcpu))
@@ -790,6 +792,11 @@ static inline void kvm_reset_vcpu_core(struct kvm_vcpu *vcpu)
 	memset(vcpu_gp_regs(vcpu), 0, sizeof(vcpu_gp_regs(vcpu)));
 	*vcpu_pc(vcpu) = 0;
 	*vcpu_sp_el0(vcpu) = 0;
+	*vcpu_sp_el1(vcpu) = 0;
+	if (elr_el1)
+		*elr_el1 = 0;
+	if (spsr_el1)
+		*spsr_el1 = 0;
 	kvm_reset_fpsimd(vcpu);
 	vcpu->arch.ctxt.spsr_abt = 0;
 	vcpu->arch.ctxt.spsr_und = 0;

-- 
2.53.0

