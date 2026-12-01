Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796094017;
	b=S+2bVItm4xSoOJArwg6KsL8IQVNvlVy/iH/TU6ofLQ5i9ZsRZoqFJxvOgYv17QrzaxLB
	 07bQ4LlImTW5c5aj4tgt/aCgzGtgUZYSPDuMKIVLBvJLb2Wrsngh1HScwGV8GfMpugpGx
	 IHHYLF9irBdIrVuqwXzzkZNaDfw5XoYHBGm4ONhhStDKopbrp9AdjndGurJ7iPZPmLlV/
	 IPz3fB7YHIBNDIcPijxzGxNQqk0PjMG6z54DEE0+kXD/8NposE5qn/m/lT9MhyMCDO2qU
	 IeU4+hQXC+PatMaq7OJsFzTv/5K6rmWk3pE6zgc+cgvtkKECfbfCMw3inLfHpqO+ibA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796094017;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=KaSLIcBKEoftCwzLROheVbgx7T3Uv/wpT8FOCm7UE8E=;
	b=zs4UDrBdEepuVkifeJdW1kxbbi+uuSpE9S5z0ynKDfB50LKciLqJ8SFRTImE7AzzY3jk
	 GY01xFlY0UqY+wrhEEka3W9zbojf/8FvfA79OoYXLNDEKBwg+XgE/o//4MVs2gBNpoqrr
	 w5pt3TtMj/SoGuAW0W9y76j/26alF3nT0BoCFbgw+MECHRY/o3tpOR4Npi6vGQslae/Md
	 XvyvAhNFzeHHtVupwaLPGmqJbfnzX9BHyzfKDCDAteFQJiqWjEoxn/WleE5KHSssb3nCD
	 xNLdMK/eClPVxtBIoFEz3/mz7mcnZwDrxG9uIe1qEXPBVoiYKIZeHJMxLh4WGOzasNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Pkg+/cDi";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67209606A32D;
	Tue,  1 Dec 2026 03:00:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pkg+/cDi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F1D81F00899;
	Tue,  1 Dec 2026 03:00:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796094017;
	bh=KaSLIcBKEoftCwzLROheVbgx7T3Uv/wpT8FOCm7UE8E=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Pkg+/cDi5Nj7jXDB9ZdPSL0iZvNjG+kWAKF3gSQsmggYNN6ZlWJGLWI1j+hTaRYbz
	 n6FNM4kzuhSzR0OsATIY+0V8qDHcKyq4b2ycVZ3cPRC4dMAtlMsjHvz3BJ9bAoHKCv
	 IHIZBllThxsQI4VQbIk6FA3zch/U9+fU877UXaN5Hmerytv+MVQdjGp2yC9Wz6j1s6
	 D7+DQFdDu56cb5p3vkP1R1I9PHGE9P2UYzklCb7X5AG8rV0LZ26USegKxYSG46lZBK
	 4ZXJqVfn2DvNBwXWn1OHDZkGlmBIEiHYxo9Wo/j0BrpK2LW6UylVnUNXzuxFIZyybh
	 0V0o2B4ZFlJtw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 348D338068C0;
	Tue,  1 Dec 2026 03:00:17 +0000 (UTC)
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
Subject: Re: [PATCH net-next] selftests: net: py: preserve existing namespaces
 on
 creation failure
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179609401574.4152033.3621586004100834773.git-patchwork-notify@kernel.org>
Date: Tue, 01 Dec 2026 03:00:15 +0000
References: <20261122154845.1272203-1-xujingjing@cmss.chinamobile.com>
In-Reply-To: <20261122154845.1272203-1-xujingjing@cmss.chinamobile.com>
To: Jingjing Xu <xujingjing@cmss.chinamobile.com>
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, kuba@kernel.org,
 edumazet@kernel.org, pabeni@redhat.com, horms@kernel.org, shuah@kernel.org,
 willemb@google.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sun, 22 Nov 2026 15:48:44 +0000 you wrote:
> NetNS records its name before running ip netns add. If creation fails
> because that name already exists, destruction of the partially built
> object deletes the pre-existing handle that it never acquired.
> 
> Initialize the owned name to None and record it only after creation
> succeeds. Successful creation and context cleanup keep their behavior.
> 
> [...]

Here is the summary with links:
  - [net-next] selftests: net: py: preserve existing namespaces on creation failure
    https://git.kernel.org/netdev/net-next/c/4d93feebb538

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


