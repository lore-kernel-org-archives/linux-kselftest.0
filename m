Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797693031;
	b=V1y1CECjFWoEwS3/bBIzRbzJ/AgUdJvL+26ZNxZhhQPIWpJ75N2jWGfTuw6coPOWDkv+
	 AvHJ72IPHDPDU7RrAbtP2CwBMNACMuZVu/Z4mP7dKbzq43/fw3qMVoRJceK/OOmmwIrPz
	 VqGJo8MwdQq0nU1t8/8Zx3Zu9vm+sTirA7OQhE8UYGDHKrVnHzo4JiSm+DccOhIAhcZRy
	 dM6lGCu1Pqc25/Rr6d/9WXd1d4LmYYzzTtmhh2Fn/1MbU4hJ20InwrNcjPy0QK+hEAIXB
	 oPSRpHmthNticFatcfJ+wsZU1WpJOdCZlAVH37JM5t5sR1FK1vhZYNdTgZ2mlEEt+QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797693031;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=qM2CY5jfLYxSwf4gH8Qlxv3/zR3Jro/h4Z03LOtc8SI=;
	b=ZoONobKTVZD9jLWhy/0B4dyyiHLzGV2jx6S6D15dJisnreoCd4X7cEMrH4VNgaUmOObi
	 Zf30Gh5ZFvTAFT91pTIEwSB4Mf5SJV3P+I8OLv8KZ0W5JLwgHUP03UXMhU+ueOzoNZeFF
	 jgMuPa/vP6EZtkWCTOxOD5OW1DFOxbmSB55RwthhmpAwFGdrmjIjhDVyYI0DnpMokQ30H
	 4wWaR7H4Y6bFm4dXyNs46Cyu2HlXMq7zdGsxld+AfR8W7W84RyJhlYj42Q+vbQLKD4/r6
	 7DUhfuN7IGwnVUVEocvKRgFndlNezaKOog8zpFzAMBNTb1vC4dats4JalWZ17amDBig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hNFBDxJ5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD577606A339;
	Sat, 19 Dec 2026 15:10:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hNFBDxJ5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A6571F000D9;
	Sat, 19 Dec 2026 15:10:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797693031;
	bh=qM2CY5jfLYxSwf4gH8Qlxv3/zR3Jro/h4Z03LOtc8SI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=hNFBDxJ5TsQgYv/CQNpRLREzdHjz+EfQdeZWkg8uW3Vekqdi0VEuxUn+GqpkCru/P
	 OtEtYQo938xZTkMa6uTg5l+bGOBLLHeh9/RU1zy2UmoG/qLHvIue5wQJoCvCJ/5Hpp
	 jDOrdU1KDwAK9dwHlMcDX/oe0RlruLVKcqpmjV5AyMksL3QSEfAX1z62ERjIDthLEu
	 wnP4pfnp538fKtpumKQPR47lAYLxnH2bXPxYAh3zXuZnDPSxv+tHNK5gnbAoaE/Ag0
	 vATsI44GDo8xLFugLcVZk0NocljuGmkcw2afklds+wOW4OpEl9HdIN3UXinWnI0Me/
	 QWqolGakuh25Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FADE39358FA;
	Sat, 19 Dec 2026 15:10:31 +0000 (UTC)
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
Subject: Re: [PATCH RESEND net v2] selftests: drv-net: pause: ensure the link
 partner sees the link when probed
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179769303012.2357254.10524149699512764898.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 15:10:30 +0000
References: <20261216090829.584729-1-maxime.chevallier@bootlin.com>
In-Reply-To: <20261216090829.584729-1-maxime.chevallier@bootlin.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: andrew@lunn.ch, kuba@kernel.org, davem@davemloft.net, edumazet@kernel.org,
 willemb@google.com, pabeni@redhat.com, horms@kernel.org,
 linux@armlinux.org.uk, skhan@linuxfoundation.org, bobbyeshleman@meta.com,
 sdf@fomichev.me, leitao@debian.org, matttbe@kernel.org,
 thomas.petazzoni@bootlin.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Wed, 16 Dec 2026 10:08:27 +0100 you wrote:
> When probing for the kselftest remote in the Pause test, we try to
> detect if it is directly connected to the DUT, or if it's reached
> through switches.
> 
> For that, we trigger a renegotiation on the DUT, and check if the link
> flaps on the remote end. The current implementation may hit a race
> condition if the link flap happens so fast that we don't see it when
> checking on the remote.
> 
> [...]

Here is the summary with links:
  - [RESEND,net,v2] selftests: drv-net: pause: ensure the link partner sees the link when probed
    https://git.kernel.org/netdev/net-next/c/e19cde90b3d5

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


