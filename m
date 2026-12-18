Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592891;
	b=KiPt0o/S/Ij4U8Jtp8cKopIA3l4TTig/jIEQBpYGUJ87P4GW4L5BhQrp8pplDtLZOQll
	 aqxGecTtBCdTO0ezbdYledDgFC2+DrSlTJOxFNOt2Wsjxet9xArSLDNB6tIyFNtpTJ8Pd
	 Qk+9XCFKjpGuFv+hssEhkq+sGmQz3gUZIW7DESVGHtUsgx3Hx3o99vcSott2vGVLgsDE+
	 7M0FNXzt68Z4252Tvl/G3n1eTIWkyZPy0SmkQZYx5WbMWxz4ibFBTDATlK2Eipn8NCde0
	 6pX9D1n69LsDCG+zUnnwnj2NdCOYmCP8pzPTEqK4CUcqUZHkyvYpwtIDgDn2CpbW7KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=PCBmFKnZEWdPWbmA93hjcmTEDQFpdXV+O7QnAJtbpjI=;
	b=wN1pQcnRggqakQjzg1Ql6EZ9ZGZy0c8w4EJXZK7OEtQAFUaftnS95PlHJMiRGs1BR7dl
	 huJCRunfxH8sbEIbWf7IL8eZeMpzTVmIJfwC5F1YSBkyv2pppZSlDjK3GQMJAhpR6tPbT
	 RADeTd02EpnxfMgfuqASjk1XX1a69z5EzQ+M8AL0LmNFq3SaOZqAFAgSKgTFD2FCsUJfm
	 nwsqurySOr4EqVbu/Tj1XPQ1ly5JPX+hXWosYUX/NruLywWXu/WSKjCac78pOrIQGXB7l
	 /+n1vKVZsuk+vVhFX+9s+DmBGjk53Ga29guvVN31rTtMMc6byQad3byiMwKYMJV7TPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=glwRYtFf;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F3CF606A32E
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 11:21:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F3CF606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=glwRYtFf
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so15713025e9.3
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 03:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797592890; x=1798197690; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PCBmFKnZEWdPWbmA93hjcmTEDQFpdXV+O7QnAJtbpjI=;
        b=glwRYtFfOsH0lPCuf0pthdjADWxUXsBsrZK5dKOiDlYOUEfYTvWPCk8wA9ECs4ZX/t
         SxG6OgOYV139fanJxpWEUmVlOLUmLR4Cy+k7zf0rh+4eRo2WzsoJerhVSnrm9MGJwmPh
         D6iyuixaCut88r4XGyod802yR1YNAezXf/qwTuyo1sT1g5ZS0DXAi1kzYBZqVGIMeNoo
         FJ/O4I7QJ0Z8Dyc1CBiSJI87I3GLC5kXX+QZGERJ3hUuhMYffQxc/PJX2Lo4EMhI8AfZ
         2CIdtC3mkbA1ljNxZu/vosTBuwwTJecSgncYdZAmCmbpHWB8j2UqhGEVrmbjiO3ol301
         yn3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592890; x=1798197690;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PCBmFKnZEWdPWbmA93hjcmTEDQFpdXV+O7QnAJtbpjI=;
        b=GobLUZ5U5H5hmAtKUSLCTj/03+BzTB9I77NZxKu6jyutK1wrfkyat2U9Nj0Axl3Ylw
         6w8hPhWg5ncQQW1R9XAVIX62FXoJY+kXqEpR+bxTl7U/4QY8fx8UobkpiXobSDRWMrqa
         H41eMyawuEx1K9VWX9+3EhtOJ3i2NVL+6RefQ2cFprmrq6rp1UFU8VMXXkesVcuUuYNe
         m/w57k0evUU1OGwZujitPrXkxXLRyBKzHHIXgrerqWTi8Gq+0W10RwfyojXJn1IP7j+o
         wQpXivmFgDT4bF7ApCkMvAII4zuBvrsFapzel4dtBlq3n9bvpBLgpyXdrokpQkO7n/G0
         Ddzw==
