Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607234;
	b=bv/QxQj7oAmOXdGY8LdZmV5u8dctSRL3/fLjmXXnEv8WAWEpes0HR417qKjau+wyxMmA
	 5QYkA8VZLjoiPQM9Zd03M3zA/mIjevl/YhmOhkM2eGnsK26JlZXUcG9ak+zgPkft52O2E
	 qochy4a0aTrAJa1H4+SxdxVPjizSGTzr3a/CXzEZeCRR8Gx9fIyyghslxJo4cNwqaLtqB
	 sqD14nC0OaKuIRQIl5Qd1f/C0vXap90avoQvbIayEDgh6IEPHckxVZ+0rBWPRYgSXHMGy
	 YXadEtzlE5CyApaQqoXl9E7O5PVfE95X964NeFgHwEs0wg3KU9F9ns9sDBKfuA7QbrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607234;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=nG0cSN1DDYRoXUi/bPhEaLJTzDsmRjz9FY9SPBB6kG8=;
	b=Dkpfwlw8oHJkd0CrS4U1AJ6G5+4MgAFDF4y31aKr9RqkqOujgCMuCVnHUWJzCJEkYRVU
	 HON3iNpkmzMaAu0RIegvYJM0GkyL82+hDLt6QxEHoxqMgVxjXS5a4+wNjgmw5ZTSgXML+
	 OwZqRTDCYDOf6wEQRmFa+y/ugeXA34QYIR9PyTX5XPxqvgtXEC8vkiVzKnrfhMOn1/LQA
	 mMEiTRVvjD8K6R61LiqTgaUqRoZU+sZJSkivq35CyhdLduTsaol77Bm8EI3xis3w31Ddc
	 yCZpTupIkSkRBphdJeWnqsyAFP0goJDNcbZSG2bBRVKgI5o9Pg4Qo1tHNLYMyN+UO2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=gQmMR4V6;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=kIjML9Dp;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 897E3606A697;
	Fri, 18 Dec 2026 15:20:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 897E3606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=gQmMR4V6;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=kIjML9Dp
Date: Fri, 18 Dec 2026 16:20:28 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797607230;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nG0cSN1DDYRoXUi/bPhEaLJTzDsmRjz9FY9SPBB6kG8=;
	b=gQmMR4V6Z5IxoHMMArqGnOXnItYRUDKH4pu4Ajm+H/X+TNytJwFtiO/w4oottJ2mVw/Yjl
	tMaSXGdOZr4RSFsKpKEcw0adyjuaIqEN95KovzEJG8AMW+yNijJtxbvJDVYlPGxcxsV/yB
	7stAYEVLH66y8KCMNT1dTk4n1gvHSu0mYSaRkDWQT2bmyZmZuHxCrTd1sC5thusYAUOEWI
	BCCkPnL1a4rR2KtH2WKdQTZ0e4e/LSa1qF0rGh2OKYLNfYjOETAS2LHy95h/HrRV8j4VMh
	LTPnE0mUuv3pjKIDHbPHVy2mBAuCn8LVIlxQUhSgV8+WAzaSzefrTPwkf8efMg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797607230;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nG0cSN1DDYRoXUi/bPhEaLJTzDsmRjz9FY9SPBB6kG8=;
	b=kIjML9DpvuUqXUQyR2wvyHyXjfpFAqzgj60dmb1NCQFma1EBTvk+fSgonfh4tVhM2CiBDF
	JXw/dS+TlZCrRlAw==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: peterz@infradead.org, tglx@kernel.org, mingo@redhat.com,
	will@kernel.org, boqun@kernel.org, longman@redhat.com,
	rostedt@goodmis.org, clrkwllms@kernel.org, dvhart@infradead.org,
	dave@stgolabs.net, andrealmeid@igalia.com, shuah@kernel.org,
	juri.lelli@redhat.com, linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v4 5/8] selftests/futex: Test priority inheritance on PI
 futexes
Message-ID: <20261218152028.Jp2ziiWo@linutronix.de>
References: <20261217184253.949709-1-mathieu.desnoyers@efficios.com>
 <20261217184253.949709-6-mathieu.desnoyers@efficios.com>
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
In-Reply-To: <20261217184253.949709-6-mathieu.desnoyers@efficios.com>

On 2026-12-17 13:42:48 [-0500], Mathieu Desnoyers wrote:
> --- /dev/null
> +++ b/tools/testing/selftests/futex/functional/futex_lock_pi_inherit.c
> @@ -0,0 +1,859 @@
=E2=80=A6
> +/* Return false if the kernel has no PI futexes (CONFIG_FUTEX_PI=3Dn). */
> +static bool pi_supported(void)
> +{
> +	futex_t f =3D FUTEX_INITIALIZER;
> +
> +	if (futex_lock_pi(&f, NULL, 0, FUTEX_PRIVATE_FLAG))
> +		return errno !=3D ENOSYS;

I'm always going to remove CONFIG_FUTEX_PI restriction then forget
about it and then remember it shortly before the merge window and do
nothing=E2=80=A6
I don't think you get a kernel without FUTEX_PI these days. It _was_
possible in the past due to lack of cmpxchg() but this is no longer the
case.
You can disable SYS_FUTEX (with EXPERT) entirely but then not only
FUTEX_PI is missing but all of FUTEX. I don't see how you can disable
RT_MUTEX only which would disable on FUTEX_PI.

> +	futex_unlock_pi(&f, FUTEX_PRIVATE_FLAG);
> +	return true;
> +}

Sebastian
