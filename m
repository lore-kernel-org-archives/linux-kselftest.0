Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798750627;
	b=1ORDQgrwdxR8y0G6KlA6Sf9K5IUepPRm0nZhbvpQIdKkXhEJcHP9MBfhQLw7jNJmSbDk
	 YWBMtGcCxqRlZVvdcvtSst03fuqXU+5dxxJI3LjOV4xqtPtUdriT0y9c7Zq5lHK3vSSmH
	 YuEP/yTUycTp+EaaVqFeFiuOvhyFl8bt8E6pFY8NmkHcL6ry2QmCkt4uLgOXHGY/tsxgb
	 Ax+R01YRS3bmfTiCGEijCArIyfVzAd3dwCBfls1zPjqyhjFuIYVqN5hyDGYj+FfhRh7B7
	 amwgObfM9DD6f72yvakJBJ4q4YF/ykQ066q5mxfM9cf4D1xFX4Rg4kV4L6Ae0Wbl7nA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=lu0ESmoEirAGPTKwgpLfwGWdXaYghPzLiSl4J7RZpoY=;
	b=hgHAHiHfx/bL7soOVdZc0xtVbVvt3/SSolvOZEfiwW/lhb+uS26BzZdHz5EtSyxSdo6F
	 oXOSTZKRSLY1ukEFgEboqz5Xx66Ub1SdhRY5R4WBCs1uX38a0u+Z12FMzrR8mhs4KbAPU
	 ogyVGk3eZOm9GXq6vUsUkzq+Z6wCtIvOpK+NMrWBHyNy2kOMafNet+/4UPvkXEBK/DWyB
	 fbcn/WjQexZ2+DJyg9kfzF20MuBtDQCTUkN5gJyT+WtlGbEz/oGm6hwhZwuNyanzqcH9U
	 TAucUrNEu5nhfNlAUkAZhAKxwuybgFHhFy2aSQnZnu0vZ/nnMZEKcfvUuHamHZFUvAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WAShTmqg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 581BF606A683
	for <linux-kselftest@vger.kernel.org>; Thu, 31 Dec 2026 20:57:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 581BF606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WAShTmqg
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b8f7e93005so72678397b3.1
        for <linux-kselftest@vger.kernel.org>; Thu, 31 Dec 2026 12:57:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798750625; cv=none;
        d=google.com; s=arc-20260327;
        b=nTGZYl4rtBpTqt+ih61MKrG49CLeh4BadjRQbhrQkyNPxti1lJPK29q//iJjn07k3H
         3YvIfs4y4CWkD1D7PMFuN4AxxmHa7cpV9/nmCShfPcxZ0tl6lPgj2PAGrqEJxspwKteW
         E8wVGTb6CBkWKC4FUZtQsaoIzKlVJa8mM7ru/AU7wOLOrea6hktfmeEGHzVnvKDJw+sS
         RENAL4vvGkmTOhovuhRpwErIa+qwXgEXSkBDhsvnKJyJTzqnwF+T/tVWICitby6xOZZh
         0AunLH0waWSUZSTFpsCPEBlcsTHiHBTjeju8FIoSzW+mN5lbOl1iaq/6VMClsdwlzoNe
         JLCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=lu0ESmoEirAGPTKwgpLfwGWdXaYghPzLiSl4J7RZpoY=;
        fh=i04PtACD5IShf8t7rWKdKexR4DZGYu5Rjh5rTN9AVSE=;
        b=TCkohWw7W6J3caypM/8ZZZ9OV6JNQVUkcKlvVVP06USJ+VjJWvk1uzrytBgDqS85H8
         n2J4WF01XYsfT+3hyr98sAJ4+JgEQVCgM+Kl8mcMfywa5GftbtRHXcm0DOcZoZvra8ym
         7P8vsXoNjeHGE6kJNK/JW1RFOo91AR7FSFPm1m95ZhVskf/D4z00cCCOQQBwqQUHSb27
         cOv497+Lx2BKrWO4z5cKXNG8dk3PdToWcPGLiRCJ0pYH0UM81uEfaKLKLzgoIXCsh4nc
         gA7EwZN+Zcl5p6eULGH8yGP0Mt4Gq4lMGSrrdU7kZS9lzL/6Ui+cpwxVW11na6LMI+mt
         UMmw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798750625; x=1799355425; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lu0ESmoEirAGPTKwgpLfwGWdXaYghPzLiSl4J7RZpoY=;
        b=WAShTmqg+MBET4dwRFTqUWkXLunUiat6V1n/gQ/ZlLJmLZJf2KUNnKFMO/fgNVER8p
         i6qnm5oGyC7NsRNt6kYpAANNiugGC+BbvHWEzRQFK15be2zWIBNJJ/T5vHaGq5Ugfl/f
         x7tRmxH2PAeGgAYax2i33wnk1iQ54xApK1atqxZQ7OUQotvLuuRsvm/i+kfbzEsGdDYP
         o/qox/Oi+Z167CJM05FmLFGYdmnNZv7G8V9LQKprZb6v1maRy5Ql/8IDqU1B2qrsX+HA
         le7g4jG+8i3cdl5r+UjcjO46i3lCabn+FxpkkxWCcxhSdJJREyFuQyyags690ii4Awhv
         sQcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750625; x=1799355425;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lu0ESmoEirAGPTKwgpLfwGWdXaYghPzLiSl4J7RZpoY=;
        b=ovetW716SmXkp4AOHUsWJhoYL/g7CN0HegZoFoaZQC/bEIMbIN/G/8Rdfnd0jAxUNo
         QyTEciyGQs0EnJjDhZA/kzDH4FNPLJHWlnPunh21JyZlh5Te8x8CmTGxpSTit9/y79zS
         k8c4YZv7Itmh1lq2H+LwdXLWoU5ow1hEyhEYC5VOZ/FeWoLATPjmdXGFl9UTCwhMH/Vp
         wJjiMRuIEPg8ndz5+27mBCFV5ScS1qx4cZjANKqaOLbjVGQDDOb44e9UaBJLhzaAEb01
         IYxxXn+3BfjlwWRL798Dt1CyPwzgW2nPl+6zwXbDNG7JCfK4Q8bVPJPkkJcvsXywRc0y
         PxAg==
