Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793627;
	b=e9nHMS1D61LNj9nF6eK/MqsEP7uWpfVEe+lI6nqU8eUhhsGT4f6atLpvav0hKcVVKuUS
	 phtd9ACtg7zvw1eIYvdSoOWI1kg5MpshG/TEZz2HWocCtgPgMDdFu9oHqXAIKGk/v9Ftn
	 c0u9hhGMRm9arBGDTiYcom3qEmnZ8eYT08IzBl9zhscZYb5ogsMJOdpUJHeD4WrqY5bDJ
	 3kV43v/RW4tBrpxO3i8jO3TBOrFhgqWkB9UtyS4F9IPhbR8vlhdJD2e+2ra/7+8+NWWcg
	 Ix1rwEjRb+ZWpjr/OG6FRi+6oGymAsv/CNd3G8jpse3nG/wQ0XkqLMEe3Y+X7OsKAGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793627;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=2k91PGDkyfO0Z6G/982p7icu5n8inoTDA+rLfnsj+IE=;
	b=AFMXU8UsfkhkYgh0iIzJkYHuBRbKzex3bx7ypou6LPsKs1vNC5wH2KkGEcd/XeYGIKyM
	 6B50BGDzC6IwimKLI3dSeNdnMAxHjRdOZ9d7AtEDl7qstn8w6hphyQeI44A8yVI3DTG0+
	 9c01HTtKOALnJlNoG58SlC+s78iQ2Sqv11T3fLjP7GySP/k3ed3ikbBWbXV2gLbkXPcE0
	 La2U1fxEOZmnhThj1qVXV/uFFDTpngtaaQ00w3TvXgxNayp0Co8ZKAIKxUKYRfTf4kj5G
	 Zv40jJ0v7SMfcbXCDymnKV+D1N5VoR+y0uoSuP/9HU/yn1d/FDgt/JFytCEXFeqOseQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aQ8C0PXD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49065606A32D;
	Wed,  9 Dec 2026 05:20:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aQ8C0PXD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF0171F0092B;
	Wed,  9 Dec 2026 05:20:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796793626;
	bh=2k91PGDkyfO0Z6G/982p7icu5n8inoTDA+rLfnsj+IE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=aQ8C0PXDHPOFLj/5ql+dLoTadFYMH3gtVLia+DtzwQzQcxqM5hbAXuaSp1nWs+zyC
	 UgPtV5XhOz76L8/SimkmNv1Cs1sUSeWzdRT/ivbJkjsApC43Ta60ZTIxkwkGmVRIby
	 C2OQzloMnItwMS8sqT83SvUoaszQLZsfzYC08jrkE19BNIpPOG5DV/YRt57H9DE0GX
	 T2k25zGpirI2pwZlULS5cAQvD0yOvvey0E42U7O9QORtoEfAh0JE2GWePvx9nMUaiw
	 v+CxUo4oY2wg/fkKtOX7uaEMFn35ayuR94pNL4ZK3mliHZzn2Zi6vdbjG/d9VOtfBI
	 yggcuzjgGxM8g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3EA23808236;
	Wed,  9 Dec 2026 05:20:26 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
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
Subject: Re: [PATCH net v2] selftests: nettest: reject negative and
 out-of-range
 values
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179679362539.1636849.4101944937261756589.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 05:20:25 +0000
References: <20261201133729.21727-1-zhangminghui01@kylinos.cn>
In-Reply-To: <20261201133729.21727-1-zhangminghui01@kylinos.cn>
To: Minghui Zhang <zhangminghui01@kylinos.cn>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, shuah@kernel.org,
 netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, horms@kernel.org,
 dsahern@kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue,  1 Dec 2026 21:37:29 +0800 you wrote:
> str_to_uint() narrows the unsigned long returned by strtoul() to int
> before checking the requested range. That conversion is
> implementation-defined for out-of-range values; on 64-bit systems, for
> example, 4294967296 wraps to 0. A malformed or incorrectly generated
> numeric argument can therefore make nettest run with a different DSCP
> field, protocol, port, or timeout instead of failing, potentially
> invalidating a test while it appears successful.
> 
> [...]

Here is the summary with links:
  - [net,v2] selftests: nettest: reject negative and out-of-range values
    https://git.kernel.org/netdev/net-next/c/35b09b51e3e2

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


