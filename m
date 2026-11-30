Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028528;
	b=Mckg6z9hPAwCXgh22bfmH4eOKtYVxlVYPc1C/qaTdBnGzVBw5a+ecEMG8TAukcUVL63p
	 DlY+m6LGvA1RJUrE1fXzXQY/6Vo7qMWvCxa3wpJ6sAl2X5Rd5GdY0YLlXD1UK7zGWqVs4
	 3h3vapGlJV25HaFIg55BIovbkNpXysqZ5+1J7tNNezmkM70ZV7GE4Mdym4ZAeyOR6o+Xh
	 auEOK/N0IE2fRIh3AqD4Zol6dG7jHr/hQAtJcr8RC0gBZLbdoY8pK8nxs5LvK5zdR35Pq
	 3AhppPuc5cNFpIbl4Vm9FkuitTElgokDhphnX9E2cLTy+j4Z0dAP0cwiRIFLytV3E5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=1DRM/vpAPPvKW0KqhsCCesfCc6Ts8gukp17HEg6g1v8=;
	b=woMqmMwTY4iI8t6LMtJcY1stMBPX8PySlPNixkgZ9mf6TPxZd9dpcTEXuvu6gLg5Sm/C
	 bPgJqgWFoJxhj0yRz1jgEEgGLf0lKRP4z7fJrcjizTMnf+s3Vvy/XcyHaIfxvq080Gyrg
	 Wxpbg2dmBgGWChqL8hh8S2ncnxVw3uu/Ql4EUhi24fvmmG9i8Gn5aVTbl8r6gzqtTL0by
	 JYRYscDJoHY5wwcHkcQ+Iy924m4zlHLFYlaJce6Z91/HtjMGmU/JLsSzmpocqy/MfvOh5
	 UOqYS7HEiQn2Z7TSbDhXvtv2AmhRFplrytFWup3BXMpdrKHIdxGrPTwcxNpO6SGWykg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=PNNWrT8v;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F95F606A6B9
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 08:48:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F95F606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=PNNWrT8v
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so97166315e9.1
        for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 00:48:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796028524; x=1796633324; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1DRM/vpAPPvKW0KqhsCCesfCc6Ts8gukp17HEg6g1v8=;
        b=PNNWrT8vvWf0C9IcR70s1zX0+dicEa6xrnXTON9RnXL8AzO1QRCv6spaMTCGD+E7SD
         T6S475IBqLyXUVL1ocx7U1/g9C+fGxd14czFVtRGpnEx+3PU/RhZmuH/1r0ikAVIn8Lf
         5DA3nWrAz5qbL6zV1IOjWSXTtpazCgwMSpztUykVzVkpkyGSfgpQdM/ipqAwOQhDExiy
         ItD4d6gtJV+2Sl5hNskNYpTD8aFxvQZkUef9EP3wk5ts+DKBtUYvI2RqEwrh0ASjNgMB
         MgBiVj2uky2PBb0h6w1D7gsM1yFDA19hlWI3xt+tPJa58AKVExPuJScl0ScT25Bme8iY
         QKnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028524; x=1796633324;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1DRM/vpAPPvKW0KqhsCCesfCc6Ts8gukp17HEg6g1v8=;
        b=bej5trH2mL/GUHTcgP7sHMzHAQz6DctsrjqioILz6ZUGJ4pHEu7XZ+MMq77D+fAiL3
         n9tDo5SZx3Ac35W9Bj/9UUDfTppAwEmfq5nl1B9oQtLfv5vBn2STHeT4DjnQTJl0ugas
         loWNXxSBZKznEZ0fmkCMdWIdtrPzNVgIvV0gqlOZA/PptaVP/5AHtoOMcTNyjVHplbmI
         R3l3sgNiZY3xcSStvNuONxx99uFw8nbiqrIRycUJtC26E05KAXwvI8jyWYRRFKaoA+Mm
         K/a/mm+k79oUH/LAqcb6YSpkr62MCkZ/ppDhUNfDwWWS1hroeMgcWe2XXZSyTPEvpmnd
         7RzA==
X-Forwarded-Encrypted: i=1; AL+hErEZks/K6W8SPqGbNF4w6GG+Rvbvln1/eJkLJspv7QzG+rzqGFOBWwoJ5FplWz6tsEoECqoRRXbzFIUK8iOCGAQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9dIkR2AuZBPUFaVCMBlK0hZvlmpCNv6OnJ4beXu4D7jjnNRYCw
	Dt2hS9ZP02YDY4WQ4X+avHgTRrQnrAgAFqc6yRxhFkxH/1cmkaM49HrsHVD1d5/X44o=
