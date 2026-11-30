Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796010637;
	b=Qf54dGREdjYjHJP0aj8Zz/XWfXsnKi4O0p4y2mbDpxmH8hoQEONrKLYJBAcuNNZLMXHf
	 PWH+AoO2cHIClwRV7+1VW2f2ykLUFCzmBBTu5fluFHaNMAMSgdSDGjuWpJOMYpvKzINCx
	 szdA9URwiCsjyyuV8YcGjkvltJ8Hj/mQzCFn25oErZ9K53qcVMFKHbTdba4Vx+bIJD1m4
	 ZNPeBq9UHiitMiPfxmzHHQ34DQql3FBDjlxp1xnf7G39HF0LnEVvR3KJB7kLZUugA3ipL
	 NMRfsUOSyAf7Pvi8JzYLJHsU8WhSWs05coGLaULUaoqgs4dhOYp/ugwOEzJyQSgdd7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010637;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=TJjGoYL53WXYnaqdFJleVmhUmInwUKQLdDF+a+yzXAI=;
	b=uTZUXumnuKzI2C1FogVNvon1VALXP3ufpCTRglpFflB9kTjDBvXkwnZIgSGdxq+ZM4sD
	 CsdXmDPJBxM5D93rlTWXK1Ldh3H3G3r8kE7uvXyofZ4njB4x4r71Kuj6V54PGlHBTq5Nl
	 PM75Ulz9M3ejGfek4sxHOKwWxvfCBde6JhDHLt2l9DmC0e37xftrp0NSNp+3tAHTLilzT
	 l5CRfzOaVJmwBe/M6vGODag19bQvuLUDrUK+5ZbYQ0BevxJmpzK24SomJEw0y0BXGAUyF
	 R5sFF5sIpT+x4GCOC3lgo/hbgKkJM6n/Wlmon8brlGnDxIxPZJRFH2bjYFyh019YpxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iPMXI57P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2900C606A681;
	Mon, 30 Nov 2026 03:50:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iPMXI57P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B97B41F00927;
	Mon, 30 Nov 2026 03:50:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796010636;
	bh=TJjGoYL53WXYnaqdFJleVmhUmInwUKQLdDF+a+yzXAI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=iPMXI57Ptg8KkSaPYZcv0/A4LXvSSb4HsfAUG7BfAj86dfZFAYhJkZBe86PlnWRUf
	 Nf75XPk/5rSsFuJpLUm3v85b7BTdKlvB99oLXnSyFjiBaSWii4GDtX0/OvM9UDeZio
	 B/zOKzzzFfGxZkktyxyh1/gAizXxPeDfzq1l2Sb5XNdLDS778sK+OX7PyR0tRpDBul
	 t4DXxDJHuT6J4maVraLF1gUwupj2T+rWvtQnlmskSZwDLR+3k7U7P9Lf9xdjGrR65Q
	 SzjM6WG+t3VkvDn+NKSJsg8FMmVf41FpgOT/0qcmCa+QL0VTeuMp8PEkHMvL3CWnTG
	 mV1dIYwzH2/rw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AE906392EA7F;
	Mon, 30 Nov 2026 03:50:36 +0000 (UTC)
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
Subject: Re: [PATCH net-next 0/2] selftests: drv-net: uso: test small MSS
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179601063524.3033121.17047583049980287891.git-patchwork-notify@kernel.org>
Date: Mon, 30 Nov 2026 03:50:35 +0000
References: <20261125013838.3823834-1-joe@dama.to>
In-Reply-To: <20261125013838.3823834-1-joe@dama.to>
To: Joe Damato <joe@dama.to>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 narcisav.kernel@gmail.com, edumazet@kernel.org,
 linux-kselftest@vger.kernel.org, shuah@kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 24 Nov 2026 17:38:34 -0800 you wrote:
> Greetings:
> 
> Jakub, Narcisa, and Sashiko previously discussed [1] how small MSS might
> produce unsegmented skbs on bnxt; Jakub suggested that USO might trigger
> this condition.
> 
> This series extends uso.py to test small MSS sizes. I ran the updated
> uso.py on a bnxt thor1 device (with SW USO) and the test passed, as
> expected.
> 
> [...]

Here is the summary with links:
  - [net-next,1/2] selftests: drv-net: uso: check datagram sizes at the receiver
    https://git.kernel.org/netdev/net-next/c/ef73e5361947
  - [net-next,2/2] selftests: drv-net: uso: add small MSS variants
    https://git.kernel.org/netdev/net-next/c/701d53d72f9a

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


