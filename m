Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028520;
	b=sHsmSXW4zfUiYiuy1Bq/kuObQEHSXtMcrCPJni03QC30fSOwgE201ALXvUU8COzMsxZy
	 MMTCFgJlLTz5P66FdyELpoSTCxuE+zwhoCtpyKSe6V7h+qA7DX3G0t6QiA2QN57kl/kGy
	 RBibx8S2LXsRRSi37IP9v1Z19bmN/6xXXUos9UEqusNbkFjWesWv8NAft/sM0CrGtJ3Go
	 MkKZghfOONyPQS+R/9o2EtthYl0KvZcw7di142need3+410RSjOYgMYXKEr83pHEcCAxr
	 PMIDYMaVrOun1ZZlGjcCZU/3ymeRi4TAyjdzM4qKIGQ99gbZ9PEYE+s23DOSdAP/NQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=nIHVmc6cVI6OaXbHsG/Nsd9cKZX4w3HTjqutkD5KvjU=;
	b=E/JHJGpd1ShrCvhLklg3B9w2uLVRWfV9WQKDGCcJiwYy4tKII6SRbmGDWHJikE2As3Qu
	 gFDbTzaMduq1jVmr9pfzvaNMHFicqwlRNKs38J2a9Qhe3tkkaIZF+7Mc1qb4uqogttOju
	 m/HZBuBqeG2mqks2piJM6wBB/dui1bll5eKKJne78XdN29/Qgn2inrta0NB5rm3B51A6H
	 J4lGkFLcenF69yjtjx4PogW39/S7XTgBE5ESXHxHXJDuxg6mNEmrg/Ph/FGSFmM3sSF7r
	 rCclIr2S4rul/UUmslZubITcEA0aXpjgnVJhARIYzJqMqCCDnc2R3twpk0EZK11GMmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=atnFxtez;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4B74606A68E
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 08:48:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4B74606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=atnFxtez
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so7143162f8f.3
        for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 00:48:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796028518; x=1796633318; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nIHVmc6cVI6OaXbHsG/Nsd9cKZX4w3HTjqutkD5KvjU=;
        b=atnFxtezWmgHF5mEGEAcOlYF2FwDjqaGUG8KKy2aoME/pwgngKXZpVzCu7sokKlhRT
         Sh8P5p081826CZbEmx4aD2v45C29PLpAr8FSbklo7BXWiOYh36uB5kT9+be/AlsOKOuV
         NBOI0QcLvi2JwFfUFLiqn4q+FTBuOaBFbqtOEz37w2epFLV9/HMpRjt7TsE8UpQH/Lra
         yNLFa1XnHk/PzVy8LoDYMTtUYhN2jt54+gx84+XS/HRid+BP9fIq6N45QaxWEt7+A6ZD
         NPLiyewqXZggwUUfF8MXsPmTuNDsGSY5EzpheqZUqEWDuwlCgqsGKTw9isNGYpQl6i6f
         qqcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028518; x=1796633318;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nIHVmc6cVI6OaXbHsG/Nsd9cKZX4w3HTjqutkD5KvjU=;
        b=FFOhIJp/Qxb/kLRoga3IHQSlNOXaVYRFPxMsanq0GFPyPDxDwP7tm9lPR2Zp9pUElQ
         V5hhm83bEcggVmpxNR1zSc3xnsAmV3c/XoT4ijMJebneFrOM4ovFMppO2fdqewvQoa0m
         0KZnBsMXw89CUOz3EVDbJ+SBDLKlT9bQjBN5/lcAD9O7prFhkghffK69s6YrV9mRmQKn
         HoSYv2whMBLuui+ZtM8Rt0oMqanV6nnln7FwAKtIIfxvKXH6/Sz+2G7ou0P6cF00J74Y
         v23rbTFSWPJvcAnDoONZ2jjYy8f3DQS30Oeyw7nJ03gMv7VhTXMxDyUO6jQ6ijLIqi1+
         KIGw==
X-Forwarded-Encrypted: i=1; AL+hErEFHh1kz0ggXRr5bD+ebEIwV3KFhjB8qa+KT7pspX9eBNhJE+FerLls0IZvqlhwbgKw5LawEy9t+5YsUEdXrU4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8aBndgeSLDZbe8CB9ldZgbmkmCV5FIGHEaOHipbE7e1bw4DGpY
	GcFcuYAox/VQxjUseKUUeM7C8NP1oHY05+Ds0AZ3plz6c0NsjPjkwp8mznTdbFKl7x8=
X-Gm-Gg: AZFdTZehiA4m3P3y9g+0ahktjE0DrOKSu/7lZ1Oi+lETWSxQMhnBmTRSTlrM9bEs9eV
	IcAiAkCymS8i6SFudvXnbip2/TN1/+f5zXR+7OVzh2VV3Nlv9z8Or82wOAyTp8X3Khv7TtPsTJO
	PUB8iSJlQYNO/Nq2SCrkQtu22UZyEntb2YUX2h5M0MGubeL7G6YmTUUHFqkTmRIoEo7yiAjI4BV
	HMh41OOqq625pmnU4t8hNOk6UptfgMiyGm4dOMysgscTSk+yODXPPOyNdWKuvq1eFtUJDo9H8J4
	i4U+wCov7EhC535vFExl9lR8Dcm+Goxr2Ok84xO5uoGgjKzeRvBbpwQcuU6p5IAmYpNSWbAoDO0
	rKa5fKplMYiBhwmUVuu/h8J5eIGedQE+dN/J5zovwQEeQm0AOaKFktwl/vrmZaj+mX0Fk1PllP4
	6AADG8mrB/mPUUu7UExHzEB91xSSlt5mQTfeWn9AG54liQ454Ws5zSTfwyC6BS3co7otCc5n6mh
	l6zDR1BDUjnKzT7wNCTvcTW/FYSROfY76xo1x3fIFHVkS8dl2Jf0cztqLwt27zQUNI7726GvnLV
	fVEDL325drn1N+Qvg6XP
X-Received: by 2002:a05:6000:2881:b0:491:ef0a:1f5d with SMTP id ffacd0b85a97d-4be2d386aefmr20426362f8f.39.1796028518034;
        Mon, 30 Nov 2026 00:48:38 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe48sm57666215f8f.23.2026.11.30.00.48.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:37 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Mon, 30 Nov 2026 11:48:17 +0300
Subject: [PATCH v3 5/9] KVM: arm64: nv: Discard nested SError in
 kvm_reset_vcpu()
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
Message-Id: <20261130-double_exception_v3-v3-5-864856664b26@pereq.eu>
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

Vanilla KVM stores a pending SError in ->hcr_el2 but nested KVM stores
it in the NESTED_SERROR_PENDING flag.  Clear the flag for nested
SErrors when we reset the vcpu.

Fixes: 77ee70a07357 ("KVM: arm64: nv: Honor SError exception routing / masking")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v3: no change
v2: New patch.  I split it up like this to make backporting easier.
---
 arch/arm64/kvm/reset.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/kvm/reset.c b/arch/arm64/kvm/reset.c
index 4b1917b48edc..1899d927164c 100644
--- a/arch/arm64/kvm/reset.c
+++ b/arch/arm64/kvm/reset.c
@@ -206,6 +206,7 @@ void kvm_reset_vcpu(struct kvm_vcpu *vcpu)
 
 	/* Discard a pending SError */
 	vcpu->arch.hcr_el2 &= ~HCR_EL2_VSE;
+	vcpu_clear_flag(vcpu, NESTED_SERROR_PENDING);
 
 	/*
 	 * Additional reset state handling that PSCI may have imposed on us.

-- 
2.53.0

