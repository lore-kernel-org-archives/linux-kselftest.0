Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898112;
	b=hYx+ZUkL6MbEKgfSoNdrsPkOA28cC5hqzM3IULGKV7yNmtaL91Ny1DLw0vZ5yKaF8eg1
	 mVtxtqChqInB3vaizoXqSWWX7rusYabxVRKii+vCk3vsRNyNQyg4PFIi1b0rfvfpZrbCM
	 uecLxajrFikUlQ//C2NGTtE2EpC3ZN2EOyA9NKOoTKdnP6nhCi4cZnVWYglb2lSvTcsEz
	 b2LcLFuLRpTqrKZrEOFVQV0p6LBnP4l/xuZwAJ0rtEOjzE7cUnTDbQayPTKsTRZDyRlbl
	 8FpFktJYlI9Z1N1IJplDaaAQKkn8d0mT5UGOB81sP/ELRAf9w774zaMdmj654DgpgNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898112;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=+9ZOD34zzOVxuRelOo5ksXQZZNxcwWV2H5r8YVQgOso=;
	b=QipRliqM0XUKY9Pdw33GbvBp+/0+cN7hrC2c6YjdK52rrRmP5gB7+/cYHlLtQLaLHZ0N
	 BymEnshKxnpXw60eB+E3Mse+RIBYQFcntPO4VCfZxxs+wd/ADuzahppAFOy/OxWsh594U
	 9SndfwfYE+pn7wsdvpAWb6xrpFN6qOSw9lhKwDTBC0+osqs0XGIyTsEew1LrjxdC9+m/X
	 Mw9yAZdnNZBWsR4AjFWzfu/W/Ysw+FsTFL5d2cNH1v5qAJ9CLDxlXfezRe2JZRJE2frPT
	 VjQUYprBcXdjNTL8dyRSbTHMUWwTk70VONVEPjaT0uk1kV0EYttJs+21kjhfz/m25dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JEN/Ub+8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8BEF606A31A;
	Thu, 10 Dec 2026 10:21:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JEN/Ub+8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A27101F0092B;
	Thu, 10 Dec 2026 10:21:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796898112;
	bh=+9ZOD34zzOVxuRelOo5ksXQZZNxcwWV2H5r8YVQgOso=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=JEN/Ub+8WwdYct+Y3ck7dpZHva6BdY3wtpd2q6D3MzzcHARfimxM5oHkOHvf6sHH6
	 0gISifYwD8asFcCw0HjaDXpCAZFKlPyL3e32oVzpW9sB5s7lsJkLLZrVXK5enLnelz
	 Kz1WY76M+b2vbt43mhDguUrE05SL1Se66du13jFtdYVSeG4ATuLmq291mk+EVbmcVf
	 22RCbmMuHUbrX0ccH7Q+xu0MC9GGWbJ/lXIAsclEj6rt1/BVzDXmXfKcY4B4IlfN3P
	 1GNfgMOxgP6FsN1x5IY8mEwgJEyvR1JzMlOCJx+j4ciyCc9Sz0s6vygV6YqWEVnGuM
	 CdfYl0rFNVpZQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96C2F381194E;
	Thu, 10 Dec 2026 10:21:52 +0000 (UTC)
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
Subject: Re: [PATCH net 0/3] rtnetlink: build full rtnl_getlink() replies in
 one
 RTNL section again
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179689811127.2996849.13315708218810293199.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 10:21:51 +0000
References: <20261129223628.2167924-1-kernel@cbannister.uk>
In-Reply-To: <20261129223628.2167924-1-kernel@cbannister.uk>
To: Chris Bannister <kernel@cbannister.uk>
Cc: edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 davem@davemloft.net, netdev@vger.kernel.org, willemb@google.com,
 horms@kernel.org, kuniyu@google.com, shuah@kernel.org,
 linux-kselftest@vger.kernel.org, regressions@lists.linux.dev,
 linux-kernel@vger.kernel.org

Hello:

This series was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Sun, 29 Nov 2026 22:36:25 +0000 you wrote:
> Since commit e896e5c0734b ("rtnetlink: do not acquire RTNL in
> rtnl_getlink() with RTEXT_FILTER_NAME_ONLY"), an RTM_GETLINK request
> that still needs RTNL looks the device up before taking RTNL and sends
> the reply after releasing it. Both gaps are reproduced on unmodified
> kernels:
> 
> - A reply can be queued after a link notification built from newer
>   state on the same socket. systemd-networkd applies such a reply as
>   the current state, which is consistent with the VM boots where this
>   was found: they lost carrier just after gaining it and got no DHCP
>   lease. Reported in
>   https://lore.kernel.org/all/20261129214529.4059732-1-kernel@cbannister.uk/.
> 
> [...]

Here is the summary with links:
  - [net,1/3] rtnetlink: look the device up under RTNL in full rtnl_getlink() requests
    https://git.kernel.org/netdev/net/c/6bdcf4b4e99d
  - [net,2/3] rtnetlink: queue the rtnl_getlink() reply before releasing RTNL
    https://git.kernel.org/netdev/net/c/7228acd58801
  - [net,3/3] selftests: net: test that RTM_GETLINK answers from the target netns
    (no matching commit)

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


