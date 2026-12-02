Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796185214;
	b=CkteYYm1a+FKBSxMO38HbMfYRcn1O/tft+TUPBIHNKnZF3K6nV+4txjzTPx495TUv3Tu
	 4fR0tzXWzmede4XlCTm1K6fAJblZYDFjsBon8HrMQU9IcE2yc6MpooQOhCKs4LNJazEMT
	 cqZR62ceBPLjZrqHhDIb40/1DNKs32/OyBJX6/s71zxtTiAT5yCGryAa2ho8DqxI1uqWy
	 qQb5SBkjduFZeJTrc1Zkg9yzazy5bClqbSxTe2zK0RuM96K7RcBYcthuDMoH9Gr6Bh1MB
	 kYULx/01ephsn71oIEdqbir3jD/n59QB8bOslFel3LRoYJu87Z3pXZ+Tz8XQbpTH8jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796185214;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=+u6oYntXOnHkVW0OHmS3W/2OYpPCcglbqxHSxRuEP8E=;
	b=wA081ZRu8J2mxUen4/Smcczd+86PnYqT0C6EABRzcKxgP8ALQjkPXUocGYFfTceVAUgU
	 zOO7aK9IJwPhuf0pMIC8fltcnvHabiuKYS+UqYFVcgTcjaqNd1kKd9TX+UM9ZmlZkuuYA
	 KZs/texMVti5GyocAW6fRxfG03Ay36VpNvf6aN27aMXykR+p7+1E06bKLc+xTDx9xm7cB
	 pVyqjq611YaOIa1dvx1bGtQ9EvHlkFkAkoVj17alequx1wjBezCJQ4va1Igj5ne8eGrqO
	 /jGF0gBCbe5rzOnktu+FilzmbmXXJXmpyyb2jr3z5Uh14BFFuOGsKfotgZozzKoqM2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RgDGOC2Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DD8E606A334;
	Wed,  2 Dec 2026 04:20:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RgDGOC2Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D3301F0089C;
	Wed,  2 Dec 2026 04:20:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796185214;
	bh=+u6oYntXOnHkVW0OHmS3W/2OYpPCcglbqxHSxRuEP8E=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=RgDGOC2QRr2UomXU8pfrNmdM+LqTVhOxKOm45O1noEnRbcHIWsZb1+2JyBv190FrZ
	 yW0Urnld4ETtHT+nNh42qGYu8sZr8PbcHRwTEJ39kHEXOholFuj42niIwckVAzUjI+
	 ktJFfazbpkMuYs1BilzMd8TrsxMWXoIi6U/KsANA4juN26TD3itdZmPasWTLgjVxA+
	 nL8emhJb9Pc7wXUX4Jon43UXvr8B8K13dYAN2S2uwxhikCtEzepKJ2/5c/DMkjUnjc
	 Z3JhZT1EtwvNAADN1ymS+EbJcAU0vCoVUe9KELUCGUtiwxgIoBDZHcCD4/7GW3pu1v
	 7QBzVa2DpT4CA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 34789380821E;
	Wed,  2 Dec 2026 04:20:14 +0000 (UTC)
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
Subject: Re: [PATCH net v10 0/2] genetlink: Reject joining multicast groups no
 family owns
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179618521274.1177297.9955269623305489966.git-patchwork-notify@kernel.org>
Date: Wed, 02 Dec 2026 04:20:12 +0000
References: <20261127032246.2886407-1-anilkaushikwireless@gmail.com>
In-Reply-To: <20261127032246.2886407-1-anilkaushikwireless@gmail.com>
To: Anil Kaushik <anilkaushikwireless@gmail.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, idosch@nvidia.com,
 willemb@google.com, nicolas.dichtel@6wind.com, jacob.e.keller@intel.com,
 jiri@resnulli.us, fw@strlen.de, martineau@kernel.org,
 v3rdant.xiang@gmail.com, aliceryhl@google.com, linux-kernel@vger.kernel.org,
 nhorman@tuxdriver.com, shuah@kernel.org, linux-kselftest@vger.kernel.org

Hello:

This series was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri, 27 Nov 2026 03:22:44 +0000 you wrote:
> genl_bind() lets any user join a multicast group ID that no family owns.
> A family registered later can get that ID, and the socket stays a member
> without a capability check. Patch 1 makes genl_bind() return -ENOENT for
> such an ID. Patch 2 adds a selftest for it.
> 
> v10:
> - In the selftest, unload drop_monitor only after the test loaded it,
>   and ignore a missing modprobe, so that a skip cannot become a
>   failure (Sashiko).
> - Say in the skip message and the commit message that kernels before
>   v6.17 skip the checks, as they have no fixed nsfs inode (Sashiko).
> - Decode only the membership bytes the kernel copied (Sashiko).
> - Patch 1 is unchanged.
> 
> [...]

Here is the summary with links:
  - [net,v10,1/2] genetlink: Reject joining multicast groups no family owns
    https://git.kernel.org/netdev/net/c/6671b690dd5e
  - [net,v10,2/2] selftests: net: test joining genetlink groups no family owns
    https://git.kernel.org/netdev/net/c/aa98cde56c48

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


