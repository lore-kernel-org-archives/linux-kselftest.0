Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797370424;
	b=w9Auo8PXQLTQEpUD1ettbLLjBVPbdxWWE5AOHj1bZaawLmZCIPVq+Th5D9DVkEY4BGiZ
	 DGkLEBgMc138FpiKMwjDlhNxto/ZYubTPRQqnQ7Ol7D1Nv+dPBg10oJ2YAqhERnfsdyly
	 5wThm0HM98LQ3s2nEXZsIxjSK0RYHNBsni4MXDmAW0Ob+chbWjckZGfLhwXHZc42xipCM
	 3hnjpGRQlfxpc5TlSXke2r7Fpmc57iAfKCR9i5fONpiKaj8PvXyRlkQ5ARGzys1OIi7zg
	 152rbnfOM7zhNSaU80dqCoZbQY0XAoowOF79hGSTMoXCOgMgjzwIwWydICfJHWpCOiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=H9jMDX83306j42SfVootr20RMYOBeYj6TbOWtAlKuus=;
	b=G6fNepcStCASkomxUjiGBnYKlLF5swWrpis4a7A6ze2s825egzxxonXR8J6toyZzyfay
	 bb7t2HgOHVRJh4Kp8AIs8VsD2fbMaenEH3gs98vuP8G17vG5AA0h5Y2rhHYjmFjPZWz3R
	 rsSldgY0Wce9wxOMSVAH4j5Eza8p3JHvj0Q72A5CJQjJYdBNY4GKP6+My99CWWpO+ZGA1
	 QQ60sAXhvyrMuVjMIQpJMFgRNN0Llrq/o/NJLM9pm15LnsZK/xoxooJLrWLnEySpRQ8je
	 nDS2zAclGJqav7/Sbno9XVCCwASfi5Ai2wuOyEs2QaWk3TAFOe1wRvc1+1HqeWdWMnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tHsWDGtG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 813E1606A339
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 21:33:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 813E1606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tHsWDGtG
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-677d35fd1d2so1395717d50.1
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 13:33:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797370423; cv=none;
        d=google.com; s=arc-20260327;
        b=FC15B9sQ25oNNA9/TdOxXJyGvDI9aIaWXP4wUI6euW6wD9Wx8RU1K7ugEjX5FtjVTK
         zTkzZJ3kXJKpqqNdgiCjbfzO17ipOaOM5ZAWccNFTmdHL/NRfNjinsKGdqYLqcj9RWw0
         w2lMeLSSB2Llab/3GbWCvFLdohWHcondkbFGononwseJPsl9ZnUs3VZP81woMfrXQwPi
         ysaymRIAwrgTnq/GC5xy0FuM7efvol6D8yJKMpPds1p9pKbMpCMwU+bht0T+DJZOiOw1
         aF1pLxGKqhPY9kgzspwCxdgD3Uu52Ol0vMapD49HurqhdCH+GuD5RigS6AdFR/ZkBWZI
         l87Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=H9jMDX83306j42SfVootr20RMYOBeYj6TbOWtAlKuus=;
        fh=+o3SBcMqG+cEasbcxdUMw2q7itGmTg4BCdXOdM3IpVo=;
        b=NHjkwHeWhfKz1WWhE0jFT5JPVBGqypEKmIAJ1KLJ2zUiyTIBmMt+/y6Hj02gm6wFPp
         P0dwDnxV5WCWfV0eEaTRz+BEY37FTlpjvE0w+MlkvYSNGD4AyrMV6Djx5kKCGlV/KHO3
         KU65UZwkhN7PYiVGRG+ar8LkWUMWAf9XL3FCXH+x5LIs4/0FUQECxJpJJQFBKootMAlr
         RRcLnF4Axt5/loQtkNC7rHu2aZIQlt6ZaSr6jb168PYpVuiIqMI/ho9TWIP7VQBF/1BX
         n861zi99d9192HihlhDG+3/+3JPh845coEFYP4kuxkI0o8ThM8fZGNB499DtI2J/HA2P
         hBTQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797370423; x=1797975223; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=H9jMDX83306j42SfVootr20RMYOBeYj6TbOWtAlKuus=;
        b=tHsWDGtGaYoarE3pV+lPIc8HRc7krSeEyjwrDxxS09dKQjYrAQcDnEwJSWSJgNv6NP
         0qClRfHNCYqpPrk+wZX+PiSoSlsOMfao2mteQh5aFxAYDI+17E1cZ0k9Mi22uz3OGhot
         FrMtVK8RBl7d71dCO4/8pRDtsDNcbDxOL3AWD71Ba1825slr6KfrQgKXJow5OBnlQP2+
         wR5iqiYHKfkQeMVR+uDqwRrylTRbF6Wp+5uSL/BK+9CFO/2yh0LTJXhd2gTpgs8ObBO6
         nnjzDmJhY77eVeDLrS0x5N3Ialy8Xy4JQu6Q8jtMSAegvjmEoGbGGlwDAu/CrnTHh73a
         xUDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797370423; x=1797975223;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H9jMDX83306j42SfVootr20RMYOBeYj6TbOWtAlKuus=;
        b=NZUXw6duJo5aOCniSC/izuOExf4RMTyxvDn97EnzVOfe1fCvAXrzxJ4Th0zFq/QsMB
         mbmrcJ+6utJdLXBot6/NxhcfdDEtPOm3wHVkspV/R6w/1y19YGrRCRh8LW8bzwWE779m
         R6jvsO+EhHSY3BO5Q+uY1+zynXxwEGuCYEQ6a0xjL7ZBKAYR8Y7flYl6UoOgnUzigMDz
         7L+p7TGAxw8KtxIWC0+Wg1Unx/lDdZMJMxOi8Npm1WWCnIg7d19GU+9DpoyUBQBNmIFK
         PmC0oDwJ84hPpCjGaa+xy9iT9nEbFU3S6PPqgAYXMUEwteZcgtK5dV38c0yXVlPTcFot
         MqIA==
