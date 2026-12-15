Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797295295;
	b=Irb2T2xwFzCzgLMmMU1TsS0zSAsJzyKVTjTDJb865iF8s33HIWbIHMD+5lDsdIyRmZKs
	 bZZcubUs60wMGrCBqkd3z5R9mUwAD+yNZDWK1hTXUSOC1rLsES/A2lj3NIFQm+pFcmPNo
	 eEqq6ygaaijQ2+IjKq5APV+SNdWuu9UgJJRCVG8EvTwfg4Cv55fxQ16AXRYu42tiVfnse
	 BDGZdwG8fCrnvX3nYhQoAFxfrASgaaerZDgoe01j5G4ZrNUz+lufyRhU5xR13xHJ5UQbv
	 wn6xr0IME+q1Uywr03NnJ4VqRtrPq3w+HSEWvPYDOQAT+zK5QfVpSLOBlyc+4yqGqGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295295;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=k+fsFEZpTz79Zeg7OGcEAX4pNLlaQZGStbFbgzD7GGE=;
	b=ZxB8sEaqaEhREN5NPkbH9LSsd6MV5yNI+Gwgus+gycFBqgK95k/orZ6Lv9cO059cEjxb
	 tTgSOfFh+KMAiIK/5bUpGfPNrcoyDupr0YtuRro1EyAHPsNmjsiy1b2kkbnKallONKvmO
	 RoMYvNHruuoY6+Sa4Trha/dVKv9qOH1aZsdaBv4bA78nRrkQobhgCBIIjN4ugrEaC3kfq
	 TfDPVxGQ2b8/a6zpVAt3Xj1ktsjoCQruC4ZOZEX0jqwxtwLR7rr7Wt5wHRV7F6MqKDIVd
	 OqAuCA2embDZx0ZBNafRjI/Yt6LLSUX8QyMFMZfR9l0HQXHSnWe9Hy5p3+mqlfAkj4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dd1Np3ZT;
	arc=none smtp.remote-ip=95.215.58.154
Received: from mta1.migadu.com (out-154.mta1.migadu.com [95.215.58.154])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3D2F606A31F
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 00:41:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3D2F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dd1Np3ZT
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=MN3cSkgrNe44T6L0PGkUEi5+sGqVc9I2jpnJ665TxRM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797295291; v=1; x=1797900091;
 b=dd1Np3ZTXWSKs93egvutka3laIZCDEX71TqsKL8CQutYmgSTFrmgM6iNQMzyiKG8JORcXdaW
 6blhg8rqno43cwt+GSf1BHbyhoc+8QY4CVks9JFv3PYQh/TVUyHiAJMg5KqNt/WZieEmwVZPjYM
 /XjkTJnV73s0x4sqIE93vIfM=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 1806d1c5815903fe;
	Tue, 15 Dec 2026 00:41:31 +0000
X-Mizu-Trace-ID: 1806d1c5815903fe
X-Migadu-Flow: FLOW_OUT
Date: Tue, 15 Dec 2026 08:41:17 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Stella Stamou <sstamou@redhat.com>
Cc: davem@davemloft.net, edumazet@kernel.org, horms@kernel.org,
	kuba@kernel.org, linux-kselftest@vger.kernel.org,
	netdev@vger.kernel.org, pabeni@redhat.com, shuah@kernel.org,
	willemb@google.com
Subject: Re: [PATCH net-next v2] selftests: net: nat6to4.sh: clean up network
 namespace on exit
Message-ID: <ayCMrZAohDvgUHSP@fedora>
References: <20261211170758.91995-1-sstamou@redhat.com>
 <20261214140518.72466-1-sstamou@redhat.com>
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
In-Reply-To: <20261214140518.72466-1-sstamou@redhat.com>

Hi Stella,
On Mon, Dec 14, 2026 at 03:05:18PM +0100, Stella Stamou wrote:
> tools/testing/selftests/net/nat6to4.sh does not clean up the
> created namespace on exit. This was verified by executing:
> 
> ip netns list
> ./nat6to4.sh
> ip netns list
> 
> Fix this by adding a trap on EXIT that deletes "${NS}", without
> overwriting the test's exit status.
> 
> Signed-off-by: Stella Stamou <sstamou@redhat.com>
> ---
> v2: Clean up the network namespace inside an EXIT trap instead of
> directly after the main test body.
> 
>  tools/testing/selftests/net/nat6to4.sh | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/tools/testing/selftests/net/nat6to4.sh b/tools/testing/selftests/net/nat6to4.sh
> index 0ee859b622a4..f22c608c950b 100755
> --- a/tools/testing/selftests/net/nat6to4.sh
> +++ b/tools/testing/selftests/net/nat6to4.sh
> @@ -1,8 +1,14 @@
>  #!/bin/bash
>  # SPDX-License-Identifier: GPL-2.0
>  
> +cleanup() {
> +   ip netns delete "${NS}"
> +}
> +
>  NS="ns-peer-$(mktemp -u XXXXXX)"
>  
> +trap cleanup EXIT
> +
>  ip netns add "${NS}"

Nit: maybe trap after adding netns success?

>  ip -netns "${NS}" link set lo up
>  ip -netns "${NS}" route add default via 127.0.0.2 dev lo
> -- 
> 2.56.1
> 

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
