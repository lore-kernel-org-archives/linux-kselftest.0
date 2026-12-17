Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797478816;
	b=z+CRXE9UXMCfVdj2h5KEFQ68GbSsXqrnW1nGMcdJukQ8QS7gjn1JglhfqkYJsb+95ThP
	 h2jnEoXBAk3iyaSiixRsHMBieagu2yPv5SgeaXCroBBgJmwZE3ccMhMP9AopSbQPW7gjn
	 ecRw5WUdVS+9Sf8xjZuBybLTYH3zO1yI+b69+mJjRJ29CLVFSyApd6uI/z1lfHb6edj78
	 EjKJRFd90AJym7g8JQFBBZ7NZ6+V+1axzXtzx0Gr4elDRE98bbPYzjot+EPBkhr589ZrW
	 EM1YXFkmUOn7cw183sOvBfZ8YfJo2Cw/e8rHU9J4RfY6Ose27BnV4j4zCiMKDniZLxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478816;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=ZUTP6YXdK/KsQZ6aZhwYcnEwN6hPvUuiAqrNdZ12lNQ=;
	b=D6MAap0hGo3FOnZZZpXmfCg1sPtG/CTGIyDB47r3LhxSxHNot3fAEAzI/495D3yShfET
	 gpLK38vJsbClqJ19m0ZvCEuKhDc/TXfKJ+swjUH5b4u0VKfkEiSvarzC5sN9kdm0ANqek
	 61FMLjfp+MYigADbt9feQzjIH7qPaa3+uUeqltOongSEkNi+b/0XzjTithn3w5YwSEhJ1
	 FbjGBHAESbN/P/q6auiB8BmNoqBj4us/04A197zAJ2fIzCNqGimB9ssrJ3jwFUh+khdA7
	 FDe3nqN4k9Vboj0wnZeASPWQ7hel2t5i8gX5kfvmDen9lSgjQIJ9VNnlwRUm8O5Qs4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bsxLIVK/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCD4E606A322;
	Thu, 17 Dec 2026 03:40:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bsxLIVK/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 615B11F00936;
	Thu, 17 Dec 2026 03:40:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797478816;
	bh=ZUTP6YXdK/KsQZ6aZhwYcnEwN6hPvUuiAqrNdZ12lNQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=bsxLIVK/k0G2bDv27i72xwvvpwVOQCREfPb1vJW1lTnrEm34xKOzhxYPhpRaXVJiG
	 7p2VmbQa6gkmWI7anbn/berSLG0ThLA6S8un2e4fHbuU+b4eCWuezvv5c8pz1O5AH4
	 Zl/UDMv+B0OB7ISVDZex4hZ/Bu5dW/BfaMjDcmbSlsRcQ+nbj7FCEo2t2V0U4yBe8+
	 KPuJ9He8PqSsC4hAyYgb7DnrkhXQDGKVhIO2aHTrJ8f1ZoJznG7xD0m7b0TLogAZDf
	 FewgXyRFfzxwd6kfpKiNXFLRCX7kHsjmXbj6IiShd+oTzyTsib9OHHaq9i9vrl9r2R
	 5V+WS9Cnnd12Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59B133808236;
	Thu, 17 Dec 2026 03:40:16 +0000 (UTC)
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
Subject: Re: [PATCH net-next v3] selftests: net: test IPv4 and IPv6 nexthop
 fallback
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179747881489.2097651.9072754209844525221.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 03:40:14 +0000
References: <20261212125127.43075-1-yifei.sun@inria.fr>
In-Reply-To: <20261212125127.43075-1-yifei.sun@inria.fr>
To: Yifei Sun <yifei.sun@inria.fr>
Cc: netdev@vger.kernel.org, idosch@nvidia.com, dsahern@kernel.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, shuah@kernel.org,
 linux-kselftest@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sat, 12 Dec 2026 13:51:27 +0100 you wrote:
> Check that a lookup bound to dummy0 selects the preferred route, while
> one bound to dummy1 falls back to another route in the same trie leaf.
> Cover both a shorter prefix and a higher metric for the same prefix.
> Run the same checks with legacy nexthops and for IPv6.
> 
> Signed-off-by: Yifei Sun <yifei.sun@inria.fr>
> Reviewed-by: Ido Schimmel <idosch@nvidia.com>
> 
> [...]

Here is the summary with links:
  - [net-next,v3] selftests: net: test IPv4 and IPv6 nexthop fallback
    https://git.kernel.org/netdev/net-next/c/119b80dc521c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


