Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798873949;
	b=Xt+Ytp+AF2jIhQ0jC29YMpkfhl6XV6a7P1HYoML4iKZxgs+KqdBrq3Ikrt+OQ8IVlW0j
	 5KRXXT7kH3c7tHNxat7l8FnJhnPUFHege8CXnGAHV4yVPH4xghjSugGqFGVF33OLNHo1I
	 WJ7utp9mUHZfu0FLhUjuwMzhsSI8ZjNDtrSxgNI+WZ8rO1C/BaGPcbJciaD9Iu5WtTun1
	 B01TZRG6E7IeciOSZYJ68wFjxtFUlBT5AiYtVu2gw4FiadR1HkQ5Gm+rARscWpAgfazQZ
	 V78XfPOTMFW5QpProaqdkjRLmDwqJmZNZA2cf8QR69osXhamZ5x05/d7BL91hl87HUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798873949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XtxStI+NXlyAxTY0gz/4xdbZ2IMJZyF7ZQlekPxa9Z0=;
	b=Xv6o/zPnXlOIVoPpKiwZfLKS1S+Lnp6CtenLm4+I0kfzHURyiriAh+7hTJ4uopNyeFZ/
	 uimyxa+1pS8iysgyC9FVG65RRGLqs4pdj7ED/O5B1P1IeTRvSyJZ9NwQ7IYMlGL+94c4m
	 4CUCQYJXz6N3dkefYKCUyOdBMWrBuPaZ3C8vEunlzwDkuTWTysOaNyeBH/2lPDWznrZxi
	 5DhQ9tvXAyEggNBYo8u+0lCypAGYUEz+3/BM434iJjWrwCu0WvZzooWR+fb0kZqQ+CxWt
	 ntRKpVqgVLg7fBhT6lg2LYCr9HNqDB/7XLVew9q3KZFN2h0ADEvH9BVQD3Q9rKysJqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yhYsE6S3;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A362C606A685
	for <linux-kselftest@vger.kernel.org>; Sat,  2 Jan 2027 07:12:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A362C606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yhYsE6S3
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f16b711e33so3337404f8f.2
        for <linux-kselftest@vger.kernel.org>; Fri, 01 Jan 2027 23:12:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798873947; x=1799478747; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XtxStI+NXlyAxTY0gz/4xdbZ2IMJZyF7ZQlekPxa9Z0=;
        b=yhYsE6S3kwipIjXMwWZSl7LQpwzzWnEh2r/p2/E9cQzPt7lBb8E29uXuTUFCkhk0vb
         rkNNk0Zjy5rISlBPKij4RCVbGt0y4yj0+7V4S2+ef4CpUt0t3MmWlhJ5FKGFthnXdop0
         lJ0Z/Rns7nzK2xjMKLG95tWC9Z7lsjlRozFsGnTi/tuPiSTnzXjcL95MMNORkuzua5wg
         yZbTGecfhR7e6m9R5NkOctdfxF7NZOFI5mWDOfdhgHU+a4HDtEH8T1Tq3iJrPcb2AlEC
         k4xdEu6WD///S25tXdaDQdETe4ItIoKaRrNy0yI4Yqw3wCRpLcw14YgL2ITfpqIO38nR
         nIsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798873947; x=1799478747;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XtxStI+NXlyAxTY0gz/4xdbZ2IMJZyF7ZQlekPxa9Z0=;
        b=kTclmExECmLPAkpmGdi0CK+yzuoQMUC2u+zGoCaARhzydPmKJg4wFme+1xg904Y5/L
         dc8W1Xgy6OiEIQgMk8s32vgnE00tXysrfNTnIG/ilK8XGMDL66Wh2PxdQQKWeJcukPS8
         wbftxiCucqkGgTEMaJTrqcwxU6EmV2Jf6gx7q9TA14GRQHmylH4qXqihCH+U5Ya+1uy3
         bnsmwQ9w3HitVemT0viYCHY+mKgBnZqpujjKaPiG8UjN5UUJFVvPj3O6Nbr/SCj6hPo8
         G10EdCE9sI71c81qsvmNLv292M9RAR1PNmvGs1abznEaumzKcb/w5fuUcrDxWI3V/6ZG
         5kpQ==
X-Forwarded-Encrypted: i=1; AL+hErFesJL6aWzrxwqTR06rdIWG3Cq64cm/h55A0drANWZHesCOeogNSdGmFQq0L7JwtV9pbogAd9sM2PNuk7T0pe8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmOu+jW1Ws062BjE1V+3kLsik+Vr0DEog/j34pxIQcHbBj5mG+
	FDOOiVOrnGOBaUqWNtLzlpoewssiDfcKYC4vptAmn+hoI47OzZ1JkaaC
X-Gm-Gg: AZFdTZeSrmZ5BYksCLIVaAmluY6Dy1rvFTCI3KZ8uCdDftXboll8IiprvD+3/LsZG/e
	kQ1FMirCEIXlIuOWefFP8BDwA3dAUGjimXcnDY7K2LqA8e+Q0vPHcj+owyjwdKw7rb6AOebk/HM
	nFiI8dkoGT5vP3slT+BIjf/gv+dEaJsJBK1MFLKt1LG0jAmHIfcYbCtYaZjolyPASR8fgHnKcRi
	QxqaUzFmGtm+OgWztx8HUkSahmYfmLvK3ae6epkMaz3LR1JG0ndZijFW1RIMW/CP/CE1clCFMRg
	F7VcwO3XNBjPcVfToDGxbMsOPtvmgfu7+7YXMjehu184d4jOss/ndCetdqa2IEC7Gy+wlSpwSav
	getAVkEnl4e2JSOO3GvfnHSJjdRwJAkZbQCXf7G31uXC3GcvURddnbbd8Gmejj70PFrmhlJSI6q
	+PSka8lZSbCdDG/XpZpQAjs0YnF3Lj7mucB7bwGtHW5mfqIepFtQ33v47JY9QHenpjcJNFddFwj
	Z93/+BpbafoM1/swnP5CR0g0q5SzwiCrSSbtnWF2FHOhcaWxnhxFypvijxOap6ePfEEIJVuh1Qk
	n/PNHMQhGQm6Osq6ZD1UykZbJ1kF7OW/sf/mqU+NIMgjsQCRgk810ldhhiQuspibuNG/5vkvIc0
	th6jzv7WXcXXGLG3qamug99Lr1GrCajsiBBE=
X-Received: by 2002:a05:600c:4f49:b0:4bd:d20f:797c with SMTP id 5b1f17b1804b1-4bdd20f7be9mr485613835e9.3.1798873946946;
        Fri, 01 Jan 2027 23:12:26 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.16.242])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm728456775e9.0.2027.01.01.23.12.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 23:12:26 -0800 (PST)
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
Subject: [PATCH v4 3/4] KVM: arm64: pkvm: Let the host emulate the vtimer registers
Date: Sat,  2 Jan 2027 12:11:57 +0500
Message-ID: <20270102071158.347246-4-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270102071158.347246-1-haseebashraf091@gmail.com>
References: <20270102071158.347246-1-haseebashraf091@gmail.com>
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
index cff273f..547f1e6 100644
--- a/arch/arm64/kvm/arch_timer.c
+++ b/arch/arm64/kvm/arch_timer.c
@@ -1472,9 +1472,6 @@ static void kvm_timer_handle_errata(void)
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
index 891ff45..640a91c 100644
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

