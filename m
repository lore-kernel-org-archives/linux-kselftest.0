Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795974015;
	b=W9VDB5Iw2TyKtMo7rpH6mZYsKkVV2Tpwkqsbprv8SLMIHspX3wCbVKZo465luALYDuKP
	 JqhMGhmEMqknDqkwDppGV9ofOjecpsxtwWKwad4lcXDVPPlqrN5Llos6DtwrW9JW3MrdC
	 ymJHslaipu5DL4A6NQcnmJBk7JwIY7UL5K/v2ggCBlvCt0rcJvORKoiZpLde9yqToQgNz
	 SJ6AHrYIhcZJrzvS9xMER14jGv/rqmqQq4Cqc0D/lgAUOwISa1C4O/uDuo+JF9BYovvV3
	 +Wal7o2gfEiClbKsS8C2qbD0PTTNBJAn32Ls8a9ZqZbyRSKtEfBoZTTpD861n8kWHYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974015;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=mAii+6nfQ+SGLgAR7UPWZTWITB4tlxzHqr0mvPecvYQ=;
	b=jyjm6SP7aukR3UsfSSV1vl4Q2yzZ0kIQiRPNfvG1V3cZMmjmYiUdnyb9kXjk5JglDsmF
	 n9KH0xnLikjfarOlI2+JY6mkw7g1VNA1+qZ5y2L7ar/DflJ660tD7s3ujo7QmHz5g0tDP
	 kHNbTw6CohFXxxaAHZYdt8/aH+Mu56fXusrukJWrdhca2kth7leA+4yqY4gBFGhWubifs
	 WOUou0q4JsjD3V6bsOxun/2G8XMlfb7kUoKA/pk/diy6+nnlY562avPYaQ+WchfFK0sa/
	 qtU6b61yDPbAuMl78dSqnvpEZEs+vmfyK5TxU1z4uQlbHXNocAC6xF5GCgTPbHFUIMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AqTe9RXL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8017606A697;
	Sun, 29 Nov 2026 17:40:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AqTe9RXL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7941D1F00930;
	Sun, 29 Nov 2026 17:40:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795974015;
	bh=mAii+6nfQ+SGLgAR7UPWZTWITB4tlxzHqr0mvPecvYQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=AqTe9RXLMg/FdArxjIXRm0Ssb64s0uHiECl00fXzMFd8/TWTSqpYbkMzlLrh7HANG
	 //3JYPXyqMAfdNIgERwUEtzJ8/sxhkuflkJ7xKg1ZeRd6Dpfg3nLzhkGG1NyP+cbWs
	 MVLdMnNjhJ/0h1GCRJ4/VPaB8ZNwShSHSosFqWRkyd4h5PZocAFlzYv/WwHCHPdGK2
	 sT8GEmVbg0spK0BsdTFBYlUom4UN+mVyJGsKM4qTVQRKwj8hAWwz2ZgyryVqXtrjtR
	 9miWiJqtOedfGTqKcqZPb8qHIgvJHg6KEi4SEV2a7BJ5/5xaYw7the+zgWJqgwm/xW
	 9G2+172i9396Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 71833392B1FE;
	Sun, 29 Nov 2026 17:40:15 +0000 (UTC)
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
Subject: Re: [PATCH net-next v3 0/2] tcp: document and test MTU probing black
 hole fallback
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179597401393.2373400.13434915711260044374.git-patchwork-notify@kernel.org>
Date: Sun, 29 Nov 2026 17:40:13 +0000
References: <20261123-tcp-mtu-probing-doc-v1-v3-0-c288c2df9666@gmail.com>
In-Reply-To: <20261123-tcp-mtu-probing-doc-v1-v3-0-c288c2df9666@gmail.com>
To: Yongjian Wang <echoowall@gmail.com>
Cc: corbet@lwn.net, kuba@kernel.org, edumazet@kernel.org, pabeni@redhat.com,
 davem@davemloft.net, shuah@kernel.org, ncardwell@google.com,
 kuniyu@google.com, rdunlap@infradead.org, linux-kselftest@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
 netdev@vger.kernel.org, skhan@linuxfoundation.org, horms@kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 23 Nov 2026 19:04:08 +0800 you wrote:
> ip-sysctl.rst does not say when TCP detects a black hole with
> tcp_mtu_probing=1 or how the MSS drops afterwards. Patch 1 documents
> both. Patch 2 adds a packetdrill test for the part that had no
> coverage: each further retransmission timeout halves the MSS, down to
> tcp_mtu_probe_floor.
> 
> On x86_64 KVM, the new test passed in IPv4, IPv6 and IPv4-mapped IPv6.
> Variants expecting no floor or no halving failed in all three modes.
> 
> [...]

Here is the summary with links:
  - [net-next,v3,1/2] tcp: document black hole detection for tcp_mtu_probing
    https://git.kernel.org/netdev/net-next/c/5b3285a6df3d
  - [net-next,v3,2/2] selftests/net: packetdrill: test tcp_mtu_probe_floor
    https://git.kernel.org/netdev/net-next/c/6abfb1071714

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


