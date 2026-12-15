Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375162;
	b=I3s+oRM9RToy/1V0qojcsHmXXGdloGZ1/3VygbGYjh8GSGgTColniejexsXWuh5hot+X
	 EWneKml9Y8qmZ4+WWLoAYYmMhGDyG+S9caQteXtyKEIKmYijdFnB4UkHY1RKYKGKFtzin
	 jQ0B09JPBk6AZKdcUZZpIluwaB1VPtJnI/+UyQzUBYTEQajhRvDcbTZeKhQA0PsfG8Py9
	 LkQHsDbEACubrvX1JVvHEpOht0kV9IA7zO7OG890GI7xMrXS620HrKZNSsSmeI8swz34Q
	 LgnFfKzSFtmM7lDYMuc0sfzQDvBKhoIknqoCK2Gq+tzEHJnEYpp136Sl0XQV8025hFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375162;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ve4UWBa0DodTav++aK3hm9xEjIlgncHrDWg7YjqCdnk=;
	b=ns4kCjypnwhR3KtR4DwQNR48VdrUN2dx8OgXM3Mj/XdNAkbIW8wqWmHityvHLR64XuPq
	 5Ajpv+sBHgLi++R1ooX04OadiwjZAWVtDN6S0oxuoQ7ZgHgqtER3vFDHxQBNfrpRnL/yH
	 KzbdkzA1iWI2yVYfwotLLE5AhMRq4ePVfHnQVbErl/pkbZewe/4+8nD1lgN3dX//nAt/s
	 yy2U9of/khKademDBNNIWLo7j53Q2iHY8GjZ6R47xojW4+DqXfWWlglRJNfPmEfLugpNv
	 oHzS1dOv7e94CVew2K+gDlzLTdnf5czjToIVPnBCcDjBILZXunkP6k3zFbyCzBAbyig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=queasysnail.net;
	spf=pass smtp.mailfrom=queasysnail.net;
	dkim=pass header.d=queasysnail.net header.i=@queasysnail.net header.a=rsa-sha256 header.s=fm2 header.b="aS2/YSoJ";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=hmsQFPwj;
	arc=none smtp.remote-ip=103.168.172.146
