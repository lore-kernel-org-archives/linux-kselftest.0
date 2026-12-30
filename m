Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798653010;
	b=v1ns1+z2ONkXtpWzB8XwSczrZ4/yDueLhMjtxS+qRJd3zQnb36YIZiCScd68ceUYTJZ4
	 cy45jo+Rsid4IPxjBP7Au4xSw5Wdu0QxTsBKF6YR6rGc9BUrXLKWFHdAgXXgvX75svgPH
	 dQz6ikGPgiGcZZpVeJDJRGiGVYW8HjvUM1j4xBywm/ZQUxspSLcRp+JqstU584/TdvNEv
	 qv//7ehzlVqL27IMg8Hg11GAUbZzTSBcTpCMYo4MAaJihA7tGNJ4gALyybGsTWJvlhShP
	 kAarvTQPWrc9ZhctfOa0uzB5I/dI7Qr8tOc1UyXvG+sjKQYAyfXHi6/oodjMsy4BNOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653010;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=l4YHXHSTMfsXv4xBWeygh16fPKyxw5NahMKepdSvnPQ=;
	b=SY8KddqOf8qYUqClq7jX6HSS2LOzhnwjj0P9+LdV9a1fK6e15yHjAY3fvmHDHLWWfoHI
	 Bz+eN6xV5CJPZbR6o2G5ZedebqgSpuidTLZkx6HVGwFeA7GK0TgvyiVc0fT0p60LG/Cew
	 IMjSwRqsbn1SPS+WXxk4XcooNvMjYvrJVv+TJ4kvtiYVAM823bx4nV/7fSjRVE3SgpzqF
	 g9H5bQqJHFFePvCcMYmgTwVXDXhyVDCZQGYjCs6ijM0jky2goWcBfhbKkssuRAkMYLfXJ
	 8WSIvQ6Kz9mXOSNPvGm/Gb07l1LK2DO+N5JMrahkbwk8LTT8OJ2t0ws4X7FizJjQ3yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nl6x5QWq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BE1B606A31F;
	Wed, 30 Dec 2026 17:50:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nl6x5QWq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 436B41F000C2;
	Wed, 30 Dec 2026 17:50:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798653010;
	bh=l4YHXHSTMfsXv4xBWeygh16fPKyxw5NahMKepdSvnPQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=nl6x5QWqfL9ivBR1IGK55PIju/CLBfb8VO0BcIWGPpiClUwWvUwoZvUQjVeylzcz6
	 dvUd702FK4ubGXjhmawf/wosptQLmTtkYjdnH9W894kYJBtUUkcXEvz0H2IfEMcaDe
	 sJ6zH92O6XVh3P9QCd6gV1QWw+puer7QiMIpwYjAytf198IT0GkDIcqBO63Ew5e8vM
	 zdqF5YcPz5rOI9PbF9XbjqXoWiAQacq5HEl/w5yc9ZoQK2731di6HzNkJUjbN3gDV3
	 Uehivn9WVBdwF9TuXBFkcMtAsJTJmgy4yLYbdF8Xj2Xg0Gx3t5MpSr7xFsZInFgF+g
	 +zZkCjh35Jm4Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3DCB9380820F;
	Wed, 30 Dec 2026 17:50:10 +0000 (UTC)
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
Subject: Re: [PATCH net] selftests: net: udpgro_bench: use IPv6 arguments for
 TCP
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179865300878.3607860.366354912766318380.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 17:50:08 +0000
References: <20261225093925.1144-1-goodmandqp@gmail.com>
In-Reply-To: <20261225093925.1144-1-goodmandqp@gmail.com>
To: Qipeng Ding <goodmandqp@gmail.com>
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, shuah@kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Fri, 25 Dec 2026 17:39:24 +0800 you wrote:
> udpgro_bench.sh runs TCP, UDP GSO and UDP GSO with GRO benchmarks for
> each address family. The IPv6 block passes ipv4_args to run_tcp(),
> repeating the IPv4 TCP run and omitting the IPv6 TCP baseline.
> 
> Pass ipv6_args to run_tcp() in the IPv6 block.
> 
> Run the original and fixed zero-argument scripts with a stubbed
> namespace driver recording the arguments. Only the fourth of the six
> calls changes, from the IPv4 to the IPv6 TCP command. The other five
> calls are unchanged. This checks dispatch, not benchmark performance;
> the actual network benchmark was not run.
> 
> [...]

Here is the summary with links:
  - [net] selftests: net: udpgro_bench: use IPv6 arguments for TCP
    https://git.kernel.org/netdev/net/c/52972f427f42

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


