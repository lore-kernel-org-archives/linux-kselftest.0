Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432864;
	b=k5EUBUwZ/vs0JShcP3VdY11WN4xZGZwO9tz00gGH1GKjM1Hi/TlyjyW7M360JEC1d83l
	 dW0IfDQ03nB76LvyLZHpJBIennas3FOOOsZi5hPpJ42+6VR4rnR+GDF1XALxN19ChTWR+
	 tpUA5SCFbem9F3blhKWk0h6pyRADeH1rIeMjl/aSq0SXIgeYSM1WvYsA18444NKu+qPM4
	 +IOQ3qh59KDcF2346uthoaqpeeSdCytV+XOejrE8rczjMtGddDSWFuPAKsx+lFtt8ftNI
	 XOXSecng9m3eqA7QZOdyEsBks3pCFEHWpnOs56+4efmZp3bie49eD9Rss16/6Xu2h5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432864;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=EsZdnLuphLoZizd88f1yZbHaghrpHoQMbEFKaUxo96s=;
	b=2jG6+PO0f/wdJTSYbMFcT/uWIe0daPcDcq04V2LWCmeT9gNqktl3iYZzEv3UiBLyu5T1
	 ahlNI6GJgqF+PQJognnF+HALusK+LdsR+3+KLW5+SViYu1NkL3PR7fXviIbjTCDjitQy0
	 BjixMjI8pBtKV6Gv61JwMR1G4RRqHQLtuNTaM60WdciJtdSiarS1PeqdOwt71BV9y3Ltj
	 yN2RVqr40w+/+ztys1J3c9U/V0f32HVYvUgNzYCWEjremPvQJMqEs7TSAmUQWLcOkWvbR
	 IprROgs7wvE8CqvOtiVXIjoyUVqWbbtPOftGqRqV7wX6I0HLeJK2YfcRfVUwKzu1zXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Y+f27v5h;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=b9MaIY93;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C5D2606A327
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 14:54:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C5D2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Y+f27v5h;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=b9MaIY93
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797432862;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=EsZdnLuphLoZizd88f1yZbHaghrpHoQMbEFKaUxo96s=;
	b=Y+f27v5hfPen7DFkrs/6mCH8oioMOOalyRKWRFZXQiR2itJGvxPlQmVrK/Horq/O24jgzK
	FJnj8K6OCU0filBGS9cyRNXr0oY3czHXRTDSfXgfkLvFHVtzReXAcaVzo7jY0Vz3CmUY6W
	QPyr5/68BbjlFC/Q8SVFU5GOroXwyxY=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-70-W0-jfvNdNdqhbnGLGNar8Q-1; Wed, 16 Dec 2026 14:54:20 +0000
X-MC-Unique: W0-jfvNdNdqhbnGLGNar8Q-1
X-Mimecast-MFC-AGG-ID: W0-jfvNdNdqhbnGLGNar8Q_1797432859
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bc3a3f2161so15201805e9.3
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 06:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797432859; x=1798037659; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EsZdnLuphLoZizd88f1yZbHaghrpHoQMbEFKaUxo96s=;
        b=b9MaIY93hUMDwUORz4ujO+fGLkuSoZTkII4aILOdRo7O0PL+k3fERJ6I6cbCvq6xSF
         ePtkDSjcHmP1BDHSYG6Cj/T80dBHGT56WjYLdKj78bx+yEV0ibq5WoD6jIJxsPsNtd6l
         ACmOnIev/bTAKYmhraB1gOUaRFutiqviXFhMAXr8HAqpcmVm73lpdCohtqRgn0CqWqoD
         a7btCySwfLyQ9jpKvq2BVJ5TWU7pOj6TT+pQ2/ru76uTGSDnMi+gCJvQchxzC+EDxS/a
         IVVPfs8ttTVclzZSL/8h9OY3EEiIN3/rEyS09SMsBhsqKoq9RF2seqF0BzPjCPu8Qdc8
         bWug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432859; x=1798037659;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EsZdnLuphLoZizd88f1yZbHaghrpHoQMbEFKaUxo96s=;
        b=fSKcMJ3+CDrV3rG9z8AUsm6RJs8dVwfyvVfqmZ8q2dYXYjC3G3Ja8xw2rL5eUPRvt6
         /aWavlgNQ7ErnB7yyOT+fP73Q8Ad/htm6ufGTPU0Cxw/GhvYJRDmM38Fq1sGFFIe00Ug
         FEbPpjSG7kdrNct5/lXF3J6UNzKqPs9IB+8rBEUYI1CZR4J1Oz4Kyubh6NjWK6j+ScvJ
         kbWchoK/zSYOUhzGys2ScCZlKbzeJP0KiSpCxb/CNhrWkvDq0fTSB2Iw+PBlC0xHRPeh
         uHCHNnZz7ql2qEK5jVFqBel/XpBtP5NqXL+vrrTgTqBG0hWTX7vp6/OFb6Bv397QActH
         Cklg==
