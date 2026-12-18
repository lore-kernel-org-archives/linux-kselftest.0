Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592894;
	b=L0kgwgFrbt2qsXdoqXe7MCHPjrPPNL+Vk57XRT/YHTR226zAY3b8EUbfsYbUmb0aMnem
	 TnWdW7cpaTDd8gf/nr+I7HMV7oLEvmLqI+XqiTWgFnw1vwyfyqPnibgSjJPWoZGz4XeMi
	 WN+oVH+3dcrV3Yd3bt8dvLSO/g1txqg3a/0BWAE4ZSdB84h/JY5KRMGKbVgwN+Fw3GqHd
	 tEOrQDGYVBIH+a2z67FFi9JTDaWrNEvyBgCJ8kSjjw/4d1s38n4VXx71xz9Z/XI1R5XGO
	 NJUkz2FJh3GCZbgS99pZA0X0zQnEjA3tWKdzvpc1FyMIwR7knDLBrCbAKSD4jrtcxBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Omdsuo1R5XSyAIraimZ6AdB2lZ8KGNlAqTetF2RD8Pc=;
	b=YNiikgS1Eo67FtaLDB5m3dOKgzDYNJ6uodQeODjcv6oct1h6zADGFamBPtpN8IoVXHlF
	 m2u7i0Lqdy4rbWrvsv9/Gb3v30UjrocVsw90jpYNrhLyEkZRrtopryp+tOI5UwyPgdoTN
	 CmgtnzGsyrg8CiYXQTQEBR5k21f8n5PMDdaYQIiTdse8tJyqlWTtr+qWM0Efntrez+L83
	 a032UXO9NjatX22QioWojfXZucg2mCaSRAFFRXoQAvLkdH2GSPWgVSIk5JL8T8daCZ61m
	 H2EZ74N/WGY+XS4G674Ml0obMReGIuoHVfquw49cVqG0q2eIUmKQpuva2njexEz2SjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=Z6oH60Xl;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 730BF606A32E
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 11:21:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 730BF606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=Z6oH60Xl
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ed5ab3b0bfso544143f8f.2
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 03:21:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797592893; x=1798197693; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Omdsuo1R5XSyAIraimZ6AdB2lZ8KGNlAqTetF2RD8Pc=;
        b=Z6oH60XlMBdEAuZSIGkyv2fGWPEh35CO8Pa9pr+fw1L3Zn2b67SOi4ukwbiqOpIXob
         QL4ReLwmkNXHjfmzdsQtYJGXfx15NDZ9KIQwaj7u9bplUWP4kPsW8odKjwXfit1kFfT3
         4Dtly/Rwe4A5VoIMxluZGXRMoETfwx6m5IVSgSACT6/cZXA4T6KcakxgHH59OojolysY
         2XJxrYos8+pU1WULJKundqB3020Zea5c26M8Patd6/XoLnOkMamlRoSlZOJ7dG+QaKLJ
         QyagkgnDRCEAo5lmEraJv6qESwC3mwIYd298Wjupi0xseQPTaafJhg8MaTOMIOIBRZCE
         LJ9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592893; x=1798197693;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Omdsuo1R5XSyAIraimZ6AdB2lZ8KGNlAqTetF2RD8Pc=;
        b=fGBjVYjsUXAKbTJOI83+3Sk6D5g6SqKksO8oyhBOZJEn1ncuu1Y+oS4p7Dv6Q2Lxtv
         bzOAFie40q9LXYg/5FyfGBlQWtjLDOcDoYjk42WMJIK4+VEkLQPRDIeAEzhTwYUWlCZ0
         cW4iTJ0Ll/7Ohx1ifHab8DxsmF3zZU1JQA2DT60vHZS1b6GwPnnMhU4WHLtoLpSXq9M3
         aWnkzRxMV4SGHO2kiw0/bN8jAW4TwO5r0DwN2zMsQ6rctUuaG2NT02KpTMiYZeH3ILJb
         I2O+JHXorpYPGdGgIbDv4SNPQS/+zfpJrM0eScDXfRT8CfTZ2yp3eIii++L1MeOVT3Z+
         v8Sw==
X-Forwarded-Encrypted: i=1; AL+hErGRX+8PSmopX8Ong3H/26V/QUkKQc7qivdi64xAh7cb/MPJImy/qV3u4JgOBdmOOm0J4fGOdIt9dFzSuweoq4Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLY1R4pSLum46Wg7tUjQNVNwcCiBC0d1tQjYwH3Xi9gjK4t1Np
	FSebBGKt4/vVkjcXva3OMYEMzGRxEWCGh+p+VySqeSKoErlklAcK05LAhNscNVvdpw4=
