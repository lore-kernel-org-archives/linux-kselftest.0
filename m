Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797779420;
	b=kKDjXIXTBkz4n7pXahUQPoUNMdJpNCxLHmeDBlR4belKgbm2/6oUrbq2a7qf05ZJUyl5
	 6ALw2pexuiUHr/kAOsOnx4VW1bKB5ymI4GR+xyuz1U8vlWduoX0rWP8ANBqf3y2z9y3j2
	 lc3c+4KgJef250GSl7NO6J7VJou0uQMHITAnaU8fYRa6ZzyHIEkx+GWQDe59mVryf98CS
	 i2Wb8NwsokBTej/qupI5pwUEwSn5zwjiKFRd3tROzaXyvDn/5aE1NpIDQ98gd/xxE+cPy
	 mDVWj/mYQgqGgEgqJljtl3dAAuvDM6BbsEW1C2HW+QXum+OClpQfnTj/ZsnMKq/8Pmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797779420;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=W0bh73+ueVLuVb33ef6oRSuI9O0UDKl8RqzxwfH68fQ=;
	b=zPjcIUbrmHEb6QpGSoSb0xY+z+aICXERY3wxWtRDGtBi3O07oIJr0cjLxfrSRsGt+rLA
	 4GWYOuYr+k+4ZDmo10m3ybGhyIAaeOKNt+UqYd1redvc/Fcvav3H/vrV//JUSw1HZ+9mO
	 HxSnEGufUkKUBiFBBNHwZ06uyQh1ObNtw2/V83PGAqwC0Zl8JdHXrXarrkFOrDrhRgCDI
	 musy3zEujYW7QfxcCicDXxfM567V0u8ficJmovajxOxgQQfgAbWXu27KtK3xgot86Iizc
	 npEEzw5V/VVuYm9IQU/aN+SyXLs0i+6nfAUrj8VSXFCJnF9/OgJ+HW2KLJxs5Kdy9mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c7fEpmF6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A76FA606A31A;
	Sun, 20 Dec 2026 15:10:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c7fEpmF6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BA131F000D9;
	Sun, 20 Dec 2026 15:10:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797779420;
	bh=W0bh73+ueVLuVb33ef6oRSuI9O0UDKl8RqzxwfH68fQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=c7fEpmF6iYQR1EdS510OkVoJc/1XooIGkKvm2P7PCsmKqFq1KC4OkjOTh+91MrvJX
	 T3yoa3b0Q9rwc5PC+yniXH9nTFovGBr3oN6yaNQqLOzGPa1arpN1Swj0J8jtmC4WgV
	 yulX1uuTYMh3WBFq4Dv/xThP96gZcXNlHxxXrBi2lAQrVx2t/QvJ1T9txnzCvXMHtU
	 ZxeMJqVrboZ2eHYLjMsrj1rk2cMO1hFMorcbEoSDCP1VaUNJYBoIF3B2eCpJaFaAAx
	 UYD9/7cQSBk0jsNRz/TYHKz/hvwN3Mcofc5ogbm3Hbzd7Lty//ZaTjXmV2qICwqpeA
	 bDYWQsN+aMdyQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32ADC3809A18;
	Sun, 20 Dec 2026 15:10:20 +0000 (UTC)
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
Subject: Re: [PATCH net-next v3 0/8] net/sched: do not commit a change that
 fails
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179777941875.2821431.9340151207845462330.git-patchwork-notify@kernel.org>
Date: Sun, 20 Dec 2026 15:10:18 +0000
References: <SER-FAOP.v3.r0.20261216075206@mojatatu.com>
In-Reply-To: <SER-FAOP.v3.r0.20261216075206@mojatatu.com>
To: Jamal Hadi Salim <jhs@mojatatu.com>
Cc: netdev@vger.kernel.org, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, shawnq1@163.com, victor@mojatatu.com, ycheng@google.com,
 ncardwell@google.com, mohitbhasi1998@gmail.com, tahiliani@nitk.edu.in,
 lesliemonis@gmail.com, vsaicharan1998@gmail.com, sdp.sachin@gmail.com,
 gautamramk@gmail.com, david.ward@ll.mit.edu, vinicius.gomes@intel.com,
 vladimir.oltean@nxp.com, shuah@kernel.org, linux-kselftest@vger.kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Wed, 16 Dec 2026 08:31:48 -0500 you wrote:
> A control-plane request that returns an error must not change live state.
> Each patch closes one verified instance of that rule. They are posted
> together so they can be read against the same invariant, not because they
> share a file.
> 
>  1/8 net/sched: validate the size table before a qdisc change
>  2/8 net/sched: unbind class filters only after a successful delete
>  3/8 net/sched: cls_fw: publish the head only after the filter is added
>  4/8 net/sched: sch_fq: validate a change before committing it
>  5/8 net/sched: sch_fq_pie: validate a change before committing it
>  6/8 net/sched: sch_gred: validate a change before committing it
>  7/8 net/sched: taprio: commit per-TC max-sdu and fp only with the schedule
>  8/8 selftests: tc-testing: cover failed changes that must not commit
> 
> [...]

Here is the summary with links:
  - [net-next,v3,1/8] net/sched: validate the size table before a qdisc change
    https://git.kernel.org/netdev/net-next/c/9a03520119de
  - [net-next,v3,2/8] net/sched: unbind class filters only after a successful delete
    https://git.kernel.org/netdev/net-next/c/6ad54cc5d99d
  - [net-next,v3,3/8] net/sched: cls_fw: publish the head only after the filter is added
    https://git.kernel.org/netdev/net-next/c/de007db60daa
  - [net-next,v3,4/8] net/sched: sch_fq: validate a change before committing it
    https://git.kernel.org/netdev/net-next/c/8a2ca41a7e11
  - [net-next,v3,5/8] net/sched: sch_fq_pie: validate a change before committing it
    https://git.kernel.org/netdev/net-next/c/68e14e15f46e
  - [net-next,v3,6/8] net/sched: sch_gred: validate a change before committing it
    https://git.kernel.org/netdev/net-next/c/f6b9704d4440
  - [net-next,v3,7/8] net/sched: taprio: commit per-TC max-sdu and fp only with the schedule
    https://git.kernel.org/netdev/net-next/c/1727098f99de
  - [net-next,v3,8/8] selftests: tc-testing: cover failed changes that must not commit
    (no matching commit)

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


