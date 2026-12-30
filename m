Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622059;
	b=U9YfpitG+EFgzJvpdzIK3uX15aKHGXRm8V6ec8SJtngVpkvJYGcihqhgKKo386tBxAaw
	 4NgHmVyaucvHmpvjQG7cLD8gwjDTqOLpZ0FkXdsvpAH3x2MVHjXdvA3f8afcGLSUViHIN
	 B1fb2SzqPFpeL0iou8g4x0I5XwatZaTq4Z9HgQ7QZ4HDvFNlGnDBQyhBu0PKnkEFAt3O/
	 08wvtt/ULbqGCclFJ0BRos9aV1lAPeU1yBqwMNmSnIMVMR7eGGQS8yIL5bYbFhKjHi9MN
	 ktsEmXX2VWHyheXdmJWsiCZOSABqQsV/hx08qZSGj/OOFSjBXUUGq2xjpAf14vE/Qzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hfZknyn4UM65tZMo8xyDKWpP9juAxMjn8e1KW63NGpE=;
	b=VzLCyXGHRxFMQiMJVFSk8o14ZVLmheuzeYne4Yee57X22WMyc6v+4YdJKw9EjIul3meY
	 pcJWPhzpLgpJaCteuGdCow4gad3xb2NEuYd7jrHDVr65Tb4DqcMgHHbAkEisH11IveGMU
	 lDpjfi/K/WxVkgoG6YKjHPy0a6n0QdzBMcF+jEel07iRdLuyK7Ab0rOWF4ml3BcFASbvf
	 zXNyEKAeSBHv1U6aprjVVSMIWmh11nk43oi1XH+c+j1hFp1o5jCv/+gQYc3yC2RIUl7Rk
	 +XgZ3lgbAMEwv4CWA0wdj7Asib1G7EULwh2sbygqh4iYZhrgyNUxxPfZd7XJ0fdIt3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=li3fsr5p;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9652606A682
	for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 09:14:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9652606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=li3fsr5p
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so47185365e9.3
        for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 01:14:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622057; x=1799226857; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hfZknyn4UM65tZMo8xyDKWpP9juAxMjn8e1KW63NGpE=;
        b=li3fsr5p9TJOizMgp2cF1KwVo7NLItBQ2qVYyUCA5Jl6VYMghQ/0syL6fCh4pAf+VF
         lZAGKYnWRHkGbggzHXW2X1IB8AGS1bQlcDefV8y2HkV5gLRcSocnYUM/PmPIRHiGy0yC
         jclziORcpbIifa91SZpPVaKGIUc47uRQtZrmmrwkNKXWPJdnWtoyXpgifUepwl02WXAs
         8Yf7unkn3Qusx3qvVGMlUqWWMchHxCqbG4klztXergL27VJcHxBRTumLwntu/UyukOLQ
         7E332/9lm7BYfzdlw5AeiziB8U+/s5W8w0/qdY0hYOFXvmPK7721QXUaj/ucUIUMevXL
         hy1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622057; x=1799226857;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hfZknyn4UM65tZMo8xyDKWpP9juAxMjn8e1KW63NGpE=;
        b=2XAq5LhnXO2FDp2FT9bZt9MA5bV/DAwtlN8zF5k2bCUL5NWT9GpFLuUlCcgIT8g7kr
         oRwUX2qLhq0T0pGzjybFs2RuT4OQz0lBpr9vpJ2Q/d5Xgt4AlViIQicbGnhTjIlL6pun
         O6EkUYU1/VoiER2t8IaPm60oCZx53L5g3iO/kpeuE/8WPC9vC/9wKOU51AIE+qIROVRp
         ZJO619noEfFT3l7dGx/BNVsYR4vuKOGd+EKS/kh9JswQsfkQiUSliUtAiqdgiBqAUYsa
         OM1JVHmI3zVZcm3b4ed1ifuNBn1JyDDg8t7rkNd8AVYbNf0TaD3apJIDUTmizaUaNui3
         opQg==
