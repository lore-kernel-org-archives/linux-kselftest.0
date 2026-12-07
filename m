Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613611;
	b=RMgo9tv8f33XgBkDD6WnWYmRTUBbKuWoiNcG2aYasWE71BD3CjvgkuZdyULQsE2YPhHu
	 qBvryYhguCq/pFk+A+ccWwIb7RNh+MduxNNVFh2tvMtqOpZPz/Ib/Bpccsb9HxeaqXfLZ
	 Xze+bwvq4I5BMuRxMptSUZDnlJhgzn2rrM8YMqdGTAcp5QNpkEu8d8yXUYPgFPav13iU6
	 odXPxRYjddxe3p+Z4W3EufP6RzBXxlEtpPW9YXbptQuhrvc7Ncshc7Y5rEMai1R/3QKBq
	 V4Bfcepu74Ec17pdce79yh6m/vbJuFrel+GmHc8w936zD8SvHvSOQhawv6I+y8z4hjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613611;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=ZA1aUQvogFIwWJnKIuCitNfWs4lQxVDYWGcSFE/wplk=;
	b=elbJGZ5SrAYtNrkIFE3iktpDcFGQkbUAbQmca2gDhfW46DbzvzdHL5DdL13Phlqk8mUR
	 RGxl2cZ+t3cCgYB2SV+rQg5vngKiBtGL/wX5r1602LGBIKzaP2Y5TwaIbnpFNnOzNPYTu
	 uscK+X7Gx7cgcgPjmw+Tf21Oc2hqLfYKmGXASMkAiLRUW/dv6be+9o7mpNBgt1Hrf8Rrt
	 N7ISnsLXs4EWvdHlwAFiFD8S+AdjYc1zmPjQDdnNUVxUX9zCDMotXo0lmALCJtHvlnqLS
	 nUur074PgaLt8s9/nbOz7+1QgjMF4yN7yhZsw40RR4yu5ISJY9sSTSBY+0ZSzOwBB1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P652gNVg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 877B4606A32F;
	Mon,  7 Dec 2026 03:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P652gNVg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25F331F0093B;
	Mon,  7 Dec 2026 03:20:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796613611;
	bh=ZA1aUQvogFIwWJnKIuCitNfWs4lQxVDYWGcSFE/wplk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=P652gNVgBNI0FmYGfu+uSO0yr2jqbBW75E1JmKaR4my1E/uCUrvBNe/AOoOGhT1c0
	 zwnp2ZDYONk0kNoU0HsJGXDxnl33SPErJE35v3aUKjK5x/tysD5MYm63x14g/AUNfT
	 y26mH2c1zbUEsoNFFQObVpmekGxcAvqpSG5Q+zoxvpI1CFL5BZwnQJrspB+jf8OZf9
	 oYGwTkWA0DCE2Itlj4MCE/C1L6Ylw07JgxuBhUkV3d/+plnaGMwLkKFAfmj6Hq6f5+
	 ryRJtQB0H9nDfCX0f4uoFg3IRumtB2ykZxuR95Y2574l/AeRPnDX3/+E1AXzR0nCV7
	 dF1TqkzLvg5ew==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA2B3808236;
	Mon,  7 Dec 2026 03:20:11 +0000 (UTC)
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
Subject: Re: [PATCH net 0/3] net/sched: fix the add notification of matchall
 and
 cgroup
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179661360964.3364559.16147573356828974484.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 03:20:09 +0000
References: <20261130004241.4025907-1-dave.seddon.ca@gmail.com>
In-Reply-To: <20261130004241.4025907-1-dave.seddon.ca@gmail.com>
To: Dave Seddon <dave.seddon.ca@gmail.com>
Cc: netdev@vger.kernel.org, jhs@mojatatu.com, jiri@resnulli.us,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, yotamg@mellanox.com, tgraf@suug.ch,
 shuah@kernel.org, linux-kselftest@vger.kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sun, 29 Nov 2026 16:42:38 -0800 you wrote:
> mall_change() and cls_cgroup_change() do not return the new filter to
> their caller, so the notification for a matchall or cgroup add has no
> handle and no options. Patches 1 and 2 are the one-line fixes; patch 3
> adds two tdc tests that fail without them.
> 
> The other classifiers already return the new filter.
> 
> [...]

Here is the summary with links:
  - [net,1/3] net/sched: cls_matchall: return the new filter from mall_change()
    https://git.kernel.org/netdev/net-next/c/951a67a0612e
  - [net,2/3] net/sched: cls_cgroup: return the new filter from cls_cgroup_change()
    https://git.kernel.org/netdev/net-next/c/8dff40e7d68d
  - [net,3/3] selftests: tc-testing: check the echoed matchall and cgroup add
    https://git.kernel.org/netdev/net-next/c/714c569c7d23

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


