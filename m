Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421545;
	b=nCAsLUGPxuNHvbaJm/Gh7v6xqfBkLe9sDkrUtk1P2IOrD/HMZ6Ec2OAZNWT6/854hJbl
	 r/4FvrmeSTRTol7dGf+3Pk015vd1tuxNauqq48pG31Q0a3ZFBYpB5olEolYj7eeDVsKC1
	 q4+gON8fYl0y8jgrBOPzqtS8U2k8XvboKA9ZNlc6TWjmYIjNHz0xFOeOx3+ibPul12tFp
	 kHLzWu7OzrW1K0Q5uaGynL3yFMf/wxZDxGkDIk7jPFigqMVoJc14ooCBp4YzW6BaOjsWk
	 fS4NB9zdoBktukrMSEr+vR9DyRE8TtFnL8435beZWC/z0TiyBetO5OjNA/2s+JZoFPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421545;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=t3RDgbhQVX1goP2RgV2iKXZuv41p0H2keksmwQMuoWs=;
	b=k6m7ifml+khWbqM6U5EBLBMIeBCaoDI9rvQUI4+CRU9HUWY0++9/z5i9et6L5VBETHWU
	 D7XTvh+ag6EjkWrTrjvrD2uklHog0Vv8ckq2uI2Uf0mz9RV9aaeO82w1r2TByjltwhnpp
	 RlPZYJUyqhpWEQmavqthQ3op13LH22wPYg2UlS6VFWJ/UnMTIGN37SSFo0hB5z3yhnA3s
	 GHoNGBAR8Xqak+Af78OgI3blELeu+wicCu/7Iya8zkumJq78clXn2gmXN5hwYdrNeoKMn
	 bDiefqXDS4UuKXyHMb/ix5Zg/c3SEzDEVK6iZgLsi9wCcgBu5mF/FNw2HXFxtFgv6og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TwDsg8Ta;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E15A606A326;
	Wed, 16 Dec 2026 11:45:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TwDsg8Ta
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F4371F01565;
	Wed, 16 Dec 2026 11:45:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797421545;
	bh=t3RDgbhQVX1goP2RgV2iKXZuv41p0H2keksmwQMuoWs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=TwDsg8TaV8F2PnO5Ek18EU8JM4Egoc9kyHziG33ArRJjinGjiQhyr5t2mr2IHOj5B
	 M7XCMMn6MsQ/FMip10sshwoQ835IJB9BKuWuRs4wnC7Lzjixlzyzdo7JlG7ub2dTwI
	 6K9W9/lB/sLx3UQr0dYDsTNJMuRQDw4mIe6ZMyocG7EAd0d7/4d595vX5JQ9A9PtGR
	 eoRe+7rm1NwvNsdZRiHJ66JjkZIIscK3Q+E/Y8fD0warSOd8GiFMfPFD8rMIWh5a5Z
	 72Pn/+TUj+V7w3rJuY95aXWN5+A5qiSjeiW+FiZcv5m5VrGYSmwLMEsSvfsR3GG2B3
	 XOZ99BwdnADZg==
Subject: Re: [PATCH net-next v3] selftests: net: nat6to4.sh: clean up network
 namespace on exit
From: netdev-bot+sashiko@kernel.org
To: sstamou@redhat.com
Cc: davem@davemloft.net, edumazet@kernel.org, hangbin.liu@linux.dev,
 horms@kernel.org, kuba@kernel.org, linux-kselftest@vger.kernel.org,
 netdev@vger.kernel.org, pabeni@redhat.com, shuah@kernel.org,
 willemb@google.com, liuhangbin@kylinos.cn
Date: Wed, 16 Dec 2026 11:45:43 +0000
Message-ID: <179742154379.3136.8403880183898524793@kernel.org>
In-Reply-To: <20261215110149.39630-2-sstamou@redhat.com>
References: <20261215110149.39630-2-sstamou@redhat.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The EXIT trap is installed even when `ip netns add` fails,
  which contradicts the patch's own v3 changelog.
- [Low] The patch fixes a real, user-visible bug: every run of
  tools/testing/selftests/net/nat6to4.sh leaves a 'ns-peer-XXXXXX'…

--

selftests: net: nat6to4.sh: clean up network namespace on exit

This patch adds a cleanup() function and an EXIT trap to nat6to4.sh. The
ns-peer-XXXXXX network namespace that the test creates is then deleted
when the script exits.

> Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
> Signed-off-by: Stella Stamou <sstamou@redhat.com>

[Severity: Low]
Should this patch carry a Fixes: tag?

All lines of nat6to4.sh at the baseline come from the commit that added
the test. That version ran ip netns add "${NS}" and never deleted the
namespace. The script is listed in TEST_PROGS in
tools/testing/selftests/net/Makefile, so every run of the net selftests
leaves a namespace behind.

Something like this would help route the fix to net and stable:

Fixes: 567766954b2d ("selftests: net: add test case for NAT46 looping back dst")

> diff --git a/tools/testing/selftests/net/nat6to4.sh b/tools/testing/selftests/net/nat6to4.sh
> index 0ee859b622a4b..8d275b6d78a61 100755
> --- a/tools/testing/selftests/net/nat6to4.sh
> +++ b/tools/testing/selftests/net/nat6to4.sh
> @@ -1,9 +1,15 @@
>  #!/bin/bash
>  # SPDX-License-Identifier: GPL-2.0
>  
> +cleanup() {
> +   ip netns delete "${NS}"
> +}
> +
>  NS="ns-peer-$(mktemp -u XXXXXX)"
>  
>  ip netns add "${NS}"
> +trap cleanup EXIT

[Severity: Medium]
The v3 changelog says:

  v3: Set the trap after "ip netns add" succeeds, so a failed
  namespace creation doesn't try to delete a namespace that was
  never created.

Does the code do that?

The return status of ip netns add is not checked, and the script has no
set -e. So trap cleanup EXIT is installed whether or not the namespace
was created.

If ip netns add fails, for example with EPERM when run without root, the
script keeps going. At exit, cleanup() runs ip netns delete "${NS}" and
prints a spurious error.

If ip netns add fails with EEXIST because a namespace with the same
mktemp -u name already exists, can cleanup() delete a namespace that
this script did not create?

Would something like this match the changelog?

    ip netns add "${NS}" || exit 1
    trap cleanup EXIT

If a skip code is preferred instead, note that this script does not
source lib.sh, so ksft_skip is not defined here.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215110149.39630-2-sstamou%40redhat.com
