Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441214;
	b=cbPcvyG5C3x2LG+UoevIpyR3/zAdSYW5ZPuv7bZEmTvfvJPRwL3YNSqPir+PmuE14LhX
	 YB2NNamohRzIFtPK7/N4OmyELMXjr+HUS7Ip5/90oWWuap+/azP2G/ucTU+GFJZk/u2dy
	 zuVwoBuN5lc17yKVuFyltIA/TZbPXLiiiLoeFed/Ru4rq32ljmQlN95kyonb3+77PE4LA
	 w9T0q22YZCI7TYIa/5wk0HsrR9INapZa6QdtXlly9lr22chz8owkAzaGp6FpP85QxL6mt
	 ID9E24WvSfT2N6Bx2cISvGW4pUk3YNVI6Ho/69D4duQxN7YTNvVnbXD+S4s4Ca11SCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441214;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=02HSuGKOZEivkPfHPTGJQXGj7sstjULZfbwVKronvDI=;
	b=WecgaG+JVCuo8UVqroy5W1//q9RgKpqeKw00+4X4iDi1FP2bpHvwKcVx0hjLoe75PNBq
	 tzFNr0vo4UJEaKZQvcJZMRl5sHFxxM6b3x8/C1ubwsG0RFktvRlQwarXFwNv3be92M5Hm
	 lAjqdeLtsh/6N5kf/QOJ7DXy6CwkdI+3rXVQLC3iD6c9hkBS6HAwErD/mTh55B+QSZKU8
	 anWbTyPov7MGb2eEiHaLj5mueBkjCh9FZQe1j/qikpajI75yEgToGqdGSqbZyxoj9AqcY
	 tJ8SYVxwAKDEsJWvkxhLX4rcxz35glfJ1BVBwEiVuNvadM4IcVqRNRVWzWI4vrA3cZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=queasysnail.net;
	spf=pass smtp.mailfrom=queasysnail.net;
	dkim=pass header.d=queasysnail.net header.i=@queasysnail.net header.a=rsa-sha256 header.s=fm2 header.b=SosBjilp;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=CjuQsT4l;
	arc=none smtp.remote-ip=103.168.172.150
