Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592903;
	b=JPLElN0n+y7VUK7elYizvxNpZnTHv4FatQGXIS0eIYyE1YrEtZq0LGAVlaMxMNsstbnt
	 ek1MU/d0LH8SXq3jyE41EBzExOQtgIo/ErAmleLsDZdxJEQZjAmKYq20C7UIOg2hO7ZK9
	 v+9IXoiV/4kGg8aKG+MQQ1wOOmvHGEovNNI0PSOrFLKYBOFwhrMPlbpCjLYvfHRHrMzAu
	 FwetkcUEtKhv8qVVVelgUdwuNA26EH4q9v80mUvSUdKZusOay7cJVsgr0WCDRUMtjREiZ
	 /kegAQ6vxppKcXXZA6Pvsurri89dF7FYz7CJzx47ohavFJDnWYJSlFCkFx5CoPHpf7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592903;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=VeDE/B8Yk0lA+2uKIMcfIgduYEGlEII9Kq4U3E+GSCc=;
	b=mVRuH/OcBv8q0KDA4IMDsaiiwJJ8mnXvtkRmCBHDYXkrD+RogXQkv6VyzbuUJgL2H0IP
	 iK5MCEOFIgl3D7LksRkEDgzZOIltQ2OLV0lWZ5hDRePGEZ+/PEugGveZcnX90prvHqctN
	 tv5DYJdPGFr9GQIV1ClB2w0LWejjIx5VlG3qybKxk77QTETnA3gcNoFKeH2NBWGdi8PTn
	 C9sMVOKGh46PbKh0LrajPRd1sk72dXoRMN4EU9jUgjSkp7OuHuhyQWGdkCK/+PnZnTRWd
	 /qTMc4aTfwTwqSNvftJAxbVB0nNm/0nE7YAQjpxATvkUlLgNH7tPNDThLjr/geO/l8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=HABrvapU;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C7BC606A32F
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 11:21:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C7BC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=HABrvapU
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so5421095e9.1
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 03:21:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797592902; x=1798197702; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VeDE/B8Yk0lA+2uKIMcfIgduYEGlEII9Kq4U3E+GSCc=;
        b=HABrvapUhB+F55VBKksDedP2LeOKCPgPIGdo6gGFBlNoCuirUmoCo5NZFM77mukDrC
         kfuy+YSXdcULJHIrz5if/ERHD6gSlYiPrEz5qD/MPrMojmn/VWFwbvMiE6xHMlnHoVyT
         2ry/jdYVcZydnWEPFuqNnXNZ27s3ab3pdLt1skZIIzpxvKQyAo7Begl9Zim1LQvSvUIY
         +ilB+HMJD5gWAhWfbP9zWuSXTNTGBZkUl3NOlA/NF0KRGFKdCmsV+DG6b69QPYSzo8rB
         ZMr8VhBPJR9FX7jaK0EfPM0WcYC/DrAIaHzyWXh5SVPnkvub/bQj4QA1yFOd1CrKhi6j
         qCLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592902; x=1798197702;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VeDE/B8Yk0lA+2uKIMcfIgduYEGlEII9Kq4U3E+GSCc=;
        b=QRvD8VLKt5yq2V3QmtMLbp+XmLkH642f02E49E2451c8eAP0fk4SAiCY2VpSIvz9Od
         vOIxtxRIvWbsKpz72x2L3Cr1YZLE3+NAvtQG0uk4ZtC4osFveM/dlN08BwV91VB+AVko
         4eFFNXZvfsTnMGPNdy9Z2Sq3TQPL6QID0SQ+dVT+dYrlUBZdVfGjvOfNGmEhoRY0DJ3Y
         34nHx4LdgiwQQvPdTZCwdVynotclWBzyhJcBETN4dhyIiefRpRDcJUl9noMUCcDj2qWr
         4aBE7usoRL1afD8jcn+dhuWe1SJStsu5Nsc1xarYHpiD/FP6JmX+Ykpf+Qm664Tq+99m
         nHcw==
X-Forwarded-Encrypted: i=1; AL+hErGmClWsQe2qYMbhEzM6cH2I4KALIkmfhzRtTpl63HX1EiyQVnrK21H6KyaBjb6f2s9ngUc79UdNXEserHHU92o=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6Bnd6t+kVC+sSwEydDTs/kYafWxZfCT1uFXhxpwZ02fdBTSCm
	bGsI1nKeVTsOR03qyL3A2TY+m3K686eFZbUYW+F7Y0mnTC75nAqK93n7a4H0+gBzHyg=
