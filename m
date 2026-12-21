Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797854255;
	b=tExuaDuuM3ohAVxQbeqDGLgbdPpUvjLVSIj0BEfOsYhm4OzSQnNyvfd2OltViEiJDr1x
	 jZ6OOutzqM9yOEKfL2Fd1RbzCj0FcNUzFQ71/pMwhhwVgy8DgPhYq6J6U8N7yLNHq27rs
	 5gYuMjYTnT+K8MVKBeCJKiyf/2dfYgobIQKtpA1OWA2glPMrABWzU/t1JHHT6jwQfSHIq
	 TEc+R1wk/1+ignOox/8uXNki7ghutKYo6R08P0MTN23aJYLVhV2G81Lc0Zmi7kgDJYhOb
	 jT2FGQswLGqru2xf92IMR5UNE3p2c85X0pGd+OQ+x5EmiMSuLLsqPSfC/Gvc4mOBEeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jC8FQ8JvjwfayeoKJHGB3wE+8slbIMe/BOlerV+qdII=;
	b=22PGYnzgyCu0K9NlzebQviASIp2OE6K+Kbp+PiVEAvm31bsEJ6ha3pBHEvEsWIu/0m0g
	 VzfbhwQwn6SZrYCkO/uv3EFFbJ7jlhZQAv9xuMntZjVMV3u3bCBw3uN6xQY4dFBXKi+po
	 ovZoVkbsBEjH4T6d6XgsBLcOBxs1g6+XIwaDk7MckazIFTckNORGP8YiiWRu5NleM3Sa2
	 zsezKXPCtX+RPob0HfQGtqeBIfl3rQP/jB9BWhYRK3RKsuzS3nPBwRlYGqihEsmkEAZY9
	 PUANc2Z6/THgw3wrMaWCmPY1kl6eDCqdnl9NELex/bMfPVWd+JXQIvrH+fTKsTOESaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qFBrreAi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA60D606A339
	for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 11:57:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA60D606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qFBrreAi
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6c8208ceb8dso5600257a12.1
        for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 03:57:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797854253; cv=none;
        d=google.com; s=arc-20260327;
        b=Zt0Y/OGHaoO7hyL34cYB/fQyz010oi0ikmt+d/u+/eJ+iuwCbDwImLawiMcrg7oKc1
         DKjbWA54HjAM7eiPXXttUbL0w98UYil1Mxq9O2ItqlFwtVNkQzK2ufeJ1yLBsMwHz6im
         ii6pFuzMNuAE8Ljbtf/KmBp2nem+shLq4fcC7+RqWaEueEdl+vInEtDyo/FQz80DUf57
         m99/XHA7wSXUgLeLmadqRC3fwLR0dn3FfPxxmf5BKfkjQQ4aGFOy4e64CXm1eLxJWGJj
         TIbPv3b4syPt9fGmkc9nyiy9uTEI/SigMs34TfPjiHdB9pweIyIBqjF9eo9f0wjYPaWk
         rOCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jC8FQ8JvjwfayeoKJHGB3wE+8slbIMe/BOlerV+qdII=;
        fh=NjRnYniMDWUupt579nC60neIsxkrUGEl1vGdul2/8Vc=;
        b=SeqHzw0qs7IfibiW5VANQvGO3y4Zc2QoPp6/UuB3u+5POfmR/+KPagEuUhN0uWOqkb
         e3ORLUrH4HQIC5YzyXM91Rn6r7YcVSLsDJikynHoDT8/3Li/R4ve9OC0vJYJx4tzA0em
         bgK2eui35Wo6AxQ28kxvGPkMYy/Q5DRg5NippgaRa/cc0tgTX9IJgFZEbmPfP4KcQWKx
         NCyoWqSyBD5pUwlq18zM7SCr1nXIPeqLEpn3rqz2CkCYqoaPgScuf5vvfkmjPRt+QI8e
         od8vOanOeJ+09cFFoeOsa2Zgi8D+rjR/I4e+sZQ1ThnTrw+8yXIuEqMcqMpPJQ5+rrwf
         VmuQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854253; x=1798459053; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jC8FQ8JvjwfayeoKJHGB3wE+8slbIMe/BOlerV+qdII=;
        b=qFBrreAiuaMOiO8dmmmTRqmd/IB9OVc0MgbzpPNUH+2NE9Nr/ZwwW1aoBV6A34irgY
         QAmlv+0CTghoPQ9/wlNcsoA1ntzcP9Zyq5qwugnDUKPdhpOcXtgyd+Vt+oiO//KwuKDK
         YyL2PbHnPmMXaPBA9m/Vs4hBoU3Ixcx2bXp+czpEywGzaEl7iiTOLXRUJLMMYCMW5bvt
         ZVU4XxljQhMjI6gvikQ9d4fwF6X/jYt3O8fR43mpj9U3IBIzgHhBs1YI2LgzjjolN4L1
         KSvS7ycjRpRjQCWY2Z1H2nFAKDYpAJlbU7L5tkboIr2SvVP71RE/rkBN9feOfEPQ50A4
         jx7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854253; x=1798459053;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jC8FQ8JvjwfayeoKJHGB3wE+8slbIMe/BOlerV+qdII=;
        b=j6D7pQj+HpMzuxUwHiy0bYx9I4BE4UFS2XPTcpjUl797vWk2nnpEobmuiZvGw7n5bp
         D7Pjp7Ma0P9w7SXGhzWVMS2T8wP21RSCBDNMy7WNZ60kyHqeY8jBgT+26UWzfkoYrbHr
         TdvylSc0cA2/UtA+7N7fmQrFQfm5Rs1G2I4xrV+VcvXOMIu5A4O1ElGLjNG4YK3ge9qu
         SUxD8feXJQi0Cy3lQmUbcmnkiwBKj/GtnoEdXqQ6vaAg6yUf8qFd4jQvNfuaKgfjlxOM
         RMCToOGeSsf1iESVrqL03DGq7ujZUE0Uyq14MD+z2oodeXz8Mtzvm7X31f0YA/G+ccr0
         mlUw==
