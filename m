Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606174;
	b=O/upr5d1tnMT306sXD/fOgYIC+fxtNFQiNZT99qpaYTOafsLuXvfvgKofG5dM5i3uDLR
	 /Y0w9jDSFx78XNRoz4DpJjcC9qN0E0TYYutKJAnL/+Qz/9htHKiXzwVNZXunF7Ed3sTRL
	 cklNjoPahJItbK1y14KnuHSL89ipQWnsFA9LshH0WKcikKEUMOZaTQAFqZ0ZFm+lRmEi5
	 M22a9zuEYmy7EH9h+lCtLND6ee4UeczujDP0WXBkvp3sFym2lAgS1jJwiRc/A8EFwJd7F
	 b1bafcqufEy7aJdRD0y+SZaw8pdNrG0fftSzejJOZPvP0OTLaYt9F1ZyS0ILJ2RrE8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606174;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=aaXhEwGRx8yoJ5Kbs52f8UZjfCIWNGZqdIRWYwytFKg=;
	b=ZZSBVdAV0AlZl/lOZkaF6b7D2k8aNJVw3/qy2YvDVskDnNzYDxxlB9gIuxK7t+qp6sER
	 Jo3r3If+ycNl6OqtmYAb6Oo0llOVKqOa1WL5kwItCxqgoDeMqSwf2QSI0J0xtZEHbH1Dy
	 RV8d1vaIMAJeogRwQOK4RAbxzQIlcuSwAbbzujRbtFKX3hCa80rxYwFHahP1JiVXNhoY1
	 SrCOCzjkuA21ct1LLEbR/bUMvZHaL9XBa5mOJ/qBMOSZqIY38vofYYXFWJaNrCpRSWhYj
	 zN/QsH6k/FQDRGlJtvBBZIgo+u+4CwnnCMfRm4anMtiB5+EON04f9LA1HRi4EfTyGoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="LewIR7/W";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=2GaBb6cQ;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7F28606A32E;
	Fri, 18 Dec 2026 15:02:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7F28606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=LewIR7/W;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=2GaBb6cQ
Date: Fri, 18 Dec 2026 16:02:49 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797606171;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=aaXhEwGRx8yoJ5Kbs52f8UZjfCIWNGZqdIRWYwytFKg=;
	b=LewIR7/W/09P2cUmB0H/yukfkGwYu0YSgVXiY7DT9Sl4pkOPHk7sFwP+hZE18i9V8+petK
	L+uMj7Ctoycgv21MYVwpdiWcQ8VKVKfh6ZuBVMG1ATnMHWVNLOkrOGW2o36J0UZ/c6+HaU
	CrBaEhEkMO4KIhRZ9Ro4VFKdXcml10e8aiV6w+3SA5I+8el8VU5Yo0ZqfQii37W6xM3J1y
	9zP7/rBNYTKmvr1JSXg8Is22DwpR0yr83jW5J41J2W0HfzD6SBJjxXSn4SZr9778/ZXY0G
	iwc3QGhCMn1PQamipz2vKZL74pNW+D6LBKtBDGO3lnJpFK07Yx+u1lXdTnSDTA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797606171;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=aaXhEwGRx8yoJ5Kbs52f8UZjfCIWNGZqdIRWYwytFKg=;
	b=2GaBb6cQ5f3FIB8/DwBQvuCA6N98Tpr6562nNNkwwLsOhdpZE0M5B+9WuoZm9bzDoDjGbe
	TsjZFeP4nMhR6kDQ==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: peterz@infradead.org, tglx@kernel.org, mingo@redhat.com,
	will@kernel.org, boqun@kernel.org, longman@redhat.com,
	rostedt@goodmis.org, clrkwllms@kernel.org, dvhart@infradead.org,
	dave@stgolabs.net, andrealmeid@igalia.com, shuah@kernel.org,
	juri.lelli@redhat.com, linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v4 1/8] locking/rtmutex: Stop spinning on the owner when
 the waiter is woken
Message-ID: <20261218150249.jBh7NvQt@linutronix.de>
References: <20261217184253.949709-1-mathieu.desnoyers@efficios.com>
 <20261217184253.949709-2-mathieu.desnoyers@efficios.com>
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
In-Reply-To: <20261217184253.949709-2-mathieu.desnoyers@efficios.com>

On 2026-12-17 13:42:44 [-0500], Mathieu Desnoyers wrote:
> --- a/kernel/locking/rtmutex.c
> +++ b/kernel/locking/rtmutex.c
> @@ -1510,6 +1511,11 @@ static bool rtmutex_spin_on_owner(struct rt_mutex_base *lock,
>  		 * the rcu_read_lock() ensures the memory stays valid.
>  		 */
>  		barrier();
> +		/* If became running, trylock again or abort (signal/
> +		 * timeout)
> +		 */

If you are going to repost it, you could think about making it a single
line or a proper multi line comment.

> +		if (check_wakeup && task_is_running(current))
> +			break;
>  		/*
>  		 * Stop spinning when:
>  		 *  - the lock owner has been scheduled out

Sebastian
