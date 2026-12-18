Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.249
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579913;
	b=bME3oWein8+MJYp5yNnioG9XCCvRLhs8D5+02X/tXFKYsNcYFaYvfSyrW7OFLRG2/jNH
	 pbUVtFahZvi3kBj3C3ZDdlqCkkTUB5FUX+Ar56guLx7JDS/vPiDsHkrvR1y1zTJZnBD98
	 WQ3GlPbJsMv6e3EkziHLHx/4U9YsIozAKfB720Ibgi8rkRnF4bgxZkUH1BnK8NDl7C97K
	 3ix/EJMeaiHVgepiRHNzDLjWjUrPausPch05pq1QRjud9xLYvTMSVv2+l6nxFj9nAHAQF
	 3fiHAv3CcT8dS2P0vu7EjHtiXRDzsTaopYycDL9pb8X8cOqJQY5c96q9O37sGGrHVig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579913;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=NmnAfvzqh1M5+jVCmN4KGzel/YrQ4tJ2XSU4GRwhA2I=;
	b=zgHR9b5sF5ahCxMkMZNp1O4XMnDiPNJrFLZJX/GRVRB4iSXGtawait6klH0sj507yi+W
	 oPHeae+PD1mUpIZMOl7g/rwa+rd2fyvC22OsZqdRUBt0rTf89r51gD+Ysh4XfVsLrX88A
	 IEjMXsexrhRQ10AOaa7psj8GGe1q9DClv66oX9485Q/mbIhACkTZqKOFUqM9pRNzGlZYv
	 uDaBshjWkjj5wIFT43nBakctU4+keZuD+nAcNj1MGSpVDazdZTingWPxrVdUXltdxGZLT
	 4Owxao5LBS1GaNDYYYcj17/bqlk55iNSM8uc6pF/jn2HIw/K+nndAEyzP8ppiCVllqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PPuk0e+w;
	arc=none smtp.remote-ip=95.215.58.249
Received: from mta1.migadu.com (out-249.mta1.migadu.com [95.215.58.249])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78468606A336
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 07:45:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78468606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PPuk0e+w
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=UwK4nm98pRxGCNoZrseth7WlL/gCw9D8jkxRKLwiYq8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797579910; v=1; x=1798184710;
 b=PPuk0e+wYaq75nxHimcDJIm+2cjVzBHOFd/sWrbS74Ug3iAP5H6RH5Zdc/lMwSOhBB707tu8
 EWjvCQCvQ7ytr2sKjfrrQJnWkxAT83koGWGL5uXHXNQBj8Xa4Un9AQiyVT3Sa76CagiUoPh2moG
 5P+U0J1STE9IJTxmCyFREOzU=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 4f604abce8546cc0;
	Fri, 18 Dec 2026 07:45:09 +0000
X-Mizu-Trace-ID: 4f604abce8546cc0
X-Migadu-Flow: FLOW_OUT
Date: Fri, 18 Dec 2026 15:44:51 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Stella Stamou <sstamou@redhat.com>
Cc: davem@davemloft.net, edumazet@kernel.org, horms@kernel.org,
	kuba@kernel.org, linux-kselftest@vger.kernel.org,
	liuhangbin@kylinos.cn, netdev@vger.kernel.org, pabeni@redhat.com,
	shuah@kernel.org, willemb@google.com
Subject: Re: [PATCH net-next v4] selftests: net: nat6to4.sh: clean up network
 namespace on exit
Message-ID: <ayTkc0rfokDCkoYw@fedora>
References: <20261215110149.39630-2-sstamou@redhat.com>
 <20261217172743.116394-1-sstamou@redhat.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217172743.116394-1-sstamou@redhat.com>

Hi Stella,
On Thu, Dec 17, 2026 at 06:27:43PM +0100, Stella Stamou wrote:
> tools/testing/selftests/net/nat6to4.sh does not clean up the
> created namespace on exit. This was verified by executing:
> 
> ip netns list
> ./nat6to4.sh
> ip netns list
> 
> Fix this by enabling set -e and an EXIT trap right after creating
> the namespace, so the test's exit status is not overwritten.
> 
> Signed-off-by: Stella Stamou <sstamou@redhat.com>
> ---
> v4: Add set -e and exit if netns add fails
> v3: Set the trap after "ip netns add" succeeds, so a failed
> namespace creation doesn't try to delete a namespace that was
> never created.
> v2: Clean up the network namespace inside an EXIT trap instead of
> directly after the main test body.
> 
>  tools/testing/selftests/net/nat6to4.sh | 10 +++++++++-
>  1 file changed, 9 insertions(+), 1 deletion(-)
> 
> diff --git a/tools/testing/selftests/net/nat6to4.sh b/tools/testing/selftests/net/nat6to4.sh
> index 0ee859b622a4..5ea954524110 100755
> --- a/tools/testing/selftests/net/nat6to4.sh
> +++ b/tools/testing/selftests/net/nat6to4.sh
> @@ -1,9 +1,17 @@
>  #!/bin/bash
>  # SPDX-License-Identifier: GPL-2.0
>  
> +set -e
> +
> +cleanup() {
> +   ip netns delete "${NS}"
> +}
> +
>  NS="ns-peer-$(mktemp -u XXXXXX)"
>  
> -ip netns add "${NS}"
> +ip netns add "${NS}" || exit 1

Here is my bad. I just checked the iproute2 code: `netns add` always
returns 1 on failure. So this `exit 1` is redundant with `set -e`.

> +trap cleanup EXIT
> +
>  ip -netns "${NS}" link set lo up
>  ip -netns "${NS}" route add default via 127.0.0.2 dev lo
>  
> -- 
> 2.56.1
> 

BTW, please do not reply the previous thread when you post new version.

With that update, please feel free to add

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>

---
pw-bot: cr
