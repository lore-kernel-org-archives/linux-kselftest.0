Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050142;
	b=JdImsuYHx+sujl3dI4Et/nFTOeHIOhGWfRxE6+wnwMbOrOh720wVYVnppJPnPUSftEao
	 ZkzkV6i2PFvNmPcJOBfMAPez92t3+ovk3PWegCX4E6pUPxavKrsty8Fi9vJDgtWXKj8Ib
	 xvhs/g6g3SZ4KSqF1kbGFzqU8R5y/djpt1tJ2YFPbWZETgjytZ4zhIyood6+KcYN3L5K+
	 SJtB/r7BpYN7utStvnp6ooertVsfoHc7bkSnMY5iLkOosYKdW99KCeR1Qk/zEUXPEeBb+
	 xDmHwdUXMRVcohytStQ9NedkPIiZoiYGhZyPi8QlLBvJRGZFiM3Vf+X/FxICmPdwgXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050142;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5EbtkQ+5O2Izko2Pja3+QAoPQCOmiEmkdY14nHLtzmU=;
	b=Am3b3zr8T7P3yKDoWeRACjwFXuwR6OD0jVVkOA1cZQBfggLMMYG7bvykoEitMaCV5q84
	 YAm4Uryl6catDwyGD7037XTNVOh4NJgoNvVMpr1tY0bF5Gy9+54kAvZNkewWCwFNjVdyp
	 p7YSlcLVwV5hBi+daaDZcflXG/kjWEE+mTc/9uPcvxsGVQrCnxwjWLEFJ9pJoKmTlp5KP
	 C5+fEBI0LsWoyY+Z4x4xw5RPm2FwMsToJ09EdTAR9Pi0w6ym/ikQz5oYIDD1CDrwPI7yu
	 nGymhrrW61fsYWE9VohvfuXAHeYszTV07K+W7CRGGjNgA/a+NPGghJF/YquTn7k8OJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QeHlVCqS;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GCfCBW7N;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDFE2606A327
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 14:49:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDFE2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QeHlVCqS;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GCfCBW7N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796050141;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=5EbtkQ+5O2Izko2Pja3+QAoPQCOmiEmkdY14nHLtzmU=;
	b=QeHlVCqS8QKyea0Z+Mq5iK3dejlVcNa1KFY0VM2L/Wqd3mhXODAWC8XsLXRrl9UehgiyGD
	amZP4lVj63nC3cjGDC5hLNLnZuPqVO71tnd/wE9qgzLdiTzY3e+GstZYv0t6lmQgB73YGa
	ngHevAQJqx3BuDFnRfeNv7MVxBmiGb8=
