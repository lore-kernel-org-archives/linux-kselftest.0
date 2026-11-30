Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048742;
	b=iJR+rm0NK6srFPX9RbbR0fGgTt/5iuY0HTg3kb9VaV88bGRFqG4mUV66TrW+9OPrVJhc
	 ANzi9K5ycNyGIE4L5V28/tUtRJb3irL3+p147EHz+ZF2Xb4Hk2eH/R4HoXiIKCylMSh0S
	 znRL9/lqPKk9cG7AxmM5g5+NKdJL9K5D7cB+/xDjJiXgL0puUvmMMAxyvmkRVmSchQ7Ip
	 1EUoaRg9DE/B1MVKb13k6xTHQPLKRIynYYZsne6/mFgHGcf2qT4rSP9TZ0Q155vSOQnRP
	 C5oGNqRcRX95lDgeIEBV0DvIsCtT7ju6DKvUTas4glWNv0rD8K2+zOuHL/kiQkr8ncg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048742;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KrZf9GRZmwp570DiRDKnN4DzQosDGKLC6zkZw7L+484=;
	b=y0b8gzOH51EqFBUAs6lE8Tvzhc5lcDZABEre9+LSM8ahipsXqkjTGDG5ZeQhdemdj8aw
	 JtvwDpEID/6l/teGgRJzSKcWz58Z4Qd9J3oI6ZbpPLHrzXModrXNYCt544khpKadEyVOF
	 jalDoRS+yQnKYnwIx5P56Hby/fsIZITGTwYxLsPB9feDxl/epwPLZJwoaGN4snr7nIdko
	 aCqfOZvAae5r9czmWqlW/Nm1wWR8oc64Fxns9QwjqDJ3a3HIJDQoZUYvRrvqGkR04Ks6n
	 kVwfu2FQXUd/pNIxRwGODvhCGfGsjjIuERB/LYn/QRIs6ON/rK2DvQgbreVdUxxk1mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=e3P2DTaH;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=S7KHEBEB;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C2A4606A320
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 14:25:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C2A4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=e3P2DTaH;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=S7KHEBEB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796048741;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=KrZf9GRZmwp570DiRDKnN4DzQosDGKLC6zkZw7L+484=;
	b=e3P2DTaHu5z93RwJasOJhHj5REgtqHrmCeSpogWFu7fAY6XoUtqeARG2kS0QnfO8Bnn06H
	qD7xEIY+lr+5vI/wonR7RiNop9ccDN4DVQ3lvrghDDx8pQbkktCyQ6O05tQDqlDdHeYWpT
	ss3SsyZHu7s/feGE1hcVium1aFkpd/k=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-38-7HxWvBaJOhydh93AyahiWA-1; Mon, 30 Nov 2026 14:25:39 +0000
X-MC-Unique: 7HxWvBaJOhydh93AyahiWA-1
X-Mimecast-MFC-AGG-ID: 7HxWvBaJOhydh93AyahiWA_1796048738
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4a0284121c6so31073375e9.3
        for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 06:25:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796048738; x=1796653538; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KrZf9GRZmwp570DiRDKnN4DzQosDGKLC6zkZw7L+484=;
        b=S7KHEBEB+BHb4Xo2ru49QO79JFGocgQCNiw3qVg1zRLXEBQyUNlmEAiPrn1Aq88w41
         JcFpbP5Rs3mI/fjj0mCt/Eg13AzCmmgD67EGnFlWO+ZgdswPh/Y6Dab1u0zWd+gFizmk
         N02ljdEBcuUkHH3NlwOCvCGanZAKkoNbwb3PMYQ1cK80W4dre+F+j3TNRqbebcp2Xq3l
         UB5uJ/Bm0zhd60Yxaf5rNWcZE1Gzii3kn+EYAzPJdZu8NE+V/NWLcHv9dcZFpNXOucPE
         TcnKlJsHzTunIg/ER6o+FvloaqMVNhaJw/xwPdxt0VChYzTaenbaju7SycN/2U+4LCTL
         uNPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796048738; x=1796653538;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KrZf9GRZmwp570DiRDKnN4DzQosDGKLC6zkZw7L+484=;
        b=YJekT/av6f8VmP0AVGkmwxyZUjh5HLkUKkrjn8uGn3XYfjTem0TymJISHbWW3IvTev
         O0pGoPieMa3QqUZMuOsiNSNvHjzBzSsOTvOWtmaTSCi12GZgylul9lmGelIgHty/5Ef7
         JFdoFn0+uzkWRziOIFvddE8C2mGd7oMhWUVv0XTl8hNYwSdRxXAJ4rCwkLEgkCpXpxnQ
         cb+LPX78FJH3jncTrbeAqPrbwMeMrwmTC3zRXtL89K07I1kbMybQYlV/Ojk/BpAwT3gD
         MHQtHZSVZbpUlxQT+BLcG+GtEqk1Vo52zyiad4H8f39O6nvjMhNjdd8NP9hLNGHs1DuQ
         Q2Og==
X-Forwarded-Encrypted: i=1; AL+hErHVKiCpcVj80CTQ++6DXZvrWLfO7lbODKUe0YDLVs/j9pQgzjl3L7KNt/TRAzTNeprmBLT725bCkb6XdjRk/ic=@vger.kernel.org
X-Gm-Message-State: APuU4Z+wm9du9i1xdiyvz7rQB7Cx7KR26400SKNXU2PvloRY1ijU9Sm+
	B+3HoJ0mTFFtFOXSbzGyhONQsJTv+QbHOh3tt0o7gELIsE5KRLoqu3XGxEh19Ay2+NqxfLW7cED
	oun/iDDuf2BWUMVNSEqyL0DjIrY29KnQT5WVKrsorzPTLDAEVjvmlBN1CeX2pMP7iwA1WJw==
