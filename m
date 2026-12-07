Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796671276;
	b=t0Rqj/+U0UKYMevSa07McadItUTLN8ifmamN2WzvnsPWRTnrs7hbRg8cZusz6QoS8kaY
	 ZyRhQOfjaQ18ccCPmotSTvocRHFYt7r8SochHue8ywpe5mJUtWdJtUWCK3tZvo/zxrk6V
	 SieOjCk8h6NlnjMrKwKsbzje1EjLOXUoSeTUeLt+GnZDwYVEWX+p8m0VFgFJpHCPH6+L0
	 utN3hA2/SZ+HkYbqCvWP9+C/cZLufNvuWdmtd2U3mUDt70Cv3QjPWLOF88VEaTNczcZcd
	 8P3daOz3Rjb6nop0rq/P2u8F93kFNA0xBj2piyeyCnG21jskzZ5o3HkTrcB+8vcmpCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+KZatyN4yNtBqMz3DPCjlxHjikmzigwEehfmXiNR5ow=;
	b=A4Gr8bENGoXK6w3nFTDPD2M8bWH/B4p4YGK/7+U0jJFMCLsq4LqC655o7H+utXn7dEpA
	 H9KCoSCKP3NlOODtOeS8lOJKk7MsG9bQznmSRHYWAHAMg/5nT/asUMN+8lvQ8b5z0dHpT
	 LNSYij8U2xUDFNhgJDDdcOZXFxgySa1DPg2TopGsvIfek8fiDm6ECsFwwTU+lBHdBu+1X
	 WOVEZDMFjAAjtK9G78WQli4O2zR5hu/ws3rf5T1ZMz4VEOyMPQhxIqUstaqalv0TogE+Y
	 Z+34huofRITgzZnjyEbGlT9c82L1bH7MicUiY0u47HEkUovAq0SjFHiFE2sixzm7Wrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Pcm4YnRz;
	arc=fail smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB686606A33B
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 19:21:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB686606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Pcm4YnRz
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55df91cf1e0so34901cf.0
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 11:21:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671275; cv=none;
        d=google.com; s=arc-20260327;
        b=TkYIJr8WwZNQzipuHM0Cw1pxVTYbApkd3CFg3Ka62knx5h7h3p1iRs3ptkS6m8IQdU
         93gJ1t8K0qWSBRuU7Fk9TCcYGyShUPsNeKw4r1gtPN+pcWv0pMoInM5DDrKz9Tkbl8VR
         yXWk+IG7SRjzecZGFnHIhRE2LTrl65d07eM3qmJ/DRFQjP7QLnRp0AoLwnrzTbMio/JJ
         pi2RXR3ikoR+5qMQzpVxYoK5MHd81EtlBWRnwp7483dkqkciOX18m9+RU/o7wVz3jNd/
         5uPDqwLVeOEMZcwH+Bl4UJV9i5r97iWoO6g37HsfLxWJPECgBQbht1O31fbvTWQu6b+2
         4xgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+KZatyN4yNtBqMz3DPCjlxHjikmzigwEehfmXiNR5ow=;
        fh=mlPNcovtHEDUrRfLsAQtJ0hx8AVzlZwolkI5w2vopG0=;
        b=EHEXAt1IDOTkcPNYtxpc3fV61awxYvDLHfdCVmFoik6yQkGPlFkm6yHpIBKxm5730o
         ZSsk+vUHfCOaoIJZCntY1ViwKCXr+d9NJd01fz4spL/yAwHjxpJt2F0Q8h51Tvir+s1o
         uzbOV9mnq3YDwOx9M5JcSQL7SsOr54U8f/0LMaozTsQtxJHNe2vLHBYCkNFruFVQ9d1x
         hfik7sKhI5utkQwgeRg4QOSsLP4ak7LPMhPsXkGFN94p2+x1cukY0UD5YznlqtqpAPja
         HubluqzHn1qkDvk43Dm4vkjHLh8RwNUAS5C9D+12TmjPfT+8iLex383Sy37HBmOT7LXk
         8uPQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671275; x=1797276075; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+KZatyN4yNtBqMz3DPCjlxHjikmzigwEehfmXiNR5ow=;
        b=Pcm4YnRzlNp11NsDDM4dRFIgv5eJ4gTfh/3XumtiuyImR2W7XYxfiQKqZEXfu/zxd6
         W4BL1h3w2vWbQP6BunM6MyB2HquMSkrHsfPswaZJq3KY/v3/2z3nVWeUM18c3eZIY+Ta
         5KTvRFTyzvMAU5X25DAxObv6iLmUq1hmh8jK7HaK32y41w84zOJOZ3/SwVoZ8C2wiHSg
         vMBBH0xzSwXTWGoY3kVP/JAkNMWTqWyprdJrwVk1+JeQHndqulIWBnyZO7enD3CJFEUI
         fxy1fbFMxQGkcyveo8GcDAZVGtm09KunFhilEqMeJR/uoEGYATahr0uS5SJEe+WMIaR9
         8QHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671275; x=1797276075;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+KZatyN4yNtBqMz3DPCjlxHjikmzigwEehfmXiNR5ow=;
        b=QXLTsi/8WXLxmBLqRtdaOxH4z6liNhTlrxVBkvQBa8t2Y2r6TxIpZKpJBHVn8SK8wv
         2s4UULpkn+CT9y3w9aEO2jqQsJ7Wv+tCTNG6yPlgf5sTBAzLA0vbkQOBisn01M4oegJ0
         DTvmr/HO42WDx7SObLf4eRSKx4srrSzEBWCdYJaWhNhCZHZPc/mliIVDKiSzxXLU5hKS
         qYNp6T0nPrvr2GPLgEZp+UAoB/uR73WOF2+ujFGU3LuBqKta/Bde5oYGRmc3Pq8cyE4u
         ZGoFr3lNQSzcvtw7A/4jxYK9JseRydx9/k4qGaHiZGXGiNh8+AFdz7bF3+xdIWBLW0+k
         Dzhg==