X-Forwarded-Encrypted: i=1; AL+hErHI5bmMMPb3bud8d+wS8Nk22qrJ1eKIwRDx47Pu4OXFIqt02M3Hm7udXMRNQGenKpBI/kX8YDeIFwgHQyPP014=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHFnX0iMfJX4LBpwemFBW90vUtQ3a1marIl6s6AP1YSLu+PFV3
	ly/84mVDtaOYuTo6KHsIAtyx2iL9ZjHVkjNDE60GsL5kuuf3tWZymxTFOeYFZU1898VEepDDCF9
	g26BhKfJ1V4vWk7y2zHurCEOURMXGZ2k=
X-Gm-Gg: AZFdTZdQqEJe3ELssTRrOCSFwMGopVInxERLhi59y/xozeNbCjjNuWu9LUBpJZjhY0C
	8Qnn4eFQXLIoEC5yrkqFJRxaRQf1dnQ5Fv6p2Orcx/QkuYEj/jhOZIl9F56XlgNOUjtws1wQ0yJ
	syU3AA//qzrVUZmEFTywZj+y0yd3D5hGyQ0tjyn9EvVkNFSAdEbyFTmEhsApCu9pyP35fMaeyL6
	+++zfAzscUaWZhIGP3Vu1u7HZvnrAc5Gfxuz8eESP66UWp4wr6ukEgmKg/qhSiuc6xJRSdlKByv
	rWjgcfhZvBW1hFn9VAShrOAg9SNDlCwaKQominMqE++o9GRV8zZnAz9Lx07qmTaiYdHkJGCFWqs
	r7MSr0RlrmH/YlV0SeHq5BjqChD1UZ9nBP1PipzK2n2cjznf0BPJuZ7jhjyCHWtJYNCqo1x5HPZ
	bQM374l1/m5OfJfcqjXIE0iB4EQOtGh+fkQPXOoRcPKrhGCu8FietoZc6LF/UqxMi56iEZXGAdt
	VNYNb8v0pMYffWxwyCAODUOS+R4n5XWlqc=
X-Received: by 2002:a05:690e:1489:b0:681:e6d2:be0b with SMTP id
 956f58d0204a3-6820eb89680mr7899089d50.116.1798750625036; Thu, 31 Dec 2026
 12:57:05 -0800 (PST)
Received: from 797543243927 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 31 Dec 2026 14:57:04 -0600
From: EJ Campbell <ej.campbell@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 14:57:04 -0600
X-Gm-Features: Aa3M54pR29dd_9ARI8rU1lwmTeqJYVFOsQYUSRIwNibQu89OQeI6cEvaetyPeHc
Message-ID: <CABXAF11EZz-DpuSU1Va5ZcSMVAWO+VT1MkeQsabvPV+5qEnWkg@mail.gmail.com>
Subject: [PATCH 1/2] KVM: x86: Keep a pending PV kick across an async
 page-ready completion
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, x86@kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, 
	Jim Mattson <jmattson@google.com>, Shuah Khan <shuah@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Don't call kvm_set_mp_state() from kvm_arch_async_page_present() if the
