Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405200;
	b=xqiM2t2IAKhc16fFUwC51+8q+BCLDGknncIJdrdiDOw4p4drRbr+qV1Kk9ZrGmWyNrD4
	 SlqydhdEs/N9AWnu+OfwDeuB9kVk3sUhq3lUWeunkpk2TFcmetmA1bhLBJyfYbYsV5EI4
	 B5vNS9hPTCUDUR3QshhEVIo4ZzuGIN09xAJTDIOS3eOWjPbByhWrTfcshtKegtNY6V8eE
	 TnE78qgqc9f5qqtl31JI9gpmraZ+w1zY+B2YFZFYRlf/xrqYEY8RiUhs4yxd36/2o5p4W
	 BmdKk9EQ41KuwhZVoUVlf09W6Pbl+7ReIuUbO/uSCxYTGcLzEexhhr1us4JU2vuYSUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=jk+Vtw4c4mhCujHLLSvu7jRxShYsuHJLTSh4kcELXcw=;
	b=0hkGHYieMPX0kXOQkhd5s9oEV4BZ3OgN1L/IBtSpA+lbvRLTyy72HU1hjiR/Y4tgR8bh
	 dwTpPvDDsCpayAiMdQJ2TOziMu+ViUo+dtwu2vOdcb/MDlMWEumgwe1zeMDaPYE8TPc20
	 Jg45RHnKSCWGWsCxw8l3fF/Wn3iRhywF41MsC06cnYl2WxcXiuhNaeEPFmy53Q+Dr1/5H
	 M0H1x5akdo+rRNRGjcXvr9uYhmM8Ew/3CaYmFFtENErZVg3CZjWrnue8XyxjarsKEdfc1
	 r//O1r4SrlSezecGvXl0Sd1dNLUlaa0NCf2qPY7k4uXMLKbqmohkoe6jMruZHphaK6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=XRorO2AR;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 927BE606A336
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 07:13:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 927BE606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=XRorO2AR
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc28257948so15223925e9.3
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 23:13:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797405199; x=1798009999; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jk+Vtw4c4mhCujHLLSvu7jRxShYsuHJLTSh4kcELXcw=;
        b=XRorO2ARY+r3L5+RxfNzPnAqQANA2NA7/7S5AArn8qEEPZXPzUH/PRUA9KxxdVqWd5
         1idqjFNEHLUQ6RQGRIr+UQ12eP/H5Pok02QcKZpbUA+yeP9SmcAgmnNH7AeYTVLUBApi
         xhT1sDxOVj+sCLMcnqaA+a7o1AD9ssoXXGKNaqVLZ0ayX4BERXyXLH4wGBesLV7dIpkW
         gJfLDuJ8uAw3pOPo9af1cgWO8Z/qirfupuoKOrpsQBSWsvQ9Jrio1j2UcBZYBV9Krw3n
         uppL9tMf26ppTW8YsmKRmr2lMPAJdq7dH5m1BbtSR1QDHfgeIMPf2esh0xdMToTRZ+KZ
         ac/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797405199; x=1798009999;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jk+Vtw4c4mhCujHLLSvu7jRxShYsuHJLTSh4kcELXcw=;
        b=20fFM3HcMMZOgZaVInA9HiNTy1MQp6kzus/iV3PPfyYTJ8XaVry3LYRQmxm0xG/CSs
         pp+1riq6XAb221SFKg6vwURIdx7esXvQ6KXgy7cdUnQvD76UmFJptLCfpAvDvg8WWEfV
         er0pN5qoQuDN/4t00pp2gWGsk1BxJyUxKZQZ2uA5IqWYERNUXLZipoiFcwgBb24/GEh+
         T75EXSV7nlNXIBmQRXJGdct85jIHIk3wxE6w6nl38pKsbx8Fe/gqv19FYZGmCavZh67B
         /ZC9E2vcGji1yciTz6vJYxr6vCMGMlWZH1/n5xdlBaN87kg+YLs/Rv2u629FbJJYqYwK
         wS1w==
X-Forwarded-Encrypted: i=1; AL+hErE30YbGrf2Dehv15/hHnEGAriJMYJt9PWxOjyHFjzp1ES1+7E+ThUESImSS3Dy8l7fvjPWd1fCcblep3n1ZI2M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFJFUm1HgRLjIX1fK/pc1FMUssOOFM8suyJ65pjTBqKrxYvxPr
	QYlJzA82rMCfZ7yfXXkz19vkwGpWWcftdybicwAkafHb9f765Ova/R+h0vKJzMwnT94=
