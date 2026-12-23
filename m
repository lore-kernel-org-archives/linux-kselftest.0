Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005651;
	b=kR11OsF+M4s8kd9hPS2gl2YLzIBvxE+ROHEeiuPikuHjcy+eDHK2bCfqt00LW47WgcmK
	 pzI7chXiICwW4/k54i5eM+R8EmXlVjnreqhUkL/jaTji/Ap407J8o8njAJSDSsQzuGmwQ
	 bpfLvz5Zx9JFgz4HMh6+VzvKSITNzQHOMpqxQEGPdC9PhDNVqa2I+LM77I4rCTMuUWJb5
	 rAm1J7QY3GDWfnyB2aII4I8K5tHBUJ1RkG5DXT96retPdEYeAXO1cTVmQzhMsMtaUmGBe
	 UEpE72fG4V9Vyn+sWZNJZ8AteinY4fCjdC5fxpF89B76Rr6V3IKM/HELmWXGeGDS4ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:From:To:Cc:Subject:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=5B0l/znijpPXldE7XcerdnKolx2jQ3DhE/QoMOJJvFg=;
	b=p5vRDLZQlizNEJmHeMAvOts5krIETpgMBbdwLeJP97umJzX+pJ9zQ9b/z72i9C4NNn21
	 uOuCfT3ke5PO0SnSz0d8FVzCV+xZl4DCaFVWo8Kzy8muSjFePv4WofnVtYTqVI9jOKOJN
	 eNe9rKw2wEVWm37gTT3vtb+Zoj0tiF3/dqyXJQzI2jg1jin+3Vu5o0AmBxQmwkSlML4n/
	 1aVlDp6GKZdjWssqf7KFdKSqyBfrSjwLAtcw1rrlvNpiOg2rzV7+O/5PfzOu4XxH74gU8
	 CwHSatSxFx3hB2NymiQJdKIruIbRSuV8z3RWFV/oC2tzVIN1lJWPYov9lGkGDKc5yYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iFpYz5Vt;
	arc=none smtp.remote-ip=209.85.217.44
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com [209.85.217.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 351FF606A333
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 06:00:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 351FF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iFpYz5Vt
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-7dd88740877so728183137.1
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 22:00:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798005650; x=1798610450; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5B0l/znijpPXldE7XcerdnKolx2jQ3DhE/QoMOJJvFg=;
        b=iFpYz5Vt3CYdfmzBgssNSNvzJHh1j+nFYCo32/TUqABsmLls7ayNOlaokPgmW88mEV
         mPHPwmvmycZVtwpPzq4FjYc2GHl90pTExFar6e1KEntAJVbCbdOml4+w0B9lqYib/5PZ
         qLXI1e9R6kexS4Pr5JJIbVxA+UaG1DPGRSevTwTeFWFBpXKBJxBp+r8txN9XonSfRjDZ
         c1As0+W+YNnzhovftM8yWsOCn70H5zQ9C4QD2dBcTsbQe52CyUqJjkAVCmemspHAB2xs
         GE7mnE+ds070RATDhDecutyuErqDRo0AYfTpVMPr+tRu9zVpHEu5kwU+msHOiS1xzzRT
         F1sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798005650; x=1798610450;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5B0l/znijpPXldE7XcerdnKolx2jQ3DhE/QoMOJJvFg=;
        b=pOQPxKGTXcr8GJ8+1DkzUlIOE0SRW5+1LlLPhPW2ERIPns2YYUDV6TZswBfDsjRDA3
         nxKIj+8QgE5/1qkpb8zHDoEB550cJE9ZTj7BlK8qT2y7x7XIG3mXFlP0QRqsa7sFexGN
         Tl81lTAYfUQW9lqCG8/2MY6Q706asvhGFF6p4LHeHz6OJJqPYEWTchDnJMvC80rIwiuw
         8Oo6Juol8rtGu6pMTxrd2HxsRRTB8oU+7iHvQARn57QyLua0mAcI+8pMPXYDyrOSMk6Y
         OYBa5oXTPllc4rpaJ6OZYxAd3waDFxxzyA0/p9qvTN2a2Ux+0ofCacElxQ6audgoxFOc
         p7sg==
X-Forwarded-Encrypted: i=1; AL+hErGiuE8Z6lurZ1bYZFV1Y+qngEjvS+1qz5A6/4FaZRG9nxlxTds8xukjwcVhbza6A4hwNpP9VJrudQJ8gOHDuzg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAJ9mZj6p5WPf+WladlTwU9Y6Hhn04SGspLcT7oaWFBxxJ5KLP
	OZ1hXkSX67th7MYIi39WNLTcu/7BCGY8VFQX70NYLjvPNq5YfrPwSXy/
X-Gm-Gg: AZFdTZeimGFxBYGJocQCvOzlbskeWp1d592BwAA6Rxp/s1vnvG+nkVBCf/KBjOa4PKq
	Kk4FMaQeWU0DI9mt//pDdZwsie1IIs/UgHzMaFFXkP8y3M6J0w+EwCWmsDpQJsAoyzrNuU8vjgS
	CC0fpCyXsab2Is2IJSYOWVmRyv2GdqDfV08uZO8zalBcja4Bl7670jnlpBiT1yjpHYW6tq3a3dK
	2vzb8EYdgXzx7PN+grvTYp61WwpHmseXo2Rkq+hqcs76RTSVoBIcRk+xnltBy+EFiOIiUVQPPDF
	mI9+ZAWAEXRWMRVuU0XQNQBpcbv73npBqDn5WgaOJhbJi8ITGqA2V8VKp7/QE4UYiiik42zTy0M
	54+oUztfNRZAWS4szGclnUS9hu2Cbmrmue4czpmM36h/Bin8j9KMKOE7W7n3TtTQFRFIM49k5lC
	n+hBLoYPhdifozuQEj3Qp82RgdZOsrml5fetY/GBxLBSx4UjZ21B/YrOHN5sUwtt9Ln1jjR4vBH
	FTtkUAW6u8GKhHp8r4/Bp6ROlN9XMwVlPxEXRmJI1cnRdXpWEQ8gr2XzOHYMenQkX1tRZ8EUhBn
	y8tWj64Gp+62ZG91tO80Gm9uhMHSkmmOgujv1PKglWPK/zCoo2SVy83cZOJNon9V5U6Tv3eH3J6
	WZInflBdETYJp0dnUSb7pczjszg0VuE2B/UU2WGQ6xA/MBlqqsyUE/37Cun68+C6zxuSGJMSziw
	==
X-Received: by 2002:a05:6102:5049:b0:7da:c675:10cc with SMTP id ada2fe7eead31-7ddc005af7bmr1851153137.21.1798005649961;
        Tue, 22 Dec 2026 22:00:49 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a359267fd4sm2976063241.10.2026.12.22.22.00.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:00:48 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 22:00:47 -0800
Message-Id: <DNRVT3C3XMM4.1PQ74PUIDESX3@gmail.com>
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "nullKratos" <jorgeekratos@gmail.com>, <bpf@vger.kernel.org>
Cc: <linux-riscv@lists.infradead.org>, <linux-kselftest@vger.kernel.org>,
 <bjorn@kernel.org>, <pulehui@huawei.com>, <shuah@kernel.org>
Subject: Re: [RFC PATCH bpf-next v2 0/6] bpf: Protect instruction pages
 during verification and JIT compilation
In-Reply-To: <cover.1798001241.git.jorgeekratos@gmail.com>
References: <cover.1798001241.git.jorgeekratos@gmail.com>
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

On Tue, Dec 22, 2026 at 09:10 PM nullKratos <jorgeekratos@gmail.com> wrote:
> The verifier changes BPF instructions as it resolves map references,
> rewrites context accesses and fixes up helper calls. Today the loader
> leaves the instruction pages writable while those passes run.

Nack. That's a lot of complexity for no real gain in security.
An attacker who can write to kernel memory doesn't need bpf.
And the verified prog still goes through writable memory:

  patch_image_emit()    scratch[] = insnsi[]        <- writable
                        insnsi[] = scratch[]
  JIT                   rw_image[] = native code    <- writable
                        image[] = rw_image[]
                        prog->bpf_func = image      <- stays writable

> The option defaults to off on x86-64, arm64 and riscv64. Small
> programs can cost an extra page. In x86-64 QEMU, memlock for 64
> two-instruction programs rose from 256 KiB to 512 KiB. DirectMap4k
> stayed 6 to 10 MiB above its starting value 30 seconds after close
> in three runs with boot tests disabled. I'd appreciate feedback on
> whether that cost is acceptable for an opt-in setting.

No. Not even as opt-in. It undoes commit e1608f3fa857.
The cost for insns of a JITed prog:

                       today      with the option
  -------------------  ---------  ----------------------------------
  load                 vmalloc()  + TLB flush, direct map split
  rewrite of skb->len  one store  text_mutex on x86-64 and riscv64,
                                  IPI to all CPUs on arm64
  hard-wired branch    one store  text_mutex or IPI
  patch list commit    memcpy()   text_mutex or IPI for every
                                  16 Kbytes of the whole prog
  free                 vfree()    + TLB flush, 2 per page on riscv64

Every entry from bpf_prog_alloc_entries() pays for load and free too.
It pays twice when its insns don't fit in one page.

More batching or bpf_arch_copy_insns() for arm64 won't change
the answer. Every load still calls set_memory_ro().

> All 13 KUnit cases passed on x86-64, arm64 and riscv64. The timer and
> per-CPU selftests passed with KASAN and lockdep at all three hardening
> levels on x86-64.

Patch 1 breaks the build of selftests/bpf and sched_ext progs.

Pls PLEASE be human and teach your bots some sanity.

pw-bot: cr
