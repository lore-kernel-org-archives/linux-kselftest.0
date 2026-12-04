Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796352011;
	b=t6iKzVOMpAJzhMpUuyHsQrRpvtiNROuPSdP6yrBSwdjmzpc+HkOlD1YiNuE0lvfPvkbb
	 Kz8oSCLVHrC3hGDvu48tQpb1jxBcL1OltzggmsOlfMBPu+luPJGiB3B37ZL92jpVHcjVI
	 V/1ES/lpa2lPZwjwLM60s7kt2UvVk2t4ZsH4kJfM2yeeHVcOTgC+Pjm9gAKyfalLNPDnn
	 ppBDQtrpvxqjAl3SZ/8NyYVNZ+cdRjiT/dNTcwSjOXIXO0MXbqILw83e12ism07JXSRsx
	 OqdkqrlSBm99runn6/j6qbBqr6G3c8IWDAR/vbELX39X8bNZk2afpl+lbYPBgdGo2aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796352011;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=yFvsoSDRIHP0PvvIFHExmGb8TDKBZ9HR4YwuY2DmqTU=;
	b=rsHKsENdd8mSlBTfJuuszYha4O9CMiqyrvAIjWddg5m+muGM0MhC9tGw/a7Xx2M3TU/y
	 VrrDStOwLF9KkLBo2btsZz/LJlQTb1LCPxnsdG+ctCOin5lNyJuVV6z2EzVJHoi55QoWA
	 hqVASnXpyh3uFf26QgWMymHN5sM9q3g/65nehKMSmo+GFMVr15PZuCONAsdNo61tZ+8xY
	 EVg0ht/+6WoUYG+nOPUuTuIKe4yTzcHc6wF3dOBIcphUKmhVcD36ayetgtq0FEtSc2lht
	 4Tf1oh4so1W15ZoUSCJawRLl7aKPljSsjdDW309SMZScBKcpIMCr9xwTXtWoW3S44sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I4C50pcg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE281606A334;
	Fri,  4 Dec 2026 02:40:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I4C50pcg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A245C1F000CE;
	Fri,  4 Dec 2026 02:40:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796352011;
	bh=yFvsoSDRIHP0PvvIFHExmGb8TDKBZ9HR4YwuY2DmqTU=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=I4C50pcg9m4P6PT4vTgGJPBp9kylQteZuJlprhowxSBi31TyZJjfcaz3SnUL3/dFG
	 rZ2gScBz6p/SdOp6yAVbLsRqvFjPimDPVJVnWb8QTTEO1YoIEqAm/zOTQ1Xi5aP7lD
	 S3tx4gu6tQ01SNfLHTNgldTHFGL3O1h2j5sp1UpTJoA7C3s0jEcKTwiulNrgabO/dc
	 OyjGt4IeCyf8YukLjZ1wl2UtNgiQhuNjNq8D6P4M7fy0YMbGtbFj/kize7hp9HaEaH
	 sqD/63TceGyHqzIoyB0P4uMujvbRoEn7jVkRmK7Aa8ypvvVlN6Vt8AKA2p5zf8t0CS
	 z0FJWA08qrqqQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96B613924A6F;
	Fri,  4 Dec 2026 02:40:11 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2 0/3] selftests: net: fix receive metadata and
 failure reporting
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179635201039.779478.8824675799075956692.git-patchwork-notify@kernel.org>
Date: Fri, 04 Dec 2026 02:40:10 +0000
References: <20261125064110.1396439-1-xujingjing@cmss.chinamobile.com>
In-Reply-To: <20261125064110.1396439-1-xujingjing@cmss.chinamobile.com>
To: Jingjing Xu <xujingjing@cmss.chinamobile.com>
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, kuba@kernel.org,
 edumazet@kernel.org, pabeni@redhat.com, horms@kernel.org, shuah@kernel.org,
 willemb@google.com, annaemesenyiri@gmail.com, idosch@nvidia.com,
 hangbin.liu@linux.dev

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 25 Nov 2026 06:41:07 +0000 you wrote:
> Separate the failure-status correction from the zero-value tests, as
> requested by Hangbin Liu. The first patch repairs script failure reporting,
> the second enables reception independently of the expected metadata, and
> the third adds the zero mark/priority cases to the existing test.
> 
> Changes in v2:
> - Split the exit-constant correction into a standalone fix (Hangbin Liu).
> - Put both fixes before the added regression cases.
> - Retain Hangbin Liu's Reviewed-by only on the receive-enable fix.
> - Wrap that setsockopt() call to stay within 80 columns; behavior unchanged.
> - Rebase onto net-next 57f165ff2f30.
> 
> [...]

Here is the summary with links:
  - [net-next,v2,1/3] selftests: net: report SO_RCV test failures to the runner
    https://git.kernel.org/netdev/net-next/c/f7bf67e60111
  - [net-next,v2,2/3] selftests: net: enable receive metadata independently of its value
    https://git.kernel.org/netdev/net-next/c/1eaa40156889
  - [net-next,v2,3/3] selftests: net: cover zero receive mark and priority
    https://git.kernel.org/netdev/net-next/c/c73c7be6cf0c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