X-Forwarded-Encrypted: i=1; AL+hErGBQr5zRiH1cgbRLfsypiC8OFKsGyGgWfFxcVd/zJRWXALL4dNDKu38cyzm0YFbtiOro9OPRg2/9w+bbImEM14=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhYDlQR+9umPdHP1FMA5J+SxmTBoto92fh29JVHumhg3ujtPua
	5UZwoAYIGquxm4jlym/yhZaF6ot/ocisAtEcIqr+fzh+jtsn+58zUiqZ
X-Gm-Gg: AZFdTZcrKjt0F9SYsdA+QmA/D5xFbhyMbap40r47EbBzFP1d5e9ccvnzWw/6h0/Lp7e
	+bUJjkUqBAOAuO7TBjn1cBOkgku5fx0TRijYKmJIeNnCmTAKADS+AKh9uYUcG3b7DWrsDiPAuPq
	aaar80wheCtrR6WjLhiocav6cgcLIsskEgbSbNComD7DaAGayVM1gbjDI4/uce0VtPaMsU+wa1Y
	fOW92Z15gYbkuLuapQyAu9hcC7vUyiTN/JeuAMFsHQbswewcR+5HI/t4fdDK/BHchUuo4nhiHt7
	SDEDXgWfDskBKFeMGnqsLvzZHrxt2WbK9CoNymoqRMXe4ple5ffULvdvTbLVQie+GgKY9g8CYPL
	sJt19KNor9J/gOfCmLaV3ddGqJRmSB424W1oqQVwXGpSQmWKtXFFbYUByDo3mpaYPwJvMAcfO5P
	6xF/T/qo13BFqxjrZA9a81ezFeG7rYvck8napf10zKPcveSOxAOXfnTYlj2OihROmLJZcp03XFF
	yteHdaZC6lzc1CiWUJk9Hjn/JnorZQte1RQN5Lrv0g3wLMuPP4llwcqoNqhay73U0sMiEb1XDWT
	ujsdkMhInQcVROj3eWb+bP3XSGCcaKfrHN7X5w0+Mh76Fu3bGANvsms0E1YPmLbq+x20OQ7AKVn
	OoOOQCUUM/ytN/Q==
X-Received: by 2002:a05:600c:474f:b0:4bd:c336:88d2 with SMTP id 5b1f17b1804b1-4bdcf8bff47mr417535695e9.34.1798622056909;
        Wed, 30 Dec 2026 01:14:16 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.39.253])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bddfe1fc2fsm346351305e9.0.2026.12.30.01.14.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:14:15 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Marc Zyngier <maz@kernel.org>,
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
	linux-doc@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v3 3/4] KVM: arm64: pkvm: Let the host emulate the vtimer registers
Date: Wed, 30 Dec 2026 14:13:46 +0500
Message-ID: <20261230091347.346701-4-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230091347.346701-1-haseebashraf091@gmail.com>
References: <20261230091347.346701-1-haseebashraf091@gmail.com>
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

The timer registers of a protected guest are not part of the protected
register set: the host already emulates its physical timer, and relies
on the virtual timer to emulate WFI. The AC04_CPU_14 workaround traps
the virtual timer registers, which pKVM turns into an UNDEF as it does
for any register that is not listed.

Hand these traps to the host, as is done for the physical timer, and
allow the workaround in protected mode. EL2 must then stop writing its
own copy of CVAL and CTL back to the hardware on each entry, which
would undo the emulation. Nothing changes without the erratum, as the
registers are not trapped.

Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
 arch/arm64/kvm/arch_timer.c        | 3 ---
 arch/arm64/kvm/hyp/nvhe/hyp-main.c | 9 +++++++++
 arch/arm64/kvm/hyp/nvhe/sys_regs.c | 3 +++
 include/kvm/arm_arch_timer.h       | 1 -
 4 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/kvm/arch_timer.c b/arch/arm64/kvm/arch_timer.c
