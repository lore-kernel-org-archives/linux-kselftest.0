Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374121;
	b=r8VnUv/r0CIjt18z6zKSr25IRGmuWTq4gWLWkCP83cbOPGJKjBAz4XpBCTNZ0LnHzn2q
	 Zo9PkNr5ZYpFqQxLbiuEqCMWtukT/uKMVjpZwxEuffPvdabk2TaO2aJDK3j+Ibv+2ggJv
	 UkhUe5aT2bau7jmrXNtZGx4TzReMl/4rZAftao0l63pcNv86gzwnLMrbzElcySqGOeAdd
	 miyPJTUPrj+fW4gf7NO679OUCEw8ZbETPHxfs3BKCHXMhR4bi9wU5u+H6YgTWjWV5dcLx
	 5i7ET4C001dD8Mbj6GybJQdU7lSwPxa0eHHw8dFdTvPvbVFzFgw3vrV0wE8Ue5Q4cVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=bAuYdrtUquFIJ5nkKYZa+NOUPR9V/7UgWSHnMVjxxQg=;
	b=RINtvzTz49a55lfSmz1pVySSofI3WlAwCSEiUEnvazkTcTtOUo+FRJyt/mdxSH9/owZH
	 aSsQ9VWtNxGLUDAHAoARHLo5/NA/iYEBV7f2Gwij44tKmdWSuzRlvfsJ2dB2yUR/jZlRQ
	 F2SHSydY2rpUcZoOO39t9Wii+DxlwBDeK1t76lJg7+0N4OoKjbaQ04UweWd3ZgOk9dpkZ
	 6TTMG3+JcPybi9amrgIgJN9CRc8DJEOomV7FHWEMuK+V+6w49DAMd9zmwns3c0Pl8XGIE
	 q8HjonHt3gcy+kf9FBcmnEKMwpsZUs8JDL/gZNbk6c3rKZpLrpdr5R4X1OmXETdVikA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=fUCGVUBI;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A24C606A691
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 08:48:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A24C606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=fUCGVUBI
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so2495835e9.2
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 00:48:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796374118; x=1796978918; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bAuYdrtUquFIJ5nkKYZa+NOUPR9V/7UgWSHnMVjxxQg=;
        b=fUCGVUBIc5e+NgGfsIvyT/KZO1+l9z3BjZHJPjvlamjaA0eo8Ft96q8iZRRJej/Qa2
         JpbY2zRMG/YZJ6UP0lUqTkIcuESv7itxm0X/bteZDHLRt7/b5OP8iIi5nr+J3pINfggw
         YKHuF705yIFAjtcJtn1BPcwCOSqLAvAWcHdjJ0JHEfP2VBnKaNmdM2uY43s2lkItKldR
         GrE0UaSOxY4sIaizz+ddSUKBjdmf5u8rCAl2c9Achl3MC1mWbQBKrlgRN6VKuj1H0GyQ
         qlnexhe/ytZgmBmOIcUkgiSbFjXf4M+am+25DP1V4U6hFYBhA147SYBrGOYv1eRzTyTC
         3UYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374118; x=1796978918;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bAuYdrtUquFIJ5nkKYZa+NOUPR9V/7UgWSHnMVjxxQg=;
        b=zCOhH3rGp9w3Gp4wbOkAQcuW/GAYAKeLba4i755vBgsGZya+DVoRmqpYJLnuI4I4ji
         ZyXVL2GbDlwLgc8rpUDzWqEMUQNBJWnSyAgtVohgjBLheO7kwOraNtCWkVxTeihEsjHE
         ppTLu45GUCkNuiRPBpmogBpQfUiy6+kPhmzZux0tXERxk8klUwjMT2F7OICkaXjLpz3S
         3qgHS+cWMHQpi3xGJeJnXdZiAoWWebgUl+oWRczeDoAeXeVPQLQvCPmqVdWVPjyutvOz
         JRqiZ41ip/PxRpGo+DBAiwc2Y8ClztAzUP+bTW8jg9JGM8zN1oA3k2IQmrdfJWgsFXBr
         lgPA==
X-Forwarded-Encrypted: i=1; AL+hErGkQCNwFxHmzqg6ApApuiWAdM0LI+RUvKJDidGldGTou64ijMWPL/7BTxEzHA3Z5nLT3fpS9S+WilwrnP/CL7o=@vger.kernel.org
X-Gm-Message-State: APuU4Z9aSV8EL9sPBfM7DzkcUYy1+6hxszy1yOVQskGYDNi+fWiQtxWt
	W2mWgA1GXThtq4Re78Poq//iD6VzwpQWrA+qPiqOz97BVLGnXnAOjj4AVx8G0ItGrRo=
