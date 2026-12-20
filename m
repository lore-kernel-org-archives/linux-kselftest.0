Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.42.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797803121;
	b=1tm/sJyDB+4fo/a7ne3zhf0KD+Qb3CJOdcFOOTVdOX4kJ9UXWRtMLHj2kvvPxsgGeQxt
	 l3tyg/HZorxxJKAVhN84Klhrgcpo9AhkcU+2hxsHA+96fVU6BtbukTyPELsyPqrncafzw
	 esqC9C+1fBKEasoMfcKtAt5PbsBCDvofNoAPjiB4bLQhaBgylN7GrKunUd6vWu079imF8
	 U30hRUH37D8TOAkvrEkf8G4dtTahAANCAb5t8ot1UFVUqK9am2amnRYaN0SS87tMmFrUc
	 x8kTAicHf8yzUD4naT/DHWzaiY3kGncHcG8DeQoZEIgwq7CgA+i1BvrxWVQfSqRryJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797803121;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=RBoKdG5wHE46TQDxddTS3L7GdLETq96arZlR/9qtqtM=;
	b=V3H9yx7iByLSIMWZS5rLn/hr8MHI6dHatrUtS3SRoXd79aY/54XxqwjV3D6q7r+IZ4AQ
	 FnJ9HEIMKIlUqjLXGHOihiwz4MJ3SuPLolW4qIkvXdDZvfvtF6cFE+/M3KCpxYunx5rlh
	 qhyKGKX6PI9ea4ms2VxDOEq/jW+vwRyJllNWPl5S2C5GdTnePyy9+qBPNZ0gRYOXsA0Vb
	 rcY5Nx6/vXEbjHjAfo/UqcX7BI5bJkPwtRtSh0dYgxO2vdJ/xdcErY4YHeN+sNCBuQGHn
	 +erNHumP9fJAN09XGX/EvYueg+FJ+nMhthqfHsnHA5YsTOHBqbnCia0SG2B9QiQHFfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=free.fr;
	spf=pass smtp.mailfrom=free.fr;
	dkim=pass header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=hJjLowlg;
	arc=none smtp.remote-ip=212.27.42.6
Received: from smtp6-g21.free.fr (smtp6-g21.free.fr [212.27.42.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49BFC606A31A;
	Sun, 20 Dec 2026 21:45:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49BFC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=hJjLowlg
Received: from l30177.home (unknown [IPv6:2a01:e0a:ac2:22b0:650b:4376:a864:3ae7])
	(Authenticated sender: vjardin@free.fr)
	by smtp6-g21.free.fr (Postfix) with ESMTPSA id 0C491780316;
	Sun, 20 Dec 2026 22:44:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1797803112;
	bh=99Vg0d4HaeEppXeezUlo4Hc0ZfUlnjLX6BclUBx9Csg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=hJjLowlgmEutGvEZxgk6aZmldfDfZXvrinvNyO5vdYfyk2uJp8NJvW73A+Ax6fjPB
	 /f20+CRCl6Y2yM4XMzkOHFv0WTomKeBPzvFoN/t/N0V68NFG76dOAo6t4SgUoWeTUe
	 jod8WPs98lc/PcSztWXb1lGpScKK6V4BJwh4h2i3HkfXAZATZk4V3tMdyZBiSzGJ+J
	 0BR5PRJyXAdr6B+qwfzi8AuLsUMHlcea5uLySVIewJL6S3eq5FhzzJumLk1CGVs7LD
	 1HOHsMgGjSco7N0UgU8jiwtIZ9J7cr/6HJ7yjpPlkZl/YEHEM5vsdkTGIUtJQQyuxs
	 7c1fQAfXJNfHg==
Date: Sun, 20 Dec 2026 22:44:50 +0100
From: Vincent Jardin <vjardin@free.fr>
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: Jakub Kicinski <kuba@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Donald Hunter <donald.hunter@gmail.com>,
	Nicolas Dichtel <nicolas.dichtel@6wind.com>,
	Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>,
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	=?utf-8?Q?Asbj=C3=B8rn_Sloth_T=C3=B8nnesen?= <ast@fiberby.net>,
	Danielle Ratson <danieller@nvidia.com>,
	Willem de Bruijn <willemb@google.com>
Subject: Re: [PATCH net-next v6 1/5] lisp: add LISP (Locator/ID Separation
 Protocol)
Message-ID: <ayhMUrmiGvucmXL2@l30177.home>
References: <20261216-for-upstream-lisp-v1-v6-0-93df2392ef17@free.fr>
 <20261216-for-upstream-lisp-v1-v6-1-93df2392ef17@free.fr>
 <20261219151215.0591f141@kernel.org>
 <ayccvAE0a1XrSQ_a@L30177.local>
 <20261219164353.19900be4@phoenix.local>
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
In-Reply-To: <20261219164353.19900be4@phoenix.local>

On Sat, 19 Dec 2026 16:43:53 -0800, Stephen Hemminger wrote:
> What about interoperability? If I remember correctly Cisco had
> there own non-standard extensions to LISP.
>
> What did you test with? Linux to Linux is uninteresting.

I ran some interoperability tests: first with lispers.net as an xTR,
and then today, as you asked, with an evaluation image of a Cisco
CSR1000v as another xTR.

For the Cisco tests, I used static mappings, with the Cisco CLI and
with the iproute2 LISP extension. I have also started running the
same tests with the WIP FRR lispd.

In all cases tested so far, the kernel LISP implementation
interoperates correctly with the Cisco xTR. It is expected
since most of the interop issues will be with the control plane.

I'll add few line about it into the v7.

thank you,
  Vincent
