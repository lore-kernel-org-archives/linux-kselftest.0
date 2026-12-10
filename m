Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927394;
	b=2n+sqeYq60+vKdZbBynYGiHdjkMC5Ca6AefhPznl8bp+oyph0nHCXz70/zdly/2YnWE2
	 zXEdUxXYmctQJqtd5YR4ZmbjcHas25K3EDowPu9hPyCQl1wnFqBURlw3p71OCeTTUp7eD
	 w3B4kJB2U5DCr4aghnqhxEgiRP/lgC28SQDiBfm+4i+ZS4bUXkbHG0DB0SBbfptQE4vvJ
	 ehPNrYf6hh4JQrGzzsk8vp6fpxnZHmaAl8SSzNS1vhAIRL3NRU2WwI5xR/2Q2EBZdQ3d5
	 aSadSyqEgski+NuBSM8tHQabOtBZiMXUf+NTm+QHvNggTdhuKGkszvt0JkiVa4/2ICA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927394;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=kgMp61cg6lu0hVoopj8ESVCHXjpUpee2YFzee/LhNa0=;
	b=BmWECGy2ieUTa3vkQw5rQWcmRKEoBZGzVkzsCKNdu/hukqhlsf6PYZ5fBE1G2UoauM6w
	 nXk0L85tLqnBYDJo717+LYM85xrfnqUh1iLYIEtQpUOC88wD9WlEVt2BISo8blZPHZfiz
	 2LXt0N5V/wgk1Tc/0s59TgXR5rxE00d2Fa0ZfiZ5gV3OpbIeKr5g202/W6AMlcN8pGUXE
	 AYl1lWit/9GnEevvJqst8PDnx79KuxR5TvbOg4nq3yKawRGER0VQGil2qwqJG8jjvdU1U
	 mvxAmCMyJyiCDehH+dEqwwnRQx9XBsUrM0t5FSofmG0KdALA3FCgQq6ETDXEE+gNDYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=rtzTeYCz;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="s/S0fz5m";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2294B606A31D;
	Thu, 10 Dec 2026 18:29:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2294B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=rtzTeYCz;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=s/S0fz5m
Date: Thu, 10 Dec 2026 19:29:50 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796927392;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kgMp61cg6lu0hVoopj8ESVCHXjpUpee2YFzee/LhNa0=;
	b=rtzTeYCzKFqhnTkCwrC7+mh9CMp5ayjaf7gPKlSFJCEm2bmcrBl+Bl+Lhbh31lmnMZC2k9
	Ug0GItkZ+q2WIR8mWKBAIBjkfs7pmc5zLIm1PMp5NPSj4zAxk98l8xLSXzf0hSmbYzM8be
	brG6wN/UImyHvW5CdB02SpwUHl1TFdY7Lk42+R/d5Z4y1BdIrgGzGLHcitnKHQVgj7172O
	tPNJReDv53FEU4O4kdu4Y8brL+wf3Zi57x/LB4tjtRBin0D2Lb1o0jx9Un9AEQx68lHCam
	mSElJ+KHYHWwI7ZPmtLbipqakdN5YmilGoNsTYWoacherg+FpKfVQaNn/XvZ6A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796927392;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kgMp61cg6lu0hVoopj8ESVCHXjpUpee2YFzee/LhNa0=;
	b=s/S0fz5mzw8YqarExuxaChSgMvmumMeiir/aJ2CyrwH/hKWhMunzha06+8xjm6YDlXe7hl
	jw1Pl9aj+ZBPIFDg==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: peterz@infradead.org, tglx@kernel.org, mingo@redhat.com,
	will@kernel.org, boqun@kernel.org, longman@redhat.com,
	rostedt@goodmis.org, clrkwllms@kernel.org, dvhart@infradead.org,
	dave@stgolabs.net, andrealmeid@igalia.com, shuah@kernel.org,
	juri.lelli@redhat.com, linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v3 5/8] selftests/futex: Test priority inheritance on PI
 futexes
Message-ID: <20261210182950.2H4S6EtB@linutronix.de>
References: <20261209165638.570115-1-mathieu.desnoyers@efficios.com>
 <20261209165638.570115-6-mathieu.desnoyers@efficios.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261209165638.570115-6-mathieu.desnoyers@efficios.com>

On 2026-12-09 11:56:34 [-0500], Mathieu Desnoyers wrote:
=E2=80=A6
> --- /dev/null
> +++ b/tools/testing/selftests/futex/functional/futex_lock_pi_inherit.c
> @@ -0,0 +1,781 @@
=E2=80=A6

The nice thing is that you used the same "thread|task" names in your
description of the patch and in your test. So I added

> +static bool start_pi_thread(struct pi_thread *t)
static bool start_pi_thread(struct pi_thread *t, const char *name)
> +{
> +	uint64_t end =3D now_ns() + 2 * NSEC_PER_SEC;
> +	pthread_attr_t attr;
> +	char state =3D 0;
> +	int err;
> +
> +	/* max_lock_depth starts over a thousand threads: keep stacks small. */
> +	pthread_attr_init(&attr);
> +	pthread_attr_setstacksize(&attr, 64 * 1024);
> +	err =3D pthread_create(&t->thread, &attr, pi_thread_fn, t);
> +	pthread_attr_destroy(&attr);
> +	if (err) {
> +		t->thread =3D pthread_self();
> +		t->err =3D err;
> +		atomic_store(&t->done, 1);
> +		ksft_print_msg("pthread_create: %s\n", strerror(err));
> +		return false;
> +	}

	pthread_setname_np(t->thread, name);

> +	while (now_ns() < end) {
> +		if (atomic_load_explicit(&t->done, memory_order_acquire)) {
> +			ksft_print_msg("a thread failed before blocking: %s\n",
> +				       strerror(t->err ? t->err : t->ret));
> +			return false;
> +		}
> +		if (atomic_load_explicit(&t->blocking, memory_order_acquire) &&
> +		    task_stat(atomic_load(&t->tid), 3, &state) !=3D -1000 && state =3D=
=3D 'S')
> +			return true;
> +		usleep(1000);
> +	}
> +	ksft_print_msg("a thread did not block within 2s\n");
> +	return false;
> +}
> +
=E2=80=A6
> +/* A SCHED_FIFO 50 waiter boosts the owner until the waiter times out. */
> +TEST(boost_timeout)
> +{
> +	futex_t l =3D FUTEX_INITIALIZER;
> +	struct pi_thread o, w;
> +
> +	if (!can_fifo())
> +		SKIP(return, "SCHED_FIFO not permitted: %s", strerror(errno));
> +	release_word =3D 0;
> +	pi_thread_init(&o, &l, NULL, NULL, 0, 0);
> +	ASSERT_TRUE(start_pi_thread(&o));
   	ASSERT_TRUE(start_pi_thread(&o, "o"

> +	pi_thread_init(&w, NULL, NULL, &l, 50, NSEC_PER_SEC);
> +	ASSERT_TRUE(start_pi_thread(&w));
	ASSERT_TRUE(start_pi_thread(&w, "w"));

> +	EXPECT_EQ(wait_prio(o.tid, PRIO_FIFO(50)), PRIO_FIFO(50));
> +	EXPECT_EQ(join(&w), 0);
> +	EXPECT_EQ(w.ret, ETIMEDOUT);
> +	EXPECT_EQ(wait_prio(o.tid, PRIO_OTHER), PRIO_OTHER);
> +	release_all();
> +	EXPECT_EQ(join(&o), 0);
> +}

So that I better follow the threads while tracing them=E2=80=A6 This also
matched with my drawing :)

Sebastian