X-Gm-Gg: AZFdTZe8UQ7MWMPhFOBbnaZ8cH/z6wUkveEsV3VaVCUpDP79FVveY5fXqrPwLIbBNyG
	Xutwt44lTDATIhL73rs17ZTeEpQiLlwyIY5DgmyDs+yydsIbXQng1wSDjQEy2hKJVs5JM1U1SRV
	RaZZynALp2VyPx3G07oeNSsFp+wA1RABzuocx+4n40yrhZonOJfbiYaJ+4BXlpQfv71IYUYovSw
	Hgwk1llyN1tysV+bUOyfVPdHPpsj6cDCI3tfp9ndNrWalKgVZQRD6JJ/LnUgNOPWVvKLXXDOY5Q
	+dk8shCkkSlIlyOGfTBdPdrEd07pPSnbSH5n0EP7YyVN4itCbO0UJwYUGbTUotot3tHmOR2nWxn
	tOo2K94jEfu0RNizPK2r9vY67y6mEVIqT8d3gpMYkWi27q0ZPRJZPxZqOEp6css98POiLaTBg53
	3XIAeNZ5SatJynxvVSQvLc+2p6ufDwKSxcItUsqElFbW2V+On1CrnRFkij0oLoIoHfqIBFw0Abh
	SbzoUu8/69GqvRJNZvc4z21fLfa0aQJYmWfBxznrHWOkBLtzEL8KU597OK9OWAHee5fj2Bp/WKq
	cntUbN6lDopC1vylTcM=
X-Received: by 2002:a05:600c:5246:b0:4bb:60ba:49e0 with SMTP id 5b1f17b1804b1-4bb88930707mr690379695e9.26.1796028523703;
        Mon, 30 Nov 2026 00:48:43 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442995sm966400675e9.2.2026.11.30.00.48.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:43 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Mon, 30 Nov 2026 11:48:19 +0300
Subject: [PATCH v3 7/9] KVM: arm64: nv: Don't deliver a pending SError to
 the wrong guest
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
Message-Id: <20261130-double_exception_v3-v3-7-864856664b26@pereq.eu>
References: <20261130-double_exception_v3-v3-0-864856664b26@pereq.eu>
In-Reply-To: <20261130-double_exception_v3-v3-0-864856664b26@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Rusty Russell <rusty@rustcorp.com.au>, 
 Marcelo Tosatti <mtosatti@redhat.com>, James Morse <james.morse@arm.com>, 
 Sebastian Ott <sebott@redhat.com>, Eric Auger <eric.auger@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Dan Carpenter <dan@pereq.eu>, Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0

With nested virtualization, when we inject an SError that the guest
has masked, we set the VSE bit in ->hcr_el2 and the CPU delivers it once
the guest unmasks SErrors.  The problem is that the bit stays set when
we switch between L1 and L2, so an SError meant for L2 can be delivered
to L1, and the other way around.

When we switch, clear the VSE bit and set NESTED_SERROR_PENDING instead.

This matches what kvm_nested_sync_hwstate() does after every guest exit.
Then kvm_nested_flush_hwstate() injects the SError again and decides
where it should go in the new context.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-229065@kernel.org/
Fixes: 77ee70a07357 ("KVM: arm64: nv: Honor SError exception routing / masking")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v3: no change
v2: new patch
---
 arch/arm64/kvm/emulate-nested.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/kvm/emulate-nested.c b/arch/arm64/kvm/emulate-nested.c
index ee71dfc4b861..d1446081fbbf 100644
--- a/arch/arm64/kvm/emulate-nested.c
+++ b/arch/arm64/kvm/emulate-nested.c
@@ -2792,6 +2792,18 @@ static u64 kvm_check_illegal_exception_return(struct kvm_vcpu *vcpu, u64 spsr)
 	return spsr;
 }
 
+/*
+ * HCR_EL2.VSE was set for the context we are leaving.  Store the SError
+ * instead, so that kvm_nested_flush_hwstate() routes it in the new context.
+ */
+static void kvm_nested_stash_serror(struct kvm_vcpu *vcpu)
+{
+	if (*vcpu_hcr(vcpu) & HCR_EL2_VSE) {
+		*vcpu_hcr(vcpu) &= ~HCR_EL2_VSE;
+		vcpu_set_flag(vcpu, NESTED_SERROR_PENDING);
+	}
+}
+
 void kvm_emulate_nested_eret(struct kvm_vcpu *vcpu)
 {
 	u64 spsr, elr, esr;
@@ -2823,6 +2835,7 @@ void kvm_emulate_nested_eret(struct kvm_vcpu *vcpu)
 	preempt_disable();
 	vcpu_set_flag(vcpu, IN_NESTED_ERET);
 	kvm_arch_vcpu_put(vcpu);
+	kvm_nested_stash_serror(vcpu);
 
 	if (!esr_iss_is_eretax(esr))
 		elr = __vcpu_sys_reg(vcpu, ELR_EL2);
@@ -2909,6 +2922,7 @@ static int kvm_inject_nested(struct kvm_vcpu *vcpu, u64 esr_el2,
 	__kvm_adjust_pc(vcpu);
 
 	kvm_arch_vcpu_put(vcpu);
+	kvm_nested_stash_serror(vcpu);
 
 	kvm_inject_el2_exception(vcpu, esr_el2, type);
 

-- 
2.53.0