X-Gm-Gg: AZFdTZeeo4v4v+Q5TQRDT9kgZYtUhuz/9Zyj+gjGcQK21mJUnqGLNb4dw1PFmQAP1BH
	7Ralj/oNFGYiIn74RL4JNYQzfe4f1/5Gm4Mlh26wf7lV2016LD2F9Ai3dx6M34XHs5oCJLkIn2P
	v8SgEs/0G2PwzeiNWWBUOBWLIrFMfWAza56T+v2uV4RqheXJAu7Y3EaVqDsG941lNrh/4p3aM2x
	rvxEyyULpqg249nsRu6NKnZJs8bsCPIMUYmmI4UZwbY5mzVajl00UknffvaOdvzFCFpbsgYwvZJ
	lMgrnOTuDlxKHGLzOt8q1GX1HxC+WysqdMV0xnohfdy7Q+k/h9b95JezlksBX+FW2pyTrER1+Bl
	Us9o03+IvUtD6X1Pd6uD7WwrGcbuYgWTbwYOE2WsjUg9G3IFDxZxgO2x2Me7+XmvvpIZJDtUJ+y
	iS1jcD
X-Received: by 2002:a05:600c:3547:b0:4a2:a6e:80f5 with SMTP id 5b1f17b1804b1-4bb888098bfmr685936675e9.11.1796048738070;
        Mon, 30 Nov 2026 06:25:38 -0800 (PST)
X-Received: by 2002:a05:600c:3547:b0:4a2:a6e:80f5 with SMTP id 5b1f17b1804b1-4bb888098bfmr685935685e9.11.1796048737478;
        Mon, 30 Nov 2026 06:25:37 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.146.153])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b39b6sm867667115e9.12.2026.11.30.06.25.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:25:36 -0800 (PST)
Date: Mon, 30 Nov 2026 15:25:34 +0100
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
Subject: Re: [PATCH v12 23/43] sched/deadline: Hold a reference on the
 deadline donor of a boosted task
Message-ID: <aw2HXlwi46s8dGIZ@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1795771147.git.mathieu.desnoyers@efficios.com>
 <fc9257df5e5f4a17ad017384f78ae7965f72baed.1795771148.git.mathieu.desnoyers@efficios.com>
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
In-Reply-To: <fc9257df5e5f4a17ad017384f78ae7965f72baed.1795771148.git.mathieu.desnoyers@efficios.com>

Hello,

On 27/11/26 09:35, Mathieu Desnoyers wrote:

...

> Fix this by holding a reference on the donor's task, for each task whose
> donor is another task. dl_set_donor() gives a task the donor of its top
> waiter. dl_clear_donor() ends the boost. Both move the reference. A
> late walk can still leave P on the parameters of an exited donor for a
> while. P now reads them from valid memory.

Thanks for implementing this. As far as I can see it covers all the
writers of pi_se, and it closes the use after free without needing the
two rtmutex patches before it.

...

> Cc: stable@vger.kernel.org # 6.16.x and older: 8671bad873eb: sched: Do not call __put_task_struct() on rt if pi_blocked_on is set
> Cc: stable@vger.kernel.org

Nit: the second line looks redundant. Also, tryget_task_struct() is only
there since v6.12, so older trees need something else on top of
8671bad873eb.

...

> +static inline void dl_set_donor(struct sched_dl_entity *dl_se,
> +				struct task_struct *pi_task)
> +{
> +	struct sched_dl_entity *pi_se;
> +
> +	for (;;) {
> +		pi_se = READ_ONCE(pi_task->dl.pi_se);
> +		if (pi_se == dl_se->pi_se)
> +			return;
> +		if (pi_se == dl_se ||
> +		    tryget_task_struct(container_of(pi_se, struct task_struct, dl)))
> +			break;
> +		/* Pairs with the ordering of refcount_dec_and_test(). */
> +		smp_rmb();
> +	}
> +	dl_replace_donor(dl_se, pi_se);
> +}

I convinced myself that this terminates: tryget can only fail once the
last reference on the donor is gone, which means the waiter dropped its
own. The waiter does that only in dl_replace_donor(), after storing the
new donor in its pi_se, so the re-read after the smp_rmb() finds a
newer pointer. And the rq lock keeps the old task_struct from being
freed meanwhile.

Still, this is an open-ended loop with the rq lock and the pi_lock held
and interrupts disabled, and it ends only as long as every writer of
pi_se that points it at another task holds a reference on that task. We
have a few of them already and later patches rework this code. If one of
them ever gets it wrong we spin here forever, with nothing telling us
why.

Would it make sense to give up after a few tries, warn, and fall back to
the top waiter itself? It is blocked, so it cannot go away, and a waiter
with no parameters of its own is what "sched/deadline: Do not replenish
a boost from cleared parameters" already handles. The boost is then less
accurate in a case that should never happen, which looks better to me
than a silent lockup. Giving up also puts a hard limit on the time spent
here with interrupts off.

One more thing. Since this fixes a use after free and seems to stand on
its own, can we move it ahead of the rest of the series?

Thanks,
Juri