X-Forwarded-Encrypted: i=1; AL+hErFJj9p7kDMNd2C30oxDvnsOsPMe7+LsYcBuO7DaDuFLEONWQS63+ICooK5WKaU26F2CO9422ImautN1He4RpBs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtwLsqn/agbsatLPNbZ/pH3lpwWaK5n2YoslmYC1qa2591ba01
	d7TOHasHA/1JozzpY9N3XBU4G/0Q/BPbZEKyk1dniCfWZR8Gggb4z2gIlrtw8ZmlrVT89CqZjjh
	DNJun/2kiwVPzBaPH2Hwrqxk0UAvua8A=
X-Gm-Gg: AZFdTZfSGG8EY/vvIUpyEeb1bUhD9ErZ0NuDPIhs3xm0VTYfN/AdnzCWN0WWIeN2feT
	eIiXvFO8IdIhAeoQQE2U0bwJGPbkXHbvrZxuLFyRYyjZ4RX6m0musaWPUfKLjcKD31SDE7bcsi/
	zbRwjlX2Gk/mGwr4PCRlEUEqz/BrBujNBY8PZmV0T1z4ugJQCUg/K4OxTZxrMvFefhLes6wq8YA
	7rHBLZi08fyba6Qq7IdlnaJSn23zxomR5d8DF3zGRsFbMghPurrHMm3IVavPkjMPcf9msrBJjtF
	8NV/jEp/nU5G2ZWUuBOpyVjYTnG5tLtYJp/kjFuNlw/y+4rH6lru9DlG7EaZztcXIVmAaF6bsID
	bYTpzMZNhGB3YeDLe2lDy0okhR9TWJKfZw8M+2/T6nZ8v56L8ytxAZg9lvjpRWk35mIZ0mHOJZw
	==