X-Forwarded-Encrypted: i=1; AL+hErEIJUj1+k5s2VTGhbSKXVmK8L/JSmX7JZamfChq1nD6VyNPEestijlffRNLDPxxuQsEv95iKnuHu/xQi6b+jz0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYefDiYhaidYGkl5K7+ni/P3Q3girElgP9rMyIwfxbZ28U6P1a
	1n/KIWU+0sEDoKhTkGB8EZCAA8dhDFgqw6draf8MtN2jvUfsXrElS5uX67WxDC1zi8KwqC0CD/r
	ePfJjP3to4Cryen/5ZFYafUzpcGuUJdhHmBbZPfbtrWDiqfrOvQ/60HwJmeTw0AExTgzWhg==
X-Gm-Gg: AZFdTZdFJuGijMs3Nj7XFN7CcI4rBMJhwcWBYGuNKVw/8Iet6o2r+F7zxXcL+jyeAr1
	YJrwM+vZLEp97xHtivM3uOnox9ulcmGGthVve7TsfqH5f34jQsnEJNZj3K73sf9zGWyCBG7EnuC
	ZkH7LU53Tk3vr78frQ+2exdc1F9JoGJaawBoMtqIr1GjCB+zbL9Zrnm5ivE7oSM3FsMb4rVtnaZ
	8UMgex16iNEeUZzXjQ3Mv1O1ms2UHkmpSw7a91vWyrdJ6OWLtmhVY66th7sR+E7gPIRxJIJDehj
	d5OEQ+ZxxhFUTUG1vSptJv2SKT1JQSO9CQACcnjHjLALb6ZEwQHFvHCrxso5ZsunI3T+gDiCFaz
	p0noYOCdtXpHMFkFMlxuanwoZRoQ2lNmD8aWgJ4NIL9McVe5qK91vJ2u6u5QYf005HMsuaOK46T
	GG9i9/0n7ywrNV9g==
X-Received: by 2002:a05:600c:4e12:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bd92d2f8c9mr51793075e9.19.1797432859488;
        Wed, 16 Dec 2026 06:54:19 -0800 (PST)
X-Received: by 2002:a05:600c:4e12:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bd92d2f8c9mr51792575e9.19.1797432859122;
        Wed, 16 Dec 2026 06:54:19 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm46855155e9.4.2026.12.16.06.54.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:54:18 -0800 (PST)
Date: Wed, 16 Dec 2026 15:54:15 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: peterz@infradead.org, mingo@redhat.com, vincent.guittot@linaro.org,
	tglx@kernel.org, anna-maria@linutronix.de, frederic@kernel.org,
	will@kernel.org, boqun@kernel.org, dietmar.eggemann@arm.com,
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
	vschneid@redhat.com, kprateek.nayak@amd.com,
	luca.abeni@santannapisa.it, tommaso.cucinotta@gmail.com,
	mathieu.poirier@linaro.org, longman@redhat.com,
	ridong.chen@linux.dev, tj@kernel.org, hannes@cmpxchg.org,
	mkoutny@suse.com, shuah@kernel.org, bigeasy@linutronix.de,
	clrkwllms@kernel.org, parri.andrea@gmail.com,
	m.szyprowski@samsung.com, kayracizmeci@gmail.com,
	weihengqiuu@gmail.com, linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-rt-devel@lists.linux.dev, oleg@redhat.com, brauner@kernel.org
Subject: Re: [PATCH v16 42/58] sched/deadline: Cap the runtime left of a
 constrained task at dl_runtime
Message-ID: <ayKmF53pbRGu0KB5@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <0ed7eadc19909700a43dc1a823bd902cfb195532.1797258820.git.mathieu.desnoyers@efficios.com>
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
In-Reply-To: <0ed7eadc19909700a43dc1a823bd902cfb195532.1797258820.git.mathieu.desnoyers@efficios.com>

Hello,

On 14/12/26 09:44, Mathieu Desnoyers wrote:

...

> +	/*
> +	 * The checks below let a constrained task keep up to its density
> +	 * times the time left to its deadline. After a change to a shorter
> +	 * dl_deadline, the deadline can be more than dl_deadline ahead, and
> +	 * that allows more than dl_runtime. So cap the runtime at dl_runtime
> +	 * first. An implicit task is checked against its bandwidth, which
> +	 * keeps it within its reservation for any deadline. A boosted task
> +	 * runs on the parameters of its donor.
> +	 */
> +	if (!dl_is_implicit(dl_se) && !is_dl_boosted(dl_se) &&
> +	    dl_se->runtime > (s64)dl_se->dl_runtime)
> +		dl_se->runtime = dl_se->dl_runtime;
> +

Looks good. Outside a change of parameters the runtime never exceeds
dl_runtime, so this is a no-op there.

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks,
Juri