Received: from fout-a7-smtp.messagingengine.com (fout-a7-smtp.messagingengine.com [103.168.172.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E283606A334
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 17:13:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E283606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=queasysnail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=queasysnail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=queasysnail.net header.i=@queasysnail.net header.a=rsa-sha256 header.s=fm2 header.b=SosBjilp;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=CjuQsT4l
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfout.phl.internal (Postfix) with ESMTP id 63374EC04DC
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 12:13:28 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-10.internal (MEProxy); Wed, 16 Dec 2026 12:13:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=queasysnail.net;
	 h=cc:cc:content-type:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm2; t=1797441207; x=
	1797527607; bh=02HSuGKOZEivkPfHPTGJQXGj7sstjULZfbwVKronvDI=; b=S
	osBjilpxU9jtX/OXMhw6lLHnJL/9F9vRU2hQkS+uLrQLMSRP0GEvYIshonCARW/2
	3C+6QuuhaHn96ojjzStllRj/MxIkLl14NzOwkmFeM+0M+Fchx5W6qXuF2ywo5kfB
	QYp2w4+yCIg+KX8DGYJ+kp6gLO4GJtILjaQALEDsdNPq81B+LfuPikipRHJZsJ4h
	TSwyjTt+ewYiiYOr71NEbYTiI+aSAWk1b4lvr/P/eJRObe9FLVHPUR1K/dHwVqXu
	yltHZitYgWGchfa9AGQuIp7xargrf6pkjqIZ545jkbLlXrGg8EmZoNrtKtZDRmlx
	RfUCgWcx3/5SQN7Lvhqrw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797441207; x=1797527607; bh=02HSuGKOZEivkPfHPTGJQXGj7sstjULZfbw
	VKronvDI=; b=CjuQsT4lXOCXHSwKcDfIPqQOQ63nvz1YiVhnCHKJR+rKa9VJiHK
	fWcUcvgDJiL72A2jabudQ8159eG2d+4YkdScM0QzYHeGVoWKzfbXJ0oCeTyQMjUL
	6DLDWeG1deoK/vDULp68ORPFtyKYKa53sF6DomzQ8uPNyXVm3Ht/JiDJEkKqWAk6
	7Dk1bvKJer40LPZUA5NfseCZRpcn1NM7UJv8Dq7lYPflThnzUwMEg5zT7w1cY7Ls
	1Q3OoyXK22e8OMVDkuazJU6vi1p8Mapd/EoGNbb/Tlaepf5jnPr9sa95dJMtrWLN
	MjhZRED8qntwyVYlYfGX9+QX4qnwaMGj69w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=queasysnail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797441207; d=queasysnail.net;
	mf=PHNkQHF1ZWFzeXNuYWlsLm5ldD4=;
	rt=PGxpbnV4LWtzZWxmdGVzdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:qM9XmYs9ydraCJ1N4lyY+W3aCrFFPz96io5s4HD9Heu2C02
	NEcIjr7sPJBiWsLO0Msod2YP/mLkFFVxcTgx46BYoVk06hO77uh8KtKeLYppWKxt
	UFb4he+74JR24EJHquEyCEc8ZPoGMkz2bYxqFtipubxZL8At7VaX8DSqTGc0hD9o
	wpIBL+xHAQh/6gv14wi7nYORPqu0S/uvxrwOrnz2ZIa5aBlQnm++Qbc5eAey1l4s
	J/8MiY+3O87j0/MUJ+fV7SvH68z43xSJF19LVmrB2b5HrkEdWWMHMt0CWo3R4yo4
	NAQpLdAduH+1ZOSA8N5Kwhd5xY00s0huNL0k2yQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Lp6lLllR7ERwEnPmF2ij3slU2LaYbO5jSHUVYwd6h30=:WuOgU36hHY1MfxKSP4wJdY8FCyLDz4vcjRFKouLHMMk=;
X-ME-Sender: <xms:tsYia5OJeEf9BdOdH01hd81W7i-u_0XPG29xQy6gU--WOg430ussBg>
    <xme:tsYia84jqUPL1juLp47Yu5kRueMMPY6XNvBIYcbDs84TnWTfRKmcZ21_ADJmDglC2
    ig8LhQse6otdroTeQ4e-48isooB3Zj_927dHye2PaBiQL4-_0Rm7A>
X-ME-Received: <xmr:tsYia4lYxEn69xA3gLyxRRZduMeahxF13LxXfL0Yn0cGhaWTIxaWIT7fp44>
X-ME-Proxy-Cause: dmFkZTE9Mn5Gyi+RGnlPGHdXuTeBbGTtbUAtaEcXXSydBRfAo0qDU7m7GYx4gOz9u3D3Ir
    qKXSu6IYynMG2N4bn/a5cTsxG/8CCY7zvii2MTZrK8IUp3MQR9FYJ6JpV3RPgKlKV1MG6O
    EbWX3RvezzUZpGZTuCqJ4uSyKjlQRhAq4JHAZJd5dKqSZcieQ66Be6Qhv6pe2mqVwHSruU
    Eo9V5UlkpxiFzKT8YOvYlJEyK0Qvv6CiQNGpw2F4Z88DNVsVuEcwxVh7GB2t9WmMYZtqew
    8iERGSXv6I++fdh2zUGP7zMmgfjoB9//FTXaSWmA3tcKLH8mK5zhIFvAy2WM0bFemrqnTg
    2Yw2r4sGvEkt6a+KBb/cTMlAIBRgDBGBHd8KyF9NjedYCV0/wmX59SXK7bcQ/OyeSc8KmU
    SxqOfphU+qr2VLqZ02Ku6Ek3oZfq582An3dnC8viMD58yYXUGVDMzUPOf/HKNxTBf54v3J
    E9+Un7c0AovImMfGA1jU/fNIyEOHw4IogLBTLWzng4Sead0aoYXuZdpFP97O7rvDvZC+ro
    NdPJGWn4JNxEiYgLHQ8a/1pZEI86v+Xgp1nqhGUWZ9N1Mf6QMJN1pwh+7kc6Pdx0+FwlU1
    gpkNHKwxAiMfs11jz/iuPAblH46I7HfoXvVykJpbIx2e8ACtdoCLePnnGp/Q
X-ME-Proxy: <xmx:tsYia0KS8umnnfdPLJ9agb7n5qovHJhIrMQY-Cyvb9ZIjCJWpaOUHw>
    <xmx:tsYia4Q0fVYj2d9-XEjBX92V9M0Kcbdq8fgD-6XO--nTo34LWgMXGg>
    <xmx:tsYiaxuzcnv6rCq-MgDl8BC4eu8b14afe_R_Mcc4nCjU_m8i2_WnvQ>
    <xmx:tsYia78ghuaNJ-wInbSRBB3UFyd5-nuwPLFBgRRd-ZFfU7VsQZyj8g>
    <xmx:t8Yiayh5qV-1AeuEhn0qNqltxU46-ZdcJeKhtYSbEpnxQRLRVfmQhEbO>
Feedback-ID: i934648bf:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 12:13:26 -0500 (EST)
Date: Wed, 16 Dec 2026 18:13:24 +0100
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
Message-ID: <ayLGtDLTHCuzw-b9@krikkit>
References: <cover.1796810617.git.ralf@mandelbit.com>
 <d0446c928d1257025f200b2e71bf8cb5566518da.1796810617.git.ralf@mandelbit.com>
 <ayHEtP5eeny1Qrsr@krikkit>
 <20261216082544.161614-1-ralf@mandelbit.com>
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
In-Reply-To: <20261216082544.161614-1-ralf@mandelbit.com>

2026-12-16, 09:25:43 +0100, Ralf Lici wrote:
> On Tue, 15 Dec 2026 23:52:36 +0100, Sabrina Dubroca <sd@queasysnail.net> wrote:
> > It also makes it sound like only UDP would be affected (is that so?).
> 
> No, any socket that caches its route is affected, as are users of a
> dst_cache such as tunnels. The test uses a connected UDP socket simply
> because it needs no peer.

Alright, I thought so, thanks for confirming. Yeah, using UDP for that
makes sense.

> > [...]
> > > +sender() {
> > > +	local fails
> > > +	local n
> > > +	local i
> > > +
> > > +	exec 3>"/dev/udp/$1/$2" || exit 1
> > [...]
> > > +start_sender() {
> > > +	coproc SENDER {
> > > +		ip netns exec "$NS" bash -c \
> > > +			"$(declare -f sender); sender $DST $PORT"
> > > +	}
> > > +}
> > [...]
> > > +send_datagrams() {
> > > +	local fails
> > > +
> > > +	# Ask the sender for $1 datagrams
> > > +	echo "$1" >&"${SENDER[1]}" || return 1
> > > +	# and print how many of its sends failed.
> > > +	read -r -t 5 fails <&"${SENDER[0]}" || return 1
> >
> > That's a lot of obscure bash syntax for a simple test...
> >
> > Is that really the "right" way to write this test?
> 
> Well, the test needs one socket that stays connected in the namespace
> while the policy is removed, since a new socket would look up a fresh
> route. And that socket must send on demand. That is, the test asks for 1
> datagram first, validates that it went out as plaintext, and then asks
> for 10 more and validate those too. In bash, a coprocess running in the
> namespace is the simplest way I found to keep it open and get the result
> of each send back. If you can identify a simpler way of setting this up,
> I'd be happy to adapt the test accordingly.
> 
> Some other tests use socat to keep the socket open in bg and look at
> counters but that wouldn't be reliable here because I can't tell socat
> when to send and when to stop based on the test's steps and reading the
> counters would then become racy.

Split the test into a small C program (one send, sleep 10s while the
script does what it needs to do, another send) + the shell script?
It's not great, but still less ugly and more maintainable than the
current script IMO.

> TBH a better solution exists: a python version using the net selftest
> library, which opens the socket in the netns directly and avoids coproc
> and obscure bashisms. The test would probably shrink to half of its size
> and become much more readable IMHO.

Yeah, I think that's the best solution.

> But no other xfrm test is in python
> so I'd keep bash for v5 unless you prefer the python version.

Why would it be a problem? I don't think there's any reason against
having xfrm tests in python. Currently there isn't any because it
hasn't been necessary for the set of tests that have been committed.

-- 
Sabrina
