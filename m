Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796212807;
	b=4N6KPUoYLl2AjNF/C1noLS+Nz0c+C3lTh7peoh1PbQZzwR5atJqMEbDhxJ9yK2WPWqdl
	 5MDhX2jzqlYr9QZisrErjr5xN7grtjcgdmDpc9ZRcGDYxpWVFFn/Jr0ChzWH4fms4iHsM
	 miclh2N1ohzcJZESF3JYBxfn4KsKoda7VMDPjcBdn4FDr7KigAUbjBSbeax5avME83Fv7
	 3g/v3wsxONKvgPeEpGIhw1BnPs1JoTqsj93yjdu8BPNxoCKMrrHdoi24WJau9poVkRSaS
	 OiqLDMDR6XhfQEM2Sf9pclPJVasMYag1Xau9CSQyO+o9GrDlgKBXK8onxGkomSIbZUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796212807;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=TJEe0WHEDlWCMIEiOKCL1NqsJyN8hQ4nxqfETlZMDe8=;
	b=uX4AMzOBRmC2E/gD1BCa+cPTAqUxNwjPhYp6ICSyYAg/v0jW1gLLuO5kA20NR9iUXA+A
	 kBiH24aKTBr2Rj3N0s8o+skl9Exh22NRvmPVw7qY2UFtfKlF31VIB5fZTNOBdMXkm5bTJ
	 IbV9uWwAkQPLQzI71ZpVlvK/iJ/6aNgMaOklTeSidnuntBQmrERbDPEgQHbwb/VhbOwdS
	 NAZjCBMwWlQQWxd+SkQ4x5Ds1tngciUepq8DNE49vOZthoxhcXisxgY/bEmexdUC+ZcNd
	 TKvgXvl8gqKDMaxxQytur49zPljslLShxujmD1uNPKrgYtcYWpnYvS/860Czi2FSBng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="n+I48/a5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EF4F606A325;
	Wed,  2 Dec 2026 12:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n+I48/a5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B97321F0089B;
	Wed,  2 Dec 2026 12:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796212806;
	bh=TJEe0WHEDlWCMIEiOKCL1NqsJyN8hQ4nxqfETlZMDe8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=n+I48/a56RDcIGLYKBTQt40hFNrK8n4zvhQ7RUq2SOaoG5IM34Mnl+5nIivtlnEur
	 eBqr0NDzxilR4QY9y07aJQLdb2mRJWDyK/0JrvC1pkT6bV6YB4H7QjXs6YNF1xvdVq
	 ND4KOCAqyAnm29Qsa8vNkGb/6s5ODm7b+6BNMOCRAIhlnSEJe3FSiNqrn4u0KIn7V3
	 ytWBgwsAwod7x4vFT8+n7EU2D7NepseU5pEdbFtwKzlCbRhoiaRxsMQuP5bJZ/hW2K
	 gDpP9EIlx7WfJLmHru1h6XiCIuwWOdG5Q9Nmt3eebbKYR1vTgA6C35luIBgTjyT0QH
	 51Ie+m+7BrUNA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AE8EE3808235;
	Wed,  2 Dec 2026 12:00:06 +0000 (UTC)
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
Subject: Re: [PATCH net-next 0/2] ipv4: Don't cache a pmtu above the device
 mtu of
 a path
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179621280524.1410351.15854711120384258405.git-patchwork-notify@kernel.org>
Date: Wed, 02 Dec 2026 12:00:05 +0000
References: <20261124153730.56549-1-deliran@verdict.gg>
In-Reply-To: <20261124153730.56549-1-deliran@verdict.gg>
To: Vladimir Vdovin <deliran@verdict.gg>
Cc: dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 shuah@kernel.org, netdev@vger.kernel.org, linux-kselftest@vger.kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Tue, 24 Nov 2026 18:37:28 +0300 you wrote:
> The mtu of a Fragmentation Needed is cached on every path of a multipath
> route, but checked against the looked-up path only. A path whose device
> mtu is lower gets a pmtu above what it can carry, and its flows
> blackhole until the exception expires. Patch 1 skips such a path, patch
> 2 adds a test for it.
> 
> Split out of [1] with Ido's suggestion; the IPv6 part follows once this
> is in.
> 
> [...]

Here is the summary with links:
  - [net-next,1/2] ipv4: Don't cache a pmtu above the device mtu of a path
    https://git.kernel.org/netdev/net-next/c/c9a1d4867a38
  - [net-next,2/2] selftests: net: pmtu: Add a multipath test with paths of different MTU
    https://git.kernel.org/netdev/net-next/c/a91bfe99ddbd

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


