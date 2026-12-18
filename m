Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592900;
	b=DWth1guFlwfpMLJnAV6T2NyHg3Wt8nBZVah12Ldra86eG4pESs5S0eCYVbNxJbh0Yxio
	 Bt8zgaHyc2PYuYaExwZ+hFbHqubM3XYReh5CWvygiXHsxMJdRI2Xm1Qr2fb662Z2YBW6p
	 o0VQfrgylSESCE2djzrr2tgZus5F3lhulI1RckHVc3vNqnjI7EjxOOhhri+nvbgKqSYE0
	 JhirQL1O0WE/EctLEeHGg6e9qKfwj8moZHwYcmetaU3BMvZR+hpv7KW23cTWzMazCLoWR
	 kHhYzq8EJeqeB7H+NR2AXJ13Mb7dYtLRaY9Q7WKuhT8j2VKV3dpkiDiyDqR9xOZIg3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=eeXxs2yttyCoLbZ90Kff5tTXiE34q5+CYcD+3x6Si2Y=;
	b=oFcy2xEoLA5ElY1GeU9QTHk7CWjroGRR9M6vEpDqAYfMdyjhMOmjhO+Y5qaiED+0loeT
	 OQDGEBAHjLhVeCckGyqAoyfjaXJw08dXh6y8niFrajGCvLbnKALyWGmsEW7tPWphkgMXK
	 1VAub+feE0mT4c0HwUM3sCPo43oCZSYtxB5+CLMoEPTf6YNIGfM2A1QTfm0wwZhhoYrTU
	 51DJmp+uWQ+jTFLt7wZbJhbz2pl3fYVWed5b715kPgJqqFd7mILkgdK5htm8VWVcZ8h48
	 reiZ/sPKRQYZV9xFqZ6rCNfCX9ZyixzcrlN2Rem5pbATPYL9PWoSsYNzAdmOowNhkPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b="a/ZwUY8h";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 852D6606A32F
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 11:21:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 852D6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=a/ZwUY8h
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so1303092f8f.0
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 03:21:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797592899; x=1798197699; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eeXxs2yttyCoLbZ90Kff5tTXiE34q5+CYcD+3x6Si2Y=;
        b=a/ZwUY8hhYwiuHXQ8F4AbkrsOW/3S0qOFG50TENnBaraxJrjkba96fgBvLYO/MSMCX
         xp61pII0Wp+JJhuk6+YKxij/6udhEfOJlh3LNBzPqr+O/n3cVJAyCfIfkPUhAjyfTUP9
         30u3AxLZC6QZJwPmAvY03sP6aGmXwylpy9Ubqt33I8wL8R81uxa3ON0h/dZwMqGp5tWq
         1wa6B4839q4q6WN5WaMXdENawmpBRaqRKeXVqWBSE6GpbJLLUYcSf28skx8WxJEH8Uff
         TzIzeShpsmWlVNjFf3hYV9KJTz/pGva0xQ/LRbl4I5olbcWn9rsx1kTYqlGQ+z51f8z0
         bZ6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592899; x=1798197699;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eeXxs2yttyCoLbZ90Kff5tTXiE34q5+CYcD+3x6Si2Y=;
        b=HxajdlUOTQdJGH3HVsG69E26fQ9Wqx+TH9RUgOp5pqBn2MOczT7M3amA010aBLOD7P
         oNufXdSyS0LK90VtAoamoUA90JDd7gK+iSLVMoGRenbNSv8Y7TAjvgVFcYri8PdOKGfN
         KNvHoeVHKgS4OKQo351FaTxXTOpU/V/lOeIHXtnLrvK3Yxof+BXmFm/vmMe0OAqx6xuS
         fAh7J+DVhZgrMb+FQkUB/s5nLYI9WaRziSx3eHEYYMO2PACG2Vc9l0hW0xUgQXnqIwNt
         PFN2nKagZscp2FzeuI1Gm3bQ9+fVd+A6Akuu6N3rwDlBc7f3d0XN+CxP6Ze+PZ5QaOCe
         PHqA==
X-Forwarded-Encrypted: i=1; AL+hErGdM8aJ1ZUzTd7iK3YceuiwLPJXWMlBJMZWW8aE6OKwnZapfvhFe4ECP1Cjpb40apBmkQc4NW58N6GaPEfdCF4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG99D3xjQAM1aswkfReaaYbWY8X/jDcCoy2QYKnM1wMVGba5UYx
	CTF9lQEVrRDLUk2hPN7JfcRlp/1qUWXheCYVJpa48xoSY5I5cJIsMXR8Oe8yjWVh21k=