X-Gm-Gg: AZFdTZdhCg9AK1VE7+lAoU+rzxxa+JlXy/QtUYX0lwmWKwqYHa8nqU1r5dVnwxsVzC0
	BAzVqiDmb3FJ5RkAvPpS2EFg7rr/mjwGCNQfMKxHxON+aFaMaTk/NPrt4ZsdMuQAOJ8uBge8MDS
	s9wbhwgie0o/e+u8ZPAWBssFk1VQC7jwC206lGtZW8LM3VE8cBaVLReqBD/SjL8bfVKCZpksyIX
	xhpSBSKykT7w+u76ONIMRh/zL2ovHYSsX82rABWBHOJ2nLYGRC5+hWFLA4Qb31iFHJuk6kI6FcC
	x8PCFfg+WxO19QQtwDOa8CLDl3DkW27hJhC0BFlFh5g/FitLr+f4ysl14jAXkkx8w7Bxn4dsmX5
	qYd/15mu01UvhuYGgUYO6tsGZGwIsoLJ3du3x0pcJdt8crXmOip1Ct71kRjh8KuMnSmoRZJRe7S
	4xnPlj64YXSlRqOo3hsJ0cSYgrfsTRLuSjlaFbTjQRGvFsuWcXnRS7voz1dc8CW8mbFFMOYCGkm
	kxPlwPE3wtPkG7pbLd/NQJAqa4SZubXtfezZCwXNQWo6/ql1lcPTKpmrrQQREcp/uT2C1pV2f/X
	SDAYLa3F993LdDgjjrJfggyYciHTA4XN/xSkrVTumg==
X-Received: by 2002:a05:6000:2307:b0:4ed:b3d4:4b4c with SMTP id ffacd0b85a97d-4edb3d44bdbmr1980497f8f.5.1797592892799;
        Fri, 18 Dec 2026 03:21:32 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb6d1e21fbsm14758960f8f.47.2026.12.18.03.21.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:21:32 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 18 Dec 2026 14:21:04 +0300
Subject: [PATCH 2/5] KVM: arm64: vgic: Don't lower max_vcpus when
 kvm_vgic_create() fails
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
Message-Id: <20261218-vgic-setup-v1-2-b4fac7ab895f@pereq.eu>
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

The kvm_vgic_create() function updates kvm->max_vcpus at the start
of the function but doesn't reset it back to the original value on
any error paths.

I'm going to go out on a limb here and say that I suspect most VMMs
will give up if KVM_CREATE_DEVICE fails instead of continuing to try
use the bogus VM.  Thus, this has very limited impact on real life.
However our internal model is a special kind of stupid and will keep
doing stuff.  ;)

Delay setting the ->max_vcpus until the end of the function.

Fixes: 3caa2d8c3b2d ("arm/arm64: KVM: make the maximum number of vCPUs a per-VM value")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 arch/arm64/kvm/vgic/vgic-init.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/kvm/vgic/vgic-init.c b/arch/arm64/kvm/vgic/vgic-init.c
index 7050e274b742..4af558a20751 100644
--- a/arch/arm64/kvm/vgic/vgic-init.c
+++ b/arch/arm64/kvm/vgic/vgic-init.c
@@ -72,6 +72,7 @@ int kvm_vgic_create(struct kvm *kvm, u32 type)
 {
 	struct kvm_vcpu *vcpu;
 	unsigned long i;
+	int max_vcpus;
 	int ret;
 
 	/*
@@ -130,15 +131,16 @@ int kvm_vgic_create(struct kvm *kvm, u32 type)
 		goto out_unlock;
 	ret = 0;
 
+	max_vcpus = kvm->max_vcpus;
 	switch (type) {
 	case KVM_DEV_TYPE_ARM_VGIC_V2:
-		kvm->max_vcpus = VGIC_V2_MAX_CPUS;
+		max_vcpus = VGIC_V2_MAX_CPUS;
 		break;
 	case KVM_DEV_TYPE_ARM_VGIC_V3:
-		kvm->max_vcpus = VGIC_V3_MAX_CPUS;
+		max_vcpus = VGIC_V3_MAX_CPUS;
 		break;
 	case KVM_DEV_TYPE_ARM_VGIC_V5:
-		kvm->max_vcpus = kvm_vgic_global_state.max_gicv5_vcpus;
+		max_vcpus = kvm_vgic_global_state.max_gicv5_vcpus;
 		break;
 	}
 
@@ -149,13 +151,13 @@ int kvm_vgic_create(struct kvm *kvm, u32 type)
 	 * creates them.
 	 */
 	kvm_for_each_vcpu(i, vcpu, kvm) {
-		if (vcpu->vcpu_id >= kvm->max_vcpus) {
+		if (vcpu->vcpu_id >= max_vcpus) {
 			ret = -E2BIG;
 			goto out_unlock;
 		}
 	}
 
-	if (atomic_read(&kvm->online_vcpus) > kvm->max_vcpus) {
+	if (atomic_read(&kvm->online_vcpus) > max_vcpus) {
 		ret = -E2BIG;
 		goto out_unlock;
 	}
@@ -219,6 +221,7 @@ int kvm_vgic_create(struct kvm *kvm, u32 type)
 		kvm_timer_init_vm(kvm);
 	}
 
+	kvm->max_vcpus = max_vcpus;
 	goto out_unlock;
 
 out_free_private_irqs:

-- 
2.53.0

