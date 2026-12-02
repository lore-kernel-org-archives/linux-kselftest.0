Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225301;
	b=rmw9eKh+YzcW2k++j9lxMnB3aY73jO1qtTRFQ4lcvQ/pOg6q1fV18MHAtriAalgbkKze
	 ls7Qhm7b/wtOzhj9DpWM6Vx5Mlzz2HE8AtnEdeaIQcJ5d3na29iIx6qSUaHHMb/b/kIb9
	 wabp368E8x5IS5urngkQrZ7DYB7tHmilxdqgIqS1rjJal4veJU9vK6e6tQgUWQuEI+m3d
	 kd0vme7834dKUbu1lykb5/RQzpFwZEURH4iMsrHKxD38ABkN9yP5Tc+yW7D622VN3YBMk
	 vAenBgttiO1hPMzJzmo6y4owa4wk6UvV0CDQXXkG8oAFq2v8i6j3IXMnFnIkr3GMfbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225301;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=mr/3ru0MHbinj/14Af0sXfl+4pj1NBXuaboDO4ECDyk=;
	b=oD5os75O53eimohSi+W+5UXNhn3mJdP0f6jg7NQsrT4u+1o1UeUa1on06DMnv8TfJEXX
	 CAXEMEC4tWYf49YFdjdJrC8ghhsURbsZQt3SPvsXV/NoQlKY3hL2YtFQrBWAf3xMvZ0Jp
	 gqag9YU68w29g2ycy7DC75D79uaE/EYvXcn82sZ+fUhWloxiSjERe+yRJ7Ka5ge/1suYn
	 ou3bZfESg/fzWR2HdVW6PPYsXqm3nWrbpw2qBToSi5B2H5L1jvp2bJJc0uTVhWEOwreBw
	 nZFLcRGXau1q37vTF7b8jLaVGmcZLmpnl5ze6J+o+yXW6A+WJTGiWGJq0mq/OwKPZ/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FCh4Ze1V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C161606A31A;
	Wed,  2 Dec 2026 15:28:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FCh4Ze1V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E54871F00893;
	Wed,  2 Dec 2026 15:28:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796225300;
	bh=mr/3ru0MHbinj/14Af0sXfl+4pj1NBXuaboDO4ECDyk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FCh4Ze1V7xv7SLJuRW2lEgXl1oNvfSQ3ck3hHMnUGqhl4dAuiejpeDc0YqUesApz5
	 CGZFB5tBkprCnEt/JF9/W9MyMzVttPGZ/Dgj2Is1JgkP71fCPnU7kFwP+mgUpclc/E
	 v0SyIiZZwBcOCF6dLmkXSU6TWI/xj3R0E0IsXihImqjNqlA82SEDfbnhGl4VuJjDR0
	 tRv20Oaqc05bfcESvpge8hBs4iWslmUB7PSTn6rK7Fgl98i4XJOzS/De9AD4Mt6nAI
	 iVCVoqcAu09iCPMlMC9prSdFch1LJp+y8mm8m81Up56G9XUgMj+9LQzPsT4Nd1uBn2
	 d6dJk/SEtC64Q==
Date: Wed, 2 Dec 2026 15:28:16 +0000
From: Mark Brown <broonie@kernel.org>
To: Abdalla ElDoumani <aamsdoumani@gmail.com>
Cc: Will Deacon <will@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Shuah Khan <shuah@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org,
	Abdalla Eldoumani <abdalla.eldoumani@ucalgary.ca>
Subject: Re: [PATCH 2/2] kselftest/arm64: Check that PR_SVE_VL_INHERIT
 survives a second exec
Message-ID: <ad7f766f-c8d8-450c-a89e-79b934cc358e@sirena.org.uk>
References: <20261017182455.1884-1-aamsdoumani@gmail.com>
 <20261017182455.1884-3-aamsdoumani@gmail.com>
 <awnPKRtczyTiEcN0@willie-the-truck>
 <CAB8CcCh+kCbC=5mM6ueqObnDudAkXAw+dv3oG01MdnKUC1__5A@mail.gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="hsu7jL5m3dfMutbo"
Content-Disposition: inline
In-Reply-To: <CAB8CcCh+kCbC=5mM6ueqObnDudAkXAw+dv3oG01MdnKUC1__5A@mail.gmail.com>
X-Cookie: Everything you know is wrong!


--hsu7jL5m3dfMutbo
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 28, 2026 at 10:01:39AM -0600, Abdalla ElDoumani wrote:
> On Fri, Nov 27, 2026 at 06:42:49PM +0000, Will Deacon wrote:

> > Since this TODO list was authored by Mark (Brown), it would be good for
> > him to assess whether or not your patch implements what he had in mind.

> Mark, I took it to mean checking that the flag survives a second exec(),
> since one fork() and exec() is already tested. Happy to change it if you
> meant something else.

Especially at this point the behaviour should be whatever we currently
implement.  Even if it was unintentional it's been in shipping kernels
for long enough that it's ABI now.

> The early return in main() is there because the middle process is
> vec-syscfg run again through /proc/self/exe, and it can't print TAP
> output. I can move it into a small helper next to rdvl-sve and
> rdvl-sme in a v2 so main() is left alone. I'll wait for Mark first.

Using a helper like the other programs do would be much clearer and more=20
idiomatic.

--hsu7jL5m3dfMutbo
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsQOQ8ACgkQJNaLcl1U
h9ArvQf+M2c24v36Px5mY2/UOeUvL9VDzjsdnUwzasSC0ECEp99nqpgU154mcycf
tpfUQ7w3EyP1fi+SDQ7LcJgrHFYnJ+n4XObWjjVUn9z580DjhXcbCkKJ21lLLR3I
RYdHH4atz3ch/lzjkjmlJwCKboTmQUrFM41S1fj05btmXkxXfHLUJJZa8xJREnTB
4OENTsAwpGslYPF7sb8tuGxkpgRIR12X3/QhcG2UITiAegVywJOc+Qcg1+8uVODM
sRilFlTlLCsCu0Li0ibTLVOlIR+ORXmVEP7zpF647/RGE9SQJzsPKpXZX3UWpbkD
eRrjUl62xfT+UZ5TTXqUUAmxBAfWqQ==
=rWvd
-----END PGP SIGNATURE-----

--hsu7jL5m3dfMutbo--