X-Gm-Gg: AZFdTZeBCAGEEKeI9qm9N8FiMwLI1r1412tNqUFXK1phgFn4FDVeGhtGizYUZmZ+txq
	iol3TRUEbrJdnQXSPvv8Xv0OoPWr3CzokLsFn0GyPX6q/vgdhGw6L1D4faCNW/704ntKmCTqvCu
	vqcUzLl/L/CsVflclZsvPUW2RDNbHpBnU76x0L5BoezreDKfDYdY5qWt1QVUN1/B4kAJqz6m484
	GvTE2NRTqZrop+yGTVYtFcHBK+Ro7j+XFH48QvGcFBYt6VHMWkk1258i1tvJfuGYwLO9yYicPpv
	vYK4fBV8Dj/JjgDTCzOGPqZPvdEtYBGLmCV25AzV5DTJjjvIfkWlde1SpK7tVdr16BJPOeJbouV
	WFlKKIZjaMbgnEowrYbCfBa7OVnCV354d+O7ktg8TXCKY63ldnGm+TNeP8b/m0wEXkShO//ev0t
	VGwBByLviDG0AQfW1gfG8i7bpNdY19vLCAXtlwjP6jS4YHq9inlS7R8t7WmDh33oFyaFZjKsw8l
	fqGe4ALGMgJburW9P53XrNxVJPFgWb6YhIBgt3ThMDCZWrfzJpszUnSfQ8WtvT6MhHrdbzghKua
	v47byhClWQ9xdj7nLJD+rdRid7fdB4JWJEReCF0P3Q==
X-Received: by 2002:a05:600c:350e:b0:4bb:5f07:10d7 with SMTP id 5b1f17b1804b1-4bd92e614eemr28872705e9.26.1797405199013;
        Tue, 15 Dec 2026 23:13:19 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5ce08sm3597529f8f.21.2026.12.15.23.13.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:13:18 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Wed, 16 Dec 2026 10:13:10 +0300
Subject: [PATCH 1/3] KVM: arm64: nv: Make non-shareable range TLBIs UNDEF
 if not advertised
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
Message-Id: <20261216-nv-selftests-v1-1-edf9df930080@pereq.eu>
References: <20261216-nv-selftests-v1-0-edf9df930080@pereq.eu>
In-Reply-To: <20261216-nv-selftests-v1-0-edf9df930080@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0

CPUs which support nested virtualization also support range TLBIs.
However, a VMM can turn this feature off by clearing ID_AA64ISAR0_EL1.TLB,
so we test for that in kvm_supported_tlbi_ipas2_op().  The problem is that
non-shareable range TLBIs weren't checked.

	if (CRm == TLBI_CRm_IPAONS && (Op2 == 3 || Op2 == 7)

The "ONS" in "TLBI_CRm_IPAONS" stands for "Outer and Non-Shareable".  The
Op2 values are RIPAS2E1OS (3) and RIPAS2LE1OS (7) which end in "OS" and
are outer-shareable.  Add RIPAS2E1 (2) and RIPAS2LE1 (6), which are
non-shareable, as well.  (The inner-shareable Op2 values were tested
earlier in the function).

This probably does not have a large impact in the real world.  However,
I need it to make my new selftest pass.

Fixes: 5d476ca57d7d ("KVM: arm64: nv: Add handling of range-based TLBI operations")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 arch/arm64/kvm/sys_regs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index c84182e2d569..ba0a56f6550d 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -4110,7 +4110,7 @@ static bool kvm_supported_tlbi_ipas2_op(struct kvm_vcpu *vpcu, u32 instr)
 	    !kvm_has_feat(kvm, ID_AA64ISAR0_EL1, TLB, OS))
 		return false;
 
-	if (CRm == TLBI_CRm_IPAONS && (Op2 == 3 || Op2 == 7) &&
+	if (CRm == TLBI_CRm_IPAONS && (Op2 == 2 || Op2 == 3 || Op2 == 6 || Op2 == 7) &&
 	    !kvm_has_feat(kvm, ID_AA64ISAR0_EL1, TLB, RANGE))
 		return false;
 

-- 
2.53.0