X-Gm-Gg: AZFdTZeNhg7Sk4mmORjhu7xTeidD0H42M0ulSM2l44Wwc3rzxvOma8/OHAu5A4pHYyC
	O+Z56HWspMlcCWDO6VOBOMB9T+ddbQfv4FfvKM2UXHk7oDQcpezINdHWXEYp8gxIPdHI0DCyL5R
	K04iKgIfVWj885S820FKFWaDzVT4x3q7Qb7X0NaLcoyLcM0f/JXNeoIKtR5XwjTVe5SQR+74PqK
	tD5Pwwh7hMsPQYjFby9iFpkLeKhhhOckXPV7VpKegRoJjPMSXOzYxG2dikF4exnool2+Gq4nyq2
	dEDqc4aRSj+kWHnmFrhi0+zRJONdbFF4fkro0BfWdA+GRYDMHqV4kTsKJFoYmD2+0CI5pllXqYt
	SiDwgD/0Yxx77lksU1a57Oj/2VWPEF4klJ/h3YE0gm4baYHVDV4Aa58z0LrIORoNFievWeZ14Eo
	c5FpK4J3cMVjkLiccTLagaLFPUaDTQg4QHU1kex07YWR72rYOgbITnkLjMpX9UDObQW91wbwJ/5
	7+aF5QFQvWqGUigL5h5Onpj26VKs9DEc8BfSQ6vC2+eNj9DjMlLejLLKsSzQixFtc0+BC/37wh4
	2g9AKVgwCDsHYQ6N2fQ=
X-Received: by 2002:a05:600c:1153:b0:4bb:6f41:399f with SMTP id 5b1f17b1804b1-4bbeb8df244mr13596395e9.24.1796374118013;
        Fri, 04 Dec 2026 00:48:38 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeb6f0085sm28336025e9.4.2026.12.04.00.48.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:48:37 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 04 Dec 2026 11:48:12 +0300
Subject: [PATCH v4 8/9] KVM: arm64: nv: Re-inject a stored SError after the
 exit is handled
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
Message-Id: <20261204-double_exception_v4-v4-8-523921511673@pereq.eu>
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

KVM only has room for one pending exception or PC increment per vcpu.
If something is already pending and we try to add another through
kvm_pend_exception() or kvm_incr_pc(), it triggers a WARN().  If we add
an exception on top of an exception, the first one is lost.  If we add a
PC increment on top of an exception, the PC increment is lost and the
trapped instruction runs again.

Normally an exit handler records an exception or a PC increment, and
__kvm_adjust_pc() commits it before the next guest entry.  However, with
nested virtualization kvm_nested_sync_hwstate() can add an exception
before the exit handler runs.  It re-injects a stored SError after the
guest exits but before handle_exit(), which can pend the SError as an
exception.  The exit handler then records its own on top, for example an
HVC forwarded to the guest hypervisor, the FPAC for a failed ERETAA, or
the PC increment for a trapped instruction it has emulated.  This
triggers the WARN().

In this situation where we have two exceptions, the correct order is to
handle the exit first and then the SError.  Change the
kvm_nested_sync_hwstate() function to only store the SError.  Then
kvm_nested_flush_hwstate() uses __kvm_adjust_pc() to commit the exit
handler's exception or PC increment, re-injects the SError, and the
guest is entered.  The early re-injection was there so that a pending
SError wakes the vcpu from WFI, so kvm_arch_vcpu_runnable() now treats
a deliverable stored SError as a wakeup.

Fixes: 77ee70a07357 ("KVM: arm64: nv: Honor SError exception routing / masking")
Fixes: ce66109cec86 ("KVM: arm64: nv: Take "masked" aborts to EL2 when HCRX_EL2.TMEA is set")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v4: no change
v3: No change
v2: No change
---
 arch/arm64/include/asm/kvm_emulate.h |  1 +
 arch/arm64/kvm/arm.c                 |  1 +
 arch/arm64/kvm/inject_fault.c        |  6 ++++++
 arch/arm64/kvm/nested.c              | 16 ++++++----------
 4 files changed, 14 insertions(+), 10 deletions(-)

