Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797732625;
	b=Ujo5ZkQSjxYhejmv3ccZyAWh230ro3X5kTMii9AXKgTqrc4y0+RL3f63kLbu/oeasSIB
	 3cKIP/NmSG3mH8zt5L1+XZln+9wDW7jc0veUEzH4TiLya8UYLzn05bPfg2IZBqrD+EBVx
	 yNdCRcwX+pJ9MaxDdM0TsfNIjQjh0lPJAI4fJA/UZUOu0jz5FRJMhWQUI+4muKi0sCs7u
	 6oPns9dcwLOe4L7RQP5TYM1uvo2aNUUZzRIXCvlhLFZcZ2oeccyw4nICmPB8fzFUibvd+
	 RHmzT9XcwUWfFDdtI0epPVXJOIvKKtS9QqT6y+KQ/xxOasPIsJTjCsLCoh53fdjJCNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797732625;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=vmZlT4NplxkHQ5thtyK2TNr34R/xd71tfrDNIaGOQDo=;
	b=gsydxUMWHxsYZ3YHuCkM1kCGU5hMbLngNOz6NoF3OuntxM5MZwkJalz2I0taHAkq8G5Z
	 Up0/kId/ShKf4u0VO2ygtXwdSR0Vwzj6DawNRFzJ4abDb/GlGg/y7zkRBpCCNM8iWkC6T
	 2wS34gdwGq6+kHFan1cPAh+pn7/Pw2SF3kbbg2ObKlc+9XmimZUZlLV8Du3FGXtagykt5
	 YbIz/CtjS0krX//JMJ9Lr3+Z1TutHaoUycUxMoNcAl45wHKHbSDASqGJ0MdZLIBdkKlOP
	 3nTACxLhtA2SF6rtnFVnm2ojBx45dFoFp5wP4ojkzWqNPng6PPkMVmBIKbUXoG8ygkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gmTiPXIV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A338C606A333;
	Sun, 20 Dec 2026 02:10:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gmTiPXIV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CE231F000D9;
	Sun, 20 Dec 2026 02:10:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797732625;
	bh=vmZlT4NplxkHQ5thtyK2TNr34R/xd71tfrDNIaGOQDo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=gmTiPXIVOjOHvJX8JRgo5MxvRoD8e/gqhJhJ/e37FjkWgVHlSKblq/XSrt+/ZXkki
	 ujX9V5cVbvIY5r4Jd5pgHf33JR915XnpmpzjAdHLsRemxSjzEIRns+pTIjohuC0Ip+
	 1AjFHqFQtFKBoCBJ5+RieE0+WB1dpNK5nLB5ZD2c8ut7VRfYWzTWWMxMWAtgqqs0ua
	 Rr7QRrT6ZG32NHxUCB3URtATRKZJ75xBLZQPu3/mw4ZYRWhWjSjy0GPLSqF4DVHtNK
	 PAECImSszZLoaOzjsbJ0VfP4AB1XqyKkvRUnwv54OjheJvwV6O0zLfPcFV9von8Qjp
	 RDA0jDQDK89tw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32B3239D5FDB;
	Sun, 20 Dec 2026 02:10:25 +0000 (UTC)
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
Subject: Re: [PATCH net-next v5] selftests: net: nat6to4.sh: clean up network
 namespace on exit
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179773262362.2575760.4206348081030877637.git-patchwork-notify@kernel.org>
Date: Sun, 20 Dec 2026 02:10:23 +0000
References: <20261218104154.38557-3-sstamou@redhat.com>
In-Reply-To: <20261218104154.38557-3-sstamou@redhat.com>
To: Stella Stamou <sstamou@redhat.com>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, shuah@kernel.org,
 netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
 hangbin.liu@linux.dev, liuhangbin@kylinos.cn

Hello:

This patch was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Fri, 18 Dec 2026 11:41:56 +0100 you wrote:
> tools/testing/selftests/net/nat6to4.sh does not clean up the
> created namespace on exit. This was verified by executing:
> 
> ip netns list
> ./nat6to4.sh
> ip netns list
> 
> [...]

Here is the summary with links:
  - [net-next,v5] selftests: net: nat6to4.sh: clean up network namespace on exit
    https://git.kernel.org/netdev/net-next/c/9e4f86fcf452

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