Received: from mail-ed1-f71.google.com (mail-ed1-f71.google.com
 [209.85.208.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-171-QAzoZPqJMey3ifHYXGhcJA-1; Mon, 30 Nov 2026 14:48:58 +0000
X-MC-Unique: QAzoZPqJMey3ifHYXGhcJA-1
X-Mimecast-MFC-AGG-ID: QAzoZPqJMey3ifHYXGhcJA_1796050138
Received: by mail-ed1-f71.google.com with SMTP id 4fb4d7f45d1cf-6bab3771146so4999045a12.3
        for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 06:48:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796050138; x=1796654938; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5EbtkQ+5O2Izko2Pja3+QAoPQCOmiEmkdY14nHLtzmU=;
        b=GCfCBW7N46TwJMtPlRB/cmzu/YethSLKfjn12VIQbfOal3Dpw+aPBWwhdwS+BiLcSL
         TtynY8qJ1mr60HUuoPJAouw0dgE9nShmcvgMGvSr0xkM0PnGzDr1hvw+xM/jXfeWq7q0
         pHrDJE/vhVcDrbWbR6bIVpovUDgACjoiW7aGZ8seOljRMxrwQjhJgCDWLrRTA/aS1dHK
         EIQhJBj6iyjj77HNGhepW+dic9WMAQqwgogwdSLtmVjF55eYhoWp/tFbNxMrl9MpGP2O
         +vzVMlO1AREBEl6QVHmSFLxYfNQpzwT4mYldOad5nCkMHK9WbyxY4U/1Tisky2GJSHmB
         ULBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050138; x=1796654938;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5EbtkQ+5O2Izko2Pja3+QAoPQCOmiEmkdY14nHLtzmU=;
        b=1s54q+43qU3OXWRix2sIFBSXcDER+p20IA96Cq8jQyRxbRnY6c3z/U13rGxq1S7SJJ
         hezKwIo5aaLrKQRHN1IdqHMvHUazWKQDlBoMl/r7WYuVzFg0VUvF4G82VSwhr6+bf/Hl
         KCwPZWRx5wPRyM7fsAdaLONrrwOS7fqRpURi6EJ5sUEgsrzBFqulWqj0rxX2x2FIXw0r
         8PrY5QqT7C+uRH8S0RVB3ySB7pTtW6JxdUZPCvIj8N4pan6yJKx/8cIWU/Uj4cgHgpmN
         UANFzGNnefyn60Q7UhwYQnN5WwBTkiPB4ccpaizIlXBGXb39TO4c7QBxnOqBIFT85CwL
         8b7A==
X-Forwarded-Encrypted: i=1; AL+hErEZcjbDG3EhDJQ1itr909NX7brI0f7MOAE39UbuBbdULjJM3KLbxaXSvEqjJ7nr9iiLp073H5bHEqE7h3mKYFA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+qHit/HoSaY2SQfPwVbz0UqY+TJbtU6U0ym1ukHlJ6Re+p2B9a
	kJSIz/uqU89fXnsdm/A6Una7FeD/jEeA77/Xr35zg4sb8QmQWDZsqvnceE9KTvQQvmeQSz1dlZD
	UapZWxY1/oare9tzAZJqZayNYo/iOKLx+HqfHU3rj7CaL7Sbsuf9BxNvrTYTU9jVabwL+7QPOUa
	z1Jqjy
X-Gm-Gg: AZFdTZddG++LHZQHZ+OdQ2S9+3yVFAinxxQotmpithTvAW0TE318LhT7IF0lppQAyk/
	MEeaPi0lJOINcC9OsPlByrwKAWUlEVYWz9B0FEFlXtkXNw2cjHx+Tfe+R+IE6ciIwCc1OWoGnPL
	3tO5HbsMzefH9/ckH7Jh1YdIgatWdhLtdYqEfWyTVUdp0CHnReRmwl6JFMxVgj8vfpiFmqAbKzG
	CPPa4N6Pe6i30wfnCpe1y2wHV6XPlzzFR6RNO1elMSPfNcrd2l9KPXPaAJH6X5Jl+gWgu84F9aU
	KplQER5OTYEOmbjkoNcBpQYrsOLSFmQ6VCgtixrLlVlLhPXgi/QOna72BSFThO6xIoAqxEba/XZ
	Bv1zA9ZzHrQR9kPByJUJ6Lx6YYyqKC0g84x/ZlkmlMLPckt13WRGcQKEJOvjQre8actlL2vKaTj
	JekXqJ
X-Received: by 2002:a05:6402:1e96:b0:6ba:2f05:2508 with SMTP id 4fb4d7f45d1cf-6ba37ec0a65mr29721432a12.39.1796050137692;
        Mon, 30 Nov 2026 06:48:57 -0800 (PST)
X-Received: by 2002:a05:600c:5303:b0:4a2:1a:a11d with SMTP id 5b1f17b1804b1-4bb88785d24mr661892355e9.0.1796050126950;
        Mon, 30 Nov 2026 06:48:46 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.146.153])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884ab091sm1280351045e9.11.2026.11.30.06.48.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:48:46 -0800 (PST)
Date: Mon, 30 Nov 2026 15:48:43 +0100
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
	linux-rt-devel@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH v12 27/43] sched/deadline: Replenish a throttled task
 boosted while asleep
Message-ID: <aw2MywDTn3-4OkuK@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1795771147.git.mathieu.desnoyers@efficios.com>
 <20a888f86e1cf2d286e5848b10e419c0a5e2a3af.1795771148.git.mathieu.desnoyers@efficios.com>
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
In-Reply-To: <20a888f86e1cf2d286e5848b10e419c0a5e2a3af.1795771148.git.mathieu.desnoyers@efficios.com>

Hello,

On 27/11/26 09:35, Mathieu Desnoyers wrote:

...

> The refill reads the parameters of the donor, from the timer. So this
> relies on two earlier patches. "sched/deadline: Do not replenish a boost
> from cleared parameters" keeps the refill from looping on cleared
> parameters. "rtmutex: Continue the chain walk when a waiter's deadline
> donor changes" keeps the donor pointer from going stale.

I think the second one should rather be "sched/deadline: Hold a
reference on the deadline donor of a boosted task" (23/43)?

What the refill from the timer needs is a donor pointer that points to
valid memory. The chain walk patch keeps the donor up to date in more
cases, but cannot guarantee that (its changelog leaves a stale donor as
a known limit and points to 23 for it). With the reference, a stale
donor is still readable, and if it left the class its cleared
parameters are handled by the first one. A stale but still valid donor
only makes the refill less accurate, as for a boosted task that is
queued today.

The other way around, without 23 this patch adds a reader of a donor
that can be gone, from the timer.

So maybe 23 and this one can go together, ahead of the rest of the
series? If it makes sense, could you please fix the changelog
accordingly?

With that,

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks,
Juri
