Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374109;
	b=pxGYfIzNINsgGte1ayG+6ZGNDNyfVL7xGuLaCMGIb5cQUnxCS32+IuFMWhzwEJ7y1iJb
	 Vc6jAbBiq1qdpQjUMRZcZdAoEExWcMfsgc666HKH7D74jZBbS5n49GlF4doqiV5Pv2bGg
	 JdCPMqRINKXDlqN+zY2eFdjA3D610HKA4QidNJndgM9aCiLGfmmYw1bWU6OMfoIWXt376
	 e1CgX66NNJlfKzGmbOrvQzw3QXblpZGJRTqVioZLEDR/OSq+wb5+uNU1nfgYIHeorLTbC
	 32+Lu51Wy3Vk1CpGYrRojTRCUu2mQuQuaO9odyocWtjRQETcMryYQtTCIkn/X/tvNWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=jsSYgT8A1+R0yRXM/Xa2wY5JSG9WjFCm8ok8ZCO+nBM=;
	b=nfN9KiNJKOPRgLcVAo/dGvGO8L3sR4a8d863qAD9iy++xbYn/sTd9wJunnczVzivRRXw
	 P6aOMSsSO/UE+ej5LPiYozHJZt4nnsA8ip/UjetEi/eAPRFSZ7Wn6AjtrlYxkMxAiGHeW
	 X60PsKRvmxnRE270CZdJH+NbEm5dUIJOnyumGY8WoIUVQSGPECwSSlMemPj/ySIeZMVDJ
	 /CRK6SLcm/8iOPKOeFOaJpvwfqjnEKlILq43J6SLzkpdw5igqWTqezWRZ10I6JAZlkGFS
	 TYTR+h0VFhAwTwvc8Tbisz2Nxej0Ro57v3BUZK3tzGnV9yxbJGjDTYBQpuHx12fMCmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b="MnS/+5p6";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66245606A682
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 08:48:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66245606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=MnS/+5p6
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-492f0a1b685so595468f8f.0
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 00:48:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796374106; x=1796978906; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jsSYgT8A1+R0yRXM/Xa2wY5JSG9WjFCm8ok8ZCO+nBM=;
        b=MnS/+5p6eVHgTLvOsuYSS29DEVKeXqLo1uqCM4Hc1UZUwgqum0uUAfmJgWhczbUSaL
         +tYQx7060VpIEn6VHoPlhkgi+rFLsEuUelAyn9jfYwXDJXYcZgjTrmkGVGOBmr1XPRC4
         As0Eq9+8uw3RGpRM5gsFgjPrb8c/OYXh7OLue4+UQGNA+2cpfpkHn3DaOx1lt6ovZaQB
         yqQ3GPho7QRi7AuKzYkOZKLOGt6Qg9cOKj5L7yKe2yMz5CClR9d+1qz3JYfzk0FIPNou
         WB3yske5EY/guYy6OczxxUJjvVzEcBLSs1VCVVYFIgnqSYPQEyV/Yxt8mD6ZTuGrgDvN
         ckcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374106; x=1796978906;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jsSYgT8A1+R0yRXM/Xa2wY5JSG9WjFCm8ok8ZCO+nBM=;
        b=Qd0jxHrGcGsW2Z6Ck/ASMt5iYi+1wPPEEPZIMo5o4wgpR4GItqUaDabaxjbhrNwcrP
         axfiEtAydi3Ihu3fhFjZYKMIhJyNm/pMwCC/nRDTcNAeKAC/+tZ0D7xPnoe0NRHRmGaV
         RLJkrv+Pm60DNWRePdV6P6X9/Rkh7SBR8476Aq/rjmS+037WXJvKxh92sVVxw0MQeZ1j
         308ZnI4j/wJeLvjPODAZ3JvR0G1yzD5bjqdHNE/21pg/yTDcYk4+AlHA3i7mMuW1/Y/h
         9DpnE6tRXMp4Ie43y5cGbLxF3nNXaPAyopv3oFBI2C40X00lARqmw1ICeItTH0YoaMjz
         rOzA==
