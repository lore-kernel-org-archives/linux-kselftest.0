Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796061006;
	b=rCnxzjWQ42fGha4k12YWQnPjUSApziDEDvuX8eTzMyfg4UGkBkQPe/M/hhVWo3MqPjgN
	 qJ3cEauoNzb9kp7pLjNsUZHW02L9kArCQMpOHGHg92HCr1JL/h1RN+LEZvVcCPYJNGgDP
	 nn8zltrEzHoMQF6hkxyg8PofG5eu1U1HCEsmSOU/X4Tf/cjMRZlVsSK+Sy/DY3F+FtCnK
	 XjUBe07LmmiuYLgzp8Lu3fqlSXP5n9AScKSCfvIxshOXI7xfWo/7HNotX0fyZ8AzgqKRP
	 plNMe2+HSzsRKCgRPLqI7nr50Vs4TiuElS5wvcHA2zGfaYzqk3I+ddc2abdspSgfPSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061006;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=QVxoitgiaItIk0F+BhOQ7nxX4Pikdfqns+BCiLmNYLw=;
	b=xs8nC8sNalFOdVOI8X8c6TW0w5mFWhYKTSxi/dKI2zBz66o6ZaKsIX6zWpv9esGrv/3I
	 jSbSttv9Adn+2Was7sl16nA4w5g0a+gSq3pCptykWMuPmOdVD5OsA86ptIFbHJKmesLEp
	 gmw2Yo9oBGqhst1qM6Tuk+finB12hJ+dbMGPqs1nlCf77JYh9x/T0uLfssR+oRxUeRJNL
	 tPbovsf8zuSqVr0hcX4uedO0hrJQfBtUk+k9+qVQyiXDjfUPO0Aye2NdBNtZeJmfKtVd9
	 Bg9yRIhVb114H57ti0eO516e17ZMnIpU54jdwKY0D4rY21afvjTIDRbgAGzPq00WmmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ce0u/mEW";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3468A606A31C;
	Mon, 30 Nov 2026 17:50:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ce0u/mEW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B71101F000C1;
	Mon, 30 Nov 2026 17:50:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796061005;
	bh=QVxoitgiaItIk0F+BhOQ7nxX4Pikdfqns+BCiLmNYLw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ce0u/mEWdO4mObJMp0QG56X2UajRoeZTqlFckKYivtsk31ZlV7AnQeF2NQ2qEI6ag
	 IHkQH5IAwJnRs9KU5t4xA7+ssgW/W0cNzf8hzX3ZElLB8/G1NCVUaMUrW3A74MLiqv
	 NCroqvgM0xWKwxW4sqJ9m03xFIQrMuO0xtVtwnatxl87iX6grqMM/sknU5aAsdhSc1
	 8Kog1pXIsPXpugO1WSon9GvRoZPxGCeM9tuluu3Di1kkw12CZbgCnelkWIaLHgzWYO
	 dN0WJrBxEBNBU0qUVMDEfG42bW6tntrzv9f1ZTMmB01Mgoj31BLpnG7IqTZVScqJN3
	 asxIsd/s8NzUw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AE89B39E8A66;
	Mon, 30 Nov 2026 17:50:05 +0000 (UTC)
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
Subject: Re: [PATCH net-next] selftests: net: py: close the wait pipe after
 reaping a command
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179606100450.3464695.1002309504303884985.git-patchwork-notify@kernel.org>
Date: Mon, 30 Nov 2026 17:50:04 +0000
References: <20261122154827.1272059-1-xujingjing@cmss.chinamobile.com>
In-Reply-To: <20261122154827.1272059-1-xujingjing@cmss.chinamobile.com>
To: Jingjing Xu <xujingjing@cmss.chinamobile.com>
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, kuba@kernel.org,
 edumazet@kernel.org, pabeni@redhat.com, horms@kernel.org, shuah@kernel.org,
 sdf@fomichev.me, joe@dama.to

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Sun, 22 Nov 2026 15:48:27 +0000 you wrote:
> Commands started with ksft_wait keep the parent write end in ksft_term_fd.
> After communicate() reaps the child, that descriptor is still open, so
> each completed command leaks a pipe in the Python process.
> 
> Close the parent end after successful communication and clear its saved
> value, before decoding output or reporting a failed child exit status.
> Leave paths where communication has not completed unchanged.
> 
> [...]

Here is the summary with links:
  - [net-next] selftests: net: py: close the wait pipe after reaping a command
    https://git.kernel.org/netdev/net-next/c/df3ce1c37b94

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