X-Forwarded-Encrypted: i=1; AL+hErE1BX2DGUxa/PWOt5yS7xwKcF3AU0TcNbs6j4XaeW8c1rZtVgkv+L/QRdmwyhJFqJtUSFHkgqR+O22OjfIRY4M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdf+A85Td7JG8uIyv+lwzzbeiE5ETHEdEhhUgV6oxwuEUUtULK
	LWvkFBBtC0QAjZly/ozGq/sPeO6zN8j+ruDElNtMH5RxSk0Vh6HeUhrsQAhtrly2fmDNnw2+sqX
	rBML5NPcB3tOT4EudiKmUlgoJ+VBdb4M=
X-Gm-Gg: AZFdTZfvfzc/WrxlpqA6VlvB1FraPDhqNA1s2PlVUCVm3lxb0GokrUQG1J1Z6t8yfxK
	u6i6fFFAX7KxXoltXwrw/N0fbSyVvoj7BRO8xiyTh961U40i96YB7O+oSMbDqyaT5oxcshcjpL0
	ndY6KzmAveH3kYbER9UyggnOnWZuKz0GLi230vKsNM6b6A4ojduO2s5aFxlW30ni10OmSR9F9Ub
	Gflblawm/jGpVU9o9yi9OuPhqKlvNKArTBiUivM4S+Xx3+ewjx8LAhV2LaSLsXyXkSYyzSLrmhD
	8hPVMeOibVqcK9myQDy/PVqV1GWuO4L4JaTn6OulSV13Lco1yhh6hlw+F5HOKrbgBu66HCBhEcx
	6MrCByWfWBaCf8+AQhw3JWMbv9SSQtRt+sp24D5goRCuJXHumSHde50fLbXYxNSvbKFk8O/Tv6S
	ofMnWmXyC+5y+XjdGU82G/rishcvxWtUQdAiTdduPI/4p8trSfHjIvAyNz4Q==
