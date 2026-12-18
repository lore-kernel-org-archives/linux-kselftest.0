Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592897;
	b=bSr/MBGnCbOB+RS1OndKXZqOFsAJiGFs4LEuXQDvqkrhkVaOADK33PEbrrjT3UDyp0V1
	 n/w42RsU5tSxVjUuT9NaBt+SSUNKl1XmdCSu3qT90x7xYPt6JSXPdGRMBOGnqjUuFBqAH
	 +pKQ+bhdXZ4UfraCgQavkaAuE8HKhLdMWcYsV/F0uPj3xFifo8eJKgaO8VWzbAPI+7lwL
	 YWwuX+ucH2nWyfwZaMVgyZMNFPVoOde0w/A6+2mdhk8Cqz6NUDAgR6cKE+uxLQSL5wtu/
	 wUZa0IIoGmZiQXrR8gTMpgWdk/Bi9yDlX+WNJ6DP4zl5vfYwmGXno8Wvp5+46eaFPaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=/trIjN5DnYyjpZsImjfDCW4fP2cuI8LESVFxOgHZE8Q=;
	b=2xyfJJGcNQQ1QhY6TO4rh403pAhXPf7NczhoEGOzquy+/wXbqSWEjvw4A4gpddaX4Fqi
	 k3g6k5n3OeEFmVkdDy1VL9BGTVrYt9c/kXdFi1AsXN7hOr/u0zLtW1f97gBe6I7fRimTn
	 SnRWj8rcSVp3GDff3LZi5UUOdMlQRDfqsuCG2yDAr55U0bc/XSXNgck30zluyO0qXfIcc
	 9Cdsp70Bp7Uy0awP7ZkYOG8WqT+BlSwwEOEYJq6oVrkcbm9AW8bEks6Cf8FztsiUrCcaL
	 czNEVZd1ano827R0Y9SI0YKLp4ETfmR1B3bpYx1vo6XKr5gBW0qVvI0Tsg9t0LLYjdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=Ymo6Agfb;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55377606A32E
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 11:21:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55377606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=Ymo6Agfb
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so15464635e9.2
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 03:21:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797592896; x=1798197696; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/trIjN5DnYyjpZsImjfDCW4fP2cuI8LESVFxOgHZE8Q=;
        b=Ymo6Agfb/AkNmomnabmHfbBpqR6d8m6+kK0Rb+9suFDCo7Csp1qE2uown9RXyNMqhK
         gzMiM4xdaAFMUvtUc7cR95mYXDyRCNyGSNBJRcH9/3me1V42eTatkYeYFJiO+y4G8Xpq
         qUBRScbZJfoZQVBWpa6Uad0kWudExPSVYscumGN7062kcJ86ziuwLXSuGLeEhWZpweOo
         dAmDAcEdqTrx6ITyX6ai2evr5TfoFY0ImPH0K91DAz1MLYQYKGI2rhuqyNU+mzxbFUe3
         g6bRVTqHvNGkIb4787c/nu+BgVunAqI+1r21PRNkUNp6tGRqZ0RWeLtVSqNs1DQ5ZSKe
         HujQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592896; x=1798197696;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/trIjN5DnYyjpZsImjfDCW4fP2cuI8LESVFxOgHZE8Q=;
        b=noHBM31dHQ2uRxghAAHG4DJ1x1oTMPgWqMKClZ4oA7MhbbCIgBnZ7HvFcLatriPRwx
         svsEJMdDoNX163/s6VyETKaHqrqebUrgQvyHeCvMArg+TGkpt1v6Cbr8wBWg+sJlVOdi
         j798Xu21N3tKybR+NZJfNI0eIccH9KWzAQVy9mGK1t4TUr0oXfWGqG48IUwU2LxqQ9kG
         MoSAU6+L3eJvOEQNPcw65/r0nIrb+Sq0P7ZzuSA7wPgzL5rUeDjLzWmPtBV6CiBh3bTW
         fRbmtq/aSRgMeCtzCqFiiA9ibvAcsoooIK/NEcPtQZEUFiqoV+0IDetKdDrBXyCGxr/8
         RAiA==
X-Forwarded-Encrypted: i=1; AL+hErEb3SVqKM+EFaBKhJ7cRYBqkaTwN3LwJp5Mb7oUDGbFK76aVMTUn/UgjeIJE1ANtxXnjU5pdaU95OhAisDhetk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEuev9ljeGiy8prZx8A2y9mLR022NfH8mq7rISvXCY6sVnuKdG
	KZ9eHgB7Fyzp+R8/jrAQmbzsh53PdH7u/bq4rou1vNJM775nmlM+d2RZE/w36k6z1JY=