X-Gm-Gg: AZFdTZcIeGYR5WG+SDVlM/nJ8VCiR1Zw44dYbW+EkUI8Pk6P00OALwKaLJE2DNRul/v
	1DULvPQOkGx2HebOhJyBKMmv1Qvq08GdA4My+SXA+ZPo1KOYd3oAC1d7GztMzoVUqw4UzY/wE2r
	vKR+hF8ry9AUhLWHnw8ldRIhJRW18+r8fr/VV7uV8/ZrsyblX7eYdOdvGN1WtM7E16jQP9SfMoS
	2blQP6K8u6l5bx8WNgzYxR5isWyIk9erjhtGRXCJbKz8Qkyx70g2Y6CYj3kZz16EHKKSI1xTeSa
	BgIcQsMCGOdHraWK0QanjOMccVZa0VEshKQVkHE3t9ZAZ1LGHVeb6rVwA1VfvcoINHr5yBmXvTI
	79qvnbkRrWCsGkIoFrk7gsZsAWLWNfCZt7OuwXCsIboCioREgW2+anVLbh4W1rX49w5wWAiiEF1
	8PhqQtLlL4Gjl62HE1l3rw3SQJhU7fpqUQwMbvobqmT6BrN1uB/jZW4Q/lufZhuMKnluunJ+ynQ
	Za9u7IaRk7rg9FSfCotXpU9AKi+bhtP+X8XuFLfzRixj7GF7BRcNIpYcMpUmwsntcLORQ4SiRwF
	cjMe2F1oX4P7sKrgJYblgP+0D5tVkeTtT08uykWvsQ==
X-Received: by 2002:a05:600c:2d2:b0:4bd:912e:4f43 with SMTP id 5b1f17b1804b1-4bd98fec4a5mr103954215e9.4.1797592901809;
        Fri, 18 Dec 2026 03:21:41 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ab0csm20240493f8f.7.2026.12.18.03.21.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:21:41 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 18 Dec 2026 14:21:07 +0300
Subject: [PATCH 5/5] KVM: arm64: vgic-v5: Read the VM id after the init
 check when saving ISTs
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
Message-Id: <20261218-vgic-setup-v1-5-b4fac7ab895f@pereq.eu>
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

This is a correctness fix and not a real life fix.

The vgic_v5_irs_save_ists() function has a race condition because it
reads the VM id before it takes kvm->lock and config_lock and checks
vgic_initialized().  A VMM could race KVM_GET_DEVICE_ATTR against
setting KVM_DEV_ARM_VGIC_CTRL_INIT.  The vm_id would be read as 0xffff,
but then the other thread finishes the init and vgic_initialized()
returns true.

A VMM which does this gets what it deserves.  But the bug is also easy
to fix by only reading the vm_id after the vgic_initialized() check has
passed.

Fixes: f9846846c4df ("KVM: arm64: gic-v5: Implement save/restore mechanisms for ISTs")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 arch/arm64/kvm/vgic/vgic-v5.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/vgic/vgic-v5.c b/arch/arm64/kvm/vgic/vgic-v5.c
index 91810fbd99af..a7604256fe80 100644
--- a/arch/arm64/kvm/vgic/vgic-v5.c
+++ b/arch/arm64/kvm/vgic/vgic-v5.c
@@ -1388,7 +1388,7 @@ static int vgic_v5_validate_ist_attr(struct kvm *kvm,
 int vgic_v5_irs_save_ists(struct kvm *kvm, struct kvm_device_attr *attr)
 {
 	struct kvm_vgic_v5_ist ist_attr;
-	u16 vm_id = vgic_v5_vm_id(kvm);
+	u16 vm_id;
 	u32 statusr;
 	int ret = 0;
 
@@ -1406,6 +1406,8 @@ int vgic_v5_irs_save_ists(struct kvm *kvm, struct kvm_device_attr *attr)
 		goto out_unlock;
 	}
 
+	vm_id = vgic_v5_vm_id(kvm);
+
 	ret = vgic_v5_copy_ist_attr(attr, &ist_attr);
 	if (ret)
 		goto out_unlock;

-- 
2.53.0

