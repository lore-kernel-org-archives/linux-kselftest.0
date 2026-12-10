Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934938;
	b=3+icV7P2vfxBBGzMlbIA+Kx1BAXWIaX2kH7xPhT3ddVewwnllZ4cXEwxli/UxoHOqQc2
	 LQFy8A0GzRDTsxOMCK3jyeaJo/YLEHkpnIL+CEjiWnfQ6dlAetqEgBCByQFDeTR0lEx+A
	 2ZKAsa+Hshkq6ftMQQc/Eoi6m4ownLcouNIfYmcClrv3R+ErSfZK81qX+uaYHMqj16GkD
	 tLGrQnALB1+l/iLJ0wgMOzBMHsk1mvBJHHq+F8L6DST7pW45J+U5UgwOrW3B9G3SA74mN
	 RWfFWcLBRAoq0n0kdX9aGfszV3gLdrpExyE13E7AiEFGgJHnweqkHnq85VJTiBoVpTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934938;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=jjQbhUoGyEhxbT0g1bk5zJavR/4wiyIBJqiq5uBTKQI=;
	b=A7xf9Hl26mfngYEvMty/V3DtKlEv0LrF++EIlnwg6LzL7FGSQygq16ZPOsQdFcjoIUpT
	 S+N+pfnpwa938SLZQISMjyMMEApl0CNtTaGNoFpVmQCT5d4Z29okKXUy4HwGDYewbdQTU
	 sdylOo02FnRG592p76i56tI9n56hGZdVdM5buWTkZEPHxMJSSIRN5ShKGoowWJjjeFk6a
	 9cS/FZlz6SljmAfTgzNdgch5SrkK+d1ojnyJn8zkFFyZJOb36p5s/AYyAoZtmIdrIjite
	 dEtCriBcxOvCflKfhv565leW6/++5m8McudwgBbFvQWMzAc2TyQWR9tUfQV8jpPyayw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LkQqlKNk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28255606A31A;
	Thu, 10 Dec 2026 20:35:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LkQqlKNk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 093321F0092B;
	Thu, 10 Dec 2026 20:35:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796934937;
	bh=jjQbhUoGyEhxbT0g1bk5zJavR/4wiyIBJqiq5uBTKQI=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=LkQqlKNkBQRBH7g7G9imLW7PogEe3AdyCSTMydC2Upz07Rkci+QWKwCdJblHb7tub
	 YccnM9IMSqZoR4HiBPoKJsqn59cEqPAq91yehnTlgRQvxEx+NhYK2ARlyw6aCctzHS
	 Mu0nl1dibBe2Uu/Gl2YU1gZpK4P9YgL2Jt3zCiX/h/k+F5Z92CtTY+Zo/PoLL7xS5h
	 99ACInRzp3btQVFt92ayk/zR2pVkCfyWqLeVn31esgb5T8GA5WTz5vqn0OIkvWTWkj
	 3eKAtvJCWR77mDh8ZKYaKUJDFf6J6jhELj1eo0V/cO3z0TXEvUy6GyGWrr+4xjMlwG
	 XbS6aAKo6OKGg==
From: Thomas Gleixner <tglx@kernel.org>
To: Vadim Fedorenko <vadim.fedorenko@linux.dev>, Zxyan Zhu
 <zxyan0222@gmail.com>, Richard Cochran <richardcochran@gmail.com>, John
 Stultz <jstultz@google.com>, Jonathan Corbet <corbet@lwn.net>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Maxime Chevallier
 <maxime.chevallier@bootlin.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, Shuah Khan
 <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, Stephen
 Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>, Maxime
 Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue
 <alexandre.torgue@foss.st.com>, Russell King <rmk+kernel@armlinux.org.uk>,
 Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>, Huacai Chen
 <chenhuacai@kernel.org>
Subject: Re: [RFC net-next 0/3] ptp: zero-syscall PHC time read via
 shared-memory mmap
In-Reply-To: <3db9f205-0036-4904-8607-ef42dbeab75b@linux.dev>
References: <20261210123421.2340826-1-zxyan0222@gmail.com>
 <3db9f205-0036-4904-8607-ef42dbeab75b@linux.dev>
Date: Thu, 10 Dec 2026 21:35:34 +0100
Message-ID: <87jylgho15.ffs@fw13>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Thu, Dec 10 2026 at 12:59, Vadim Fedorenko wrote:

> On 10/12/2026 12:34, Zxyan Zhu wrote:
>> Reading a physical PTP hardware clock (PHC) today needs a system call:
>> the PTP_SYS_OFFSET_PRECISE ioctl.  For code that timestamps every
>> packet, that syscall dominates the cost; on an arm64 board we measure
>> ~576 ns per read, ~1.68M reads/s.
>> 
>> This series adds a generic PTP-core facility that publishes the PHC
>> time on a read-only shared page.  A process maps /dev/ptp_mmapN once
>> and reads the time with no system call, interpolating the last
>> kernel-refreshed counter/time pair via the system counter (cntvct_el0
>> on arm64, TSC on x86) under the same seqlock scheme the in-kernel
>> vmclock device already uses for virtual clocks.  Measured ~21 ns per
>> read, ~47.5M reads/s, i.e. ~27x lower latency.
> Why do we have to put this ABI into kernel? Why user-space application
> cannot run a thread reading the PTP_SYS_OFFSET_PRECISE ioctl data every
> ~10ms and full fill the same structure for other threads?
>
> system_device_crosststamp structure already has sys_monoraw field which
> is backed by TSC or cntvct_el0 counters, and can be used to extrapolate
> PHC value. We have to have strong reason to have another ABI exposed
> from kernel.

Amen to that.

Also the ioctl provides access to the advanced functions, which snapshot
the system clock (TSC...) simultaneous with the PCH clock in hardware.
So this adhoc ABI is just providing the lowest common denominator of
access.

All of this can be solved in user space.