X-Gm-Gg: AZFdTZc1+eA2ghf+/TU2xDbS8EKS3sXaFoeCdUdNUcLsQ0SUMpb/bSgSdPI1uvmi/ce
	vhA1omEqvn68ZGARtRuGXPMqacZZYh2RqKb2Ty9PWI3tq/Q8nUdVBqW+868rWsQjRSGqtwu4PUD
	1HH8sBakOcUbdvV99t5Y0P80r2yHhotxKemPdkTTbM1wIbyT2A6+2XjZXOv9cTWPQir+gBegppJ
	aobDMywAtXZ6nyNiBvlH4oiOxli+UOoL2juJMC20qbH1on83fSXrGQw582E24e0JGFWWHNyQtYY
	wHvtTjaZuraHJ3srVsGMOxuQJosmpkbQJX9yCRRAUds6FurjRTiwuFrgPXFi53//fk55V5mUumb
	XvUFilIsprvKHkPwDcXfpeA5TtQm85zfnKXKqfvrE8rp212ZgrryVAgk2j48lR3ePblnODckjZm
	F5QtTWukqEHWsJgqVR5bsmHOoTVzixBLHgKPd1OMxtE3VH0qVeI6J02E6JPUVnjzl2BAKmM4rwI
	0s2HcvsyJBBWZqy267NHfIxDkD6QXSt+p6GKy9tQ7vBvu92soBFJX/6Asb2MnNSkagvGlYnCzbD
	zf29aqI9AUSLPzzIZLEDp47+Y48MO5d42eFUd5BVrigJTKlYuPGn7vpvnwDsAEc=
X-Received: by 2002:a05:6000:45ca:b0:4ec:278:9e1f with SMTP id ffacd0b85a97d-4ec1df53df8mr6600235f8f.12.1797592898865;
        Fri, 18 Dec 2026 03:21:38 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eba2ea9c6asm12308885f8f.18.2026.12.18.03.21.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:21:38 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 18 Dec 2026 14:21:06 +0300
Subject: [PATCH 4/5] KVM: arm64: selftests: Update the mixed REDIST_REGION
 and REDIST test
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
Message-Id: <20261218-vgic-setup-v1-4-b4fac7ab895f@pereq.eu>
References: <20261218-vgic-setup-v1-0-b4fac7ab895f@pereq.eu>
In-Reply-To: <20261218-vgic-setup-v1-0-b4fac7ab895f@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Eric Auger <eric.auger@redhat.com>, 
 Andre Przywara <andre.przywara@arm.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>, 
 Sascha Bischoff <Sascha.Bischoff@arm.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 kvm@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0

This selftest checks for bugs where we mix the old
KVM_VGIC_V3_ADDR_TYPE_REDIST and new KVM_VGIC_V3_ADDR_TYPE_REDIST_REGION
redistributors.  It registers a REDIST region first followed by a
REDIST_REGION, but it uses index 0, which is rejected by the index check,
not the mixing check.  Add a REDIST_REGION with index 1.

Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 tools/testing/selftests/kvm/arm64/vgic_init.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/tools/testing/selftests/kvm/arm64/vgic_init.c b/tools/testing/selftests/kvm/arm64/vgic_init.c
index 5752ddedbaf8..fbf79032d619 100644
--- a/tools/testing/selftests/kvm/arm64/vgic_init.c
+++ b/tools/testing/selftests/kvm/arm64/vgic_init.c
@@ -237,6 +237,12 @@ static void subtest_dist_rdist(struct vm_gic *v)
 					    KVM_VGIC_V3_ADDR_TYPE_REDIST_REGION, &addr);
 		TEST_ASSERT(ret && errno == EINVAL,
 			    "attempt to mix GICv3 REDIST and REDIST_REGION");
+
+		addr = REDIST_REGION_ATTR_ADDR(NR_VCPUS, 0x100000, 0, 1);
+		ret = __kvm_device_attr_set(v->gic_fd, KVM_DEV_ARM_VGIC_GRP_ADDR,
+					    KVM_VGIC_V3_ADDR_TYPE_REDIST_REGION, &addr);
+		TEST_ASSERT(ret && errno == EINVAL,
+			    "attempt to mix GICv3 REDIST and REDIST_REGION index 1");
 	}
 
 	/*

-- 
2.53.0

