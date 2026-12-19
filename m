Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720015;
	b=1mQXTsng5m1Va4cXW5J+CpdzbD6/XJeugGBkKQaz9M6NLl0DPwd7j1i5hSCVIXVC85er
	 m1kE400u5b1RGFkUuLK/30kENHny9zde5WXB9/GcxuTG0A+OErBvnfboNlWk0HCaVPGBV
	 hsOzCCxqlyR1p2fevs5bZB7hCE9me8mj+TYK9baozYlhOFbFN7JU3auplYzxrtAMpO27r
	 3PL+WubrWT16waeKBhfu2taE8QN5ehp1gUb7FhB1gbXwVcafjeGyZpJyc/R4yQWKdiolT
	 kCd/9CtmVTHiZ9mmHIBunQ0wS9YJ2P+IAcOuqcEWryCfTE7OdG4FFriBlM5qFs7UDwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720015;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=GhEi443twH+IgeeOD8xQeLU//CaSVv7Av4BG3yY1Zj0=;
	b=pCABoYompVj1rflSZO9eDP1yWXTD6ECREIb3pd8hZSG+cogBYpZRHgbhjz04nnpdLow6
	 5pbfdUw103EJp1VoU3lfumIBivIGurg+yj7g/uBx4akehKHNQS9JH2wtWVj31Ba/4TiED
	 pZVQE5T2qAYTtHJB7zDr0Ba6jA/9NwBP+B/Jk06gqTtLhJmv8gPEUlPsM04OTpo6fAaYj
	 MvfyPjtlOxhzK7W/65WW4i8XN/AUDdK8XGspR0XhBwMlXLw7O7is0lGsizCLKOKAk3Edj
	 wPM5DhgIUvCdwn6AN51jomTsmHVHWMNZwWUycp9ZG78ecHyqo2SyNbiQcu/D23OBXHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S03z2cqt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A280606A334;
	Sat, 19 Dec 2026 22:40:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S03z2cqt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F36CD1F000DA;
	Sat, 19 Dec 2026 22:40:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797720015;
	bh=GhEi443twH+IgeeOD8xQeLU//CaSVv7Av4BG3yY1Zj0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=S03z2cqtyCfvqWFFWtwZpccMw7fMJCfh3iROpWUMcg7Fs2AA/59BTiZybLF7o8/sC
	 myFftyMlgRWqvdWicnycLnS/MuD3utrWO2GDuIU8cXKTnXNAZ7mTmrhYdFIJ8keoDK
	 bo4OchSZ4CZSNI3akQ9onmicqTc3CtEVdI+Ac/3vl8izVQ2j/Bq3DoBBSYfT7evyug
	 oJiqZ88xubzagc3nNQFMrY557PGhuijsiNhftEzizVmOEsAKygrWKUMUOENRPcae8R
	 3KxV+B3yZUvyVmIYzHg9zzmalifsrdnOkkxYByw7pVy7YtEk7NwZGzYEu5RT5dvIJB
	 TKtGXwIa7921A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9C3939D237B;
	Sat, 19 Dec 2026 22:40:14 +0000 (UTC)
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
Subject: Re: [PATCH net-next v3 00/11] selftests: drv-net: Test tc-flower
 police
 offload
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179772001350.2503627.8162210201383141086.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 22:40:13 +0000
References: <20261215234136.574254-1-mohsin.bashr@gmail.com>
In-Reply-To: <20261215234136.574254-1-mohsin.bashr@gmail.com>
To: Mohsin Bashir <mohsin.bashr@gmail.com>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 juanlu@fastmail.com, bobbyeshleman@meta.com, dw@davidwei.uk,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 15 Dec 2026 15:41:25 -0800 you wrote:
> From: Mohsin Bashir <hmohsin@meta.com>
> 
> At Meta, we intend to use tc-flower ingress rate limiting to limit the
> ingress rate of containers. Each container has its own IPv6 address,
> and a tc-flower rule on that destination address with a police action
> limits the traffic the NIC delivers to it. This series adds
> tc_flower_police.py, a drv-net test that covers this use case on any
> device that offloads it. The existing police tests either need a switch
> topology, only cover the software action, or are tied to a single
> driver.
> 
> [...]

Here is the summary with links:
  - [net-next,v3,01/11] selftests: drv-net: Iperf3Runner: Support UDP and server side results
    https://git.kernel.org/netdev/net-next/c/17c7ca066d14
  - [net-next,v3,02/11] selftests: drv-net: Add tc-flower police offload test
    https://git.kernel.org/netdev/net-next/c/1607d7f74f64
  - [net-next,v3,03/11] selftests: drv-net: tc_flower_police: Test that rules do not leak
    https://git.kernel.org/netdev/net-next/c/aec84ab30893
  - [net-next,v3,04/11] selftests: drv-net: tc_flower_police: Test the policed rate and its scope
    https://git.kernel.org/netdev/net-next/c/a6035bff08c1
  - [net-next,v3,05/11] selftests: drv-net: tc_flower_police: Test destination prefix rules
    https://git.kernel.org/netdev/net-next/c/efab5a327afb
  - [net-next,v3,06/11] selftests: drv-net: tc_flower_police: Test police parameters
    https://git.kernel.org/netdev/net-next/c/d5417d79f906
  - [net-next,v3,07/11] selftests: drv-net: tc_flower_police: Test multiple policers
    https://git.kernel.org/netdev/net-next/c/565d11c0a7cf
  - [net-next,v3,08/11] selftests: drv-net: tc_flower_police: Test rule removal
    https://git.kernel.org/netdev/net-next/c/e84debd8d661
  - [net-next,v3,09/11] selftests: drv-net: tc_flower_police: Test policing across reconfiguration
    https://git.kernel.org/netdev/net-next/c/b77a7755f078
  - [net-next,v3,10/11] selftests: drv-net: tc_flower_police: Test policing with ntuple steering
    https://git.kernel.org/netdev/net-next/c/6ddf1645819b
  - [net-next,v3,11/11] selftests: drv-net: tc_flower_police: Test policing with RSS contexts
    https://git.kernel.org/netdev/net-next/c/f10381721b6b

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


