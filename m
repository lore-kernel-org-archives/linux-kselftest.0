Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669829;
	b=px6NY4oN5quAfyw12GezOhHKBrveHs9ywVEwTM/821j3ERPDgnoobF8IIqGrtPq+Sp0Q
	 nJcqMWHP43NgbnSlsMbwCXEPNLxY5Ch6uZYdpr8+RzOk072Aox42jNSDFy/AfyMiqSxjR
	 m+ecXM3EbL1kPoCeZyUzk/h3+2ZvchQqGn56Ukk3QFZ7K+w+LyEb5z3IEkTxJ5Ojk7HLO
	 tOPPpTtFt0aAG+mGvyYGheFZUF7pghDQ3dgd0S9dh4rY0CNY14Nqf+UjtK6dj5WSKHcwi
	 omB0f4scCZb49Q0RM62KEHRfppJQJ+NDvzOxIbIVB6pCguiTJ3KiIAYgYwxV7zxBbnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669829;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=WOUqoKrNfUzfwffT9Ru7lYp7b3YJ6r5v6a1rsopKPcc=;
	b=1SPYNDejJyjnC9O/+bSfLT7ticQRZQnFaXo1GZGgFjwdOE86p2fXc/ZcZ3jj5F8aSBu9
	 Dt4vobL8pODG/yWuuJ0Cs8nhFwGLgeF8gQSmoloseSvElQPXy1+BAzHtrzETcOytGYZHD
	 GP2sl0J7OPuQeX9Dog3pnfvJohcytrHHcESbXRgg9/WvM3wQzpp03+2cy0JD8KfOwUm3u
	 7fj0VT+sZVBvSe3GIassiL6znpekN8Qtv0HnjmjVEcaeHVuHv17A6KYXEwjZ/kwH8gXej
	 KrcnA3vCZ6bghks3UiazvKqyvMW3LXS4UPgHxYeY8NwkQuvvcrYEBxfs7I3pY8LIkqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RTpkHmYb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA18C606A32D;
	Mon,  7 Dec 2026 18:57:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RTpkHmYb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D8821F00936;
	Mon,  7 Dec 2026 18:57:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669829;
	bh=WOUqoKrNfUzfwffT9Ru7lYp7b3YJ6r5v6a1rsopKPcc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RTpkHmYbKxbgtuB5isx3yIbf3yd+gtvUxt+cUVBtqPKCKUYdAOJrBMAky1mnmOJWj
	 /QHCFNGsy95jbWdrW/xNWBNL4VFhsPwIjBtJCWnnG9HaYqj8kUM4AI0y/7RIpQjVoa
	 VvmOj4jhPX84BlakpnZxH+uKCQkEVzei0KFpw3oh8IjTeokTR5O1YYJ88Zq9zuGyXv
	 zRppAcRwLGgbxyZtFFwPvIwUeAHKNBEwJUX/iiBC8hmnxhdRW0+LVKY3v07cD7jjUX
	 FEayW46507XQ1ZoN+HAzO7VR6XRFc2K6TbWgBT70jwh/PLFTae7dCOyqcnyDLuGWKh
	 gYNoyl39TDw6g==
Date: Mon, 7 Dec 2026 18:57:04 +0000
From: Conor Dooley <conor@kernel.org>
To: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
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
Message-ID: <20261207-tweed-excretion-df315bcd8634@spud>
References: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
 <20261206182304.105150-4-prasanth.padarthi10@gmail.com>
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
	protocol="application/pgp-signature"; boundary="/sQItZ6PNmHoH+TF"
Content-Disposition: inline
In-Reply-To: <20261206182304.105150-4-prasanth.padarthi10@gmail.com>

--/sQItZ6PNmHoH+TF
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 06, 2026 at 11:53:01PM +0530, Prasanth Kumar Padarthi wrote:
> Describe the SCU and reserved DDR resources required by the AST2600
> Secondary Service Processor. Keep the lab firmware layout and window
> size policy out of the binding.
>=20
> Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
> ---
>  .../remoteproc/aspeed,ast2600-ssp.yaml        | 35 +++++++++++++++++++
>  1 file changed, 35 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/remoteproc/aspeed,a=
st2600-ssp.yaml
>=20
> diff --git a/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-=
ssp.yaml b/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.=
yaml
> new file mode 100644
> index 000000000000..abc9496f022e
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml
> @@ -0,0 +1,35 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/remoteproc/aspeed,ast2600-ssp.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: ASPEED AST2600 Secondary Service Processor
> +
> +maintainers:
> +  - Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
> +
> +description:
> +  The AST2600 Secondary Service Processor is a Cortex-M3 core. The
> +  system control unit controls the core and configures its DDR window.
> +
> +properties:
> +  compatible:
> +    const: aspeed,ast2600-ssp
> +
> +  aspeed,scu:
> +    $ref: /schemas/types.yaml#/definitions/phandle
> +    description: Phandle to the AST2600 system control unit.

This is listed as required, but has no user? Something is off there.

> +
> +  memory-region:
> +    maxItems: 1
> +    description:
> +      Dedicated no-map DDR reservation for firmware and data. The DDR
> +      base must be aligned to 1 MiB.
> +
> +required:
> +  - compatible
> +  - aspeed,scu
> +  - memory-region
> +
> +additionalProperties: false
> --=20
> 2.47.3
>=20

--/sQItZ6PNmHoH+TF
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxcBgAAKCRB4tDGHoIJi
0rwYAP42UW/gqsymFnvn+yIQlfghFesnPOUpede+dGW7l8ZYUQEAhPZO+1rfAxaJ
bnhAm+wGkpPlTeoU4W4Jqq3Kr1dY/wI=
=0xrk
-----END PGP SIGNATURE-----

--/sQItZ6PNmHoH+TF--