Received: from fout-a3-smtp.messagingengine.com (fout-a3-smtp.messagingengine.com [103.168.172.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8618A606A31D
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 22:52:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8618A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=queasysnail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=queasysnail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=queasysnail.net header.i=@queasysnail.net header.a=rsa-sha256 header.s=fm2 header.b=aS2/YSoJ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=hmsQFPwj
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id A8A9CEC05FB
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 17:52:40 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Tue, 15 Dec 2026 17:52:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=queasysnail.net;
	 h=cc:cc:content-type:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm2; t=1797375160; x=
	1797461560; bh=ve4UWBa0DodTav++aK3hm9xEjIlgncHrDWg7YjqCdnk=; b=a
	S2/YSoJhD6cMuM6R7g20zwRLLAHFYvbMoLO3YtrU1DRxnK2l5z75EPkWG2g8QHWX
	qqYvWeoJDk2/PlXIGvPnys74E/7lRNXuoDMgT3oIqfEXU45bNtHSvjhjojUJBK2w
	3fxwR9KpYFUR/FTuwhYVVERZlSu2yBktyddCikg95ZeL0vzz167yRWt467VwjAVL
	Kx8sLddyXB6yBuFq0kt00zej9mm8FgxNgcv9LeqFEtNkxN9MlhnkbCyKmaeqp5Lf
	djOeF/a121cBft7nnC1/6k5YftdWOAFMQtMOMCWO4fgq4vnLQlV++UoLsSAP/Lay
	U4IxfTsWvQLFd+iYkelCg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797375160; x=1797461560; bh=ve4UWBa0DodTav++aK3hm9xEjIlgncHrDWg
	7YjqCdnk=; b=hmsQFPwj6GXuSeixjNIBIAOReYUpfkyhx096UVQpmAZnVLUrZHI
	rwRvu+TYzvw4ymfvA6UdkGCL0jxdQkH4sTd6q6d0EBJjPgvZVPCdNc5EDAAUWXOT
	3vMK88/j8/j5qKYB+656URwAD9RY5CP/aNOxM+TJVokSeEkVjDk/lN/QXZPU2ncv
	/qFYgElD5bLgGIRjFhN9kmpIaurWTwy8CRfmSEYlH2Uj66yVr0lklWe2LFIhKnsW
	BNh55JO9otRcqmZWWG9qvZa/TUgx4gQefD5eH5byja0BE3bEbSVF8D8C/dOQ8MWi
	WaDDHCVn4nUJ2Gq5ckVzQlK8z3z3xtSIkrA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=queasysnail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797375160; d=queasysnail.net;
	mf=PHNkQHF1ZWFzeXNuYWlsLm5ldD4=;
	rt=PGxpbnV4LWtzZWxmdGVzdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:q/zzA2LQCAd33qElf9S+btBFW/s4MRKl1p44hZbi3j65Hpy
	EhScBO+/QSCru8tq38pSvzwBPW++2gRZ1uIsB/AAt49Iwdgq9m3WlAPBcSMwTwpN
	2+krJ9tZXobBeYdI++HsbmwjUsAYRxnoaxYN2yObws7gs034fx2+9B9q7TCqCNF3
	UChmGSL7gCCbZhKTPRPjITG/gOTemnf/vlGBNjR/vQgZG1N756onHsCxH0LBzDQP
	7GuFboL48JjbRnizBwPShAFzNafThzLeFIDRD0DGy2JY5eWwzgbjzcUMP8UnZBRw
	ZEeF9TuHyWaMKDJ3mKP8a0qDnAKaXMXg+12yHKw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:seHvVs4phQNigsnGqv5QLyMoSBI7I0hzDYbEOCer264=:Gw7VQgM179IjwNpNCeHO9v3w99C7RUxJ9R0D8mConzA=;
X-ME-Sender: <xms:t8Qha922_AL0WLMaVdHroqEQEE3eh5GojtqCegD9vHiPXM2sRvfyeQ>
    <xme:t8Qha-xvTWrLlWtmF4lBZUaXfk6zJUuSwuNMKiDFzmqqiCkMyO_v-Urj8xDIuuUWR
    0t8YXtytNr84_XBs6tdKLvKTn9XPMrtAgf5EcrKLhQmcukPHViXAX8j>
X-ME-Received: <xmr:t8Qha2l5mFiqakawmcxz7n5Nwg71WD2KQFCcMd4wt0aCc-K_HXkF__dmwfY>
X-ME-Proxy-Cause: dmFkZTGWYZpdS4X5rBSRIYpWsRPr5hJO/WQ/fw5pMZATtThgjxUvk8GLD7xO81uccEKUFy
    Aa4ETmtkqlmKG8LztqQD+Ceh4qlwpj7tFvHSLoIBsQ+vI5H+WujtoFkPjkiZoLfgnCmU4q
    ZwS4dgjtgTCNkvowo9t4Y72eFTExZ+CxapxleTeKaHP05am89ZvTlW9XxjeokOYc3AWkzf
    XSmo5xrwfi3W1Mit7HWJy4oM9D0RhiuOV9BKsw5TIr3dynUsaKZheRCH6xnIEr4FX3TOSx
    crmPqjncjni9UqQqceKhmEWIGHYCGiJnfTnignhDkpg4Hw6Gl7Zeo0O3V6nfiQIKmkI7gg
    ZT+juWVm5c+3XEC77V3hSEOVYqCpKEZRBv9qdsatTHVjES+LRz2QaWzUgtR6TwicvIxdwe
    Oa6+lDFEVbMDelwzn1+CZGzAINjKS8OMYIRL4V49ohcC/LQoTZiMFOv0i8kt6laOhnakMU
    zYcaDmn9AxawsLRDJEmoqRN7s7ArDTBQwYSP5wNEcNkvcfkN6OHgThjL9kK2Yqqlr72jds
    VGB7JaWEvpdtwVt2vbDN89IjG75MblHu8MeK/PdjAXW+7TdntaikRjoH7qeeZM4raghT29
    apooJErWvGcgDEEjchrKbjoSU/8s9NegSxpRGXDNdp6VzaVSygYj03fOOujw
X-ME-Proxy: <xmx:t8Qhax-qwWok2d9FEJ7WZuLtLZJt-t85U5ymqsyPt86VtEyg9G718A>
    <xmx:t8QhaxoIJnOKXQAhoZvNDX1KW4boXpPM14aZtPtrAvbxWV7Ik_HV5Q>
    <xmx:t8Qha1JrUvkqYvJ8G1U29XvUFw_RAm5K-adRZpEdc20iqDzyRByjEQ>
    <xmx:t8Qha702wWI1UAJ0oipW90kpR1RqeZyEUL0md7yOvHJWwdlZ8OFRWg>
    <xmx:uMQha2SS2ujaZaDiikThTnfR0iMQktd5cHPtWWeQravjH1-jJdx8cFSt>
Feedback-ID: i934648bf:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 17:52:38 -0500 (EST)
Date: Tue, 15 Dec 2026 23:52:36 +0100
From: Sabrina Dubroca <sd@queasysnail.net>
To: Ralf Lici <ralf@mandelbit.com>
Cc: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>,
	Nicolas Dichtel <nicolas.dichtel@6wind.com>, netdev@vger.kernel.org,
	ipsec@lists.linux.dev, linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Antonio Quartulli <antonio@mandelbit.com>
Subject: Re: [PATCH ipsec v4 2/2] selftests: net: add a test for xfrm policy
 removal
Message-ID: <ayHEtP5eeny1Qrsr@krikkit>
References: <cover.1796810617.git.ralf@mandelbit.com>
 <d0446c928d1257025f200b2e71bf8cb5566518da.1796810617.git.ralf@mandelbit.com>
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
In-Reply-To: <d0446c928d1257025f200b2e71bf8cb5566518da.1796810617.git.ralf@mandelbit.com>

2026-12-09, 11:37:53 +0100, Ralf Lici wrote:
> diff --git a/tools/testing/selftests/net/xfrm_policy_removal.sh b/tools/testing/selftests/net/xfrm_policy_removal.sh
> new file mode 100755
> index 000000000000..bbd8e67d57ff
> --- /dev/null
> +++ b/tools/testing/selftests/net/xfrm_policy_removal.sh
> @@ -0,0 +1,236 @@
> +#!/bin/bash
> +# SPDX-License-Identifier: GPL-2.0
> +#
> +# Test that removing an xfrm policy invalidates the routes that sockets
> +# cached while it was in place.
> +#
> +# An allow policy without templates exempts UDP to one port from an ESP
> +# policy with a lower priority. A connected UDP socket sends a datagram
> +# through the allow policy, caching a plain route, then the allow policy is
> +# deleted, deleted by index, expires or is flushed, and the socket sends
> +# again. The datagrams sent after the removal must be encrypted, as counted
> +# by the SA. For the flush, the output default is block instead of the ESP
> +# policy, so these sends must fail.

nit: Here again (and multiple times in the script), a not-so-helpful
comment (a pretty verbose description of what the test does and how it
checks for the correct behavior, ie an implementation detail).

It also makes it sound like only UDP would be affected (is that so?).




[...]
> +sender() {
> +	local fails
> +	local n
> +	local i
> +
> +	exec 3>"/dev/udp/$1/$2" || exit 1
[...]
> +start_sender() {
> +	coproc SENDER {
> +		ip netns exec "$NS" bash -c \
> +			"$(declare -f sender); sender $DST $PORT"
> +	}
> +}
[...]
> +send_datagrams() {
> +	local fails
> +
> +	# Ask the sender for $1 datagrams
> +	echo "$1" >&"${SENDER[1]}" || return 1
> +	# and print how many of its sends failed.
> +	read -r -t 5 fails <&"${SENDER[0]}" || return 1

That's a lot of obscure bash syntax for a simple test...

Is that really the "right" way to write this test?

-- 
Sabrina
