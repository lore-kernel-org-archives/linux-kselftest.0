Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028519;
	b=M35EmA2J5w8kZWdB/U6/5Ig7SUXW92ha7uY2Uf0MFDjpwGPuLJSzAAut9z9Hjjb2YRWl
	 xoB9kX8Uy9M0HpP0k3i1tTNXR75tF4TgJcQFy2vb7ceUlJYyNmkfDcrCTbCBkiCj1cZIh
	 ht68f6VS+o/EyZCqE7HifMNzkWXyg7BqDpg6KWOGAYpLNcVU20UeBzCPYRcQLZr80I6De
	 WfxxXgs/Kn5chyIHRRs46WETCI0UaBdgfB7eOMKMkbRbC5b4tCtaoEp/jsqF1n182+NoR
	 vZBY7Rac4TBI9n4ziFPqSDQ5L8f/JgrbrHAwg1R1M7Cp92Y3n3EU/1hxkHYONrORq8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=oTw5eAML/PwDlr2LqrD/N8nTDqXGUoqFZ7/eCSUrPw0=;
	b=3ZMJF2OZHKxL33b7Ervz/Ngpk048IjCqxrk2l8YvSC8Uedrt0SpObtzSvjoN2kMoP6y9
	 7xsSOMTT+gMWotYzjTXfBevt6W7vFGUeDxYDiEN5/XWZskKtGdm7S756mmMNFXcwcdaiG
	 xBtYVTP2juLMmlyBZYEinGAzZaHH4X3Ww8mhrG4NPP4dfX6CgjRsCh7dc9PVeYv0lHR3E
	 9wqGsZArnoWRlNMIxn+d79qAemlWNvi+ebbMJhY34Jxwy664dKo1Fkp2jOatspw+7asUu
	 R7gif8oBT6LZlM7M0715/JtGzD9F9GY6DWEsY1JFY0EekeisVuBpkt3iH5RTPxWfNyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=UxsLTe79;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1741606A337
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 08:48:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1741606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=UxsLTe79
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso44741065e9.1
        for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 00:48:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796028515; x=1796633315; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oTw5eAML/PwDlr2LqrD/N8nTDqXGUoqFZ7/eCSUrPw0=;
        b=UxsLTe79QAi4QyY5u2eSr/+K/kRh1UR30dLRAYouxRq/BEcV8cUex8loAVcYsz6V13
         hsL9ZKOUUKbPrJhfLD+G8BrRJz0nWk9E5LzHQ/bJtnSCsOfl35ivKNEnbcSs5/6OIKI/
         ZmLNpyfU8qO7oaPXxBdasuqIRgz+wLQNREeHMdFTHB2v1twR8RJUVXebsXs4Y8NJukI4
         OOkZHC+c7TpYP4Ra7S8zUFaRU6Oh7WOOtQjcnPVg+GV0pB68uQqlM05LYMthxIgDTF45
         9tYB+BeFXIMllL1wVSjINHrz60Jwo9N2VXzDpRgY6SmA+h06N8ODQBwpdMocolyjtsLg
         NdKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028515; x=1796633315;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oTw5eAML/PwDlr2LqrD/N8nTDqXGUoqFZ7/eCSUrPw0=;
        b=EVHEdAD6RPCOj6nwHfIpzLNgno/OSohKgoXkrkYDOQixXbfCI4VN5dhXgEcADaKD3t
         BvaSCOgvW26+C+2vg4eWipu3zFoPVy057cdE3yOh5BrFt2nRVYy9crc7FEmSw1chjxHy
         lVLp+M5SvXSyEuHtEAwltGalZzZN4zJs2uIXr0yf9VjYEOLDzZEaW1B9Is5Nelh5bM8L
         vA7943C5BR0czQY3RNhfIi4Z1BwvY7XV/lJH2LYJ4Sdk/lsIuoJlajIS9GvHLg1gajSB
         qTZxJ+FKlSOjtHoNfqlhOetUUOyv8rlI2x+oaFFwn80ihypV0ZKCDCO3EIKchDaHAlaH
         GfMg==
X-Forwarded-Encrypted: i=1; AL+hErFd98wVS5+cdeoMjLZlRdfdTB/LF0/65mHQdx/OyYAdYmE2oMS4wS/F0Ag4XupHX+Lu+L15FQbTfMxAvs8TxXc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/uKHMY2ktL2sQp7rPUbLuL5oSWsRRQduJub3xWfBacMY56QguW
	p3l6xoivJwUEpfF0JHVrSg2+4joeQOexUN30NUbvhGMGVCqUcLcdPWvdXIQcXXFTlg4=
X-Gm-Gg: AZFdTZfhyW3UjjM+O2Aum91SCRqOsx/ES2U7VmG70Rh1DKgJPzejnpW1lR7pZBqQ1Tl
	dM9xPWeOYUWdaIuK7PKiqr84E3KtAy6hwHNj4nFMRXPHh5+4FLNKvXH5vW3837n6BJFtlITGvAM
	gr/z9N9HPMjBjqGcJY7PZ+iXAxaNdDoYUTReGcdpFpAm8csDavDwBb8Z9hQNIErKOS/Rq9sgE21
	Pxk+hKHJXrcpq88hy5zZn6cID/sb/uqX5+a42xWNMADfWg1/IZoyeIgx3UdLHAg4e9Bh1TC+Sb6
	men0GmbQOHwU0mW1HlMgy0TIuPMOBLn/EY0uCNvYmHWmPGvT4rk1BfHTkeXMs8K8H5UDDb//tm9
	ee5ztpKekVKumkLmuzGEuKcxrjmBzq7FlWvz8r+TBmwhkhaw0iaNWfjgkpFsgJHpHzmnf3Qd/RD
	h8ZP/W2YxkGOpK7DL0KFjX0DlU4BMrdWZdghz/0t4Lx6xiKNT6Ra5AIu8o6nL2sfycCez8Yn9Tm
	Xrt53g7Qyv8yp3SN5mbgIOahMFE3NAw0wOt7heWVQE/dwcAOnCE1opyfGBoOfNsqd4U7uHJjw01
	hd9B5XvDbgyqCzRfb38=
X-Received: by 2002:a05:600d:4:b0:4bb:8898:a591 with SMTP id 5b1f17b1804b1-4bb8898a596mr598027515e9.15.1796028515134;
        Mon, 30 Nov 2026 00:48:35 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a1e8bsm746281595e9.9.2026.11.30.00.48.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:34 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Mon, 30 Nov 2026 11:48:16 +0300
Subject: [PATCH v3 4/9] KVM: arm64: Discard a pending SError when resetting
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
Message-Id: <20261130-double_exception_v3-v3-4-864856664b26@pereq.eu>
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

Resetting a vcpu with the KVM_ARM_VCPU_INIT ioctl keeps a pending
SError.  We used to rely on vcpu_reset_hcr() to clear the SError but
commit f1ff3fc5209a ("KVM: arm64: unify code to prepare traps") changed
it to only reset HCR_EL2 before the vcpu's very first KVM_RUN.

If we reboot a guest while there is a pending SError then KVM delivers
it to the freshly booted guest.

Clear HCR_EL2.VSE in kvm_reset_vcpu().

Fixes: f1ff3fc5209a ("KVM: arm64: unify code to prepare traps")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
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

