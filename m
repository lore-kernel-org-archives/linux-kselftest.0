Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796683211;
	b=Me5GvGrmQ0WIvYSNVJJZgx1cXJcYLzUtuojuZ7QcSGVSBHiNrbfWuoxCnq3b4umYDj1D
	 fLDqBh/hFVHiOilwqodB5uJZKuFjjmqOPRKAbgXsHqTy699LPXZgbgKKQrlhSM04k7KaJ
	 NnF6ps+3u70iHJU4mQdE1muj1mwBuDV8+rQPZrj1sjenKujaa7Rr5YQ6BYvOmD4GYQhgD
	 SANJsIfiy8r5GsMcyP1ODVCRCKEtpoJwqD4LIN0JLHlZmjeZVa8nc35wOro163x5PykEA
	 ZCQXLu+ZW1uThRzmhXeZvrmFroM+t3sZfKVt8pzvguTIQWYEPKrT6Oe8UKOGmNyW2WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=YGUsYnI6lbqCnN81y4GEmgME+9IRoXneYIHSkMJj0XY=;
	b=d7kBWB+bkVQGw4sr9N4B3GDl/kfW2GhYBhKd/OXFHvQVj+qUkc4eqcJax3QYHDXzPaxD
	 eV7mLXY8Ihugsy2n8hqwiS1dt6yO90PHTisrYUp3UlETZqPWRjPP7YfQMRRtDmr/HnMBb
	 qDb4KsKe5ajpn4V2egyzZ0sW+9l8uPqimdRvSRWKHO3Xn54T+/GV9s19k25E+urnaN+Jq
	 I2AALNGk/1tDZgOZtkr+8FGRX8tg/wzsEcWGHIbxpv/QF3mso1aztgWeFbRhHn7kdZrYl
	 ckIaorb090/GmZo8LSQu+NTYTNUhHTkVkyHL9aonFZ3GsZy/wvnZbH6IoUfAx4DtnNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="E/YEec3s";
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 212FE606A32D
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 22:40:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 212FE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=E/YEec3s
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b84b20cb30so311004a91.0
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 14:40:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796683210; x=1797288010; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YGUsYnI6lbqCnN81y4GEmgME+9IRoXneYIHSkMJj0XY=;
        b=E/YEec3szkpjUiNaCrVoxBh7J1eFqi2wHyaXgB8KQIvS+58knbaadortLJ40UAP8w5
         yIV5TqlkfjlkdjG9X4NPI4OjPUv6aU8hverywQkkgpXeaTTfYudPYh93TxFz13Dk5j5N
         HDHZmJhrdJ5BTg2khBNmLAHkpmZf0vIj9ZOoIcwoPKNRtf3HQcKzTlfCK5hyxgu9z4nt
         tKs2/W5ggaJ1GeLb3bipERiBRYll6Y7cGTKiBrTJcUzZ5xt/5X935y18K6GY/2UFWCvB
         +z+5Z84HdLZj+rnyY5/sYndDBJAwk//ROWJM19eKcCqg3pexkSKc0gI5M19erC3TGk8D
         R5+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796683210; x=1797288010;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YGUsYnI6lbqCnN81y4GEmgME+9IRoXneYIHSkMJj0XY=;
        b=ZXIiIzyi2zacHbJ6dtLbGPHmgv0zDFDQPU+jwZrc7KB4carzMMXaLnlp5R/mgpghhW
         A7ZT0WMIn7Epy6c5MD5tWa7ZZs1RuN4QeaSUa6VrkAEXKCVfPJv2ILsrV/cyQoJLjUyO
         cFDJ47Kz+FJlOr+7U5GtlP5QYMhkiL+2RFPUaoyC0i3+DpW1kXB9pACcoKBUg1NenNm1
         aRcnr/9N6LMCeZGqVpWTcS6GG2w4gNcg8Wl+UT20oavTkFNFw5PVN2FX8U4okq06SSjd
         AV6cFeghVhsL2HBO8gmTD/5jvuu5Mvuq+ZynpBLpE6jv7setCjOcZum5Q2GgGdQW23oM
         ngXg==
X-Forwarded-Encrypted: i=1; AL+hErGHAU98eWvru31RVlYUFMbiJ4uWqpMY+ijVx4Ai8cPEEiNuV3lUCuqQFdLaNuteX+kV5aHi8lzRDu5+hRjfKyQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0D6FJ4kk/NIA9jaKr8O0TCxf1qstf8uWP7q+8mI6/pmg4f0dA
	vR+2rpf0TIeuvlv/fBEn3/kzWW/zqSH4lZwheC1C+inUKk5gggF9WW2i8tibQSt2nPurICiUpuN
	ANSzacA==
X-Received: from pllq24.prod.google.com ([2002:a17:902:7898:b0:2ee:2d4e:e83b])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:f688:b0:2ef:e5a3:e5c2
 with SMTP id d9443c01a7336-2f1b9d1b135mr116257135ad.0.1796683210367; Mon, 07
 Dec 2026 14:40:10 -0800 (PST)
Date: Mon, 7 Dec 2026 14:40:09 -0800
In-Reply-To: <20261113181053.81779-1-dwmw2@infradead.org>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <sashiko-outbox-209724@kernel.org> <20261113181053.81779-1-dwmw2@infradead.org>
Message-ID: <axc1ydWTcYwCSDKn@seanjc-mac.roam.internal>
Subject: Re: [PATCH] KVM: selftests: Make the x86 SSE register helpers volatile
From: Sean Christopherson <seanjc@google.com>
To: David Woodhouse <dwmw2@infradead.org>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-hyperv@vger.kernel.org, 
	Paolo Bonzini <pbonzini@redhat.com>, Vitaly Kuznetsov <vkuznets@redhat.com>, 
	Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="us-ascii"

On Fri, Nov 13, 2026, David Woodhouse wrote:
> From: David Woodhouse <dwmw@amazon.co.uk>
> 
> read_sse_reg() and write_sse_reg() were borrowed from KVM's
> _kvm_read_sse_reg() and _kvm_write_sse_reg(). The kernel is built
> without SSE, so the compiler never uses the XMM registers itself and a
> plain asm() is enough there. Selftest guest code is built with SSE, and
> there the asm statements have to tell the compiler what they do.
> 
> read_sse_reg() has an output and is not volatile, so the compiler may
> treat it as a pure computation and move it, for example ahead of the
> hypercall whose XMM output it is meant to read. write_sse_reg() has no
> outputs and is therefore implicitly volatile, but it doesn't declare the
> register it overwrites, so a value the compiler was keeping there does
> not survive.
> 
> Mark both volatile, and declare the register each write_sse_reg() case
> writes as clobbered. A read_sse_reg() after __hyperv_hypercall() now
> stays after it.
> 
> That still leaves the compiler free to use an XMM register for its own
> code between a write_sse_reg() and the asm which consumes it.
> hyperv_write_xmm_input() in the hyperv_ipi and hyperv_tlb_flush tests
> relies on that not happening; GCC 11.5 at -O2 emits nothing there.
> Closing that window entirely would mean passing the XMM values as
> operands of the hypercall asm itself.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/all/sashiko-outbox-209724@kernel.org/
> Signed-off-by: David Woodhouse <dwmw@amazon.co.uk>
> ---

Applied to kvm-x86 selftests.  In the future, please don't post "new"
patches/series In-Reply-To, it confuses the heck out of b4.

[1/1] KVM: selftests: Make the x86 SSE register helpers volatile
      https://github.com/kvm-x86/linux/commit/245825009940
