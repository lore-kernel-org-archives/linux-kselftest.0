Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796324248;
	b=3dB5l8rwLvo+lqSGwnf/A9fRK1UEB7NGgfMMN0d1oF6n9FeEI6CVo3/RtdtUPphqh2MH
	 DFswZBJ5SbW7xvynUNcDOPYswIGH7tGbOqa7EJ5VoBu+YuSEm4FNWoADDdUPqcHHbrJYQ
	 UKjnRGEenZPJb41+3wMeYEcwwkiqa0btoprPnMOk3mL7p81qrfg5IW7i3cDGioHJEge9p
	 O4/omINlfn6DZVwWFbbp/tcnb+Oztv13aGOoQ6Z8UvVAjvMOVDpJrSfGZrrdmj/cyyhZH
	 bJgdmx4P1TNo6VjNjzH4eEC0d5IwZ+DVUBL/Zlwv+N8u1iEPix3h/5fePmTNoOLD1IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=wy5V8i/NZ3RNpxlkccmFY2YTUMIrNrakQg2K6iZes8s=;
	b=mTa0h3bJcFVg2Eulf2aBoQxrkQrQy83jCrJ1J7etPJ7yGQ46yMnPDibire9LYXwbz2IO
	 qs5p1vouL4ylXMipdrKw5Lm7bdO2/L2ar8Jap6/hoXe9lfWxoU5ZY4RskITksjfUilgDx
	 pqh+F+O1vtgGr0w766v84rfupv59XDV+Vf/S99jPZArM+whQrPTPwYs3iOOLGBgXTKyHz
	 /8VYbz/3wBkmCWd79yD7oQaBHFUTrYljrEXcxPSpqSe4c2jsLpWE2UPRzWsKRE4B/MaUn
	 iL3YXmqasqbR7Z7I0s39hZJA3Z4o5e/V+xTmqBqmbUyPD9OlkPVPVGYcnwljkmNyevA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bac1Lb7U;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24C89606A32C
	for <linux-kselftest@vger.kernel.org>; Thu,  3 Dec 2026 18:57:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24C89606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bac1Lb7U
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-862ae90bbdfso225665a34.1
        for <linux-kselftest@vger.kernel.org>; Thu, 03 Dec 2026 10:57:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796324247; x=1796929047; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wy5V8i/NZ3RNpxlkccmFY2YTUMIrNrakQg2K6iZes8s=;
        b=bac1Lb7UbRVeev/mtFhIVbBm+X+0gGD6bQ+F6PmnTtu8Pqk/Ch1n7aUbcwUWacWF+k
         xI1WNGKOjh3O/74L8lvfdWhBKilJ2wTzj6JzLwX1bqnO631RsWNE/A6JnNHuTbHTnzQp
         UaVfJAL1EnnG+N0F87eConYJFBsE9vfkq0Oc8Y3FzZZrteGqATCCzMgYfjYmt+/Mra6S
         nHHTgT+vaUiU9kGSqtT+OyY+kJArfgFdJb6DiEhhegvFzeuYc58hjwekyRpDmwk+s4UN
         PLn8D0dhpWlvmwDTKiI9QFRwFdrrnjyVnuGzSVbcqFMPfatZ+K2rSKTrxx9KpZnGpBge
         52ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796324247; x=1796929047;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wy5V8i/NZ3RNpxlkccmFY2YTUMIrNrakQg2K6iZes8s=;
        b=V4C1TTcmS5I5aGHWqko4aziBEtjk24CQEeKOELx0tGRsQq1MVxEFAz0hZDFdlq5Cm5
         RTVCfzYkfYngzzQoVyh7X5RYnFMmPs+Z/yFbwzEbBFV9a730abCHRMM96BvYJ9kIS7oM
         JOSCdrv2cHn7V6r2GQ2mZ/7XES9LBRNZLyB8Ff5Zl2TL7B6m8mB0LzPnpMYF513Udc9R
         HWPraS9TjQjbkGgp5HCMhFIC6/0O2gkPaMMqRa5Ov8esYik0jz/insQ5OIpdylE7LEmh
         K0Cd2gHNt6tmINdQMkB4o8IO8lLL6RwPpa8dtouw4PGY7YcbJzVVCxjjErGYIinzihr1
         OVug==
X-Forwarded-Encrypted: i=1; AL+hErF+qBFt0HnkGybidsPUT0XVXChNcCkvjvGI5h6q4V46EC0rMlgEeO1/crsDXK/cM4UnAUqEtp4jsQpUEuJSJnQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9CuGNU4YuQ1XrcfLnVLPH+3kRL06pqK6bAq2pBT8Vn1hVKEfK+
	w42w3XsLv/X54UeT1z4zZzl2lz5qrGWbTOrFEwhqapOKABPmPsAW5tjN77OjJeTbYSyhmnO6phK
	GsUdD8S9nVAXVeMS7OuiiVBkKzw==
X-Received: from ilei3-n1.prod.google.com ([2002:a05:6e02:61c3:10b0:520:6d86:da98])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:f012:b0:71b:3f10:c4ce with SMTP id 006d021491bc7-71b3f10c7f4mr38661864eaf.41.1796324246837;
 Thu, 03 Dec 2026 10:57:26 -0800 (PST)
Date: Thu,  3 Dec 2026 18:57:26 +0000
In-Reply-To: <aw9vcwVL6DE1bGAV@kernel.org>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261119185215.632334-1-coltonlewis@google.com>
 <20261119185215.632334-14-coltonlewis@google.com> <aw9vcwVL6DE1bGAV@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203185726.2214685-1-coltonlewis@google.com>
Subject: Re: [PATCH v10 13/33] KVM: arm64: Make __vcpu_rmw_sys_reg() atomic
From: Colton Lewis <coltonlewis@google.com>
To: Oliver Upton <oupton@kernel.org>
Cc: Colton Lewis <coltonlewis@google.com>, Marc Zyngier <maz@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, Jonathan Corbet <corbet@lwn.net>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Oliver Upton <oupton@kernel.org> writes:

> Urgh, my strong preference is that we avoid upgrading all RMW patterns
> to atomics. I'm guessing you only need this for the overflow flags?
>
> If that's the case then we should just special-case the handling of the
> overflow flags, stuffing them in an atomic that can be drained from the
> vCPU outside of an IRQ.
>
> You'd need to make sure those flags are architectural before re-entering
> the guest or vcpu_put().

Yes I only need it for the overflow flags. I'll handle it with a
special-case atomic.
