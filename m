Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796094019;
	b=XFxddE4mLAFmU30NUH51WpMpqk7QUYLXW94Y7Yp+vU18UBXgmAX2tAI6J72X7+7qjpjn
	 MobitRBWT5NPgSrjtmn/nPDUadjq2yI09RvkmOizJ6NVJFANk8W2ZHW3yTNFEuJMpVSzL
	 EpLMWlliZGGxj+mmFBjFiVkOnyaI7hQc7pdfOAdkuluUE3+msV6ZpH7ntLM2yJq1Hbfzy
	 Gh/x+tpDi07shDpBnFO3GmG6152N/wUmzraSZ97BQ03dyrbSAuJWhuSa03olKUJ9MlKsL
	 /UmBZhglHpOOnv5ei8BlY8TxMHwprfNqamJD75zdYRwx4KnH12nZyvtrJXRuuOLQPvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796094019;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=HKPhvK/40Ipb4TG9N5RUXD+MrfiWygcfUgvpkRFbDHE=;
	b=bmBTDrs7ce2tKFRG89HO5k4fPYx17qZAhjy7i8aBNkbLSpCAHrm0fR4114w4CJipMddi
	 Y6TaYk6XVd/SDsKyeRN2jodQ6EOmYdwrXo+ku+Rl4ZHb/PFye2YLghfCZHqOmr/kZklTu
	 K8GplKEUREayTNvtGcnsCMa7NvSJtk5n1qvuqmC7AwYWCPQWdsWXjZrppfpe3u+Se8b+E
	 dryTvNNwruOMWBoZ+9EpTjSIhOpBuOJGR+I1mDtClfUC0z/tjMGsDwz5OXGgaoxVDQJ3A
	 aw/8M+mVQVd4gwy/r4dzhZ8YZa0e2bRmuWS5j8UVHulu8JRhxw7MR/+947QKYwPYVfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SryF0v42;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BDA0606A33D;
	Tue,  1 Dec 2026 03:00:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SryF0v42
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B912A1F00919;
	Tue,  1 Dec 2026 03:00:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796094018;
	bh=HKPhvK/40Ipb4TG9N5RUXD+MrfiWygcfUgvpkRFbDHE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=SryF0v42Ef19xlJXHzIhSxfj6rw9FzOzzDAGFE/4mkXm7BlDCfa49gi36khjInLhM
	 3dhUVHcvzBdbKBgHBkVb3Uis6a+EnivQRjKb/LMloYSVPb0CBYRJiIgmGpZDsYyJFi
	 AGxsL8mAOhqUu7Z53twOFTSG89wpVB194TSaPvglpn+Bus/oYOxEQsaLxheEJlOj9a
	 rJbER7AxKuCnGDRUiZsyO5miBfMDyXdfvZ11YS9voLG3fLsdTEhymt+CY3V7DbzzDc
	 FBQe/iuhNrIqweFJQ3iQ6VJiFutcXBYsa0U78Z1urHYeEtz1UY7z1Nlq5K0WPGv4uP
	 Ks3KADBOY1r7g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AE6D938068C0;
	Tue,  1 Dec 2026 03:00:18 +0000 (UTC)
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
Subject: Re: [PATCH net-next] selftests: net: py: report namespace entry and
 restoration failures
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179609401724.4152033.13814805373472230907.git-patchwork-notify@kernel.org>
Date: Tue, 01 Dec 2026 03:00:17 +0000
References: <20261122154855.1272304-1-xujingjing@cmss.chinamobile.com>
In-Reply-To: <20261122154855.1272304-1-xujingjing@cmss.chinamobile.com>
To: Jingjing Xu <xujingjing@cmss.chinamobile.com>
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, kuba@kernel.org,
 edumazet@kernel.org, pabeni@redhat.com, horms@kernel.org, shuah@kernel.org,
 shaw.leon@gmail.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sun, 22 Nov 2026 15:48:55 +0000 you wrote:
> NetNSEnter ignores setns() failures. A failed entry therefore executes
> the with block in the original namespace, and a failed restoration is
> also silent. This violates the context's namespace-switching contract.
> 
> Enable ctypes errno preservation and check both switches. Close the
> saved namespace file after failed entry or a restoration attempt.
> 
> [...]

Here is the summary with links:
  - [net-next] selftests: net: py: report namespace entry and restoration failures
    https://git.kernel.org/netdev/net-next/c/995afb0e5291

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


