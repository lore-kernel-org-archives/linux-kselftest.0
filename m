Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797295213;
	b=NLkJyf5td7LwICjTeK9XGvRTF5JBp8clpSqI6SwvqMY5DP+xv14vf72YXNCOiHFTGNec
	 luIPYQKwHpkYoy91FBioKmus4JyMJtaEKGAbtIkggEhYtYiwN2yHpJ5IAQGATSphQcpf/
	 fQ3x3wJqsHecI0+1RWmnbYsWWQcpiL2mGbgUuJHB7o2Txq6xy5lKdcdFupL8jwJdX7akR
	 xk3dKvlyYY7dgFVAws4c0l+5zisMXE7gGSoorLL9xazBdk4zXjjygmefh2MCkiQlf7sLd
	 XN2/87w73vionibiel9XupUR8nuLKGnyblibP0kypvZdeUZG+8NNAQz5QZQjLUT3Ldw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295213;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Cwbo1eRFkRQ6X1yYRq0reuu1x79sC95QOXcnlUpAOKs=;
	b=Z6EbAOt4J9jNMiZyjk1KdY3xbB51VmT35i/k/cxn/KoM4bM5B50BF/iymMODlAIbVhMD
	 RhuwUnhjsOXiZAzGyjHYQB9HKI/PYSIuIfdsb+zkr/ET+A9D4DcdjaSe9xZC76FKMlJuH
	 K9uA4F0Bg1JJx3lQIjICqIyiJCawdw6ApKky5mIjB2OP/F4XNBAFFOjr6je7Rv0Yz/S55
	 hpgIN4P/L5/urLrOUkoDqgSOQes0WZOzBHc1LTTgHXiHt7aBBhVcXrS8P3XG8rgiwJ5bH
	 F5T12DPXVjeV3XEalifpH2fOA/KO7bOsMUy/9jLDo0mBaKmRTfN1pi+rmtWjE2QtIBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IR8D5xjF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93751606A329;
	Tue, 15 Dec 2026 00:40:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IR8D5xjF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2658B1F00936;
	Tue, 15 Dec 2026 00:40:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797295213;
	bh=Cwbo1eRFkRQ6X1yYRq0reuu1x79sC95QOXcnlUpAOKs=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=IR8D5xjFLiCBTXU1LkDP3OqyOpf6xyERkPQgztUc/+LP4ieAKPtWALLxYFKhZjbVZ
	 43MHtWTA12TaiFtZDhGLq9+YL06CpF9td8G9/+sakBN4qmviK8l9dGDwTSZeBd1wdP
	 hF2BeaAsoIrpMqI3/YpCGmSDCqxmOGqdfvTv0qbz965JvmwmI6gzuePCI98lZiwv8r
	 9mJgOt4wO0H4T3o8VMr/YPRgF1CJY8gUw+ARzQWTbTmVBpd7NgJqctm4/kP+zrweYy
	 4zuVYeTRxRTBi0gCL3WH8HYYd4kRGkDnuDvRQJidXW1s6OQxTJZrFw76MDIZwMPMuI
	 W2HTe6OTDtErQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA403805DAD;
	Tue, 15 Dec 2026 00:40:13 +0000 (UTC)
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
Subject: Re: [PATCH net v2 0/3] tcp: fix zerocopy leftover copy and mid-frag
 recv_skip_hint
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179729521164.3760603.2163211152268661453.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 00:40:11 +0000
References: <20261207215739.3458898-1-tavip@google.com>
In-Reply-To: <20261207215739.3458898-1-tavip@google.com>
To: Octavian Purdila <tavip@google.com>
Cc: netdev@vger.kernel.org, edumazet@kernel.org, davem@davemloft.net,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, ncardwell@google.com,
 kuniyu@google.com, horms@kernel.org, arjunroy@google.com, soheil@google.com,
 shuah@kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon,  7 Dec 2026 21:57:36 +0000 you wrote:
> When TCP receive zerocopy is used with copybuf enabled on skbs larger
> than the caller's mapping buffer (such as GRO, coalesced, or BIG TCP
> skbs), two bugs in tcp_zerocopy_receive() cause sustained fallback from
> zerocopy to copying:
> 
> 1. After the mapping loop fills zc->length while >= PAGE_SIZE bytes
>    remain in the current skb, tcp_zc_handle_leftover() still runs using
>    zc->recv_skip_hint (the remaining skb length) and copies copybuf_len
>    bytes out of the next mappable page, misaligning copied_seq mid-frag.
> 
> [...]

Here is the summary with links:
  - [net,v2,1/3] tcp: avoid spurious leftover copy in tcp_zerocopy_receive()
    https://git.kernel.org/netdev/net-next/c/0c4c1066d3ed
  - [net,v2,2/3] tcp: set exact recv_skip_hint on mid-frag in tcp_zerocopy_receive()
    https://git.kernel.org/netdev/net-next/c/7540dae3756d
  - [net,v2,3/3] selftests: net: add TCP_ZEROCOPY_RECEIVE leftover and hint tests
    https://git.kernel.org/netdev/net-next/c/475d23f4ca96

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