X-Received: by 2002:a05:6402:2488:b0:6bc:5423:2976 with SMTP id
 4fb4d7f45d1cf-6ce612ece57mr3260828a12.2.1797854252948; Mon, 21 Dec 2026
 03:57:32 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260810164622.1829843-1-puranjay@kernel.org> <CANk7y0ixo5a3Vfzj_HVhVHRNce2Rsit4pP27GCtXd4jHHzmiKg@mail.gmail.com>
 <CAEf4BzapC=7YM2QLMyKKfyOWGgBTfEJmPPN8e9Jf5xT9SutBTQ@mail.gmail.com>
 <dfa8362e-0dad-4f23-9d2e-dde03cb5facc@linaro.org> <CAEf4BzZ=ahQNtA-1KdZFRONXMOEkV9Nb1OUY==JRQCarkbMM0Q@mail.gmail.com>
 <5c7f4a5f-fe5e-4367-9c60-86f1818346e8@linaro.org> <20261126180214.GB809232@e132581.arm.com>
 <9a471409-04c2-4f6e-aec9-0b23bb9b69f0@linaro.org> <20261127111128.GB861809@e132581.arm.com>
 <20261127112426.GC861809@e132581.arm.com>
In-Reply-To: <20261127112426.GC861809@e132581.arm.com>
From: Puranjay Mohan <puranjay12@gmail.com>
Date: Mon, 21 Dec 2026 11:57:21 +0000
X-Gm-Features: Aa3M54pR-76Z5RdDw7DraGuD4p1L1TbjmqK7WvCRPT23vb1v0mHZcE6XGuN16Y4
Message-ID: <CANk7y0hknQTKYwak=nEq0SWVUHQky3hY7Bq3AyS7fD4jm7sYjA@mail.gmail.com>
Subject: Re: [PATCH v6 0/3] arm64: Add BRBE support for bpf_get_branch_snapshot()
To: Leo Yan <leo.yan@arm.com>
Cc: James Clark <james.clark@linaro.org>, vladimir.murzin@arm.com, 
	Mark Rutland <mark.rutland@arm.com>, Will Deacon <will@kernel.org>, bpf@vger.kernel.org, 
	Anshuman Khandual <anshuman.khandual@arm.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, John Fastabend <john.fastabend@gmail.com>, 
	Andrii Nakryiko <andrii@kernel.org>, Martin KaFai Lau <martin.lau@linux.dev>, 
	Eduard Zingerman <eddyz87@gmail.com>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Rob Herring <robh@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>, 
	Adrian Hunter <adrian.hunter@intel.com>, Shuah Khan <shuah@kernel.org>, 
	Breno Leitao <leitao@debian.org>, Ravi Bangoria <ravi.bangoria@amd.com>, 
	Stephane Eranian <eranian@google.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, Usama Arif <usama.arif@linux.dev>, 
	linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	kernel-team@meta.com, Andrii Nakryiko <andrii.nakryiko@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 11:24=E2=80=AFAM Leo Yan <leo.yan@arm.com> wrote:
>
> On Fri, Nov 27, 2026 at 11:11:28AM +0000, Leo Yan wrote:
>
> [...]
>
> > > If any sampling BRBE event gets scheduled then the snapshots just sta=
rt
> > > skipping and returning empty.
> >
> > BPF program can be attached to interrupt handlers (even it can be
> > attached to PMU interrupt handler). As you suggested, we can use per-CP=
U
> > flag to return an empty snapshot for the nested call.
>
> I should have distinguished the two cases in my previous reply.
>
> BRBE driver could return an empty snapshot if a sampling event is active
> on the CPU. In free-running mode, a nested call could do the same while
> another snapshot is in progress on that CPU.

Hi Leo, James,

Thanks for catching the PMCR_EL0.E problem, and for the free-running
idea. Not having to mask NMIs or stop the counters is much simpler,
and It removes that problem too. I'll work on it for v7.

Mark, Will, Vladimir, before I respin, could you say whether this
direction works for you?

Thanks,
Puranjay