X-Received: by 2002:a05:690e:47a1:10b0:680:47e1:3267 with SMTP id
 956f58d0204a3-680a5c06f5cmr28982d50.107.1797370423257; Tue, 15 Dec 2026
 13:33:43 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-tracepoint-batch-v2-0-16398b5669ca@gmail.com>
 <20261215-tracepoint-batch-v2-1-16398b5669ca@gmail.com> <20261215211338.GB2982931@noisy.programming.kicks-ass.net>
In-Reply-To: <20261215211338.GB2982931@noisy.programming.kicks-ass.net>
From: jim.cromie@gmail.com
Date: Tue, 15 Dec 2026 14:33:17 -0700
X-Gm-Features: Aa3M54rSJBGD4ua4MHJIWrxD3DhiU9kxB1D-Q8yrAdDzQRrosi3jcltEy2rS0bU
Message-ID: <CAJfuBxzOEL2pfnj4MsgD4FibxSzwq7tPGfqwNkogjvS=FqVWQA@mail.gmail.com>
Subject: Re: [PATCH RFC v2 1/6] x86/static_call: Add arch_static_call_transform_queue()
 and apply()
To: Peter Zijlstra <peterz@infradead.org>
Cc: Josh Poimboeuf <jpoimboe@kernel.org>, Jason Baron <jbaron@akamai.com>, 
	Alice Ryhl <aliceryhl@google.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ard Biesheuvel <ardb@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Shuah Khan <shuah@kernel.org>, 
	linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 2:13=E2=80=AFPM Peter Zijlstra <peterz@infradead.or=
g> wrote:
>
> On Tue, Dec 15, 2026 at 11:34:00AM -0700, Jim Cromie via B4 Relay wrote:
> > From: Jim Cromie <jim.cromie@gmail.com>
> >
> > arch_static_call_transform() on x86 patches each trampoline and inline
> > callsite through smp_text_poke_single(), sending a full set of
> > cross-CPU text-poke IPIs for every individual site even within a
> > single static_call_update().
> >
> > Expose queued static_call patching hooks mirroring jump_label, while
> > isolating static_call from jump_label's global text_poke_array:
> >
> > 1. Define HAVE_STATIC_CALL_BATCH in arch/x86/include/asm/static_call.h
> >    and declare arch_static_call_transform_queue() and
> >    arch_static_call_transform_apply() in include/linux/static_call.h.
> >
> > 2. Factor smp_text_poke_array_try_add() and smp_text_poke_array_finish(=
)
> >    out of text_poke_array in arch/x86/kernel/alternative.c so callers
> >    can stage entries in a private struct smp_text_poke_array without
> >    holding text_mutex between queue and apply, then flush atomically
> >    under text_mutex.
> >
> > 3. Add a batch flag to __static_call_transform() that skips live-text
> >    memcmp() short-circuiting and queues pokes into sc_poke_array via
> >    smp_text_poke_array_try_add().
> >
> > 4. Implement arch_static_call_transform_queue() (falling back to
> >    arch_static_call_transform() while SYSTEM_BOOTING) and
> >    arch_static_call_transform_apply() via smp_text_poke_array_finish()
> >    under text_mutex.
>
> I'm a little confused -- probably because its late or something. But why
> do you need multiple arrays?


  In v1 both arch_jump_label_transform_queue() (under jump_label_mutex)
  and arch_static_call_transform_queue() (under static_call_mutex) dropped
  text_mutex between queue() and apply() while sharing the single global
  text_poke_array.

  Because cpus_read_lock() is shared, concurrent jump_label and
  static_call updates can interleave on text_poke_array (e.g. CPU0 flushes
  on full and drops text_mutex, CPU1 refills all 256 slots before CPU0's
  BUG_ON(!arch_jump_label_transform_queue(...)) retry), and
  smp_text_poke_single() can flush an in-progress batch early.

  Keeping sc_poke_array separate avoids holding text_mutex across
  static_call_batch / static_key_batch (which wrap GFP_KERNEL allocations
  in static_call_add_module() and dyndbg queries) and avoids changing
  jump_label's existing queue()/apply() locking.

If you'd prefer a single text_poke_array serialized by holding text_mutex
(or a batch lock) across the batch instead, I can look at that.

I have a v3 now, fixing sashiko's v2 findings.
