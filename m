Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431153;
	b=iT9yrVHVbvidv3ZogqwrA+7JR62IrclQ4r7QE4L1W2SsEivwoDscaA7jLz7C+KhzqmUt
	 cMeSEDCSJeqsTqsOXhH31SZ4xb9wUzmH/eYNdks+FwPhwb/24dcUyMehDs1YidkFeQhv3
	 9kU0mFR2h3WSJKtt/YSyFmd/ksyIhpoEcSj46LOWXTm2AycrrdVxSPWGvsgxDwa5IXBLc
	 D515qInr8ysHcQnWa67SRWvDLcVLlmOtLz79lCZpKBur++Jg48cSaeEfTlTXkpAu90QJg
	 VeM+OYEF7ZOmhuI3B3wj5jGzlVaE0foPNH6bS6Gihgo3Gr8s28zkz/vYcXnoQdwRrgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=7b4icVPMs1GpeKZ3MXyXqp1kLqBJy0+UEB3RzwGt5fA=;
	b=NS1ndY07scdMKw0hmFW5RZ0pDEw4P3uIPUllyScx3Uk2XM3odhXQRolpUKpTJbaDoBaT
	 vYfyAmumCoJhZPtXtDU0G0X56gCv5WBEmmMx3OjFohdPvcU1SyzXRmBu0nCltUdqU5oq9
	 FY0Z6QwCnMZbEwdPxZCzXSTrLgl4b54oFruHU5IP7qe2O8nxke4c4SciAgI0vJQbj5KFd
	 1MQkQ17rN5B4waWmETE+jJ2hYFRHPjDplMCwwH9If9ffxhUAt0x78zabEAabRiy9GkyRX
	 3dRZQK5VH8VCtvsgRDOit2IPt4U0+d4H3JhkpvKfWhIB1IPu8FFZWXClRQ8vCw4nHGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wyihan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mrkeKm5M;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84106606A6A7
	for <linux-kselftest@vger.kernel.org>; Sat,  5 Dec 2026 00:39:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84106606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wyihan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mrkeKm5M
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4b76a2b95so1785759a91.1
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 16:39:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796431152; x=1797035952; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7b4icVPMs1GpeKZ3MXyXqp1kLqBJy0+UEB3RzwGt5fA=;
        b=mrkeKm5M1frqP9G2pD2dhgeaijNaT9Fc31arkqpGnYVpJPK5CzSB97zcQhWG0B7cxD
         q/kHV9KvQsfR2S0d6SCgnwTJPLAWM3Qv3gANdq8gRoxBwIn0LNO9wA4VLIlq5nNWSr1j
         y0Rm9o5qE1Dd+AxIbJuxaHnSDs3RiB1pUaL9kqbHYxsIVXcIgf3qX2O2/XnhG/w5M12X
         VvBkF0DSPzKsfYAM69dfL/+1bNy6cWcSgALHuzDuUG/2lWBQlLmL/pFb4FPvJ9MmaTpd
         8Xpj4ElR6zDkZtF4gQmVeMVuFyhswVZzq7muFzIOxTf4KWbrjcmKO+F2mreMRSziO+6/
         1GDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796431152; x=1797035952;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7b4icVPMs1GpeKZ3MXyXqp1kLqBJy0+UEB3RzwGt5fA=;
        b=vzv1Qa2CYTcFiJyBGib0nXLQ46wXKwJDUEVfyclscYFcqyW2rnAAVmIhjq+ebE4EBr
         X/kUvrq3sKSA8YGw8DRe585fDfYXoJYvMgd33adQ1/7Uuvukzm+yxoznwPe/2wgZ/BxN
         nYc1X/dQPTdRM4Lc0sLEjC/BpLc1OBy/1YhoI2I8zPdZE1vv4F/fpbtul/7V7JG0sx8E
         nqfXgNiHVLJtRQUjYZIGX8s9SWR//1HdIHFA9lxJDi4hjYJkt7Sx905i4Ob7sXkxzDg/
         OjjX1ImmZJgAW8tA5Rd7rRyR6Ot+2h3N52OWuOXQfXLYzYPRty4s68HfgVaq5GE08Jyu
         MdyQ==
