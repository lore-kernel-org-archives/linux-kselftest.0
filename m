Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798743606;
	b=ZkINsqSN+YKsB+Wb8WaEcie4SfPMhJeIaEczb4Vi3kgD4JuNrrR4ggHDFFMI+iti0JA5
	 fUjGOgf6+eGjchGx+v/i2Y7luxp2HWgZRZ5HuZfzrW47ng3GhmzmK6FE/ifnus81Nfn6s
	 q1laQ/2m7rHRxAp1PSVkPNMNVekKM0QzjCyHzhkZufUC6tGnJjcoUTY4LlXblREkwtoN5
	 EEWQZ3BAyALXOwx9WCKamgw0f6XuIZzFcgnsVKzt8Sq3+NzRPDWIWOY0Hx7RS1tqMtQtq
	 fpCDTKgXRSpljiIqPnHjAEsBhtORS5jBVQmZ+t3Q0fQndVTzPOI0c1hnTmdXsLAYRdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798743606;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=k9DSWhM78SXsl/yavt/JunuucGoLTZcx4ZJFRvtNh8s=;
	b=qTkcX/YZguzQdj8QB2dY2F1RSd0rg24fSiadYgmPqktJASXbheNcEUKphdnuvnscnNdj
	 PxQdp54cocOPNx+9Y42OaPT68R4A8rGO1xQ7pntAuPAZGl+ISv8qqv4ByaaLOAxshWbjY
	 m6g+kuCIufX4haUQAENZAqlPKc0LwgI2ah7T4Xcz1/nJuOp5qZnvvYangZgsDG4prZ4Jn
	 KEk7PnZDeJateOerDen8IRn1H1TcbgLgm8jpjOd04YQCi+WcsZ+54s8d+qaROMs829n1y
	 ZGz1Soovwj1Y5VGcWVoro+1zYpSIwUMaQGHeLeIR0foLW0zPK3gFSty02Gay1pr8fZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SVhesFn+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08AA3606A683;
	Thu, 31 Dec 2026 19:00:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SVhesFn+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8007F1F000CA;
	Thu, 31 Dec 2026 19:00:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798743605;
	bh=k9DSWhM78SXsl/yavt/JunuucGoLTZcx4ZJFRvtNh8s=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=SVhesFn+osmYCXHdyazBoZN7Vfywpfs0Xvsi1Jc8WHpK4mCG4RlNT6zsus4hUwSSQ
	 mKO/jC37sUNrRXGxN+bAIufgakH4xBMqqNUrx/2PMRhEaDq7/UDQLfI37b6X6gidjZ
	 u01IK8qqdHXaC81WjFhaXNxZ05LnUnw95R4M4yLXPx1JDZgzfHYt6rOXwCdLAjncCk
	 /2f7FOkk+QZtJaLFw5ANnJjALXu2LTBFXiStuexgMl/iw330/xxanFUjbqes8KmDSH
	 w6/CtlXmwGXzvcz+Yqnud97y9fotuEJt0c4MZQFlU2mlOhH9u7xV1T4E0ktJSkH53P
	 a8pwz6mSeAEMg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 79B61380820F;
	Thu, 31 Dec 2026 19:00:05 +0000 (UTC)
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
Subject: Re: [PATCH net] selftests: rtnetlink: Fix address proto test with new
 iproute2
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179874360403.4146000.14500228677940708866.git-patchwork-notify@kernel.org>
Date: Thu, 31 Dec 2026 19:00:04 +0000
References: <20261229104403.734220-1-idosch@nvidia.com>
In-Reply-To: <20261229104403.734220-1-idosch@nvidia.com>
To: Ido Schimmel <idosch@nvidia.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 pabeni@redhat.com, edumazet@kernel.org, willemb@google.com, horms@kernel.org,
 dsahern@kernel.org, petrm@nvidia.com, shuah@kernel.org,
 linux-kselftest@vger.kernel.org, dev.kurt@vandijck-laurijssen.be

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Tue, 29 Dec 2026 12:44:03 +0200 you wrote:
> The test counts the addresses that are returned when filtering by
> protocol. The expected values rely on iproute2 always returning
> addresses without a protocol, regardless of the requested protocol.
> 
> This is no longer the case since iproute2 commit 1df57655998f ("ip
> address: proto filters rejects items without proto"), resulting in test
> failures.
> 
> [...]

Here is the summary with links:
  - [net] selftests: rtnetlink: Fix address proto test with new iproute2
    https://git.kernel.org/netdev/net/c/f5bd6445fe80

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


