Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798652411;
	b=W8ME+L65ZSoE/v5NGp5nMTy4AUuOJc23gzKSJE+IKS8WJVMYYX/WNfDufZdeRKqr/l3u
	 1LLXvhFrwdDX3m1TBSJ6zdSp6G3UbR/60MHClHXWmWySPAmzquMNk6k6BNbCme9CjWmsz
	 9lD9QIFkvhQt7nG5boRqSuJUaGiVFfvWTe7Q9W3YAZiNrLNG+jLxBAD7+uc+c6izWEQa0
	 XImuEW+5KQvIftIvipsq419k3Zzedk1d9AHrFqWZ0k/JfppgP4X4HSwZTcYV1NL2axudL
	 DTa6I6HHfJTeXixASrRipeRzh/zim7TGwF7XCjajUvJhMRR6BhQf0d5qvOw2A2IG72Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652411;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=AMQ7VrwzWby4cqp+A1rrxI+tXGhzWSlv+T7KDtlwUao=;
	b=JU+7Dv8rYp0vB4Up2+uMKGd4dlaby33HznXJnnqAmV5anko/6oRewlrY3nXD7sfVtmOL
	 8SNUT85DKGV8neI9EtVfjhIo2cGuGYkr5j6m/gUU305gUK6wYpfdFFa37Z4kK6/7Y4pIq
	 Qyd+CzLuRWkgj14iPB0fOayIGLUVWAc7LTn8tCiZWfTuxQOF5iiMSfJc1SWoWaBbh0TdD
	 fFqed/sK61HX9BqtEmXooFu7eGAYwDJ5rbWo6V2P8IpySvfnXMSUqphQ+aMmGS4hSDDAY
	 W1ddAEd7LrA6douGAHiF9yJqEXk8gGJnTsIheiKOGFo/U/076vkqYOn0b88P7U9Uoaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eTa5LGF1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD23E606A698;
	Wed, 30 Dec 2026 17:40:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eTa5LGF1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8187D1F000C2;
	Wed, 30 Dec 2026 17:40:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798652411;
	bh=AMQ7VrwzWby4cqp+A1rrxI+tXGhzWSlv+T7KDtlwUao=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=eTa5LGF1puV71Gzt1htKT3NCt6Kfy9WOyuPgPwaw10kTBQPlQ/1McLcZXvDCAFS8b
	 IgvwckCVIamuBz0P+vYcUHdIJauqsv26pMlZ306FMIRfm0MHc3HyoUOMrHZcL0TCVE
	 XCgErVs1UmQ7BQot4y1TnMeq6L06Wbw7z2PZTjLy0bFj//AOkybxfUyV354eAwMVBu
	 RXVtbL6MhYLQjHvl8yAmvYGiU7at+SapmXuehXgvGMEP8fIO3h31G4qxHNO/0YRLMx
	 XeBFfE1tnRjMiH6HlWHx5cOstJDfncUrC5lK8VVOnV5WKn/BmzLYMxj1p3MkA6KPvm
	 ArMoZ1vHqVsXQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 79C11380820F;
	Wed, 30 Dec 2026 17:40:11 +0000 (UTC)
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
Subject: Re: [PATCH net v2 1/2] ipv6: ping: validate flowlabel ownership
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179865241003.3603518.13273583777772046546.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 17:40:10 +0000
References: <1797976411.203628.10527506025691342066-1@proton.me>
In-Reply-To: <1797976411.203628.10527506025691342066-1@proton.me>
To: Lee Keon-Hyeong <leegun25@proton.me>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 shuah@kernel.org, linux-kselftest@vger.kernel.org

Hello:

This series was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 22 Dec 2026 21:53:40 +0000 you wrote:
> Unlike UDPv6, ping_v6_sendmsg() does not validate flowlabels supplied
> through sin6_flowinfo in the sendmsg sockaddr or an IPV6_FLOWINFO cmsg.
> A ping socket can therefore transmit packets carrying a flowlabel
> allocated exclusively to another socket.
> 
> Validate flowlabels supplied through the sendmsg sockaddr or ancillary
> data with fl6_sock_lookup() after ip6_datagram_send_ctl(), returning
> -EINVAL on lookup errors. Leave connected sends without a sockaddr or
> ancillary data unchanged, relying on the connect-time validation in
> ip6_datagram_dst_update(), as UDPv6 does.
> 
> [...]

Here is the summary with links:
  - [net,v2,1/2] ipv6: ping: validate flowlabel ownership
    https://git.kernel.org/netdev/net/c/5b84b9539c69
  - [net,v2,2/2] selftests: net: test ping flowlabel ownership
    https://git.kernel.org/netdev/net/c/e5128bca0025

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


