Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797469938;
	b=IXRpGp+sgL1O3HEMxypD3ScABA6aCkvKttHAG3YjSLPuEhxdmdk3IahSOKA33b5YWn2P
	 zb7HjDY1xM2HFeoWX881VoaixfbdZTAQbPcU/xgeh+hvxdTjUzpRpI3SDrSvXQLE1SHtq
	 D/faewjf4e4A9hrgveT2AfC+5Ukd/0i8y7xxWbv1qGUG2FjZraRwYbLJ/uSyJB11E2CpD
	 +1V53QXrF6uoK+SvGh6PkPoj7o+53mH/qE9YoxJkHe9dEhAfr0kvG4UBu2B6xsXKLuaq6
	 JeETENEdM3EdyUHx1tY2AD6NOLFNW71NZTpakIReSmwf2+s1e+vX5kMY4rEMrujliVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797469938;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=l6SIky73d1Xd478bCWQBaqKlP5FtVgupeCHWRHQIe3s=;
	b=pnKwL2BLiAZdUPPurAHqTsLE54YwYMww5SlYzZ2Ak7KEuREr1U0LD789C70Ijnt1TLNm
	 CZn29M2si+vhNQfBeM27QfXMjJLB9pJjLqDi1XkUyND5CEgR3P1xYttGLuInIJU4UihyT
	 3zBC9XfELlPqEJZ0ZQFvRIEmLmhQzAeSHCiwtIEarwEA9QjhMUafo9adDTFpGG5H0y3+g
	 WyqQzHEE+xNH7vXSSKTSS1gvmm7L9lBTny04CvfUARHSzMUknu8VlKoYc920j31+oeBs5
	 tJulT82+cvNunV1QNw6DUSLMiaVpmfdU9/PEejZxRRXgMIVBK1s9d24BCmVWN/5Jh3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=r3sNguum;
	arc=none smtp.remote-ip=91.218.175.95
Received: from mta0.migadu.com (out-95.mta0.migadu.com [91.218.175.95])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3332A606A320
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 01:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3332A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=r3sNguum
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Gkbds1R42j9EzR7ZYpLRwOAUqhDm4SEZqsuNf5+5qyc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797469935; v=1; x=1798074735;
 b=r3sNguumPtmX4w/NZK57tdkvGy8uJOqw2YHlouA8CHyfe19ielMf49xfynwQJRLDrYWmoNTn
 pyjUJjkRKtT7Vo1tylkYuEOSMXL4ko4DLNebTbDQ4rXW/SSWV+f02p7r0lT0NSS34fNIncDROkw
 ZhKc5seu/ES77SpUGhti1d0o=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 5c0b27713816e7d9;
	Thu, 17 Dec 2026 01:12:15 +0000
X-Mizu-Trace-ID: 5c0b27713816e7d9
X-Migadu-Flow: FLOW_OUT
Date: Thu, 17 Dec 2026 09:12:07 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: netdev-bot+sashiko@kernel.org
Cc: sstamou@redhat.com, davem@davemloft.net, edumazet@kernel.org,
	horms@kernel.org, kuba@kernel.org, linux-kselftest@vger.kernel.org,
	netdev@vger.kernel.org, pabeni@redhat.com, shuah@kernel.org,
	willemb@google.com, liuhangbin@kylinos.cn
Subject: Re: [PATCH net-next v3] selftests: net: nat6to4.sh: clean up network
 namespace on exit
Message-ID: <ayM256VCGvU11Rde@fedora>
References: <20261215110149.39630-2-sstamou@redhat.com>
 <179742154379.3136.8403880183898524793@kernel.org>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <179742154379.3136.8403880183898524793@kernel.org>

On Wed, Dec 16, 2026 at 11:45:43AM +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] The EXIT trap is installed even when `ip netns add` fails,
>   which contradicts the patch's own v3 changelog.
> - [Low] The patch fixes a real, user-visible bug: every run of
>   tools/testing/selftests/net/nat6to4.sh leaves a 'ns-peer-XXXXXX'…
> 
> --
> 
> selftests: net: nat6to4.sh: clean up network namespace on exit
> 
> This patch adds a cleanup() function and an EXIT trap to nat6to4.sh. The
> ns-peer-XXXXXX network namespace that the test creates is then deleted
> when the script exits.
> 
> > Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
> > Signed-off-by: Stella Stamou <sstamou@redhat.com>
> 
> [Severity: Low]
> Should this patch carry a Fixes: tag?
> 
> All lines of nat6to4.sh at the baseline come from the commit that added
> the test. That version ran ip netns add "${NS}" and never deleted the
> namespace. The script is listed in TEST_PROGS in
> tools/testing/selftests/net/Makefile, so every run of the net selftests
> leaves a namespace behind.
> 
> Something like this would help route the fix to net and stable:
> 
> Fixes: 567766954b2d ("selftests: net: add test case for NAT46 looping back dst")
> 
> > diff --git a/tools/testing/selftests/net/nat6to4.sh b/tools/testing/selftests/net/nat6to4.sh
> > index 0ee859b622a4b..8d275b6d78a61 100755
> > --- a/tools/testing/selftests/net/nat6to4.sh
> > +++ b/tools/testing/selftests/net/nat6to4.sh
> > @@ -1,9 +1,15 @@
> >  #!/bin/bash
> >  # SPDX-License-Identifier: GPL-2.0
> >  
> > +cleanup() {
> > +   ip netns delete "${NS}"
> > +}
> > +
> >  NS="ns-peer-$(mktemp -u XXXXXX)"
> >  
> >  ip netns add "${NS}"
> > +trap cleanup EXIT
> 
> [Severity: Medium]
> The v3 changelog says:
> 
>   v3: Set the trap after "ip netns add" succeeds, so a failed
>   namespace creation doesn't try to delete a namespace that was
>   never created.
> 
> Does the code do that?
> 
> The return status of ip netns add is not checked, and the script has no
> set -e. So trap cleanup EXIT is installed whether or not the namespace
> was created.

OK, set -e looks a good choice.

> 
> If ip netns add fails, for example with EPERM when run without root, the
> script keeps going. At exit, cleanup() runs ip netns delete "${NS}" and
> prints a spurious error.
> 
> If ip netns add fails with EEXIST because a namespace with the same
> mktemp -u name already exists, can cleanup() delete a namespace that
> this script did not create?
> 
> Would something like this match the changelog?
> 
>     ip netns add "${NS}" || exit 1
>     trap cleanup EXIT

And with this change.

Thanks
Hangbin
> 
> If a skip code is preferred instead, note that this script does not
> source lib.sh, so ksft_skip is not defined here.
> 
> [ ... ]
> 
> -- 
> Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215110149.39630-2-sstamou%40redhat.com