diff --git a/arch/arm64/include/asm/kvm_emulate.h b/arch/arm64/include/asm/kvm_emulate.h
index b66689818515..3d6f9d022a5d 100644
--- a/arch/arm64/include/asm/kvm_emulate.h
+++ b/arch/arm64/include/asm/kvm_emulate.h
@@ -48,6 +48,7 @@ void kvm_skip_instr32(struct kvm_vcpu *vcpu);
 void kvm_inject_undefined(struct kvm_vcpu *vcpu);
 void kvm_inject_sync(struct kvm_vcpu *vcpu, u64 esr);
 int kvm_inject_serror_esr(struct kvm_vcpu *vcpu, u64 esr);
+bool kvm_nested_serror_deliverable(struct kvm_vcpu *vcpu);
 int kvm_inject_sea(struct kvm_vcpu *vcpu, bool iabt, u64 addr);
 int kvm_inject_dabt_excl_atomic(struct kvm_vcpu *vcpu, u64 addr);
 void kvm_inject_size_fault(struct kvm_vcpu *vcpu);
diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index fe5e4e47b935..8923d28185c7 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -966,6 +966,7 @@ int kvm_arch_vcpu_runnable(struct kvm_vcpu *v)
 {
 	bool irq_lines = *vcpu_hcr(v) & (HCR_EL2_VI | HCR_EL2_VF | HCR_EL2_VSE);
 
+	irq_lines |= kvm_nested_serror_deliverable(v);
 	irq_lines |= (!irqchip_in_kernel(v->kvm) &&
 		      (kvm_timer_should_notify_user(v) ||
 		       kvm_pmu_should_notify_user(v)));
diff --git a/arch/arm64/kvm/inject_fault.c b/arch/arm64/kvm/inject_fault.c
index 0f6a89b65074..1d5dfd4b9e00 100644
--- a/arch/arm64/kvm/inject_fault.c
+++ b/arch/arm64/kvm/inject_fault.c
@@ -357,6 +357,12 @@ static bool kvm_serror_undeliverable_at_el2(struct kvm_vcpu *vcpu)
 	return !(vcpu_el2_tge_is_set(vcpu) || vcpu_el2_amo_is_set(vcpu));
 }
 
+bool kvm_nested_serror_deliverable(struct kvm_vcpu *vcpu)
+{
+	return vcpu_get_flag(vcpu, NESTED_SERROR_PENDING) &&
+	       !(vcpu_is_el2(vcpu) && kvm_serror_undeliverable_at_el2(vcpu));
+}
+
 int kvm_inject_serror_esr(struct kvm_vcpu *vcpu, u64 esr)
 {
 	lockdep_assert_held(&vcpu->mutex);
diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
index 78d5b18dbd2d..f063c01c565a 100644
--- a/arch/arm64/kvm/nested.c
+++ b/arch/arm64/kvm/nested.c
@@ -2213,8 +2213,11 @@ void kvm_nested_flush_hwstate(struct kvm_vcpu *vcpu)
 	if (!vcpu_has_nv(vcpu))
 		return;
 
-	if (unlikely(vcpu_test_and_clear_flag(vcpu, NESTED_SERROR_PENDING)))
+	if (unlikely(vcpu_test_and_clear_flag(vcpu, NESTED_SERROR_PENDING))) {
+		/* Commit the exit handler's exception first */
+		__kvm_adjust_pc(vcpu);
 		kvm_inject_serror_esr(vcpu, vcpu_get_vsesr(vcpu));
+	}
 
 	vgic_v3_nested_update_mi(vcpu);
 
@@ -2231,18 +2234,11 @@ void kvm_nested_sync_hwstate(struct kvm_vcpu *vcpu)
 
 	/*
 	 * We previously decided that an SError was deliverable to the guest.
-	 * Reap the pending state from HCR_EL2 and...
+	 * Reap the pending state from HCR_EL2, and re-inject it from
+	 * kvm_nested_flush_hwstate() once the exit has been handled.
 	 */
 	if (unlikely(__test_and_clear_bit(__ffs(HCR_EL2_VSE), hcr)))
 		vcpu_set_flag(vcpu, NESTED_SERROR_PENDING);
-
-	/*
-	 * Re-attempt SError injection in case the deliverability has changed,
-	 * which is necessary to faithfully emulate WFI the case of a pending
-	 * SError being a wakeup condition.
-	 */
-	if (unlikely(vcpu_test_and_clear_flag(vcpu, NESTED_SERROR_PENDING)))
-		kvm_inject_serror_esr(vcpu, vcpu_get_vsesr(vcpu));
 }
 
 /*

-- 
2.53.0

