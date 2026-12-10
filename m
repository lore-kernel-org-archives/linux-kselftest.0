Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933995;
	b=p3+/KiTRgr2V6qUSvkvGkvSJnJ03Ae3nuTRQmgcMyl3ny+y3DaA4tPm5GwSz8pAnRI6c
	 eqCjwYRwJmGi6x8vHHIuCut88V/6b8f+Ja9mKPe3oD2FfxaN+7YNg895E8wUs63IeGmd7
	 FcOg9DIOg+GhU/16bM+PGttey8kivO5XUHCZZP+TJLc5QeyJYdkgd9099e+8fswai6t4d
	 RXz2LlqD96tY3v/FbLi8hMNyiQS01gsrMrTaLHyR5B45aT+vODvp2POmj5VqWYw8Kgf0T
	 cgAY+Q+EU6vvUlBknQE0auYIcomMGREReiWQQ2Fj4XmpAQxREnTrFLIytC0gQxKOXkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=UF9lwaIK7upRb3GOMJyQ/0Eh+Xuu9dDu1cgR46ueFTY=;
	b=g8H8eB21buSr234qJ6jSZCkyM3oHhTv/6l6g8PyoJgyfExhCNoeMMly+tY5X+Ayls5wI
	 JFtmxavzsbK4+EZNFajK3xQGx6Nily8PKbpsi/IaZYB+5IjAZ9gXDPnZyFYymnJ5Ja61W
	 c0FO+Mi4IfqpEeFf/A+6tTy9N12PGuyb8WAXmFT87iSAzuD6Bzc7WUfv2XcNP8qzcRiLq
	 N1+uRCBl/s9BgAOSKRpGE+VSvd9uAUiKLCWFV7hpFKvtZakh6xxirwEDVD3rRyoZXgSJ1
	 vHe9wz7tocg6wFkieMKdkqKph80YT8CiIPClWsyxt3ZgNUIX7ncoYaWhHqPjBMIhWYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oCieOZWG;
	arc=none smtp.remote-ip=209.85.222.48
