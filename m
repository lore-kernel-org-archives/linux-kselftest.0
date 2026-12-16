Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392411;
	b=tVWJy01gs64OOLfOBPDtbOMVvE+mKFS1Z3crI972xATnF4lW2UKEeZUv5TGuTFfygZUV
	 Pe3s7dPFL76zGL7AEzNd0sMv75bcQEPj6uZ3qo0AnjJ9r3Elg3av+zmCpWtOJnVLEvhjv
	 ElGlWjWqEfCIjmJbQLvlOKjYFgkoU21qUSjT2GsIJQMiRzFUsC/M4Vloe3NK8MOmH3lWq
	 AKceOaJPCcWEAjV5XH7eP8jTaKNESkr3Dmkv8v3f2NY323Dod9d1DAkO6y/Om7+Vg2i1g
	 w1w6A5PZL0o/7wBtV+JJ4svLZrK6NR0UIwDvfIp5XhYYsuSFCzulViyMzHx9IxeC/tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392411;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=4IR0MDmOpnStK8hjyHQq2FRSMtiPZhZqs7+cj55M0yM=;
	b=RGdEC6JX4cmCTlLDPePf2HXll9/zywJDD/kuW08jQGqpQ4o8xlj25EA5yy4k335EwpSM
	 XiI8ap0y7A5GimSZ5yeWxXwyQiBOuzT2PqEgRDqji7rI0pMfMC0gDaX89JkSOrbpmQcSH
	 yT1rrBfUbHEbyXUYkgbOsznvAeDgortjy2Syt64wxAiXTRMXVsXQFMXfQYZV/FGjQD8j0
	 hzmuddQdGxMxZ6I8ym3hArHHxKpPgYEFHTHNO+PrHzk7UZr8vlAFHgl0g4lBThAOYRRXr
	 DyAlbkrsM6gURpm+PDxIfk9ETCo6CwYWhYQK8oFxb3byaOj5/CUeExlGuLUX29DxdKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k0i1KLfW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16B54606A336;
	Wed, 16 Dec 2026 03:40:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k0i1KLfW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A17311F01566;
	Wed, 16 Dec 2026 03:40:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797392410;
	bh=4IR0MDmOpnStK8hjyHQq2FRSMtiPZhZqs7+cj55M0yM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=k0i1KLfWrchLOkY7EwYq835jbsi+wMyAXFvWsl+ge1gEUiiZDD9FdOvDoxp27VI9u
	 lVvLm9b6CPAJ9WaZeEIulG6b+Kt8tjwafnZODxcaFD2pPTiVZ7UIeLDwGbmDrrnXzT
	 Tys6eomnP8KePuGVgw/W6teaSYX2OeCbra3j214KT06lMjEjjVNKuv6nAHKAOsicUP
	 t4akp1Nbj9eohLYgD/O/z7sepyT4XwyiyCHPs5rOM5RAbweAsnSY3NfdWcWCXWqyPf
	 0t5ps0eo5Ngni9garggBWSLdpbPRVb4m7Pblho9S3HysI2firL8lw50nzCnRnDou0p
	 8Nq2vbtGI05uQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96AC7392ED48;
	Wed, 16 Dec 2026 03:40:10 +0000 (UTC)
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
Subject: Re: [PATCH net-next 0/2] sit: use gro_cells on receive
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179739240914.837537.10111274161514595614.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 03:40:09 +0000
References: <20261210074300.10401-1-yanhaishuang@cmss.chinamobile.com>
In-Reply-To: <20261210074300.10401-1-yanhaishuang@cmss.chinamobile.com>
To: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 shuah@kernel.org, alice.kernel@fastmail.im, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed,  9 Dec 2026 23:42:58 -0800 you wrote:
> sit does not use gro_cells on receive, unlike ipip, gre and ip6_tunnel,
> so it passes up only MTU-sized packets when the underlay did no GRO.
> 
> Patch 1 makes it use them. Patch 2 drops the sit exception this allows
> in big_tcp_tunnels.sh; that case fails without patch 1.
> 
> This work was done with the help of an AI coding assistant.
> 
> [...]

Here is the summary with links:
  - [net-next,1/2] sit: use gro_cells on receive
    https://git.kernel.org/netdev/net-next/c/11f1fc8d0018
  - [net-next,2/2] selftests: net: big_tcp_tunnels: run sit with checksum offload off
    https://git.kernel.org/netdev/net-next/c/970f1447f645

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