X-Forwarded-Encrypted: i=1; AL+hErFnkq3r7kGdn7IF7X4OajZS68gxwYlOQ0qTbCQliJbloOPqyOi55TghLQkgDHF6OjnxH/g/B/AKFEGM2NX09rQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+s1ggiBf+FT6nWrabjBDCqUrO6e7f1ZRit9rlAkgJqgRy69PN7
	FNxyu18qh6r+AEJ5wrQYu4CcfnV1bjR030RZdkeikfT96rvcd1mteAy3egxen5XMCng=
X-Gm-Gg: AZFdTZd6rgtFiX8TolguKG9ALre+L/OakKbnRj4oTQsLrR7aAPBgugic5GFiXEW1Zwi
	Y8ny3+1yENg/HTSn3za06n6FST23Dij9ueIyprS6PTsYuBR9XpHjv+WFU8e/uP06pCPf+6WM6vA
	rxrPMmp4UVIFkUwGb1R2EqBSPKRYtLQQzSwFQGN2SIc7FPtBL8WUnH91Ts7t6d/FfCiH0/Auvdw
	2aw1QCCq3dSjYlUu2VKbgYNmF4G8MASeLV3JRDS56V5jJJ8KlJZIHKOBfmWm4c//iSaInHY3Rvp
	XbM0KFFmbd59DZBdDc4qYd0rlw9As/B//c42qg2KTPwstq6DPeyuH3D2fmcLnwM/A3WAPSU7+4D
	d3uKXfKG13Hu83BoikJXK2Cex47ZrTUulcpjeyelmzjVhGhwxGKe61aC+DfXOBAccJexGUA65D8
	3fXj91dwQ8UFtKhOTdJo3f+eGNcx7FKdVJiinnrAJhjNtMEOLI7zHVLezm1NcKFYLxxeeldYtAs
	OGGZ+9ejUl6BEbb+MqqV741bEl2598oul5B5uiBxMHBuIJwzckRJjKi783aHiGWXxXtjF2g0V0I
	f0qx0Cssd4J41gZgzxg=
X-Received: by 2002:a05:6000:4312:b0:48d:ba3b:af36 with SMTP id ffacd0b85a97d-4d1eb4f8c10mr2570871f8f.37.1796374106526;
        Fri, 04 Dec 2026 00:48:26 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm3826655f8f.34.2026.12.04.00.48.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:48:26 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 04 Dec 2026 11:48:08 +0300
Subject: [PATCH v4 4/9] KVM: arm64: Discard a pending SError when resetting
 a vcpu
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
Message-Id: <20261204-double_exception_v4-v4-4-523921511673@pereq.eu>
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

Resetting a vcpu with the KVM_ARM_VCPU_INIT ioctl keeps a pending
SError.  We used to rely on vcpu_reset_hcr() to clear the SError but
commit f1ff3fc5209a ("KVM: arm64: unify code to prepare traps") changed
it to only reset HCR_EL2 before the vcpu's very first KVM_RUN.

If we reboot a guest while there is a pending SError then KVM delivers
it to the freshly booted guest.

Clear HCR_EL2.VSE in kvm_reset_vcpu().

Fixes: f1ff3fc5209a ("KVM: arm64: unify code to prepare traps")
Cc: stable@vger.kernel.org
Reviewed-by: Steffen Eiden <seiden@linux.ibm.com>
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v4: no change
v3: no change
v2: new patch
---
 arch/arm64/kvm/reset.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/kvm/reset.c b/arch/arm64/kvm/reset.c
index 26081d273408..4b1917b48edc 100644
--- a/arch/arm64/kvm/reset.c
+++ b/arch/arm64/kvm/reset.c
@@ -204,6 +204,9 @@ void kvm_reset_vcpu(struct kvm_vcpu *vcpu)
 	/* Reset system registers */
 	kvm_reset_sys_regs(vcpu);
 
+	/* Discard a pending SError */
+	vcpu->arch.hcr_el2 &= ~HCR_EL2_VSE;
+
 	/*
 	 * Additional reset state handling that PSCI may have imposed on us.
 	 * Must be done after all the sys_reg reset.

-- 
2.53.0

