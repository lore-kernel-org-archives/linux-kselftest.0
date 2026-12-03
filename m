Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796322688;
	b=ARQtO/t3eM3JGH5tT3rKccsOzi/FpEJC66ooeIZh9zgBg5JjWcuzDopTwY8qg9bt8ABx
	 mGJrNXK569ZGTuXgNm2orY4KZwwYVXhudYLg9dazXgy1bPQ36W9vQ7mE8AYfybGFyHNOF
	 Nfgh/wi/huJqt/rHJYWedFo5dWyuLMa4y95R4TT41fy4mL6w2WpqIOIdNcNnIEEv/w7W1
	 Tv/G14NUI1VE+ORswJpPNypfw5USYJfNjcar6x8tVzSWOooJj82sl9/ojUGADqPpMB4Le
	 TwOqegdFc0mrcnK426PP2DxRkz0d6KxFXUkUBwEjQthfAmS8gW8NcXQhvn9LPEYvBjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ahGbymhhuiQrir7Hyi1wd62LQQx4IH1kWn6O+5LzY4k=;
	b=5H5NSvH4MuHPpB9T1qFiLxUaYVz4hI+CC17sDM+YP4L/s1vKzLHF2qItnQw12bUUg5MW
	 We+NDOfGoYsZeDp7qLeNoNfr9g7WqKOjAN7HzSnsxP8SnCGS28jGSTEhtvnDacACwNLl8
	 MRlODfpACvc7oVDipM/yu97QMIYRv2rdZYwbyUFLTMS39bTgwYrBXVD71cOb/Uah1n13K
	 7Wo3I9zs7ODJVJuAvR4JM7VXbOxb+lr3223a1v+IzwrXm8NyaxjMuJExf29UosJmzSEs6
	 gb6wWiB9wwnNdT6hIVLVZq31ZCli5y1pPuKKHZhftz+7qSSfWkgXxKsIE1w0ckjfc3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XWmOsIiV;
	arc=none smtp.remote-ip=209.85.161.69
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 755D5606A334
	for <linux-kselftest@vger.kernel.org>; Thu,  3 Dec 2026 18:31:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 755D5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XWmOsIiV
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-7150e6da54bso45331eaf.1
        for <linux-kselftest@vger.kernel.org>; Thu, 03 Dec 2026 10:31:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796322687; x=1796927487; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ahGbymhhuiQrir7Hyi1wd62LQQx4IH1kWn6O+5LzY4k=;
        b=XWmOsIiVPCi0JUYQmt4r8HVyhop12MvAhOhfeEDX/wGVt2s1dztCKarf1DiXT2KYsV
         yVyZ19Khss8n7pc7zdUGI1AIfidKAg77rs+XZEuqLG01wUQglq63Ip2Stykbz/AaBga4
         ymUu1f+TwOXfK8m7U8LdPW1/088PfT+5UBFBq8Unl6RVI1PUaZt1VuspNy2yaJLqO5MK
         2xQYR5/c51Uo1v4WyUOVYmqLld4x0wWQPw+elVJNgRdc0EyrV2CQh3wBt/7vt5cgk3C6
         RSSfsOefcA9NclLHyTriefstKmMXIHySiaFwGTcR8nkhpfmoeu1jrzH3KYm1jra6KEXM
         mD1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322687; x=1796927487;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ahGbymhhuiQrir7Hyi1wd62LQQx4IH1kWn6O+5LzY4k=;
        b=qqsJgZhhLSqejqAaagUaflNBYnyJbCoTiTjiIQaZkYzbm0ub+hrc+Pz3YpzZdLOjWF
         OlZJ026ag1OvgNDVjiULT8qPGNorVLnbN3Ah/inZLYdaTBNfOrAfPUrtWrcEtiJl9KvX
         pU19tGPGGS7WDMLQXZpow6lDSM++eWTrTaVmr0AJER5vA59hdvMd/UzdpMyAOvBGOifD
         AaaD9qTL6AfY8Cy4XzAna9+YmYKCM8Xa64yxOBN4n+ywQ0fnxDitz+4FibOyW7U/JfGd
         lLD00V7BbSun9CYVpa2UinujdroQkeFak+3RcEwXaJFPrj86Olh4eTSrOUjG0Yk8hJR1
         B6Mg==
X-Forwarded-Encrypted: i=1; AL+hErH6XYnVmii3XJTwIrWHiz8uYX1Ask+UoW4KiF3HowlKdYZBHgiCCFvlpLhcgNKdL5klZ2g2Qh3k08drTsZn1jU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/kzgJ1r8FgZuFN2vyTG+6nGy1NY71H8igtUkiX6pTtGfVrGkCN
	FCcFv6tiY5ux4w+ees2wZLYDUgq2rox78N9jF+7fTXQfATuMb8o97VmrfRFnz5F5L5chQVAtyFd
	qJ4LdxbHEiA7JmyGtQ6t3LXmAsg==
X-Received: from jabdp35.prod.google.com ([2002:a05:6638:1ca3:b0:622:bd1a:1ecf])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:f026:b0:71b:d0b0:4d54 with SMTP id 006d021491bc7-71bd0b050d6mr7082562eaf.69.1796322687074;
 Thu, 03 Dec 2026 10:31:27 -0800 (PST)
Date: Thu,  3 Dec 2026 18:31:26 +0000
In-Reply-To: <aw9iUehGO1w7zQ1J@kernel.org>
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
 <20261119185215.632334-5-coltonlewis@google.com> <aw9iUehGO1w7zQ1J@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203183126.2133556-1-coltonlewis@google.com>
Subject: Re: [PATCH v10 04/33] KVM: arm64: Use nr_pmu_counters in kvm_pmu_implemented_counter_mask()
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

> On Thu, Nov 19, 2026 at 06:51:46PM +0000, Colton Lewis wrote:
>> As a result, when kvm_vcpu_reload_pmu() services KVM_REQ_RELOAD_PMU
>> while the vCPU is at vEL1 or vEL0 (for example, when entering a nested
>
> vEL1 and vEL0 aren't real things. The only virtual EL that we have is
> vEL2, i.e. running software at EL1 under the impression that it actually
> EL2.
>
> The patch otherwise looks fine.

Ack, thanks. I'll change this (and a similar reference in patch 16/33's
commit message) to EL1/EL0 in v11.
