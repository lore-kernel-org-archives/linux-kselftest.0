Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058950;
	b=UclxpARpkDNoDbOVi2JvboOkZ8gesUrmbK3trDW0ozqll1unNmRKThL2FMF8So+nUilW
	 +y/091GOZH2BR02nS2dKxstINezxqtteyZaxbLn+vC/8u9fQNOMXbAzFcjtC34G5+qVXp
	 W2awQmhgMN9N3w0Wr+zeTG/ua8OqkDdyMDKNXb7V54Uxvwe3hFdV6PBJ6VwcYO94FpkHY
	 h6uD6gZyDaXW3X2gROG3z0wyL6aCxqm9zIE7dJCJdZyp86YPgBKtFnH+/Z0+mfaaoD8vY
	 oCMGaJAS1nX/2r5xST+p1icn2WgGAxbBTU/ztejPJQU8fFgI2obRKIehy362iUndD6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058950;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=CwY0tUux9J8uUgguELbMNT19WodwIIkGgSofnn0j9d8=;
	b=uCq/1RkTEfvG9Ge/OhH66DYmrCm9yDDN+n+vQQoGrI29BvsN3IwfkLH0GTKdZJYo5wD1
	 7SLRIqLzCIykK8spqFMrn/ja/W2C7178+2UA6Ku6/JngDqTIa23eNgFwZgz8ekYxikBAl
	 kEqAsTDdK/+RA4ADbb1jpFNx5fwZht3TT93VjdgA7II2HSUqFoBXEO7M0IatQvufjZ5PG
	 81RCfflb2BTyLePrh5ycOrjLrcwoAmX+U4ZHDLlnzSV/vKEY3Gu4zBh9Lf9daDUf+97Va
	 ZqEBjRbfzmWKevUOV3zkVXFjcSc1R9ZnTzBt9PV5uoO/uLbKtCIXVG3wzvmcW6sLVag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="Vi1/oaZx";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Bj23HJel;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26F6C606A325
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 17:15:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26F6C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Vi1/oaZx;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Bj23HJel
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796058949;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=CwY0tUux9J8uUgguELbMNT19WodwIIkGgSofnn0j9d8=;
	b=Vi1/oaZxcyI+31mqh38OxJfTn8ASoBigE1MFHPj/ury9UyPdeEynQLMLNCaghJyTyjAJ63
	AUGnfGQs0+jqCFP5iuDdTXjB/HuEEGIAjXPhdRRrKJQMHMNyu1/vOnq8k4ecj/+XNOTOIs
	zwLdVd3JShTFJ1c4utNsHzk3jOCG5zw=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-626-DXapqvP9Np24BrIUbNP3ww-1; Mon, 30 Nov 2026 17:15:47 +0000
X-MC-Unique: DXapqvP9Np24BrIUbNP3ww-1
X-Mimecast-MFC-AGG-ID: DXapqvP9Np24BrIUbNP3ww_1796058946
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4901562b819so7702261f8f.3
        for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 09:15:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796058946; x=1796663746; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CwY0tUux9J8uUgguELbMNT19WodwIIkGgSofnn0j9d8=;
        b=Bj23HJelmjkQ4wx+kkkuujXQSPxoEHjU8Q3eQNF5ZotBhXaL2rHi4Dp+bZ4bQ7tnLd
         NLfiR/MwROM3ZJISc4XRBw0805srtFnKGMET3juRl6GnwJTeIdOMCaXxkcwyqobkvbA/
         WLihgap/J6BfEls47WP6BJap1mqIhYKGi+zvl/ADfnzTNTdPwva547R1W6B9cyrQO60f
         0bxESNboKrgl7EvCZAaEqSoUrZLookRRtaPGp9spqvNmoUoC2PKBAwXPhjamWPzHxY/G
         s7J+c6Dyf+P4YzxbYy/zuguNJBwhxv0RkXvbVpzZRLuuiWMogsw+CWKzBy4oyL/5psgx
         1gRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796058946; x=1796663746;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CwY0tUux9J8uUgguELbMNT19WodwIIkGgSofnn0j9d8=;
        b=a85z/F8dwQheaUBsxceXFsBQ1IodNu+Izk6lZ/FLW2n2TQ8T2muvE3XBn6oomawtqr
         AnrbvZ5fbIwiyjR03gFrOxUNuv3rDCjTsKKWp3DkGyAGByRI+iVB6+QM+mvik/YEXAZH
         03X5cMqIn5mMcepcGXSdJS4ymiB9Aun9Sa0dBHqv77T2muULFaxjO5KCUbt9X12O2OwR
         r+rI0ksCvdnez6RHmOEYMBVsD5Tem0c040YZ4bDX5CnPMh6OFI/v5Zseq385sehzPmZG
         mOaqWNUkYnCvZp2fWY2OVlIJEkDdbLbPIdf2SzAt9jaeGUd/ZjkPeVQlf9KJniP0PgfQ
         aYow==
X-Forwarded-Encrypted: i=1; AL+hErGYWz4pUEeT2/ilBbFz6gd4w9wc8wnXRCkrBnvwWvpuBamIqTG7pVmSKvLpxajVU4q3sAogd75hfZB25ss9jJA=@vger.kernel.org
X-Gm-Message-State: APuU4Z86gWLypOrISyqc/Az70X6V2OGW8fdyQpCfxciE9/z8XWnrUmKq
	DgpNsY92ZcxNJl/A4nYqPbwAroC9AtqzKQnBm3TwqhXVU1jboTpdqTbZCnCD7D6xyB2AoRg9ZOg
	VGkyUh6EhwwAnfTpsUUd3piWIcWsj81QQElrKk/fYiqmEoPtF6QfXaM6vYw5U0rk/+RSUaA==