X-Forwarded-Encrypted: i=1; AL+hErFk24X+4VIe8n0Eh0aVkxy+31BBXU0cXHhFymqGZsVOEhZGJFQuHDFuWhksRA5CwPx9jQJgymy9edFX9IbOrEs=@vger.kernel.org
X-Gm-Message-State: AB4q+uH03ONN+LCz7/ycDUu2wUg3NNDPsL4LzV9rylChwK5aIz7Lgwvo
	ad0thAPZ2AsFFs+HxqY0AZ/WPhZeCWi6tFlf3SWdDgJaSaN0gxoZBS0tnMx6PCVSasvQf+L/WvH
	7CGxBkw==
X-Received: from pjbqe16.prod.google.com ([2002:a17:90b:4f90:b0:3b4:3183:3616])
 (user=wyihan job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:4fc1:b0:3b5:32db:124
 with SMTP id 98e67ed59e1d1-3b5e0549415mr3332522a91.9.1796431151637; Fri, 04
 Dec 2026 16:39:11 -0800 (PST)
Date: Sat, 05 Dec 2026 00:36:38 +0000
In-Reply-To: <20261205-tdx-selftests-ii-v1-0-dd9f6b6fe20c@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261205-tdx-selftests-ii-v1-0-dd9f6b6fe20c@google.com>
X-Developer-Key: i=wyihan@google.com; a=ed25519; pk=cRi0fKzS5BMxlHyHY2pJv3w/1zcgfYKr6EYGYppdMYc=
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796431148; l=2913;
 i=wyihan@google.com; s=20260319; h=from:subject:message-id;
 bh=PJQ5iq4xFkcVRNOQBeL0oYz/i/H/6POeHvcIqzqhd9o=; b=bMJsf7pGXwsa04eXY19tRI9fDeEMXaObT2zmw501zTmc4Fox3Hq25GioYp4N4Wl/uwu50MAje
 oZpPFpcEKGtA5C4TLeCO5M5YJ7Tz2lR3+2cylq92UBnkRRdkhPko9rw
X-Mailer: b4 0.14.3
Message-ID: <20261205-tdx-selftests-ii-v1-3-dd9f6b6fe20c@google.com>
Subject: [PATCH RFC 3/9] KVM: selftests: TDX: Support single output in __tdvmcall()
From: Lisa Wang <wyihan@google.com>
To: Ackerley Tng <ackerleytng@google.com>, Binbin Wu <binbin.wu@linux.intel.com>, 
	Chao Gao <chao.gao@intel.com>, Chenyi Qiang <chenyi.qiang@intel.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Erdem Aktas <erdemaktas@google.com>, 
	Ira Weiny <iweiny@kernel.org>, Isaku Yamahata <isaku.yamahata@intel.com>, 
	Kiryl Shutsemau <kas@kernel.org>, linux-kselftest@vger.kernel.org, 
	Oliver Upton <oupton@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>, 
	"Pratik R. Sampat" <pratikrajesh.sampat@amd.com>, Reinette Chatre <reinette.chatre@intel.com>, 
	Rick Edgecombe <rick.p.edgecombe@intel.com>, Roger Wang <runanwang@google.com>, 
	Ryan Afranji <afranji@google.com>, Sagi Shahar <sagis@google.com>, 
	Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>, Xiaoyao Li <xiaoyao.li@intel.com>, 
	Andrew Jones <andrew.jones@linux.dev>
Cc: Jeremiah McReynolds <jmcrey@google.com>, kvm@vger.kernel.org, linux-coco@lists.linux.dev, 
	linux-kernel@vger.kernel.org, x86@kernel.org, Lisa Wang <wyihan@google.com>
Content-Type: text/plain; charset="utf-8"

Extend __tdvmcall() with an optional out_r11 pointer parameter to return
the R11 output register value for TDVMCALLs that return a single output
in R11, and pass NULL at existing call sites.

Signed-off-by: Lisa Wang <wyihan@google.com>
---
 tools/testing/selftests/kvm/include/x86/tdx/tdx.h |  5 +++--
 tools/testing/selftests/kvm/lib/x86/tdx/tdx.S     | 13 +++++++++++--
 tools/testing/selftests/kvm/lib/x86/ucall.c       |  2 +-
 3 files changed, 15 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/kvm/include/x86/tdx/tdx.h b/tools/testing/selftests/kvm/include/x86/tdx/tdx.h
index f99f4f63407a..9c2d7dc09050 100644
--- a/tools/testing/selftests/kvm/include/x86/tdx/tdx.h
+++ b/tools/testing/selftests/kvm/include/x86/tdx/tdx.h
@@ -18,11 +18,12 @@
 /* TDX hypercall direction arguments */
 #define TDVMCALL_IO_WRITE			1
 
-u64 __tdvmcall(u64 fn, u64 r12, u64 r13, u64 r14, u64 r15);
+u64 __tdvmcall(u64 fn, u64 r12, u64 r13, u64 r14, u64 r15, u64 *out_r11);
 
 static inline u64 tdx_io_write(u16 port, u32 size, u64 data)
 {
-	return __tdvmcall(TDVMCALL_IO, size, TDVMCALL_IO_WRITE, port, data);
+	return __tdvmcall(TDVMCALL_IO, size, TDVMCALL_IO_WRITE, port, data,
+			  NULL);
 }
 
 #endif /* SELFTEST_KVM_TDX_TDX_H */
diff --git a/tools/testing/selftests/kvm/lib/x86/tdx/tdx.S b/tools/testing/selftests/kvm/lib/x86/tdx/tdx.S
index 517727d35e75..ecec58b7c5f6 100644
--- a/tools/testing/selftests/kvm/lib/x86/tdx/tdx.S
+++ b/tools/testing/selftests/kvm/lib/x86/tdx/tdx.S
@@ -2,7 +2,7 @@
 
 .globl __tdvmcall
 /*
- * u64 __tdvmcall(u64 fn, u64 r12, u64 r13, u64 r14, u64 r15)
+ * u64 __tdvmcall(u64 fn, u64 r12, u64 r13, u64 r14, u64 r15, u64 *out_r11)
  */
 __tdvmcall:
 	push %r12
@@ -10,9 +10,12 @@ __tdvmcall:
 	push %r14
 	push %r15
 
+	/* Save the out_r11 pointer onto the stack */
+	push %r9
+
 	/*
 	 * Map C ABI fast arguments to TDX GHCI payload registers
-	 * RDI=fn, RSI=r12, RDX=r13, RCX=r14, R8=r15
+	 * RDI=fn, RSI=r12, RDX=r13, RCX=r14, R8=r15, R9=out_r11
 	 */
 	mov %rdi, %r11
 	mov %rsi, %r12
@@ -27,6 +30,12 @@ __tdvmcall:
 	/* TDCALL instruction */
 	.byte 0x66, 0x0f, 0x01, 0xcc
 
+	/* Extract out_r11 pointer and write if non-null */
+	pop %r8
+	test %r8, %r8
+	jz 1f
+	mov %r11, (%r8)
+1:
 	/* Extract status */
 	mov %r10, %rax
 
diff --git a/tools/testing/selftests/kvm/lib/x86/ucall.c b/tools/testing/selftests/kvm/lib/x86/ucall.c
index bb4a7215d9b1..4e4fb9a8fd51 100644
--- a/tools/testing/selftests/kvm/lib/x86/ucall.c
+++ b/tools/testing/selftests/kvm/lib/x86/ucall.c
@@ -13,7 +13,7 @@
 
 static void ucall_tdx_do_ucall(gva_t uc)
 {
-	__tdvmcall(TDVMCALL_REPORT_FATAL_ERROR, UCALL_TDX_MAGIC, uc, 0, 0);
+	__tdvmcall(TDVMCALL_REPORT_FATAL_ERROR, UCALL_TDX_MAGIC, uc, 0, 0, NULL);
 }
 
 static void *ucall_tdx_get_ucall(struct kvm_vcpu *vcpu)

-- 
2.56.1.915.g69d5ec7298-goog

