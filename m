Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236419;
	b=Lt8YxeE9pZQ5qqVndL14Jy+Cd4lTFjc/4urL2hgvd5KSnAytyiSF7ayq7HZoCeLSPhST
	 QZgghdjUDAPmHE2qZWxSESUSgckRJ7ZFBrvFhaJAHrhBIq4fP6ogTOIv2JhGKWChaR7TG
	 YdvCKlF6YGrxBSrKPaBghyGqqkt8iO0kY/AMZxB5xm2U2/KigXFJyxz4CGBq6HH/HLhXM
	 IG8gq+lyyK7z6l5GGfxLw6odqkV1M8Lqm6A3tkC81+mJOnRwu7hK4ncvmI7qpcqOnOKg6
	 +nZK2uTuPds9W4YlNTY3jTXWvZEa3I2huCFdsamYH5HigeKBWGbj03pG4E6kVWhn0nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=Am81rvVjWIN+VmmQBAwJDld/ivE64vLDpyD6mtv8FW0=;
	b=GvqB1HbZVnqS5ViRwGuJUHbvXT/Us2Z4obSMZhtnoFPgX+P2pfk/496MKnDUwj4d7iyA
	 ctYVjSNLO95ZRGog1hbpcoVTocV+ubzJRuuiyWhVZYJFv6NCVZkHrr2Yi0k7tkM92G81P
	 oycblbBUHqy8Lk44CdkwG/8BSEaCx0+LJQvGGcT5XdxjSFaNyNdSoDlYhEg8f3dVRWHR5
	 onykhE8FikfnJpHiiMo88FeJvVYPVA0YDZ/k/bKynSYAtGQ2HUXtHwUEvDOkeY/AJrGC5
	 wwxEAvaRkReqJcYMAYeHNHTaR43K7gx18+M+GU3ulexuibXWvrsjXQppSGHLG/MOnaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=MxJEr6C6;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10BA3606A32E
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 08:20:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10BA3606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=MxJEr6C6
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so24170115e9.3
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 00:20:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797236416; x=1797841216; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Am81rvVjWIN+VmmQBAwJDld/ivE64vLDpyD6mtv8FW0=;
        b=MxJEr6C6IbsGtamwFRyyP5R7j3Nq43r5514XOjxiC2H7WlluGeLJsMMhoPSXohefYQ
         GX4BNqwrsPitQyc2qO0tnHZztVXdNIDtdsBmleau1o1B37nkL568e+140iUg++XRCxlF
         8K1qybk9xadMW6DUV6Zk/Adz7KVdgTNijso9nrofOjf+CwuGM4YEM9gZsHEYF9N2yFOi
         11wKQsXl0yOD+AAMPYANxeYOqZnTmK9lpz76bUUqC/IJdkNDxFCamGgAbqJ1FT2p5fdL
         MEJ72VAWvDA7GGmw8qvhmU+HPSAFpzMhzzxhznd5NCby4UYRGLXWNFZtypIynEPL/s5w
         MMJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797236416; x=1797841216;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Am81rvVjWIN+VmmQBAwJDld/ivE64vLDpyD6mtv8FW0=;
        b=eWwiYi0yvo5IW5Xf3jUZJ4XKD7TLH6qkRgPp4f1Nfc0ifsvTSJuefGwVXPaClUNVGN
         iD5MpJVvgsKwW3zGkbz3OoGrDVlomYXA+3Mp961YY8D6928CHy0ELK8cTIqAfSTKn5cd
         ZIeNM5OcC/NXvTCLAGe+qRbT/Xz4FxAywi6jFbA9lLgdVcjzipyNirSS/6WLXwbudl/R
         thYjnq7ap4CsIkuhN9eFwvlhoNzpUFDCqPzDmA/yF/8/d1p0Dcu1tm68yXx9IKC47pTs
         MEe91whohXy6+X/RwX8l+OJCmRZsWUM2if+McOiFq8J4VWn6yHdYe9EEjC4xZM1CafLH
         lcSg==
X-Forwarded-Encrypted: i=1; AL+hErEXph6bpQiisxZz5CEg6YB9Vc1p5DPnwGbSpDAZWUtcF8/xpnTLCJzPPSItwZMCKb45a30dwW1r9nFvL6sp+RU=@vger.kernel.org
X-Gm-Message-State: APuU4Z++fa2oTUPMo2iz7ECOPpazKnHbbwxznQGgxVI1hX0wcpHRJvsP
	w4ESHcOlgKsw/VwrUqcMPZ9M6Ukf3yym5Er1ONr8+70vFXmkr6QH9WMM/DPRx4mPr+4=
X-Gm-Gg: AZFdTZdHayurI5iD0ficEf/bwZHo9w63sT4o4w/FxBwbnPlUQNGoOg0TqizBG0BrJ/x
	OhyAr3c+hjz1we4K13WkNx3hpOe5r8Y7LtdtQHDZzqlo+eyv4IDtkyv44tyHaFbX9CjHcQ6ligF
	ubxB5AMlq8GGVOsE54wmxymbT+WJWpt6LDu1mXQX1wVscwMc0ymTiEjs/Vk5NhwejYFdsMxf51P
	AcPimKE/rq/dD04fqDAqRG6qhcB/A3SIz0lWx4u0XvhV4X1KAXpMrMLjp/vInkJyrPblB7/t/8N
	hipB1z8a4B4UioUGeaHWDzJMulMlOk74jKrIHbJ9XkC3EjcYIAb+UjXmbUjUeW5QBMdV3WQ7NWy
	TSPuTLM3fs2Gmk1Qy42c+ZNHooNsfvpc/uqWFAB1dr6uHyEbceO7/5iVNszj2Fv3VT/Q+PZmM8f
	JCcg9WfAURGz6yOtgdV10DCbzC1ymkaBtLsQyzZytRas+4MFoy+8sur/0liQhPzqRxwoGUS5Nlm
	6RJH4Y125BMMU7D2ENd5SKnJnm3dg+5qTaRi+rYxlRdbMXd3iWeQdlCPNs3IMiuQxmt1yCB2GJt
	n7H+45tmBAlwVuEBMZjN
