Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797136812;
	b=0v620nuyNZm9E2DxixSXsVHPEY0pj+sb4wCfiIBDVd8FzE68peClkY0u1bL4/0GS/GLz
	 NnCqq8SAUBQKfZ0tK4MEKDZjoTfx2UI3iEewfp6otIwXYaePMHJnLvuuE+jJ4L3yazXuk
	 R1HKZn9Mfrule+zqFTLbPHycVFlkkxgztaOWcOLFNzrKykKCOxMt2lKyyYI3LRKNB8Dm6
	 WPwSdyZU1OgVJFOZSt8BB+J+qKCvJ1Ch0m9EgmsNCEGaJf4K00dlLC+K6i5XuBCQO5ycE
	 2aSC/tK52Qz7UTeYz5Mlzq0YyPttqjKg6bfMBK7eHr+gZHmsBg5lPqzwwxg2J5DD9WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797136812;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=l9SVjuGOjkkZm4AZ7Kf6i9q6gHY++QH9sZ6W2bEuX7Q=;
	b=35Lc/AX/hTihJvCWVxrgvKhOIHZDuQyjEZiv50LPHEnl7DpwUS/DEzpwKzRyt9sqUpZ7
	 VshAIbCoROuPlkCnTgKwaQZgRZb67A1cT6l4LbUZVtDjsPJbampuASSJxNouUllsWfJ9t
	 McAZsmpLsg0M2/sk2BLoWhcKhC01ChPLJtBP/acdG3zoRaZP2ikPnZspR8hKR5kpchW/B
	 pCeQYFuEXyhV3vg/nSI6iSOupKReo2qTF1xZyGJO1SWJNNfYDCvWvzYaakmlR8s7FTbIJ
	 s+c0btW7KPmawhURTwrbRBUHRWgU9WT4LHwXg9SSA745gqk7vUnwIZtlCdrZgQTcfCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d9CsRUSo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF807606A68C;
	Sun, 13 Dec 2026 04:40:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d9CsRUSo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0C331F01565;
	Sun, 13 Dec 2026 04:40:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797136811;
	bh=l9SVjuGOjkkZm4AZ7Kf6i9q6gHY++QH9sZ6W2bEuX7Q=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=d9CsRUSoeRBaTdq9RVYxVf6F1J1CFtuYY5Yj3Z5sZqVKq1Mw3YHAbp/qyqSrSrjPl
	 r8rZ/2ctvJhac8f5D/lqjNrz+Ls/iOj0fbytgm1XkOT/bsFmHqPq3FNhZ8DibyBvCX
	 +3Ls54YKA5OUIfuGichueicp1l55KjidbLB/4dVJie4vo2S158ESPXt8ul3nkogpLq
	 ZoS6AeKlrsN0vR8ThYRO8tKvAs8TZEoXo9K91KBPdOi8x3fI0uK4rZ46JiSPupXc40
	 aXGkT7eLwQ6zM3GJ/MFEb4EjNXPHvTPvCcwtUQYPFb/gFd2swjpCgQlwWjUvQPeYsG
	 saR5HsS5hZivg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96B0A3808236;
	Sun, 13 Dec 2026 04:40:11 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2] selftests: net: tcp_ao: test listen socket
 RST to
 a v4-mapped peer
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179713681015.1630761.2127162246201805690.git-patchwork-notify@kernel.org>
Date: Sun, 13 Dec 2026 04:40:10 +0000
References: <20261208103007.26866-1-dennylin0707@gmail.com>
In-Reply-To: <20261208103007.26866-1-dennylin0707@gmail.com>
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 davem@davemloft.net, willemb@google.com, horms@kernel.org, shuah@kernel.org,
 0x7f454c46@gmail.com, dsahern@kernel.org, rastislav.szabo@isovalent.com,
 netdev@vger.kernel.org, linux-kselftest@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue,  8 Dec 2026 10:30:07 +0000 you wrote:
> Test that a dual-stack listen socket replies with a signed RST to an
> IPv4 segment from a peer whose key was added with a v4-mapped address.
> 
> Commit ef3e21c61baa ("net/tcp-ao: fix reset key lookup for IPv4 segments
> on IPv6 listeners") fixed the key lookup for this RST, and a selftest
> was suggested in its review [1].
> 
> [...]

Here is the summary with links:
  - [net-next,v2] selftests: net: tcp_ao: test listen socket RST to a v4-mapped peer
    https://git.kernel.org/netdev/net-next/c/0ebcae705eb0

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


