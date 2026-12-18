Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605664;
	b=UudsSccke2IZagl9Kinznebl8HbqzWN8D+xdnBpu7+WBrCtknUoPJqj7hjDFxAaEvydO
	 j54jCUwtXKCuwznjFlIpHNiRrLWMx9rasXvD7RrVuPGUJXXujNXTKrc2GK4TGGhFqKaF7
	 3DBNyBPLPGz/fVYwd++8vYKmQtZoriziUVJkfSIoucLCVrumTJy6I2gmNuuZztpDisc/H
	 1tVAZe3PXTQiC63arIE8Lfp+/kB2xvtYiAhuIAOnLKBLq0DZ51dbCwElf3TnAGCFEu0cS
	 1z6Ng5GhydpvgE1s6mfK2C3ia8T4tDQBsFjWJtwwDI6WU8yV5sJ/pqDsgHsmo3C/e6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605664;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=hSd57w6T/AuPyYrD96ogNnkgDGK6WZuvZgjKhUT9G4s=;
	b=c/EQRxsYzMevbk3vnxP1HyhkxacTuTF1Lc/J/IPkNU9fjBcmlwQUZ3xWMT+Q9Gile6qv
	 32CtVMDxXQa8hmbWKKDFl98eCL7JOzVfzy3e24L7TF9XvWHiGN67k8WKxnlM/JBpDsmsl
	 wI535hYFx0cAgRc5MT0ItIfzGk1zHqUAVgDYobRxYZNl+nuEtTnWA4QB/QdOISPA7U53+
	 13ezMF2BKqF3tpfuzYtw0oW0mpujxnE2t1AJxapG5rhsvIo9yY/0ehdJtiWz7O6phhdES
	 09a0O59yVaLpymUL6z9iYaUmjR//JvzgO0CPtOHv1MFa3OPJonTGcxhIXhb3b4+FaCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=MWjaBtj8;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=aovcJaa9;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59785606A32E;
	Fri, 18 Dec 2026 14:54:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59785606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=MWjaBtj8;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=aovcJaa9
Date: Fri, 18 Dec 2026 15:54:21 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797605662;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=hSd57w6T/AuPyYrD96ogNnkgDGK6WZuvZgjKhUT9G4s=;
	b=MWjaBtj86mmgLgQlyEkfTc4PO7xbAg/5ykw3pVV+4+dNvv6sWkGXhPiDpgLgjLDaNrxe7J
	5t4Grk34OP6ZnJXmHbEcblyiQDSMtBcAm8bQBuIl5BCmqa27oVpuwx5mVl5Ay61n88pEMf
	DXzEZmZ/bfE4YF6MK0Srxtdp3qIlCBngMkG5Zd+0w8LzHN/maFMv2yF6lbU+Asx+Q98LYM
	8MO1FaEQTZsJTFRi460OYSdf9VuC+dYRO6C9FyJ6lQE1N1fkc/o3eYQXVPj9tr8SVW+vyP
	3lJwWII/56rkki+iCzBfAUO6fcqYHmJqZSHMVh5qmELcuFlrgIhzDbzzIXcxOA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797605662;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=hSd57w6T/AuPyYrD96ogNnkgDGK6WZuvZgjKhUT9G4s=;
	b=aovcJaa9LlPbV6IvFFSSi3/tgBbNtIUKew5zizK5cBWNPJFDHsC8uxzhWzGBHc6iUfrPlR
	m+EnFE/DbmmuKBAA==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: peterz@infradead.org, tglx@kernel.org, mingo@redhat.com,
	will@kernel.org, boqun@kernel.org, longman@redhat.com,
	rostedt@goodmis.org, clrkwllms@kernel.org, dvhart@infradead.org,
	dave@stgolabs.net, andrealmeid@igalia.com, shuah@kernel.org,
	juri.lelli@redhat.com, linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v4 8/8] selftests/futex: Test a chain walk past a moved
 top waiter
Message-ID: <20261218145421.oHV5-o07@linutronix.de>
References: <20261217184253.949709-1-mathieu.desnoyers@efficios.com>
 <20261217184253.949709-9-mathieu.desnoyers@efficios.com>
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
In-Reply-To: <20261217184253.949709-9-mathieu.desnoyers@efficios.com>

On 2026-12-17 13:42:51 [-0500], Mathieu Desnoyers wrote:
> Add two cases to futex_lock_pi_inherit. In both, the top waiter of an
> owner changes to a waiter on another lock of that owner. Every owner up
> the chain must then run at the priority of that waiter. The comments
> above the cases give the scenarios.
> 
> - top_waiter_moves uses a chain of two owners. Another thread sets the
>   top waiter of the first owner to SCHED_OTHER.
> - top_waiter_moves_timeout uses a chain of three owners. The top waiter
>   of the first owner times out. The top waiter changes at the second
>   owner.
> 
> Both cases need "locking/rtmutex: Do not stop the chain walk at an owner
> whose top waiter changed". Without it, both cases fail with and without
> PREEMPT_RT. The last owner of the chain then stays at SCHED_FIFO 50.
> With it, both cases pass.
> 
> Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>

Sebastian