index 67afbcc..c5a51f4 100644
--- a/arch/arm64/kvm/arch_timer.c
+++ b/arch/arm64/kvm/arch_timer.c
@@ -1471,9 +1471,6 @@ static void kvm_timer_handle_errata(void)
 	if (has_broken_timer_cval()) {
 		static_branch_enable(&broken_cntvoff_key);
 		kvm_info("AmpereOne AC04_CPU_14, trapping the timers\n");
-	} else if (IS_ENABLED(CONFIG_AMPERE_ERRATUM_AC04_CPU_14) &&
-		   cpus_have_final_cap(ARM64_WORKAROUND_AMPERE_AC04_CPU_14)) {
-		kvm_err("AmpereOne AC04_CPU_14: workaround not available in protected mode\n");
 	}
 }
 
diff --git a/arch/arm64/kvm/hyp/nvhe/hyp-main.c b/arch/arm64/kvm/hyp/nvhe/hyp-main.c
index 0c023ee..9f24916 100644
--- a/arch/arm64/kvm/hyp/nvhe/hyp-main.c
+++ b/arch/arm64/kvm/hyp/nvhe/hyp-main.c
@@ -594,6 +594,11 @@ static void flush_hyp_timer_state(struct pkvm_hyp_vcpu *hyp_vcpu)
 
 	/* A hyp vcpu has no offset, and sees vtime == ptime. */
 	write_sysreg(0, cntvoff_el2);
+
+	/* AC04_CPU_14: the host emulates the vtimer and owns its HW state */
+	if (has_broken_timer_cval())
+		return;
+
 	write_sysreg_el0(__vcpu_sys_reg(vcpu, CNTV_CVAL_EL0), SYS_CNTV_CVAL);
 	isb();
 	write_sysreg_el0(__vcpu_sys_reg(vcpu, CNTV_CTL_EL0), SYS_CNTV_CTL);
@@ -606,6 +611,10 @@ static void sync_hyp_timer_state(struct pkvm_hyp_vcpu *hyp_vcpu)
 	if (!pkvm_hyp_vcpu_is_protected(hyp_vcpu))
 		return;
 
+	/* AC04_CPU_14: the host emulates the vtimer and owns its HW state */
+	if (has_broken_timer_cval())
+		return;
+
 	/*
 	 * Preserve the vtimer state so that it is always correct,
 	 * even if the host tries to make a mess.
diff --git a/arch/arm64/kvm/hyp/nvhe/sys_regs.c b/arch/arm64/kvm/hyp/nvhe/sys_regs.c
index e5502d5..40fbb51 100644
--- a/arch/arm64/kvm/hyp/nvhe/sys_regs.c
+++ b/arch/arm64/kvm/hyp/nvhe/sys_regs.c
@@ -524,6 +524,9 @@ static const struct sys_reg_desc pvm_sys_reg_descs[] = {
 	HOST_HANDLED(SYS_CNTP_TVAL_EL0),
 	HOST_HANDLED(SYS_CNTP_CTL_EL0),
 	HOST_HANDLED(SYS_CNTP_CVAL_EL0),
+	HOST_HANDLED(SYS_CNTV_TVAL_EL0),
+	HOST_HANDLED(SYS_CNTV_CTL_EL0),
+	HOST_HANDLED(SYS_CNTV_CVAL_EL0),
 
 	/* Performance Monitoring Registers are restricted. */
 };
diff --git a/include/kvm/arm_arch_timer.h b/include/kvm/arm_arch_timer.h
index 97f7768..8a1bf35 100644
--- a/include/kvm/arm_arch_timer.h
+++ b/include/kvm/arm_arch_timer.h
@@ -167,7 +167,6 @@ static inline bool has_broken_cntvoff(void)
 static inline bool has_broken_timer_cval(void)
 {
 	return IS_ENABLED(CONFIG_AMPERE_ERRATUM_AC04_CPU_14) &&
-	       !is_protected_kvm_enabled() &&
 	       cpus_have_final_cap(ARM64_WORKAROUND_AMPERE_AC04_CPU_14);
 }
 
-- 
2.43.0