X-Received: by 2002:a05:600c:83c5:b0:4bc:8888:bf00 with SMTP id 5b1f17b1804b1-4bc88d50b1dmr69130935e9.24.1797236416275;
        Mon, 14 Dec 2026 00:20:16 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4960absm340366405e9.8.2026.12.14.00.20.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:20:15 -0800 (PST)
Date: Mon, 14 Dec 2026 11:20:12 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Marc Zyngier <maz@kernel.org>
Cc: Oliver Upton <oupton@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Marcelo Tosatti <mtosatti@redhat.com>,
	Rusty Russell <rusty@rustcorp.com.au>,
	James Morse <james.morse@arm.com>,
	Eric Auger <eric.auger@redhat.com>,
	Sebastian Ott <sebott@redhat.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>, Karthik Bhargavan <karthik@pereq.eu>,
	=?iso-8859-1?Q?Cl=E9ment?= Blaudeau <clement@cryspen.com>,
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v4 4/9] KVM: arm64: Discard a pending SError when
 resetting a vcpu
Message-ID: <ax-mvMly54-SVYQ_@stanley.mountain>
References: <20261204-double_exception_v4-v4-0-523921511673@pereq.eu>
 <20261204-double_exception_v4-v4-4-523921511673@pereq.eu>
 <86ld62wre6.wl-maz@kernel.org>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <86ld62wre6.wl-maz@kernel.org>

On Sun, Dec 06, 2026 at 12:00:17PM +0000, Marc Zyngier wrote:
> On Fri, 04 Dec 2026 08:48:08 +0000,
> Dan Carpenter <dan@pereq.eu> wrote:
> > 
> > Resetting a vcpu with the KVM_ARM_VCPU_INIT ioctl keeps a pending
> > SError.  We used to rely on vcpu_reset_hcr() to clear the SError but
> > commit f1ff3fc5209a ("KVM: arm64: unify code to prepare traps") changed
> > it to only reset HCR_EL2 before the vcpu's very first KVM_RUN.
> > 
> > If we reboot a guest while there is a pending SError then KVM delivers
> > it to the freshly booted guest.
> > 
> > Clear HCR_EL2.VSE in kvm_reset_vcpu().
> > 
> > Fixes: f1ff3fc5209a ("KVM: arm64: unify code to prepare traps")
> > Cc: stable@vger.kernel.org
> > Reviewed-by: Steffen Eiden <seiden@linux.ibm.com>
> > Signed-off-by: Dan Carpenter <dan@pereq.eu>
> > ---
> > v4: no change
> > v3: no change
> > v2: new patch
> > ---
> >  arch/arm64/kvm/reset.c | 3 +++
> >  1 file changed, 3 insertions(+)
> > 
> > diff --git a/arch/arm64/kvm/reset.c b/arch/arm64/kvm/reset.c
> > index 26081d273408..4b1917b48edc 100644
> > --- a/arch/arm64/kvm/reset.c
> > +++ b/arch/arm64/kvm/reset.c
> > @@ -204,6 +204,9 @@ void kvm_reset_vcpu(struct kvm_vcpu *vcpu)
> >  	/* Reset system registers */
> >  	kvm_reset_sys_regs(vcpu);
> >  
> > +	/* Discard a pending SError */
> > +	vcpu->arch.hcr_el2 &= ~HCR_EL2_VSE;
> > +
> 
> It isn't obvious to me why that should be the case.  SError can be
> level-triggered (see R_KTWMT), and therefore keeps being asserted.
> I also don't see a requirement in the architecture for an SError to go
> away, even if it is edge-triggered (as it would when it comes to the
> memory subsystem).
> 

This patch is not based on testing, it's just that I was looking at what
should be cleared and took a maximalist approach.  The specs say this is
implementation defined in:
https://documentation-service.arm.com/static/6abbf41c6db85c5e6614c06a

R_KTWMT
  When any of the following apply, an SError exception behaves like an
  edge-triggered interrupt:

  • The SError exception is due to an External abort generated by the
    memory system that is taken asynchronously.
  • FEAT_DoubleFault is implemented.

  Otherwise, it is IMPLEMENTATION DEFINED whether the SError exception
  behaves like an edge-triggered interrupt or a level-sensitive interrupt.
  This might vary according to the source of the SError exception.

So we could implement it either way.  But I feel like clearing the SError
makes more sense, otherwise eventually we'll want to add a new way to
clear them between runs.  For example, there are ways that a guest could
trigger a crash on the next guest boot on the vcpu which could be
annoying.

[ AI wrote this paragraph ]  Or imagine we have flaky RAM.  A write from
the guest fails asynchronously while the guest has SErrors masked.  The
host takes the SError and KVM passes it on to the guest as a virtual
SError, but the flaky RAM took down the VM.  We reboot the VM but it has
to reboot again to clear the SError.

The only downside of clearing the SErrors is that if we have a device
which is continuously failing then maybe we'd want to keep that.  But
in that situation, hopefully, the device would trigger a new SError for
the new boot.

regards,
dan carpenter