X-Gm-Gg: AZFdTZe4WlhQ6g8Za73S/1ofFvT7tlTrMGc2RvG4vwP1Wyz93/vMZwxHvd7W4FF24Ci
	YSQF0UXRDoyL6S9+tRv5IEbAIokoy/vGhHTKrEmccQONilcGcDZQQokgTLiCwqPE4Ocph7PdqlD
	zaZUqcz61sp+l3F6/anBSB6RWaAso2HwKhSLLWkQIggL9ypovT0CAM+x0xrfgUqtHh/zDHbtcBQ
	b2HWe4NKxb5VS91inxZAZu+wRxnAPFmZcfWIq1HEDa0q2g2vsm7W2uqMBN6f/D7m9ApRDz03EtR
	WkPjwcgxI9nLWK1Ro4OG8f3u0nBALGsLq9rQbQr0kuYWPcjYyXiFaYMDdvOV0VicXu8JDRqwgyl
	FZGZcZZwmrxu4zypJAUBDLkFoviQFEAcw+S2/z/BHJ7btEppqGhFCMRBsPQuNyjgOaKuiNx2kKB
	26KhjL
X-Received: by 2002:a05:600c:34c9:b0:4a3:5d64:df91 with SMTP id 5b1f17b1804b1-4bb88810d28mr755571155e9.18.1796058945695;
        Mon, 30 Nov 2026 09:15:45 -0800 (PST)
X-Received: by 2002:a05:600c:34c9:b0:4a3:5d64:df91 with SMTP id 5b1f17b1804b1-4bb88810d28mr755570185e9.18.1796058945225;
        Mon, 30 Nov 2026 09:15:45 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.146.153])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b216esm1009835245e9.12.2026.11.30.09.15.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:15:44 -0800 (PST)
Date: Mon, 30 Nov 2026 18:15:42 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: peterz@infradead.org, mingo@redhat.com, vincent.guittot@linaro.org,
	tglx@kernel.org, will@kernel.org, boqun@kernel.org,
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com,
	mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com,
	luca.abeni@santannapisa.it, tommaso.cucinotta@gmail.com,
	mathieu.poirier@linaro.org, longman@redhat.com,
	ridong.chen@linux.dev, tj@kernel.org, hannes@cmpxchg.org,
	mkoutny@suse.com, shuah@kernel.org, bigeasy@linutronix.de,
	clrkwllms@kernel.org, parri.andrea@gmail.com,
	m.szyprowski@samsung.com, kayracizmeci@gmail.com,
	weihengqiuu@gmail.com, linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH v12 00/43] sched/deadline: bandwidth accounting fixes and
 selftests
Message-ID: <aw2vPl8O-LffQ-33@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1795771147.git.mathieu.desnoyers@efficios.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1795771147.git.mathieu.desnoyers@efficios.com>

Hello,

On 27/11/26 09:35, Mathieu Desnoyers wrote:
> Hi Ingo, Juri,
> 
> This series fixes bugs of SCHED_DEADLINE in 35 patches. It applies on
> top of the first series [1], with its updated patch 10 [2]. This is
> v12. The changes since v11 are at the end.

Thanks for the respin, and for the quick turnaround on 23 and 27!

To set expectations: I have roughly a week's worth of work left before
the holiday break :)), and I'll probably spend it on what looks highest
priority, the crash and hang fixes (23, 27, and 20 with them) plus 25
and 26 for the first series. I'm not sure I'll get to the rest before
January, so feel free to keep iterating, but expect slower (or no :P)
feedback from me until then. Having the pressing fixes at the top of the
next version, as you plan for 23 and 27, already helps a lot!

Some high level impressions on the rest, FWIW.

The rtmutex/PI part makes me a bit nervous. Beyond the memory safety and
hang fixes, it grows DEADLINE PI quite a bit (held boosts, donor
periods, an irq_work calling rt_mutex_setprio() from hard irq context),
while proxy execution is meant to replace this code. I'd rather keep
changes there to what is needed for correctness and weigh the rest
against that, and it will need Peter's and Thomas' eyes anyway. 22 also
looks like an old RT priority bug that might be worth sending out
separately?

On the accounting side, I've been playing with a different approach:
keep the bandwidth of each task in a per-CPU sum (on the CPU recorded
with it), so that a rebuild only sums the CPUs of each root domain. It
visits no tasks, keeps departed tasks for free, and seems to remove a
good part of the departed list, dl_bw_gen and attach bookkeeping. It's
still WIP; I'll try to post it as an RFC, most likely in January, so
that we can compare, if you are up for it?

...

> Ingo, Juri, a question on patches 25 and 26. Would you rather have
> them in the first series, after its patch 10?

Either way works for me, as long as they come right after it: as I said
on 25, at the top of the next version (with 23 and 27) is fine too. I
think 26 first needs a fix for the race Sashiko reported (its first two
findings on 26 look right to me).

> Peter, Juri, a question on patch 37. Would you take a follow-up for
> tasks with an implicit deadline?

I think so, it's what the XXX in sched_dl_overflow() asks for.

> Peter, Juri, a question on patch 37. It is large: it adds about 600
> lines. It is one rule, applied in several places that depend on each
> other, so I kept it whole. Would you like it split?

I'd find it easier to review split, yes. The period_start /
dl_next_period() part, for instance, looks like it could stand alone.

Thanks a lot!
Juri
