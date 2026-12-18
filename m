Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605241;
	b=yGzIX/L01MTSM0zWrLh2m3hQPufC2r/7D7gZX3ncsF8IJCQs33XA0Wpi9QKxoDpD7uMd
	 gDtYXaEgRqzfV6vuNDX7uppntCUDROjA8q6dJ0ibSKtMIIG7UdSCyob/gTL/fyTh/bQqh
	 Ys/W3adlYEqzkI+cgJyh2lqxNShN/rTsRoPFDSv4ZUJ8ksdkGRcZUCFUucq32iSOafXPL
	 DK5DxGsSTHqns7Yy+uOn90HPwRNKvQ64+5FRKaVXWfE2teq3DvRxTH1DI3EkpYlkdi1WL
	 GaOFUiNyGuJZ0SDsdnMukE6O+6eaMAGVHdyvUjGX5TC/hU9ShEdZOzaWPicuPB+IpSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605241;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Qi6sWrsPAKA8e658VPxcjiVZoVfN7HPyxq00NLBM6jU=;
	b=hzlHQ9J34ye6oI2n1gOuWPo46D1cYB789xhEVxv/CZM4C1wgwXJzogaV8D4Fu4RbUgWs
	 rrnrQRiva5Q6uxW7C3yfy8l72JNZZKwQVS9pHWB+bzz3X6XuARcK28R6wKWp+VVUMu5/u
	 gQpJgaF/xIouLobWXgluayImxWak+PlOD9QwA3YewiQe4UdRanjVRdpFLUf0+mBQmofeO
	 kBAuKedGvxpRO8zRrB+RX2QG5xerLp/TUlwYCLmyPKdOFZd/4i49ziFUvhe0uyJD4rmsX
	 pyifxhCCiGYRvCuA1Zo7FxHybitK1AMCHCqH1D9rNa/jQLj/mxnyR/uDq8esOXqYBkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=1uYDmmYR;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Zp26X+wo;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BEC3606A32E;
	Fri, 18 Dec 2026 14:47:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BEC3606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=1uYDmmYR;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Zp26X+wo
Date: Fri, 18 Dec 2026 15:47:17 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797605239;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Qi6sWrsPAKA8e658VPxcjiVZoVfN7HPyxq00NLBM6jU=;
	b=1uYDmmYR0/cS6IYnSgrjN3HKNRA7NCoh90lIqXuEqewZ1hSqZAPWuH+gS5sMPrb3gvmvAe
	89BTihaYsUhuswYEEhjMzz0Ec5fAgmcyeotQsXm8qtR+V1/KtfGJGbB0O77IWrxSGk+Upj
	mXis79IW1PWe+HWrC4Lrl4N8XfvbG/OXPJ9RWpqeETsyTEH9K0746kWb0Im9hyOGESRZxF
	yoOlPuaUUR2t75kvhoSehtFpBtXyAlCXipe1Z5qw+rtbsRroKpIrQ+8aSohhcQWYjI+4WA
	opegy253IUBU3PPa3AaUqUUbFRn1o3iHkMNjZSYMjmv5bg68kAsAEO6Cu3JAsw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797605239;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Qi6sWrsPAKA8e658VPxcjiVZoVfN7HPyxq00NLBM6jU=;
	b=Zp26X+woxPo0PwM4WoIWSrl1Mi68gHUl8YUEil1WBejJIlFJsFh1aKMd6pLMItBLvILOn1
	L+SbRoxPepK55VBw==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: peterz@infradead.org, tglx@kernel.org, mingo@redhat.com,
	will@kernel.org, boqun@kernel.org, longman@redhat.com,
	rostedt@goodmis.org, clrkwllms@kernel.org, dvhart@infradead.org,
	dave@stgolabs.net, andrealmeid@igalia.com, shuah@kernel.org,
	juri.lelli@redhat.com, linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v4 4/8] locking/rtmutex: Do not stop the chain walk at an
 owner whose top waiter changed
Message-ID: <20261218144717.oMZWFkew@linutronix.de>
References: <20261217184253.949709-1-mathieu.desnoyers@efficios.com>
 <20261217184253.949709-5-mathieu.desnoyers@efficios.com>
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
In-Reply-To: <20261217184253.949709-5-mathieu.desnoyers@efficios.com>

On 2026-12-17 13:42:47 [-0500], Mathieu Desnoyers wrote:
> rt_mutex_adjust_prio_chain() stops the walk at an owner when the top
> waiter of the previous lock is not the owner's top pi waiter. The check
> assumes that the owner's priority does not depend on this waiter. But
=E2=80=A6
>=20
> Fixes: 23f78d4a03c5 ("[PATCH] pi-futex: rt mutex core")
> Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
> Cc: stable@vger.kernel.org

Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>

I've been looking into preserving that optimisation if possible but then
it does not seem to be worth it. It "sad" to have the whole walk but it
is only a problem for the execution of the whole function (as in the
whole call chain that invokes rt_mutex_adjust_prio_chain() as part of
its duty). This might get a bit delayed. The chain-walk itself is
preemptible between locks. As per a bit of measurement, I managed to get
10us delays which originated mainly from from spinning on the lock.
So=E2=80=A6

Sebastian
