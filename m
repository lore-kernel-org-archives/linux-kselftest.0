Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796533806;
	b=2U/ej0IPv2kH6y5A6HKsiN0WrxQ6hUDKCdf1mLetGClYc29njSjrnln0A3K9woFv64h8
	 oNANanOUeYO1oVl5NwdDoHCZeEm0EfIbDNyIKz4FAB5WdXbJO+6igGYJ7Pdazt8A0czuW
	 LobXu4F9nFs9rnHjQ6qJt2R4hWHR8KWJBbGgfc9SYlfA8VAf4TfqFXFYvvlsganhOtkHq
	 rLJnbVYw0AqZXS3YKmB0QYIA4tqikaYEPomXBTtvLKPoXDcUiS/IYO/SbrmFj/mzBkMuW
	 BeKPCh1+ckpG8zQ/s5E0K0hThBfJpm6iA2fBWJUpe9enO35qFQFAZpCW6gYImUvFR9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796533806;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=5GIEU4CgdGDiownzh2eL1XYklcEkIfy7KYEEJnXoHrE=;
	b=kOqF/LnU1is+YjwmtoN5OfVZDrBkWsEBaO+aHS9rNqkeO+mrJNmaZxxoWzp0PNOT6Av9
	 N6Ix7CAr4RuAqXjw9R67Nu+ULfxQvEEHR8A33ZCbgiSk5NpntRE2v+Tf8Ny5VMbPwAR+q
	 yzg9jwI3MGj++3+hvM6CqAvt9TE/rtfxbtc9RrFWvoY0fKUZyuGwUaVmVN6eOz02+LOfT
	 iEB1/9jnmLgDCvVbT43nn3z9APrqmJC4wTip3aKQszrCa0cg9dFWB2zBMa4fG3gmKAcmV
	 0knsf6mwDglV+wy6S8tHjP7ufYxbQDYOqlGKo+7xyf8v9eCG5whjD0j75mqjxmRnHkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="SDIc6y/4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 511F6606A31F;
	Sun,  6 Dec 2026 05:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SDIc6y/4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27A0A1F0092B;
	Sun,  6 Dec 2026 05:10:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796533806;
	bh=5GIEU4CgdGDiownzh2eL1XYklcEkIfy7KYEEJnXoHrE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=SDIc6y/4cRKlttsGkyMTHeTRhd1g4Hl1pMgHzvIP5WN+FB/M/o6XUC+t32kPcK0GE
	 y+zykUfDIPs/7E6+TDuJDqHzRC6BY2s7iCBunihEPWq/rASVQI60psqmPcR6P1v9+Z
	 KPWNA7T4tIOJQ6LdjYk0xZUuD5mTub7vyIhUKnyuxk3fRm22ONg2SLuOgdH9hFo5GT
	 pG48ViCfA0lkYS6UBHEJDVzDOyVMoKKvYfTrc05czBHLTnb4va2646V0cgQRUKsEBo
	 738D+cyhQK4RY6Y5Cke7PoDqDWiHTS9RwJBD12bHQh8XcVwMrVMVTW76JnEGHhPekY
	 qB4zqlkQhCJcQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CB243808236;
	Sun,  6 Dec 2026 05:10:06 +0000 (UTC)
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
Subject: Re: [PATCH net] selftests: net: nl_genl_mcast: unload drop_monitor if
 already loaded
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179653380490.2489738.4231917693111839492.git-patchwork-notify@kernel.org>
Date: Sun, 06 Dec 2026 05:10:04 +0000
References: <20261202-net-genetlink-sft-skip-v1-1-87cb0f64d522@kernel.org>
In-Reply-To: <20261202-net-genetlink-sft-skip-v1-1-87cb0f64d522@kernel.org>
To: Matthieu Baerts <matttbe@kernel.org>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, shuah@kernel.org,
 anilkaushikwireless@gmail.com, nicolas.dichtel@6wind.com,
 netdev@vger.kernel.org, linux-kselftest@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 02 Dec 2026 16:41:24 +0100 you wrote:
> The bind_before_family subtest is skipped when the NET_DM family is
> already registered.
> 
> On the netdev CI, this happens each time nl_genl_mcast.py is executed
> from the same VM after drop_monitor_tests.sh, which loads the
> drop_monitor module via dwdump, and does not unload it.
> 
> [...]

Here is the summary with links:
  - [net] selftests: net: nl_genl_mcast: unload drop_monitor if already loaded
    https://git.kernel.org/netdev/net-next/c/76c4fde24582

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