X-Forwarded-Encrypted: i=1; AL+hErHq5CqXeZ80l/nZwzXwR8tXobq/Lnzx1WSORq3y9m0UL1hiWOPO32f83QVpbrcK4Q2fQx2v5K2/fdi9S71pevI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHt5UDomzjP/6Hxqz8AquJEqm7PYfa8p0ku925lgjk7uqBoALq/
	nAFz7nvaV2H5Mkl84AmP/k/d0JCEdLzsqIIkhclP+10U+CWwLqrazUx05k6o65zzGHg=
X-Gm-Gg: AZFdTZcyI3PqEex3FKmiVbl9t7yhGv6wxhHrgJP9d1XTASeqFWvb7zjgKmqAzPf4JV2
	Zp70x56qxH2iFma0c9qR7dagVSXoQlegs/5/gfQSwHRp2DObRUuYp2ljLkJvulBZk2iGem4MlYk
	HNmichCxUKF/hNksWwuYzF7yyiIlYBs46wiMq7OatKlCXmVNilEfMZwjkT7pyK1xaa/yxvzg+/f
	/dJfAiLF7hTJ83z8OQKqVDSAzvErMYXmy0ir83Qe6UnEH2X7fANb/CaLQ2S7SmZOq5Xa0l5X9SQ
	j4AATnn3qWhWShRpFIyrrPVQGoxoidlelZM6//IX9oGDgIfTlPbr24hJ2vEDLsTGvZIIOGYSadX
	5hJNUCmgY0L3azMrP4sFRkDbV/38L5jwROw3IBAfcWtPr9uUzKyriH8tuHHybfCtlSvrC8I9uiQ
	bTYaksPO4GuwPVUcQ+61KgQxiaNvoucLwhPgDMpuCQw9w6FIjZmOeO7tdqcekRXjcN2ZW7xfbg9
	3IXoZzhlfgTlN2PC+NRFUD3laJWDYoc2KfJKr2JwY19bCJ/yrTFOLzIZpkA016ZXARaUyRvImd4
	HQ2vDu7e/B7g4rCTBsY9d7W2NKDPMo07hNuN6kWNbQ==
X-Received: by 2002:a05:600d:c:b0:4bb:6687:5386 with SMTP id 5b1f17b1804b1-4bd9e0cea28mr72702445e9.19.1797592889718;
        Fri, 18 Dec 2026 03:21:29 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eba2ea9c6asm12307982f8f.18.2026.12.18.03.21.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:21:29 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 18 Dec 2026 14:21:03 +0300
Subject: [PATCH 1/5] KVM: arm64: vgic-its: Reset ->vgic_its_base on error
 path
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
Message-Id: <20261218-vgic-setup-v1-1-b4fac7ab895f@pereq.eu>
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

The ->vgic_its_base address is supposed to be VGIC_ADDR_UNDEF until
we have a usable ITS device.  Reset it back to VGIC_ADDR_UNDEF if there
was an error during setup.

Fixes: 30e1b684f0af ("KVM: arm/arm64: Register ITS iodev when setting base address")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 arch/arm64/kvm/vgic/vgic-its.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/kvm/vgic/vgic-its.c b/arch/arm64/kvm/vgic/vgic-its.c
index fb6be8d74f21..68727c091db5 100644
--- a/arch/arm64/kvm/vgic/vgic-its.c
+++ b/arch/arm64/kvm/vgic/vgic-its.c
@@ -1905,6 +1905,8 @@ static int vgic_register_its_iodev(struct kvm *kvm, struct vgic_its *its,
 	iodev->its = its;
 	ret = kvm_io_bus_register_dev(kvm, KVM_MMIO_BUS, iodev->base_addr,
 				      KVM_VGIC_V3_ITS_SIZE, &iodev->dev);
+	if (ret)
+		its->vgic_its_base = VGIC_ADDR_UNDEF;
 out:
 	mutex_unlock(&kvm->slots_lock);
 

-- 
2.53.0

