Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871609;
	b=npfn6hokxtybATjtU7JwQ/8tnj/KlWwuILw3gakShdwzbo9F8aUhgddWOIo7a7KfNOY8
	 Qr5CCemJaPIDAy5HNjUZphIMO/pjXwwpVS3W09V9LoqMqOXw7D7DgkOcnpjqce/cYf5xW
	 NPIHOLrAiqwydR3OWjGDIUY5cKo/8Qf8+ef1Btii/UZ6nygFkdR/2xfmBTiMveZji1LT7
	 RZLn0tp6MBoG/mWMuHOwG2OLFqOnVQpCrlPeCDsZVloYEyiBL2kn3zHJ3gQfV7cC028rO
	 /s3sAF9Oy/LvDB3y3e1BwHPFt0jDI2UDiPyvh1uB9EZ3XaqKtKKmVXcCfnc5Xq03lIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871609;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=CEKpgDO8m1FnXd2WR92KYc3OuZz++TG/+KNPF29uDSc=;
	b=MX2dnfJePxzNaD2eIkgt0HQrA2VbSzq2NLnPUjhbr+A6DuOpaLlJQey5dAmb3B1NWwmo
	 pm4HX2CwWzoKi52Iw4EsuKzbP1XDk1YiT6w8n9fMpq145Ap/C9upkHg/TQb/K0OP77PIL
	 bgWmgl2WhrAZlQS19Vrtw9RConiLUtXgZi7QLTF2KKNzS09ODHZ84D2YeX4lkDmBkR6mP
	 ZCTAh7dQobbGymKUUuHWNsNS8yUT9iPuQiYlPtBs/Xt6SCkGjS0XPe/z+VBUiBE4ioyGv
	 JGjgsB59XQ1u7zFEpmTMCAod/wDDwqje7bHFL3xkE6UgCJPWbMRdMEEJH/nxQcQ/NYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ck/8vjcG";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16740606A31A;
	Thu, 10 Dec 2026 03:00:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ck/8vjcG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A288B1F0092B;
	Thu, 10 Dec 2026 03:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796871608;
	bh=CEKpgDO8m1FnXd2WR92KYc3OuZz++TG/+KNPF29uDSc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Ck/8vjcGwwxfoUpQSApCgExE0E9ekIEWxo0BdX6OQj8cR0bn4M39jbWUMeaunJdWS
	 32tzw7e19h5RlNGBj4KIa8hob3LfMSvgluyuv4boSwuw+76adlvjcx8tFdTZDG5nHf
	 lutLneWnWJHKLlHvzuOwZmZl0357wthFaK++K9BxLTrxRa1U5eCwom8P1XwqzjCGM8
	 pkQsoxK0RN0t8lfv18zo5TFFwK91hIYDkXiDpSbvEnT6geT8QsBS1H23EjTKKafft2
	 MHcJPnxF5D7wbbITEcNCPewC44JxE6vGFg7bYECiAMuSUix1ZwZIFc0EsMVxNcnDov
	 7ZbSn6WsxXtHQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96D52380AADC;
	Thu, 10 Dec 2026 03:00:08 +0000 (UTC)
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
Subject: Re: [PATCH net-next v7 0/6] seg6: add End.X PSP flavor support and
 selftests
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179687160739.2786819.3925300199587570861.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 03:00:07 +0000
References: <20261207-srv6_flavors_endx-v7-0-915f36aaaa35@kylinos.cn>
In-Reply-To: <20261207-srv6_flavors_endx-v7-0-915f36aaaa35@kylinos.cn>
To: Hangbin Liu <hangbin.liu@linux.dev>
Cc: andrea.mayer@uniroma2.it, andrea@common-net.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 shuah@kernel.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-kselftest@vger.kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 07 Dec 2026 09:25:10 +0800 you wrote:
> This series adds End.X PSP flavor handling in seg6local and extends the
> SRv6 selftests to cover it.
> 
> Patch 1 splits the final forwarding step out of end_flv8986_core() so
> RFC8986 flavor logic can be reused outside the End path.
> 
> Patch 2 uses that to add End.X PSP support through the same
> end_flv8986_core() path.
> 
> [...]

Here is the summary with links:
  - [net-next,v7,1/6] seg6: split final End process out of flavor processing
    https://git.kernel.org/netdev/net-next/c/271cff32fdb8
  - [net-next,v7,2/6] seg6: add RFC8986 flavor support for End.X
    https://git.kernel.org/netdev/net-next/c/5bbf4a9ce3aa
  - [net-next,v7,3/6] selftests: seg6: move SRv6 End PSP setup into its own helper
    https://git.kernel.org/netdev/net-next/c/e5b8bdef4a42
  - [net-next,v7,4/6] selftests: seg6: explicit cleanup for SRv6 End PSP test
    https://git.kernel.org/netdev/net-next/c/530fefa0a0e2
  - [net-next,v7,5/6] selftests: seg6: verify PSP flavor on the installed probe route
    https://git.kernel.org/netdev/net-next/c/563f27592a8a
  - [net-next,v7,6/6] selftests: seg6: add PSP flavor testing for SRv6 End.X
    https://git.kernel.org/netdev/net-next/c/35865aa45ea4

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


