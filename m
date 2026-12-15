Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797293302;
	b=J5Ns7rOP8FjnNdZudcagkUuRMOJwIA6mLSQVoNrDPllOF+KpQrrvzq26yoOsqUE+AXtZ
	 sCKBqdhrsiQGsNJZVGAAZjX0UDfBb7RWvHFmaiwB9EoqJ1rvJZ/Ea2V16A8/ZFCrDw5Gh
	 uRSrXi5dGCwQ7UBeAgyJRsOuhUwa44yP7DMKj3xKwwe5KMPVF1T7i4Ges6gTV+PfWGZlR
	 GMVhr+3v2BVAe6EDjf7++2woyHodEZqsfhvXV8m3aedDaBoEemURXwKleIUtUtWsHIiau
	 mHs/O3b9npcSaWIikldqukNcB8M3QJOdHCMYGakl7CYstTLZBv7gqCoQ9wvlRvPptLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797293302;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=RXyUg8JkXCb9xwZ1P+OsnuETNFHAidrooVRWdwjh7eQ=;
	b=34nnrm1yK4y4DnVa6NMw9H4wDyFBR3d+ulXfluj464566pMa2lR4E2Qw8RszsLUAxiYP
	 5aVHSG2GjObC/PB9TZgnHC7GaBwKxzf20OJ2Shxix645jVRIT4NRNgX3LhWKUIaoMKPce
	 1eag1sBqgVBJpKq+68/90zW7dsGXo2hjrvHiy2qi5mOve6aHqaD+lnuNJuJmgwvIZKPcM
	 JEywk8FI+cWnNfHqZlqlXgefMpLl2RyRy7kDEs7MCxdjtorrloJXFMfhOEuq3NtYVZzAt
	 7anHRkLGV1kFpAcbIDqw1eN1FHrk/Z2myp01IfuGOK4p7/0ITmeWjiHqSHpUcHIADpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vkhvn4K9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CDEF606A31D;
	Tue, 15 Dec 2026 00:08:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vkhvn4K9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C7D01F00936;
	Tue, 15 Dec 2026 00:08:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797293301;
	bh=RXyUg8JkXCb9xwZ1P+OsnuETNFHAidrooVRWdwjh7eQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Vkhvn4K9E5nYqIw4ro7bvmgQ/IVjUGA7cP7OnVJPV25i0fwTZP/jp03yJedNjSFU0
	 GheMS6bWS/k5IaHRmUybs3i9SETBJxBfIxCw+lxqnaiBsfkrhSb3yyStiXO76I/zlS
	 uhbvxu246GUOuwL9QDxOllTKCtKPxVZgztPZHViSgnkr7LUTZHd+0p0nyUdCkhj75R
	 TMGKF5GrEUH+wpod/ertbyIYMaMiFea4qQbaVbComV6ji8G6hvSrloWOjiuDvS+gVp
	 A6HWO95IdFxgtoKtUG2eUmriS33nNIKrchxQXlJkANAJuWQhu2e44OLm6c5bKYF0rZ
	 rhYRanBlNJtDA==
Date: Tue, 15 Dec 2026 00:08:16 +0000
From: Conor Dooley <conor@kernel.org>
To: Prasanth <prasanth.padarthi10@gmail.com>
Cc: linux-remoteproc@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Shuah Khan <shuah@kernel.org>, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [RFC PATCH v1 3/6] dt-bindings: remoteproc: Add ASPEED AST2600
 SSP
Message-ID: <20261215-handclap-choking-96fa99fa0ca7@spud>
References: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
 <20261206182304.105150-4-prasanth.padarthi10@gmail.com>
 <20261207-tweed-excretion-df315bcd8634@spud>
 <CAMFFDGi3TQcu_hVQ14oGzUjPEU4JUwvaz25jfQLXvvHeT=_2zw@mail.gmail.com>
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
	protocol="application/pgp-signature"; boundary="jPCR+Rzp0b1P0apx"
Content-Disposition: inline
In-Reply-To: <CAMFFDGi3TQcu_hVQ14oGzUjPEU4JUwvaz25jfQLXvvHeT=_2zw@mail.gmail.com>

--jPCR+Rzp0b1P0apx
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 06:22:37PM +0530, Prasanth wrote:

>=20
> On Tue, Dec 8, 2026 at 12:27=E2=80=AFAM Conor Dooley <conor@kernel.org> w=
rote:
> >
> > On Sun, Dec 06, 2026 at 11:53:01PM +0530, Prasanth Kumar Padarthi wrote:
> > > Describe the SCU and reserved DDR resources required by the AST2600
> > > Secondary Service Processor. Keep the lab firmware layout and window
> > > size policy out of the binding.
> > >
> > > Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
> > > ---
> > >  .../remoteproc/aspeed,ast2600-ssp.yaml        | 35 +++++++++++++++++=
++
> > >  1 file changed, 35 insertions(+)
> > >  create mode 100644 Documentation/devicetree/bindings/remoteproc/aspe=
ed,ast2600-ssp.yaml
> > >
> > > diff --git a/Documentation/devicetree/bindings/remoteproc/aspeed,ast2=
600-ssp.yaml b/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-=
ssp.yaml
> > > new file mode 100644
> > > index 000000000000..abc9496f022e
> > > --- /dev/null
> > > +++ b/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp=
=2Eyaml
> > > @@ -0,0 +1,35 @@
> > > +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> > > +%YAML 1.2
> > > +---
> > > +$id: http://devicetree.org/schemas/remoteproc/aspeed,ast2600-ssp.yam=
l#
> > > +$schema: http://devicetree.org/meta-schemas/core.yaml#
> > > +
> > > +title: ASPEED AST2600 Secondary Service Processor
> > > +
> > > +maintainers:
> > > +  - Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
> > > +
> > > +description:
> > > +  The AST2600 Secondary Service Processor is a Cortex-M3 core. The
> > > +  system control unit controls the core and configures its DDR windo=
w.
> > > +
> > > +properties:
> > > +  compatible:
> > > +    const: aspeed,ast2600-ssp
> > > +
> > > +  aspeed,scu:
> > > +    $ref: /schemas/types.yaml#/definitions/phandle
> > > +    description: Phandle to the AST2600 system control unit.
> >
> > This is listed as required, but has no user? Something is off there.

> You're right. The RFC driver doesn't use aspeed,scu to control the
> SSP. I included it for the planned reset and DDR-window setup, which
> is still gated on confirming when outstanding SSP DDR transactions
> have completed or been canceled. I'll defer the required property
> until the driver uses it for that sequence.

Firstly, please don't top-post.

Secondly, this is fine to keep if there is a user and as required if it
is always present. It's actually preferred to be as complete as
possible.

That said, if this scu controls the SSP, does that mean linux also
should control the clocks etc of this device?

> >
> > > +
> > > +  memory-region:
> > > +    maxItems: 1
> > > +    description:
> > > +      Dedicated no-map DDR reservation for firmware and data. The DDR
> > > +      base must be aligned to 1 MiB.
> > > +
> > > +required:
> > > +  - compatible
> > > +  - aspeed,scu
> > > +  - memory-region
> > > +
> > > +additionalProperties: false
> > > --
> > > 2.47.3
> > >

--jPCR+Rzp0b1P0apx
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayCE8AAKCRB4tDGHoIJi
0uCIAP0SKLKa25isFE/BEw0sEkr/kOy2zW/lqEqNIgf6NUaQiAEAi8s3htuMcpja
NL82iIE9NpCPY8Egs5RU8dRJit4fzQw=
=/CXk
-----END PGP SIGNATURE-----

--jPCR+Rzp0b1P0apx--
