Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181010;
	b=mZewEcldxn6pGZ7583sjgr7lKZzY6grbiIdUmNk2Qs9wthVhIn38nWJkNFdApW3jAum1
	 zxJ9DySZtGYcDnGmjINmR+zApbw2wfGXrAswNVAVE/Jq2KW6OZ7rgPRbIhIUlaIXvRXXV
	 vOuyR7oXviSSCPm/uKNAXfOJi/j8dVLMTsSOjtFM8fFUDJ+STyaVYbiQ6LrgWpAImUGtA
	 uQlQD+aUsVKCzKMsR+7XwteIVJNKQnXySxIEwgweXkpEb4z0x/DGM8Kc8/XZmcOJaK68/
	 6Dd/4UV9TAPlE6z/OJZZ1PF9kJPiFzCOoh3B7rI6YN8zyBbbZu14rXw8AIAPayNBH3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181010;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=GVDhFFhCWbRRegAFz4yhMgUObJaLntQyha7jpGCfoWo=;
	b=uJ9ttP5c9wupMV4MKXjSZe9GqZhyZdwSYA8LCRnyeaS5bFyIY0EiPHIP3/+7epG+0zDD
	 DVW5f0zs+LQjOWlNhXYOImOD78cFLV5NPnAgvNcoon7e8Jke7RZOURu42WOYXh2O1oUUw
	 m7PYV+qpciaP9nR4PX2gdWsiQaXOB6lhjVfmn05VpZYPc+UxmuyMIYy1zE4iETpZ+s9ic
	 HlyEmCj4oXvlzLfZwnbqDyL4i2NT5YLz5S8ZXe1JH5Oi+V1FvzSSJJhdestFD7X2KKhsn
	 TgawSmcuwzzYT13y2QFoCI/0PjfuAF/D/Cv4G27uFQ6API8aBDyVBoa3NR0yo0wCT9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PSoufewd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67EA5606A31A;
	Wed,  2 Dec 2026 03:10:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PSoufewd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C1DE1F000C1;
	Wed,  2 Dec 2026 03:10:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796181009;
	bh=GVDhFFhCWbRRegAFz4yhMgUObJaLntQyha7jpGCfoWo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=PSoufewdlWlo6oe9Pzy7j03jD+fxcm/o6piTsDqnOf0iEQcNHgzEGl8ffGRfkrVzt
	 fURf5Xj5yEdM8BW8oTKc3ceqtMVM5aRgeymK664dFmslEpqGnk58RZnHZlCr3rsVRh
	 9lQaPZ9Fw8nSojt7LvNT20An47KjbKG0l7kKyRLEHalVduz2LH92CW31CUDQd5Snyt
	 gHq90noi++lqkonJmr748JTGJuRAS3ALQ02Zrnep94DaMfPZGvvV2PWknVi5kpmc/I
	 iqNNiIG547sNZBRMmgbQ9Knz8GS35I9aUjJhAJIJUdsXmuaI4haf1BExECkVIjss26
	 i9in8E6h3xm1w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 7179E380821E;
	Wed,  2 Dec 2026 03:10:09 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2 0/6] ip tunnels: Enable BIG TCP packets
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179618100825.1147029.6217083000389128931.git-patchwork-notify@kernel.org>
Date: Wed, 02 Dec 2026 03:10:08 +0000
References: <20261126025015.10416-1-yanhaishuang@cmss.chinamobile.com>
In-Reply-To: <20261126025015.10416-1-yanhaishuang@cmss.chinamobile.com>
To: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, shuah@kernel.org, alice.kernel@fastmail.im,
 lorenzo.bianconi@oss.qualcomm.com, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 25 Nov 2026 18:50:09 -0800 you wrote:
> Following vxlan and geneve, this series allows BIG TCP on ipip, gre,
> gretap, sit, ip6tnl, ip6gre and ip6gretap, which also covers their FOU
> and GUE encapsulation. The UDP length of FOU and GUE is already handled
> since commit 47282504ad21 ("udp: Support BIG TCP GSO packets where they
> can occur").
> 
> Each driver patch bumps tso_max_size to GSO_MAX_SIZE in the setup of
> the device, like vxlan and geneve do. The default gso_max_size and
> gso_ipv4_max_size stay at 64KB. vti, erspan and ip6erspan are left
> alone.
> 
> [...]

Here is the summary with links:
  - [net-next,v2,1/6] ipip: Enable BIG TCP packets
    https://git.kernel.org/netdev/net-next/c/f1f65de89e6a
  - [net-next,v2,2/6] gre: Enable BIG TCP packets
    https://git.kernel.org/netdev/net-next/c/f813363d5568
  - [net-next,v2,3/6] sit: Enable BIG TCP packets
    https://git.kernel.org/netdev/net-next/c/981c6501320b
  - [net-next,v2,4/6] ip6_tunnel: Enable BIG TCP packets
    https://git.kernel.org/netdev/net-next/c/0826314baacd
  - [net-next,v2,5/6] ip6_gre: Enable BIG TCP packets
    https://git.kernel.org/netdev/net-next/c/4b315fac3edf
  - [net-next,v2,6/6] selftests: net: big_tcp_tunnels: Cover IP tunnels
    https://git.kernel.org/netdev/net-next/c/e6e103292085

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


