Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028513;
	b=EZI2uvg1ySryZhNoUU/sdkRlFDEDm8y/q5dXpo5FC3zBf+Uy0UbRRUxhPNCNfaiD4H1l
	 huqpja8dtOxd8yJs5dhA/dot+/VASshX1UDs+X85Dc946LN9jVsT10t1QWYB2n0P1L/8u
	 36g9m8qglRz1h7IJG/qo4jujNDygmcAMlFbECM2JdfWjR/+8WE9Oc/OhO+bFF51G8H8LD
	 uMYxUdHHlKVAh4VanvhgWej0u22I1RTndNAW8Up1QABY2RCIskKd3i2BGDXSqyOvt+uO1
	 eQ84ry7toukAH+pKR/l/LEkJp5pW5wQsNJVOyCC1hJrcWhTBuFtMn79jbxV7Sf15ZpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=WMH2o6WHNJQohLi1xycZEhuYENjvNoY0tcGLOiOzuOA=;
	b=z37W+UW+V/SWp8ElwQtoDxOYf7cPJSJmVRBbptBfGnJEPQvTC8cfYSPqLH58/Ea/olmA
	 eySU/0BoLWiJzDrk0GAAkv/O4kzHWuZF+iWvGGhY/2ullvMhad4xFhgqeTywbH8k95SCW
	 IbQjf38IMApq47RklH+N4JN8tCE/CupJsIuywiWYgmcEz0T82Igs5zLCDKRJizqY9cadU
	 t8wcKqdbvFwYf76wd6HiulMdRuUWqaO1g58jLJjjEon0zFOWTe5J1Da8piuiCKqW1qQsm
	 I4DKBNWDOV9M4Wd/4jEIG2map9IL4akY47bbkxj7rT4h9HDqkiL7TDhNe/sv5n1oVbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=GtMxqxEE;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2006F606A68E
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 08:48:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2006F606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=GtMxqxEE
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a357b1c649so5788841f8f.3
        for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 00:48:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796028509; x=1796633309; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WMH2o6WHNJQohLi1xycZEhuYENjvNoY0tcGLOiOzuOA=;
        b=GtMxqxEEvZ7EhQxHIq/NB0xF+NaE/xr9nKnsFVeDsDB7j8EqyeNLyI3Qg87QyjP1wl
         fySt7FME8JfeUu1CJwfCVT20CW+JfwqQmESKsCiS2n0aW6PrkFldf01M94u9ZXLFVPZl
         QEhYNBg0o3BImD0OhBU+o5TTjwNErz1ZMxAERes0lz5oUO0+f8xBmh4ouZy1tWaAw3BC
         oO2tFsfAfDsE4glHjvoj0+1vHtiY2WCEU+5jNCnS1q2uXSYJ86qeayAOx5XIq8oIkvxb
         1UEjZxV3nwIkT4Jo269DKl9PeKIVI4LzjX68NnMche5iJ4KeKjnEWJ/r/jc3rM7LbUui
         bbcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028509; x=1796633309;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WMH2o6WHNJQohLi1xycZEhuYENjvNoY0tcGLOiOzuOA=;
        b=JKYCsfLSbgmXCD89YkeLieEpeo+dPgWjyamufK59kku4vNlUnXfxF1J6+KlKrdmqSk
         rucSvIXjul3eKzUkPG6yNJW8Rp5eiDgUvDrCg0hzikgk67Y/ORHaBZEVJbLum20Idt/C
         B5dplbbkMU3bN9bF1EiD+XU54dXuQUO9OhOjPOY1qFj1wxtsutLZD85cDC5tEOlHeN7x
         9k5qkiR8WLUWTXZ0y+IyqC95RqGwGeMcYvUrk7B3opkvBIQWeEqS3Eqs3VZ33iCRW+ii
         1CJwXk4k+V+0mPUHrCHcHB4FOKvtF4q+uCX6kuPLzRtZxCMBdtcgN41+de2ZZAAH96Of
         OWkw==
