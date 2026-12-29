Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798532388;
	b=h0ajwkesoQMlOOaf7dCrkb1JWucNvqwMZIcKmOnNnoxefiABkbuDm0v1A66bLzf78O1B
	 FLaLobBlNzwYqZ412NXAE9mDO7pOSQp8KUdOGYpcq68zOY6mWS4w9xgi0hd1z5evDtiXF
	 kBzxHvmFptf+i0HqJOgLuV5QzlzBNmM6HVJ2RAwvCokrsaqNdVBjlp5KSuFALrreAV9cs
	 FtN+6wzHPgJlxD5sMK3thn+NB6rus7BH17HUnp/x+tta5px59T/SikqLI/SAKM+Gfgraa
	 0/CTIvUBK5KXdvXPclXLJ6Q81uUQybdCCJt9/RhoyfSVkfzJhjznJoWnRVmX888u/rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798532388;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=eHPmzd5wk/gWAjfdiC2RlxNqEMegXw6RW5dJ802BiYA=;
	b=YxHywD19uj9i7yhx0WT0EY7BEmZOeg6pA3YNaNhaoKEAzxro4zEPxgduHhDSNyBFjrRA
	 tTyheb+IMoGqfuic0cRTZpLguZcvZf+VZ/4BOGb4QcYmS/32ieUAHxhqf2LQ+S1EvU9BO
	 a6kALP5HF0goLiTgrvrtiMIF8ojndKt2/bcQSHGdXIzDMHAugNfeti3q84Py4y28JsPn9
	 48fn601Zf0CUlpckZjPZs8Sz4bC1630yZPuNYcmUFUe6Th0UmBhMZQHcnyqGTHeRs25ub
	 aU1fCLCUrbPL+BMfpr/yk18c4SZ11c1UZQTPAcmWbV8zkDaDMXNIvDXDFPqfnTUMYsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=ztts4wllcjecvi6kroaw6uy3la.protonmail2 header.b=JhohA8VE;
	arc=none smtp.remote-ip=79.135.106.101
Received: from mail-106101.protonmail.ch (mail-106101.protonmail.ch [79.135.106.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8F12606A31F
	for <linux-kselftest@vger.kernel.org>; Tue, 29 Dec 2026 08:19:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8F12606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=ztts4wllcjecvi6kroaw6uy3la.protonmail2 header.b=JhohA8VE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=ztts4wllcjecvi6kroaw6uy3la.protonmail2; t=1798532380;
	x=1798791580; bh=eHPmzd5wk/gWAjfdiC2RlxNqEMegXw6RW5dJ802BiYA=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=JhohA8VEW0oaBejiAcKnJajMkGxOnMNvENduBDzTynTXg4q670ydDi3gUvmwFMBHt
	 OF2US4rZ3XiGv5Z0d8YUeu1RfeduqxeNPpzN4RPqI6veb/3+mzjwBxGuq8I00XaD4u
	 KVafalY3wMtcqFKRv/1o4D7Uwq//l9YyFJa6LlkH+vivcTSzU8FrBYDHzf10GyrFgX
	 x+Bw++3i7AoIHrpXNVi07JLZGFK0D3rkh2yBZZF1ZtpQ9JUjh0IUr6HjEh3oTwCHOu
	 j5UN0tfxkuCo3ecD9kunooPMr6y1u3C2UiH6kHhaqH+nja2HmyZrxazI9AJWi4poXG
	 wSxXOssRLbVfw==
Date: Tue, 29 Dec 2026 08:19:35 +0000
To: Ido Schimmel <idosch@nvidia.com>
From: miaomingc <miaomingc@proton.me>
Cc: David Ahern <dsahern@kernel.org>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, David Ahern <dsahern@gmail.com>, netdev@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net 2/2] selftests: net: check IPv6 prefix route selection in fib_tests.sh
Message-ID: <ZWwUu-VwsDYCQBBnXusUfnO7DyI2Yut1vBi5FCkPUrahrzWAjuiAkU2XDAd7Ohx-vZF0JZNI_dA_P9u8pdYVRl7xC-CW8EerEguEIySgj34=@proton.me>
In-Reply-To: <20261224165602.GB2673981@shredder>
References: <20261217-fix-ipv6-prefix-route-type-v1-0-069e2edcc502@proton.me> <20261217-fix-ipv6-prefix-route-type-v1-2-069e2edcc502@proton.me> <20261224165602.GB2673981@shredder>
Feedback-ID: 194061664:user:proton
X-Pm-Message-ID: 7f12140c7844c4da7986908837429991ab5aeee5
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
Content-Transfer-Encoding: quoted-printable

> Given we're only going to test with VRF, fold this function into
> ipv6_prefix_route_test().

Makes sense. I'll drop the non-VRF case and fold the helper into
ipv6_prefix_route_test().

> 'set -e / set +e' should only cover the setup commands.

Agreed. I'll use busywait() and log_test() for the route checks
and limit set -e to the setup commands.

I've also replied to the Sashiko review separately.

Thanks for the review!

MiaoMing