X-Forwarded-Encrypted: i=1; AL+hErGmS8gPe0QJBhnFLpGSCGtW/t9IMjSk7F+7sFhX1hpMJoZCsknZtIgNGoitKfXfekqHixtMft4HfOCAI7uF28k=@vger.kernel.org
X-Gm-Message-State: APuU4Z/iNZSoGbLdg01qHvH50OmE6qAPrQlQIBWbfdJC7v5weG5/QMjM
	hl2wLzJxeRyhGaMn9kSTFFE8FOyNEg+wWINV869NFSxE6qicfX6Rk81mRoX80nvhfMRILPj4xtv
	P/rquT5uLt1Q9O5d/X24hWJq06cryoFdFLO0KxBB9
X-Gm-Gg: AZFdTZdFUx2KVyl6JfpeguZvkHMfaPrguHbK+NFYqeRrHEcjRgjTcN/sUjGlpp52J49
	SEl3JAvUIFeK8FC+FSVQaLjaHe719ajyd8L/OyhtJASLKJVsfzZgaXvFpZSwxhVTKU4Ilk4KHXz
	UXtUFS98hnb6fMkBYQP0nc8GZSXvO/Vte1z6HxJJWTRQxQ96JfJ73D+jYWF3jVGjuWCu7ZFyL4u
	HVZC+iQi5Xhac68meHtIcCnH1qCPX+1ZrhQ1/I5U0eCZbuo2sy5//RXcg77rbFuBW7Olr/dZNWu
	hz0wafg9e60dh5yeJc7bp883lz82BQz9glnktZIcHuR8HO1YhoWHTcGyNalclAyTmm+ftkjQCzA
	ZwBMKe7mdxSV1Ftsjqj/X6krjZx3grvxYn3mLuI1j9qCYljMN7UijHdBAFrEVBQERxOw=
X-Received: by 2002:a05:622a:191b:b0:55b:d494:187f with SMTP id
 d75a77b69052e-55e6847295amr908901cf.5.1796671273721; Mon, 07 Dec 2026
 11:21:13 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125061523.1540234-1-irogers@google.com> <20261202133835.GJ2883950@noisy.programming.kicks-ass.net>
