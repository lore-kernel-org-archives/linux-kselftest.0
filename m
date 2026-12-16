Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409556;
	b=hUXQwuOY6Kfi9bdtyJEvixrpwQWvzly6ii39dqOAy0hflBcWu1wzcOUDduRWMnd/u/4F
	 gAoApx+eyTiE4K0zf/6X/gXCvRnWLz4zCZDMuHCtvDWO5pzznkXq2bypkMYcOau0yRLWj
	 C23yEIPvhf9pCqHSELNS8eO791ngxCJHV+ThB7Lne7RYhOVikVp5VX2ADcMk6/fN/y1Bs
	 UBi4gbhmXd/ODMKTIN+/7MwjSirHwkggoZ+qZmL7kZt8X/qbnvD3hVOUfOsW3Ub9LO2GY
	 nsvfOos9n7QeyWCAPYPpjpOpEDGlUthflBO7cmJ4X8BGcgFXjLTLcPHMT8G9zj41Bsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409556;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=d5r4Mi98eutCmUE0NFnhqctHma2agLq0qbjaCEF91HY=;
	b=QjTIcab460kMJTtyKCFvr/0i3GLElh8uKdbXkKUcND3IZxlFTbUhLhGCnV9051TqPvXd
	 OLO1rmwY0+ZZ0j+rlbZgCFQPW/haZ5lbWdNzMGMuu86yjuHxB0LOObJ7s6JiJZ4Yj1UBH
	 6HHS2EjczBQBva0Sp20/8ELDlQ8OZ0Zpfxffq2JIjzPGzloo/J5VLee4VuDBvdhXO++Xg
	 /A+Ld5+9TH9Rhy4U+Y/1xGFgR2+yz9+32QUkLwvvBhSsmX2sLX8WFbX9JZ3QZ7V61s6q0
	 6Ko/tELMtU3t7q6AjsuloSNi98wehMLUr/Pc+cHzByaggpdzFCSq/9NjHrs4MizEdSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=EUgGY8wF;
	arc=none smtp.remote-ip=195.10.208.55
Received: from mout-b-110.mailbox.org (mout-b-110.mailbox.org [195.10.208.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02B7E606A31F;
	Wed, 16 Dec 2026 08:25:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02B7E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=EUgGY8wF
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-110.mailbox.org (Postfix) with ESMTPS id 4jq6SH5yc0zNlDh;
	Wed, 16 Dec 2026 09:25:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1797409551;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=d5r4Mi98eutCmUE0NFnhqctHma2agLq0qbjaCEF91HY=;
	b=EUgGY8wFVyo9lvZQxIJGSzBqFNesTM14kfGL5HsDI18+D1LoJ6AxNEP2lp2UqbDdLwolIX
	mP1y2kqnlux9jrbZcbfMgaTWQ2rcSvJqeWN3uXZutY0sxCPHnqgpqMkPq36pBFP+zw7V8T
	dzBTzRGKIwhA5EbICyT887SW+T1H9jQH2lNL0prUNPDbUIdigO2Xk3EPM2Y2E5rplxEhcW
	6rvBUYQVxeB5PRkL7e2p43DNzcJ7fPKLHn0JrP6oULVOoZP2QQ4ixREPMNtTebCyYs8aJg
	Bh3Ha92GTwW0Qpn5K9MaYE7MbrAvY+FFwyng7MaBUOjWdguP1OVXijgF6Esmnw==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::102 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: Sabrina Dubroca <sd@queasysnail.net>
Cc: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Nicolas Dichtel <nicolas.dichtel@6wind.com>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Antonio Quartulli <antonio@mandelbit.com>
Subject: Re: [PATCH ipsec v4 2/2] selftests: net: add a test for xfrm policy removal
Date: Wed, 16 Dec 2026 09:25:43 +0100
Message-ID: <20261216082544.161614-1-ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <ayHEtP5eeny1Qrsr@krikkit>
References: <cover.1796810617.git.ralf@mandelbit.com> <d0446c928d1257025f200b2e71bf8cb5566518da.1796810617.git.ralf@mandelbit.com> <ayHEtP5eeny1Qrsr@krikkit>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jq6SH5yc0zNlDh

On Tue, 15 Dec 2026 23:52:36 +0100, Sabrina Dubroca <sd@queasysnail.net> wrote:
> 2026-12-09, 11:37:53 +0100, Ralf Lici wrote:
> > diff --git a/tools/testing/selftests/net/xfrm_policy_removal.sh b/tools/testing/selftests/net/xfrm_policy_removal.sh
> > new file mode 100755
> > index 000000000000..bbd8e67d57ff
> > --- /dev/null
> > +++ b/tools/testing/selftests/net/xfrm_policy_removal.sh
> > @@ -0,0 +1,236 @@
> > +#!/bin/bash
> > +# SPDX-License-Identifier: GPL-2.0
> > +#
> > +# Test that removing an xfrm policy invalidates the routes that sockets
> > +# cached while it was in place.
> > +#
> > +# An allow policy without templates exempts UDP to one port from an ESP
> > +# policy with a lower priority. A connected UDP socket sends a datagram
> > +# through the allow policy, caching a plain route, then the allow policy is
> > +# deleted, deleted by index, expires or is flushed, and the socket sends
> > +# again. The datagrams sent after the removal must be encrypted, as counted
> > +# by the SA. For the flush, the output default is block instead of the ESP
> > +# policy, so these sends must fail.
>
> nit: Here again (and multiple times in the script), a not-so-helpful
> comment (a pretty verbose description of what the test does and how it
> checks for the correct behavior, ie an implementation detail).

Ok, will drop most of the comments.

> It also makes it sound like only UDP would be affected (is that so?).

No, any socket that caches its route is affected, as are users of a
dst_cache such as tunnels. The test uses a connected UDP socket simply
because it needs no peer.

> [...]
> > +sender() {
> > +	local fails
> > +	local n
> > +	local i
> > +
> > +	exec 3>"/dev/udp/$1/$2" || exit 1
> [...]
> > +start_sender() {
> > +	coproc SENDER {
> > +		ip netns exec "$NS" bash -c \
> > +			"$(declare -f sender); sender $DST $PORT"
> > +	}
> > +}
> [...]
> > +send_datagrams() {
> > +	local fails
> > +
> > +	# Ask the sender for $1 datagrams
> > +	echo "$1" >&"${SENDER[1]}" || return 1
> > +	# and print how many of its sends failed.
> > +	read -r -t 5 fails <&"${SENDER[0]}" || return 1
>
> That's a lot of obscure bash syntax for a simple test...
>
> Is that really the "right" way to write this test?

Well, the test needs one socket that stays connected in the namespace
while the policy is removed, since a new socket would look up a fresh
route. And that socket must send on demand. That is, the test asks for 1
datagram first, validates that it went out as plaintext, and then asks
for 10 more and validate those too. In bash, a coprocess running in the
namespace is the simplest way I found to keep it open and get the result
of each send back. If you can identify a simpler way of setting this up,
I'd be happy to adapt the test accordingly.

Some other tests use socat to keep the socket open in bg and look at
counters but that wouldn't be reliable here because I can't tell socat
when to send and when to stop based on the test's steps and reading the
counters would then become racy.

TBH a better solution exists: a python version using the net selftest
library, which opens the socket in the netns directly and avoids coproc
and obscure bashisms. The test would probably shrink to half of its size
and become much more readable IMHO. But no other xfrm test is in python
so I'd keep bash for v5 unless you prefer the python version.

-- 
Ralf Lici
Mandelbit Srl