Received: from mail-ua1-f48.google.com (mail-ua1-f48.google.com [209.85.222.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3DE7606A325
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 20:19:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3DE7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oCieOZWG
Received: by mail-ua1-f48.google.com with SMTP id a1e0cc1a2514c-996eeadfbeaso66778241.3
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 12:19:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933993; x=1797538793; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UF9lwaIK7upRb3GOMJyQ/0Eh+Xuu9dDu1cgR46ueFTY=;
        b=oCieOZWG3BtD+udbssR9tJ5SGeHWEfcpagQln8iwd+rIgfO3MS1FzRzySQm1CcAm/y
         ZPAPjpJCq1Db7HelPwvl+gdtVWXN3PRCQu05IvX1aTijUuL861MtGmaTytD/AJrPqpay
         nNcdIrbX/Q5zFIWeCZbFmfL0XyRDN/SwqW/s4Np9UXTzj0o50LKOZGc03t7UOa6WKinM
         De048bERKJIkI0zgNwixfaBzUZWYc2fZg4yb7W6qKM5VzuoyQMzTT5bQcs74B2nLIUjl
         nmfTu+ZKaYSjRJaywPFJxXDuQ26gahMmiybWGTQc2OirGTPzFFhSkDwkDegLi9sQiU3p
         K6Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933993; x=1797538793;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UF9lwaIK7upRb3GOMJyQ/0Eh+Xuu9dDu1cgR46ueFTY=;
        b=mT2QkXcnsSMH1IeV/JxHtLHhFnKEIZsqa0OMQ8UEcBUGAF4SF1GNUNvYqJ7I3QiGBy
         pLYozgFyIJKFn5pht29VqWSgEIvKiJVkmE/u7cBSAvocE9UOKfKpLf4jnp9yl8l2dkkS
         1PMCLY40pp0lmAB2VsiwWw0ttSYNSA0SJpgjmMlgd/Sq3dk6fMRtjJolKwdjF7tniFH/
         e0zOTcy3tDjeAk0SgN7OvYrcq6Zqg8tyRKT0qnL6Inf0yLErHck08UmaaAjqjzWfR8sS
         qgFuUfxau8eoMfQwav0sYvSispsYOCsrF6BbQP/uHz8W8OJdsHpLNrFLCentQAguGPSl
         nu2g==
X-Forwarded-Encrypted: i=1; AL+hErEe+0JX9Z6YaEOUlJ03TuORhrkBKxFE+lpD5CsmtH/8D3lx5EGOaSvf2lyyUTqLlfaW0PDB1VvtHYpC/ijQtzE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQvYs3/Ors8CEPfA9KwowqtuiXQx+WYt5H9J4qTitEfOlXlqj0
	8xHwMMUE0d5iPhMf+qA4UDXyb0IgS87vOKSlrjmT9zuNZpZOjwww3ZSt
X-Gm-Gg: AZFdTZcCGTwZzS83OGnVvvUU7VW00Zzrdv3p+UsducGvWeBdT+mIUuFFqBtMZEFzpDZ
	EqW1hXPsVB7jT3ih+Cct1101omcCZtd5VXUT3i+yaTrwiHz1JlIIn8fiYPAQmMj22rbTfr40erx
	DWcr+H4/fimJXDJviZL6x+rr2A45UgJN8YNz/joKZmjwX8isfzPvBX3lWpy+gMLQrfVQVy/C31Z
	l278KHZtfDCqXPXtjF3Qehs/z9qeqplxrk4q39c52gGGRwaCwvHloj3/ztXk7w9eDWaKQm3x0oj
	qjw/hNEClWGPGfybgVKbGZxHi234MMywx57B08N49VQeVNoy3yGUauF8eUl7YYuIhWYjWHA1Tq1
	BHuvFBZydQQ9NCfE9SQrogpWtpY6WEfjmK+GZnoN4vsMzX95p2Z8s6LvepYhFqDKNG82wSR0YZo
	Jv4Q/9jWLa/q9pWHjG/BlxSnjS51Rmr6E+kCVl9EO9S6dxII4wNX7HFtNAFRkNoS8zEGsX+QhCs
	ZFNW7MlmFs6trUpqlrXnOyAn1blB5Ll/C1x6U+3lPfhMqIl60ueRQn1mq/+mZmsyaWfG4X7A4Di
	nAaCfhmJWk6K6aPUCNPs3FzFEB9i7A5RX7qhLs5VMybwXutneRIzRQ3vTQVet8/4O6pCjyD3h3J
	mVMYy+MnpDnZSND2yLeHAIxEm9Pa5/H/bOg==
X-Received: by 2002:a05:6102:50ab:b0:7db:12b3:1ec1 with SMTP id ada2fe7eead31-7db7324e63dmr253427137.16.1796933993350;
        Thu, 10 Dec 2026 12:19:53 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db72dcfa26sm114405137.6.2026.12.10.12.19.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:19:52 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 12:19:51 -0800
Message-Id: <DNHBXRLEXBDC.2XMLGDQV5B32B@gmail.com>
Cc: <daniel@iogearbox.net>, <andrii@kernel.org>, <eddyz87@gmail.com>,
 <memxor@gmail.com>, <martin.lau@linux.dev>, <song@kernel.org>,
 <yonghong.song@linux.dev>, <jolsa@kernel.org>, <emil@etsalapatis.com>,
 <ihor.solodrai@linux.dev>, <john.fastabend@gmail.com>, <shuah@kernel.org>,
 <linux-kselftest@vger.kernel.org>
Subject: Re: [RFC PATCH bpf-next 0/4] bpf: Track 4-byte spills into the half
 of a slot closer to FP
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Swarn Priya" <priya13swarn@gmail.com>, <bpf@vger.kernel.org>
In-Reply-To: <20261207212227.1207691-1-priya13swarn@gmail.com>
References: <20261207212227.1207691-1-priya13swarn@gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Dec 07, 2026 at 01:22 PM Swarn Priya <priya13swarn@gmail.com> wrote:
> The verifier tracks a spill only at the start of an 8-byte stack slot.
> A 4-byte store into the other half, closer to FP, makes that half
> STACK_MISC, so the stored value is unknown when it is loaded back.

You asked whether a slot can hold two spills:
https://lore.kernel.org/bpf/CALwH25TAC0T-rkOJT=hgQQ6Vpds0qGTSe8dFx+-y5nZ78AG1Rw@mail.gmail.com/
No. sizeof(struct bpf_stack_state) is 88 bytes today.
It's 136 with a 2nd scalar and 168 with a 2nd bpf_reg_state.
Every prog pays that for every slot in every state.

What compile do you use?
Can you fix it to give every spill its own 8-byte slot?
That's what llvm does for register spills.

> Compilers put two 32-bit variables in one slot: clang and gcc do so at
> -O0 for plain C locals, and at -O2 for volatile ones. We

The series doesn't fix the simplest such prog. clang -O2 emits:

  volatile u32 a = 3;       *(u32 *)(r10 - 4) = 3
  volatile u32 b = 4;       *(u32 *)(r10 - 8) = 4
  return buf[a];            w1 = *(u32 *)(r10 - 4)

r10 - 8 has no spill at the 1st store, so stack_low_half32() returns
false. w1 is unknown and the prog is still rejected.

> 1. Is the verification cost acceptable? veristat over the selftests
>    (8049 programs), without (A) and with (B) the series:

No. 
Pls use bpf-corpus from my github.
It shows that 6165 programs change.
The largest changes:

  prog                                insns                    states
  ----------------------------------  -----------------------  ------
  scx lavd_select_cpu                  21587 -> 82892 (+284%)   +267%
  kubearmor enforce_proc              112447 -> 84127  (-25%)    -25%
  selftests tcp_custom_syncookie       12913 -> 21093  (+63%)    +85%
  bad-bpf find_possible_addrs            696 ->  7426 (+967%)   +745%
  scx lavd_enqueue                     20540 -> 16509  (-20%)    -25%
  obi_packet_extender_validate_h2_tp    5850 ->  7400  (+26%)    +29%

Thankfully no prog is rejected, but lavd 4x jump is too mcuh.

> 2. Should the other half be tracked as well? A 4-byte store into the

>    slower to verify. Is an equation over the low 32 bits of a slot
>    something you would want? Likewise, a store into the half closer to

No to both. A 4-byte spill has an equation today. Patch 2 loses it.

The fills are worth fixing. They need no new state.
Pls drop patch 2 and respin the rest as in my reply to patch 1.

Drop RFC tag.

pw-bot: cr