In-Reply-To: <20261202133835.GJ2883950@noisy.programming.kicks-ass.net>
From: Ian Rogers <irogers@google.com>
Date: Mon, 7 Dec 2026 11:21:02 -0800
X-Gm-Features: Aa3M54qdfq3-mpCDCMAzaTXzMznYtZWpAMsizzE1eIwL9kUTqFNrbbwponGaphQ
Message-ID: <CAP-5=fVW6A-UGYWTUH_DMfHrxs4M_iXXkJnwLuKVDyw6iT9pAA@mail.gmail.com>
Subject: Re: [RFC PATCH v2 00/30] unwind: Minimal DWARF CFI unwinding for user
 and kernel space
To: Peter Zijlstra <peterz@infradead.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, jpoimboe@kernel.org, rostedt@goodmis.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, acme@kernel.org, namhyung@kernel.org, 
	linux-perf-users@vger.kernel.org, mhiramat@kernel.org, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, bpf@vger.kernel.org, 
	nathan@kernel.org, llvm@lists.linux.dev, nsc@kernel.org, 
	linux-kbuild@vger.kernel.org, ojeda@kernel.org, 
	rust-for-linux@vger.kernel.org, ardb@kernel.org, linux-efi@vger.kernel.org, 
	maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org, indu.bhagat@oracle.com, jremus@linux.ibm.com, 
	wnliu@google.com, dylanbhatch@google.com
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 2, 2026 at 5:38 AM Peter Zijlstra <peterz@infradead.org> wrote:
>
> On Tue, Nov 24, 2026 at 10:14:53PM -0800, Ian Rogers wrote:
> >  - x86-64 (arch/x86/kernel/unwind_dwarf.c & stacktrace.c): Unwinds
> >    vmlinux and RCU module .eh_frame tables, recovers CFA-keyed
> >    ftrace_graph and rethook return addresses, sets state->error on any
> >    missing or invalid FDE, and rejects stacks containing in-kernel
> >    pt_regs boundaries in arch_stack_walk_reliable() (matching
> >    CONFIG_FRAME_POINTER because inline asm such as pushf; pop adjusts
> >    %rsp without .cfi_adjust_cfa_offset across preemption).
>
> I'm thinking we very much to not want .eh_frame unwinding for kernel
> space on x86_64. There is no interest in adding .cfi annotations to the
> asm files and even less interest in chasing toolchain bugs in this area.
>
> ORC works and is fully under our own control.

Hi Peter,

Thanks for the feedback. Minified .eh_frame does produce smaller unwind
tables than ORC in my measurements, so I think optional kernel-space
CFI is still worth revisiting once the toolchain issues are addressed,
but I understand the reluctance to touch x86 assembly files or chase
toolchain bugs right now.

To avoid blocking the user-space work on x86 kernel unwinding, I am
restructuring RFC v3 into smaller, focused series:

1. RFC v3 (8 patches): User-space deferred unwinding (unwind_user /
   PERF_RECORD_CALLCHAIN_DEFERRED) only -- the core Minimal DWARF CFI
   interpreter, KUnit tests, generic unwind_user CFI support, x86/arm64/
   riscv unwind_user hooks, and the perf_events kselftest. All kernel
   unwinders, x86 .cfi_* assembly annotations, kbuild changes, and the
   build-time minifier are deferred out of this series.

2. Companion RFC (9 patches): The optional standalone libLLVM static
   verifier under tools/unwind/, renamed from verify_cfi to
   verify_unwind and extended with standalone x86-64 ORC verification so
   it can verify stock CONFIG_UNWINDER_ORC=y vmlinux binaries directly
   without .eh_frame, as well as user-space ELF .eh_frame tables. Your
   point about toolchain bugs is well taken -- verify_unwind has already
   caught real CFI bugs in LLD 21 (--eh-frame-hdr unsigned sorting),
   Clang 21 (AArch64 post-RA prologue CFI scheduling), and GCC 15.2
   (AArch64 epilogue CFI scheduling), so having an optional static
   verifier helps surface and fix toolchain/assembly issues for both
   user-space CFI and ORC before revisiting optional kernel-space CFI
   support down the road.

Sending out RFC v3 for unwind_user shortly.

Thanks,
Ian