X-Forwarded-Encrypted: i=1; AL+hErEczOa1mRxWMRZZ0VPrlj9A1ANBtnYU1Vq/goDr+ZN5KiY2ScnPd812DAX415JruyCRsrgaa1LS3ciVm4Yc2jY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+yDI+8ZG7j5+JQsiZR/BLbsg1HqsrJxJbhVKSfPUan7LmWWj0U
	OQxu0He29Bfstdb8BfTRErTqnMR17knOTp9VFuE2U5Vp/e0yHdCcBAdfOW5slkMdJUo=
X-Gm-Gg: AZFdTZf3Qnx09ssK+HzYAsfoqZSSsDSNFZawt1360eoNhUGBSYpC6hCv9WHtPqIB18x
	6JFtl20mBxq09Ibtmql4uKL/bPmEls5JGBk9MGiz877Jd1Zc24SrMDWGROrPRClytmMz0dnV5tU
	XH0g1CacuPhKWD3bZOjAD3P+ubYl5MM+61XUFUAmSO8kcQVH3pr+yuJK82+ep9LG6V6xTtLvye1
	ra4IybhJFtciDZ3zDNyRP6wUMHcDsKbuYJf+8UNUn30q+TJ1FPDSqc3Hs+4LSPAuL0qblbm5jQ+
	DbDh27tBViaDn2W/UNHWHEgmvK0LnqygpGhi2beb3qm8Tbu2MZbe4AIKMZZP8ib66dUYeCCEaby
	6ZE850/lbMpUBkvkHYDwZ3lxWyaW9rFXYBccOtw/1C/Zrh3I/8T+FBgrJ2sltP7kZj8EdRk5i42
	bq+AKYw3nxtXk1uI3qKJsmOROwCtctTiEtZrSJ3dbmNww22bab+4np8LHYRZeH50cwW2L6zF/3I
	4DVBQ2N6y261uHj5fN+6Km9X7tzzSamlZYVvSzGYAzktMV5N2/AjMquAmBk/ZuKIgf78ILdfZdu
	JPr4QXPKtxrgaWzmiag=
X-Received: by 2002:a05:600c:c84:b0:4a8:9a2f:d27 with SMTP id 5b1f17b1804b1-4bb8881f47emr677721945e9.25.1796028509513;
        Mon, 30 Nov 2026 00:48:29 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9065744esm518663165e9.1.2026.11.30.00.48.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:29 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Mon, 30 Nov 2026 11:48:14 +0300
Subject: [PATCH v3 2/9] KVM: arm64: Drop an incomplete MMIO access when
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
Message-Id: <20261130-double_exception_v3-v3-2-864856664b26@pereq.eu>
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
 linux-kselftest@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0

When a vcpu exits to userspace for an MMIO access, the next KVM_RUN
completes it.  So for a read, the next run increments the PC counter
and copies data from userspace to the destination vcpu register.

A reset should cancel the MMIO read/write access.  Otherwise the next
run will copy memory from userspace to the vcpu and increment the PC
which skips the first instruction.

Clear vcpu->mmio_needed in kvm_reset_vcpu().

Fixes: 45e96ea6b369 ("KVM: ARM: Handle I/O aborts")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v3: no change
v2: new patch
---
 arch/arm64/kvm/reset.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/kvm/reset.c b/arch/arm64/kvm/reset.c
index 10eb7249aa9e..26081d273408 100644
--- a/arch/arm64/kvm/reset.c
+++ b/arch/arm64/kvm/reset.c
@@ -199,6 +199,7 @@ void kvm_reset_vcpu(struct kvm_vcpu *vcpu)
 
 	/* Reset core registers */
 	kvm_reset_vcpu_core(vcpu);
+	vcpu->mmio_needed = false;
 
 	/* Reset system registers */
 	kvm_reset_sys_regs(vcpu);

-- 
2.53.0

