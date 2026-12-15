Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308889;
	b=lR3pyTmp9oO6bTUw0xFNr6N0M/8OD0SW+OjfUzfAW5m5cPxA6ZWduizLz2CwBRQSnjxt
	 VbhjdEoywPxEJ3gPnDldtkDbI91gE+3hk+Za6TDsp8Fny9Huw2S9wC4iB0rCvGMa5HD2y
	 5di/9+jHjbq2iFOVGAYXLeXmd6+mMkt67VOkK15wRG7dDGtP+HmLYAFvdS/1ea+y+I77+
	 JcGQTlwDwN8riYemGlvg/pjCE2APdGRsoPmy6eUMDjNhupvEahnTnrZKxMyT2n9cIPiTO
	 Al0qLJxromYultNw+1GatwsKzluxi5UyJOEIr0BNcTpxaYE5M5svjTlBFnrt+fjzKhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308889;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=QVAUD9qjuPHvffbaUPxsdsBUzyDiq3GLg/jqNkXfAUk=;
	b=kJdCASNhCGaJuLkAQubsI6upSEun+96G22p2xUNwph1gY771q2mmVhgagqZodCz/BMOg
	 fMWaaxRMTy4A1+t5rI1DYvwy754kFIbErkEdV87pzn9o5D/aFt4QbwyXNX6Fw68lNyo6s
	 YSknDXwyM43zxTBpH41QLrz3Nm4WnjdhNo3Td4czrM6A9g0K+00ykaZLyawDCKVlMo/ig
	 lrGk4FXgvtXCW5HaI1U+TZEq2qvPL12bvRQNT8/KMQJVPoDjYZPhqBHCWrU/XIfXavmhZ
	 f+7jTZ9po+xFVeXKQbX/0O5Oxfw98tYJ+mxi8GxEOX9qQThwPMRnavJD4UdnbkCOeyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XdyndEh8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5179E606A32F;
	Tue, 15 Dec 2026 04:28:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XdyndEh8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDC661F0156A;
	Tue, 15 Dec 2026 04:28:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797308888;
	bh=QVAUD9qjuPHvffbaUPxsdsBUzyDiq3GLg/jqNkXfAUk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=XdyndEh8TiWdQ+3qR5AP0gvtG6RXdYr2POTCMgcQsKavqWrhBKbKXkS6D7+12zLiI
	 BU/FnESOq2TLuDkx0KnQR1y8a/DWlr85BqOqucViFHqOq9JqQpsHMdBF2ZVpUpoJ94
	 apxXyrS5z75v+K695ET6BQuajBIzNhWyTNyCJJVGCDfio9xZ7B5wExFPR4xetyJsYW
	 ZRgj9zqqIPUyDiY9HBToDqcSYTMeqYkZA24ksp7LhMdpjw3sSVrmV8dLLO5FVBAqkI
	 BZWmsiuweFH3OqGHFxikdBPSSVvblzHL7QIU5+I80zbl55gt17+fhAvsMI0dSzzEe+
	 r2R2RXzNm/nLQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3C6B3805CF3;
	Tue, 15 Dec 2026 04:28:08 +0000 (UTC)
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
Subject: Re: [PATCH net-next v4 0/2] bonding: reseed the ARP monitor when it
 starts
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179730888739.3852554.10829698759662595980.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 04:28:07 +0000
References: <20261210-bonding-arp-reseed-v4-0-9c4f41d83123@well-founded.dev>
In-Reply-To: <20261210-bonding-arp-reseed-v4-0-9c4f41d83123@well-founded.dev>
To: Ramses de Norre <ramses@well-founded.dev>
Cc: jv@jvosburgh.net, andrew+netdev@lunn.ch, davem@davemloft.net,
 kuba@kernel.org, pabeni@redhat.com, jbohac@suse.cz, edumazet@kernel.org,
 willemb@google.com, horms@kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 razor@blackwall.org, hangbin.liu@linux.dev, shuah@kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 10 Dec 2026 14:01:50 +0200 you wrote:
> The ARP monitor timestamps are seeded at enslave time. When the monitor
> starts later, those seeds can be stale and the first monitor run takes
> the UP slaves down. This is the follow-up announced in the v5 cover
> letter of the last_rx series. It targets net-next because it builds on
> that series.
> 
> Patch 1 reseeds the slaves when the monitor starts. Patch 2 adds a
> selftest that fails without it.
> 
> [...]

Here is the summary with links:
  - [net-next,v4,1/2] bonding: reseed the ARP monitor when it starts
    https://git.kernel.org/netdev/net-next/c/7c6fa6af9309
  - [net-next,v4,2/2] selftests: bonding: test that the ARP monitor keeps UP slaves when it starts
    https://git.kernel.org/netdev/net-next/c/ef0551d7bdce

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


