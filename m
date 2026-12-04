Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382605;
	b=rAOqwnDatSc4dj7xJia52cuqSi+MhhZD4cV5pVu22G5c2Zp+OHEs6qQINvrfkNHFnIoP
	 xDyjO2ukTt+8a8uWENdFX9vUG6hnNKf/spYWjuz/AKD8u2mvYPULYr3yGDrHvinDF5ZmD
	 XZ5egWJsq5EZsuz2UDgYNl32L/O7IdFneIWsfTaRGNIf9S67/coHTJSOJAbYclYJGY255
	 CElviKPU+axwbTPtybSOikLNUYqXkZeTUDwQ/766Gv4fCRnid+Fdw25LH/Wt//XZHEtmt
	 4mPD+wn3J0hsFTVKuyQft10jRCqBov+wkybwtZtWyc0JFJ6hIiuqDaH4WJG5JXS/LmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382605;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=RKbZZeSQkxv7iv81ya7m433zn6mA3C6vINU9VX/kdZU=;
	b=NCy/0e7j0FhMs+2i0UyK1iOs0BG53HdRhZWS5ky6sE316Vt3iWFTl1yyHVNunjyFepGP
	 hIiB8HQ2RLfOG90iEip1Yc1XM1vvcG/hCMLzIiMVrzxlPknWF+m1vhf3ty/JP+zDxxjXH
	 lHEiHUiCACH2wVb3jzR6xPDnDNtFskuWjyhAyjX+WvyshWZaoOXmkJ32FJf+uFkyJ9rhi
	 xro0dkWu26pdqhj8TPbpimwN7uBab2ZN4BzoCzn7LdIR4JgdpK1UaERbImX/qpPnxVRb3
	 4CIEJutWNidGIOD3jxKJqkfB03aUSLqbkbImI7uXG4UNHuBZUm9qsLqSwh+MURn9x4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mfTsHwHj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65447606A322;
	Fri,  4 Dec 2026 11:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mfTsHwHj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 252C21F000CE;
	Fri,  4 Dec 2026 11:10:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796382605;
	bh=RKbZZeSQkxv7iv81ya7m433zn6mA3C6vINU9VX/kdZU=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=mfTsHwHjyC/+dEdz1nrrzw/WBmTQ8Iyi0+CUZmG9XNeH0wr2t1lFJXHApNdP4JG7A
	 oXlcEU+28zCdnkV3UQOKcATIPIGCHdilfU1Zv7703QD1MNE3TKso+LZoyR9NOHR6c6
	 rH/t5V5h9Qs6apcVkEe5uXGFYfsAvqtF5/XjX6TlZE9/6O+FIMfikzqHaUfvpjrr87
	 y1S7QrnCK3qU5zS/54JTPcmnzf9SN8dy9TFWa0yP81QP5VEAc/Sx/JpIE2CXqzD5yB
	 /WIOoP6a1v+XmWl0p7vZ+3yq/r0KU22L1rKE4aNWilUcPt40oMeIeMMBqKSccGFUet
	 zTDyUbQYEImrg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C9B63808236;
	Fri,  4 Dec 2026 11:10:05 +0000 (UTC)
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
Subject: Re: [PATCH net v2 1/2] ipv4: keep scanning the leaf when a nexthop
 object
 is unusable
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179638260390.1021283.14521286525370715842.git-patchwork-notify@kernel.org>
Date: Fri, 04 Dec 2026 11:10:03 +0000
References: <20261126162538.2509994-1-yifei.sun@inria.fr>
In-Reply-To: <20261126162538.2509994-1-yifei.sun@inria.fr>
To: Yifei Sun <yifei.sun@inria.fr>
Cc: netdev@vger.kernel.org, idosch@nvidia.com, dsahern@kernel.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, razor@blackwall.org, shuah@kernel.org,
 linux-kselftest@vger.kernel.org

Hello:

This series was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Thu, 26 Nov 2026 17:25:37 +0100 you wrote:
> With veth1 on 172.16.1.0/24 and veth3 on 172.16.2.0/24:
> 
>   # ip nexthop add id 12 via 172.16.1.2 dev veth1
>   # ip route add 10.0.0.0/24 nhid 12
>   # ip route add 10.0.0.0/16 via 172.16.2.2 dev veth3
>   # ip route get fibmatch 10.0.0.1 oif veth3
>   RTNETLINK answers: No route to host
> 
> [...]

Here is the summary with links:
  - [net,v2,1/2] ipv4: keep scanning the leaf when a nexthop object is unusable
    https://git.kernel.org/netdev/net/c/6f2096d28b9c
  - [net,v2,2/2] selftests: net: test IPv4 nexthop fallback in the same trie leaf
    (no matching commit)

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