X-Gm-Gg: AZFdTZczwrHOxQt1qx1JH5ifpE/k+aKEiX0Ceh3lWZ+aCtw6jVZwcQo+o6M4d7+K5Ys
	t8qCAI9+jL5Ydy0yoJDTcoubuB2/0+a6pWakK7VV/cnZ/ROu+OZ7YekD7uFIp3wJrGU7skhRB1T
	kWmtU9cfw/NN9j6bQFqmnoTf9UwfSt5AVAFooBdiYQfee0cRfbxVIIHaGSvf9xg8AHJr8b5/o0w
	0mCJaProp3lNNCmN9EwMrlbgeLs4bth772ETt/Fhzkj3fPUTbxbA+jS960lfOzl4OyqFI02BxCx
	jBJPfp/n9KHkh3qajyhlJNF5BF3I9DyyXY2Sz5ekJtE++s/Xr/Pb0UFpNcfp1KdbZBzB7s2+lfG
	HSlUI5J4U+ZBzIkeQyqx6KcukYjKLXySnlAR6Ke164NT6kN1OLgWAXxLs511QwtdnxqPaiZJQx4
	9FGPhetkA8b/lX5fZ11n21ponNd2MEicdiovOB5y4CtBwyZvKDqn8x1YSUX6pnVwX1M4ZQGhjx2
	v9prIrdi0iW4JxxE4Gt8bNyA/NMay3oJ/rxYTqdF2lfVGb3WVlw/6e1PxQdjOEqWVT9djfxcK5r
	+dBohatbSVCA9MOWRIJMVs/HVTEV6zmU6bED1cqGpg==
X-Received: by 2002:a05:600c:8b27:b0:4bd:957a:b3cc with SMTP id 5b1f17b1804b1-4bda5f6955amr29491115e9.30.1797592895728;
        Fri, 18 Dec 2026 03:21:35 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7ec72sm356115615e9.2.2026.12.18.03.21.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:21:35 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 18 Dec 2026 14:21:05 +0300
Subject: [PATCH 3/5] KVM: arm64: vgic-v3: Reject REDIST_REGION after a
 legacy REDIST address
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
Message-Id: <20261218-vgic-setup-v1-3-b4fac7ab895f@pereq.eu>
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

A VMM places the GICv3 redistributors in one of two ways:

Old: KVM_VGIC_V3_ADDR_TYPE_REDIST
New: KVM_VGIC_V3_ADDR_TYPE_REDIST_REGION

They are described in Documentation/virt/kvm/devices/arm-vgic-v3.rst.
It is not allowed to use both ways and vgic_v3_alloc_redist_region() has
a check to enforce this but it is not strict enough.

	/* Don't mix single region and discrete redist regions */
	if (!count && rdreg->count)
		return -EINVAL;

For the old style REDIST, count is zero, and for the new style
REDIST_REGION, count is non-zero.  The rdreg is the region the VMM
registered before this one.  The check rejects a REDIST registered
after a REDIST_REGION.  (Really, only one REDIST is allowed and the
next if statement rejects a REDIST registered after anything).  But
what the check leaves out is that a VMM could register a REDIST first
and then REDIST_REGIONs after that.

Add another clause to the if statement to reject REDIST_REGIONs
registered after a REDIST.  "(count && !rdreg->count)".

No VMMs actually do this so this doesn't have any effect on real life.
It's just a correctness issue.

Fixes: d9b201e99c61 ("KVM: arm64: vgic-v3: Fix some error codes when setting RDIST base")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 arch/arm64/kvm/vgic/vgic-mmio-v3.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/vgic/vgic-mmio-v3.c b/arch/arm64/kvm/vgic/vgic-mmio-v3.c
index 02292f8e0b43..2c65aeeca516 100644
--- a/arch/arm64/kvm/vgic/vgic-mmio-v3.c
+++ b/arch/arm64/kvm/vgic/vgic-mmio-v3.c
@@ -934,7 +934,7 @@ static int vgic_v3_alloc_redist_region(struct kvm *kvm, uint32_t index,
 					struct vgic_redist_region, list);
 
 		/* Don't mix single region and discrete redist regions */
-		if (!count && rdreg->count)
+		if ((!count && rdreg->count) || (count && !rdreg->count))
 			return -EINVAL;
 
 		if (!count)

-- 
2.53.0