vCPU is already runnable. The call also clears pv_unhalted, which drops a
PV kick (KVM_HC_KICK_CPU) that the vCPU has not used yet.

A PV spinlock waiter checks the lock and then executes HLT. If the lock
holder kicks it in between, pv_unhalted remembers the kick and the HLT
does not block.

If KVM handles the completion of an async page fault after the kick but
before the HLT, it clears pv_unhalted and the HLT blocks. With interrupts
disabled, the waiter can't be woken by a maskable interrupt, and a CPU
that waits for it to handle an IPI can spin forever.

This also affects guests that have not enabled async page faults. KVM
blocks their vCPU through apf.halted while the page is missing, with
mp_state still RUNNABLE, and handles the completion in the same function.

During KVM_RUN, the vCPU is always runnable at this point, so the call
only clears pv_unhalted. Keep it for a write to MSR_KVM_ASYNC_PF_ACK from
userspace, which can find a vCPU that isn't runnable.

This happened on an oversubscribed host, with guests restored from a
snapshot through userfaultfd. They take many async page faults right after
the restore, and 26 of 900 guests with two vCPUs hung. This is the trace of
a guest that hung:

  vcpu0 kvm_hypercall       nr 0x5 a0 0x0 a1 0x1      (KVM_HC_KICK_CPU)
  vcpu0 kvm_apic_accept_irq apicid 1 vec 0 (Res3|edge)
  vcpu1 kvm_async_pf_ready  token 0xe9001 gva 0x4e4cd20
  vcpu1 kvm_exit            reason HLT
  (no kvm_vcpu_wakeup for vcpu1)

The next patch adds a selftest, which fails without this change.

A kick now stays pending until the next HLT, as it did before the commit
below. Until then, KVM retries an access to a missing page instead of
blocking the vCPU.

Fixes: e9cb61055fee ("KVM: x86: Clear pv_unhalted on all transitions
to KVM_MP_STATE_RUNNABLE")
Cc: stable@vger.kernel.org
Signed-off-by: EJ Campbell <ej.campbell@gmail.com>
---
Claude found the cause, and wrote and tested this patch. I reviewed all of
it.

I tested the series on bare metal, on an Intel Xeon Platinum 8259CL running
the kernel it applies to, with and without the patch:
- The selftest in 2/2 fails 10/10 without the patch and passes 10/10 with
  it.
- I restored 900 guests with two vCPUs, 100 at a time, while all 96 CPUs
  were busy. Without the patch, 26 of them hung. With it, none did.
- The 114 other KVM selftests I ran give the same results with and without
  the patch: 90 pass and 24 are skipped.
- KVM-unit-tests also gives the same results: 64 pass and 24 are skipped.

With NUMA balancing on, mmu_stress_test took longer than the 2 minutes I
gave it, with and without the patch, and it held up the tests after it. I
ran those tests again with NUMA balancing off, and all of them passed. The
numbers above include that.

I also tested an earlier version of the series on an AMD EPYC 9R45 with
Ubuntu's 7.0.0-1021-aws kernel. The new selftest fails 10/10 without the
patch and passes 10/10 with it. The 114 other KVM selftests and
KVM-unit-tests give the same results with and without the patch.

 arch/x86/kvm/x86.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kvm/x86.c b/arch/x86/kvm/x86.c
index 8633f92d4d64..10ba5be5bd5c 100644
--- a/arch/x86/kvm/x86.c
+++ b/arch/x86/kvm/x86.c
@@ -10675,7 +10675,13 @@ void kvm_arch_async_page_present(struct kvm_vcpu *vcpu,
 	}

 	vcpu->arch.apf.halted = false;
-	kvm_set_mp_state(vcpu, KVM_MP_STATE_RUNNABLE);
+
+	/*
+	 * Don't touch an already runnable vCPU: kvm_set_mp_state() would clear
+	 * pv_unhalted and drop a PV kick meant for the vCPU's next HLT.
+	 */
+	if (vcpu->arch.mp_state != KVM_MP_STATE_RUNNABLE)
+		kvm_set_mp_state(vcpu, KVM_MP_STATE_RUNNABLE);
 }

 void kvm_arch_async_page_present_queued(struct kvm_vcpu *vcpu)

base-commit: 692aec42b44998269c8c70b6160b127308bc9114
-- 
2.43.0
