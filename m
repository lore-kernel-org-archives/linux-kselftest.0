Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797295219;
	b=ccZA+2Qa4M04FKo0O033l+L8nEqElnmnZpBP+amlhoO+gUTA63wHUB8F7LFUbILI5U9K
	 hRD3hIF4E7qc2z8mTgnrRfR/VjHTVv9ePTFfOQM7iDMiOJDh4zDUTr9vnOiM8ER9GqtYW
	 dNkGETwI0D/BY5QxqJmwhDrRL8P6SDGtV+rHNex9BvnwGvkBTI+fArH/zLrzA88jgpWnx
	 ZlKyFaPe3A1txyaMlDHmfSbPV+usbYleMj6HnP0kk/FJrSeUPZdWSo0oz1oDhYQ8qIwoZ
	 J3UeM0r6UyF0A+bY8AHWg0J48p8hBbtopJDPe59wiFyAzOBxaY8hbaFz0SV5APYspig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295219;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=pq+1MCbs3W7x4fsWZ8GI155ZPyUi4zQsGo44fT008Z4=;
	b=br+uDaprvvriA20pkfnUH77ormGOdFhmSAKWdFV+zj7UyKOberXC7V3P/x3zzKcjF9Yl
	 314n0tA151MSPOhB5wR2rVgPbvFgwlXYE70zKh3VbT0DeGmp1KarlVBD2vLuRpEDE+/A5
	 BR6ZYaeF4e2gvWctjH3X/5AHHqSFC2411p1WR7soRY1NoBfQhbxCUfpXmrYDNw1MQr3iX
	 FaXidCInskRN5ykocoM/RHW11xAiEXPk2UiP+6coHhJgEFoMvp4gAGitphuDVfro5lEko
	 TIPDyYbuqx9EkutoBSmAhK+LKmIJxLk43Bd8BIeWllC2rS5eolumy5yM1ewGbAH9ZfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jfs6EV9f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 803CC606A336;
	Tue, 15 Dec 2026 00:40:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jfs6EV9f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 246371F01565;
	Tue, 15 Dec 2026 00:40:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797295219;
	bh=pq+1MCbs3W7x4fsWZ8GI155ZPyUi4zQsGo44fT008Z4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Jfs6EV9fFfX4Z7WiLGqfjWsF9wywt6HVncp6zEWBs9d/yfSyRszFFvq5dH0zLZdzL
	 jY8fSfufpdDpRKdUlhtq7+Vw7+6PQUo9d9o2fvfNIERCQEtZHRCnKyeq+pmyZuBX7l
	 vLBTTNIxSq3N9BONjyPKWiObosbQKRgFGrtpcgWfE2++E059sNaw3WFn58cLoXiz4r
	 4AQyNNBSMkbOHWsVqizMdd/RUefX2GWZ+cP2nAkvezj3rdyHB0W+sH+KdEof5aaalq
	 w5qsAMrzx3QhWj7bgWoU2tt20SOlsPAHfmkAWqgJM+XTg3E+cyTFTGXU3LMXZOoH1s
	 45inH1bikfauQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA223805DAD;
	Tue, 15 Dec 2026 00:40:19 +0000 (UTC)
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
Subject: Re: [PATCH net-next 0/2] net: keep address dumps complete on device
 removal
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179729521764.3760603.11525928628898534855.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 00:40:17 +0000
References: <20261209072757.564319-1-yuyanghuang@google.com>
In-Reply-To: <20261209072757.564319-1-yuyanghuang@google.com>
To: Yuyang Huang <yuyanghuang@google.com>
Cc: davem@davemloft.net, dsahern@kernel.org, edumazet@kernel.org,
 idosch@nvidia.com, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 horms@kernel.org, willemb@google.com, linux-kselftest@vger.kernel.org,
 netdev@vger.kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed,  9 Dec 2026 16:27:55 +0900 you wrote:
> IPv4 and IPv6 address dumps resume each round from a saved device and
> entry index. If that device is unregistered between rounds, the dump
> moves to the next device but keeps the old index. It then skips the
> first entries of that unchanged device (all if it has that many or
> fewer). For IPv6 multicast and anycast, this happens without
> NLM_F_DUMP_INTR.
> 
> [...]

Here is the summary with links:
  - [net-next,1/2] net: do not skip addresses when the dumped device is gone
    https://git.kernel.org/netdev/net-next/c/f28aa6143392
  - [net-next,2/2] selftests: net: test address dumps when a device goes away
    https://git.kernel.org/netdev/net-next/c/2cf0a62bbef7

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


