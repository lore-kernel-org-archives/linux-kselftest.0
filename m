Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377191;
	b=oU99jT68CaJAdmud88J55/y1QKLfkyfCAyueY5144L4w6oZTFYM2a0r3LvFYNprJeS0I
	 HPRtqAW/vToZUrVrd1/2VUgU6lKSpm/XD0yCRZtqO0W7k9uK4LiDMX0FdrWX782GU2HDU
	 uDhHfBYvnLMUhB9IfTB8QOf3OUmDMjthXxDHVn55ZR4oB+d9lDlQUYDLqebua1ne6JKuN
	 O4Ri7PVCO+jSw/hTI0uafzSlSbFx2dm1mElIe4Onz5yT7rraWY/oXBhWsa55x6wcCdTs7
	 NZHqjavV1Q6Fjwgv/FCXEj5R38mHB0WC+wmN6O/MayS+gDYL3njr+ONoN1UI93CFACg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377191;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=pJYBEfCrn1K6QLYYlaqAXwRC3BwpunE2JJaSDz6qPy4=;
	b=E5SnzGSNCKVMDISDQcMgWMMcgAA2xUbYyXrrA0SD1VSb4GufH7grk7Wv0VLa8IOLEuDf
	 Lg8Mi3rfgAMyrc5bMRApO6Y3vvDdyXI6eTmYSq7wx/3w/5j9AEblkkKQGNfKOoLP28hx0
	 n3pVXMdqYe7KePMTPxkJSjGxaTD4RTaMl+Q9neoS90SINwgR6kJSriqxnJam+sJcbOZYK
	 u12g6sShDLIhMRrJ7Cav+on+YkgvGwQtrLhc6v248Jvbzipc69gFjmjenaeyU/lVvbdOK
	 9UAhpn3ZeFJzqGIL3QtN9KwpEPlpZtUtwgjC5b/Fq8DpDGQD49fPtPE/5C45zTOuEgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HRLJv3kW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA981606A31D;
	Tue, 15 Dec 2026 23:26:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HRLJv3kW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98E6C1F00936;
	Tue, 15 Dec 2026 23:26:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797377190;
	bh=pJYBEfCrn1K6QLYYlaqAXwRC3BwpunE2JJaSDz6qPy4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HRLJv3kWGMZ7D395v3GqgR32+XfSYWMuhqaf9thpijDvbez9G8u+fj0GjuLASlpkb
	 mzYahvpDAZZlI/34ij28TiREpTPfJpAVmNphRAKRVn4mX+P1fZDR3EShp8vdMC75Ha
	 jGnyiZbd+cg1A/GC65wOeKChBVuSZPGU4A1dHMhU3Crk0ztz3ba++o65SPy1uHbLpZ
	 5PNtbOS5J5R3OLI/KidsdJX1IWM0rVFP24/Esc3UF838CYNOWz0rLnTuMqH98nW2nr
	 gDSROVe5RRqKFLKdoPo781rK73qvKqhTOoj6Kg1h5F+F7qrwhmSheAKQXXbIRtFTcV
	 48Sqo2roYXM0g==
Date: Tue, 15 Dec 2026 23:26:16 +0000
From: Mark Brown <broonie@kernel.org>
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: Will Deacon <will@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Shuah Khan <shuah@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	kernel-team@android.com, Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kselftest@vger.kernel.org, Fuad Tabba <tabba@google.com>
Subject: Re: [PATCH v2 00/11] kselftest/arm64: Add coverage of interactions
 with KVM to fp-stress
Message-ID: <5ac51c6f-9bde-453a-9858-60e85dfb1150@sirena.org.uk>
References: <20261105-arm64-fp-stress-kvm-v2-0-81a5172468f0@kernel.org>
 <179710104258.2795047.9674963313956268958.b4-ty@kernel.org>
 <6b0178c3-f455-4417-bf55-2a225c7c8788@sirena.org.uk>
 <20261215202100.1264462-1-fuad.tabba@linux.dev>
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
	protocol="application/pgp-signature"; boundary="vgljfRiV/EPgk8xq"
Content-Disposition: inline
In-Reply-To: <20261215202100.1264462-1-fuad.tabba@linux.dev>
X-Cookie: Slow day.  Practice crawling.


--vgljfRiV/EPgk8xq
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Tue, Dec 15, 2026 at 08:21:00PM +0000, Fuad Tabba wrote:
> On Mon, 14 Dec 2026 01:50:20 +0000, Mark Brown <broonie@kernel.org> wrote:
> > On Sun, Dec 13, 2026 at 01:22:37PM +0000, Will Deacon wrote:
> >
> > > I think kvm already has selftests with a harness for running guest code,

> > I did consider this, and did actually try that way a while back.  In
> > general my experience with selftests referencing code from other
> > selftest suites has been that it's a relatively frequent source of
> > breakage, the typical pattern is that the tree being referenced will

> I tried porting fp-stress-vmm to the KVM selftest library, with the
> magic of AI, to see what it would involve. I think the library is the
> better place for it, but it's not straightforward, as Mark noted. Other
> suites can't build against the library, since it doesn't have an
> equivalent of libcgroup.mk, so fp-stress would have to run a binary
> built under kvm/.

Yeah, that sounds about what I was seeing - it's not impossible but it's
a bunch of work, most of which is in the build system, and the result
has clunkiness that it's hard to get excited about unless you do even
more work.

There's a project here with kselftests providing libraries in general I
think, this should be easier than it is.  I do have a backlog of half
done kselftest build cleanup stuff I need to get round to, but that's
all for more basic issues.

> In this series, the duplication already isn't free. The IPA size is one
> place where the two differ (see my reply to patch 8). If other suites
> could build against the library, moving the VMM to it should be easy
> (famous last words).

Having done it it's definitely not free, my thinking was that the cost
was pretty much all up front, once it's there anything that breaks it
would most likely be an ABI break or extremely shiny new architecture
that's a lot more invasibe.  As a VMM it's pretty dumb so if there is a
generic enough library it should be able to fit, it was the getting to a
library in an ergonomic fashion bit.

> FWIW, I tested this series on QEMU (VHE, NV and pKVM hosts) and on an
> Apple M4 (pKVM).

Thanks!

--vgljfRiV/EPgk8xq
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmshzJgACgkQJNaLcl1U
h9BaCAf+MMwT7CMroTymYy6TTQvju/VTKn87q8UcLW0SeahP2hU1DQfugEgooEPU
Lk1DAjlA2wBPBBsL1v3Khb/UxNmzNZ44wk0m9yLwLXZqtKTfaMGZWDZp69NxyM6D
pTcheGInbSKi+MjSb0O5AxFWiTBtYSkQlZCos6rqqzXiaBk9l5h92+zc+cAn3dPa
c1s6veujd+RMwJMQD5BnoOycSqgu23DWbzc5cj7SQGSeHxeYcVa0pX4sBc0H4Wy+
6ewfmDdEHfslNO0grxegIDm39L0KZABnJgdSvBpCOA6Blaui6v7SzKqn0umlkjKg
eF9suVWL+/BI5ws8igHDhgKF2ustcQ==
=d9gt
-----END PGP SIGNATURE-----

--vgljfRiV/EPgk8xq--
