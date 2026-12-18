Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625809;
	b=1n/uDW0pbtGxVoqliFtemlDM6nY3QAfMBg7Em47TGrKjh5jUx+s8pFSImHUxDx0xEql8
	 P16OCnqr5SjkPjDOckVIeA8aASzuND+F0qXPafLRO/RwPtTuigJLtGpeiEsN6qV3vdfff
	 mTUDimwuel+I5UnmIdnXYw2j0c1/4Try2ObNBkdYQfCMNI4pH3Jj1tU6gFTtGeOq0SuyP
	 vdnLcyOhTcFsw/zOpOv6jKCDtWUBaM0I2J5m0OpIJJA/Xtphue7/kTMfD60QbbKc+aqMT
	 qb8CbkE5Auf2WEnA70TXUU5HJcB0pZDsq3Qet2KdLNuQnxdT6mfwAt8nHBOn/+c99GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625809;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=0IcFvoqom7k6tBLmWZxBhJZmP7LD6/gonFAwCz78wT0=;
	b=HVc3ZbzGi2PEbuG+f430ozH83HWdB7AQet468q1eelqdhpf5Mm8im/CQWNS4gLS7cIWr
	 CvG7fWwshcv/M06/XsWEypKSdv4QYmzytkLd1BR4s7YRSHmpiG9PP3nQlvJBHDAaY2P1T
	 CabO4Huw9m7TY9v4CMqhVzKZv2Re9ruAwedwBD6LJ4+qOYvuMv4UeU70O280wEqiNE58Z
	 EiFsuRqbv6HKZsk3pJ8r5YtxylZgVKYPFv0cTRWhDgLBY1RSYG/K3P3rTc+ssl6w5pu0g
	 jjCSyxXZ2cPcxbFaytGFvLTj96EPMP3kgQ9BbCf5/pyG3Lbkypo99lG7ErLTnWP07GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GF/qwK66";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28991606A68B;
	Fri, 18 Dec 2026 20:30:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GF/qwK66
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B76A41F01562;
	Fri, 18 Dec 2026 20:30:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797625808;
	bh=0IcFvoqom7k6tBLmWZxBhJZmP7LD6/gonFAwCz78wT0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=GF/qwK66aV4PcSj7lPu29y3lME2Qwu5fNX5dCkO1VQs37tbhgH8cNOdlkqDzEWXh8
	 Dfq7NMPDwfQvktwQ6MCo+2gppRgE07ZisJuxAB+RzixohLaJULfM6Jw0gWUh+PEnpC
	 n7s06HdbWNMPkREcW5fExYBEBd6igcoTfWQPgdYvDD9ZxWoShuRUXlWVsYKNkixHqA
	 N7FzXjTg2hyt9FACkjNsh3Ed1umnQDKm/NWt7N5P9kS4EtLWC5MvOa/mUHCFPlnDvC
	 ymfRxjpyR3y3RGO1mNCmCtpHAlAgczUvhG+7PCmLYQcksRkOmGfvchxjkh+Ey+R2Gr
	 IZ9fDXauDgNWw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACB99392ED58;
	Fri, 18 Dec 2026 20:30:08 +0000 (UTC)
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
Subject: Re: [PATCH net-next v3 0/4] selftests: replace iperf with kperf and
 add
 RR
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179762580750.1942103.14080488386082455847.git-patchwork-notify@kernel.org>
Date: Fri, 18 Dec 2026 20:30:07 +0000
References: <20261209172046.715934-1-sdf.kernel@gmail.com>
In-Reply-To: <20261209172046.715934-1-sdf.kernel@gmail.com>
To: Stanislav Fomichev <sdf.kernel@gmail.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, andrew+netdev@lunn.ch,
 edumazet@kernel.org, shuah@kernel.org, bjorn@kernel.org, sdf@fomichev.me,
 maciej.fijalkowski@intel.com, willemb@google.com,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed,  9 Dec 2026 09:20:41 -0800 you wrote:
> From: Stanislav Fomichev <sdf@fomichev.me>
> 
> Recently added iperf throughput runs (918696-924166) have not been stable:
> 
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":99.60508305201279}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":90.65816851430006}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":92.02795621872379}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":98.78863365714747}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":103.38157195808748}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":93.64137239021106}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":101.73578035463773}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":78.15304223077422}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":103.79536587818043}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":91.48843017237692}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":75.27885187718259}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":103.5323033205535}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":92.04284599832805}
> 
> [...]

Here is the summary with links:
  - [net-next,v3,1/4] selftests: drv-net: kperf: support request-response tests
    https://git.kernel.org/netdev/net-next/c/1b6a39a51413
  - [net-next,v3,2/4] selftests: drv-net: add a closed-loop request-response test
    https://git.kernel.org/netdev/net-next/c/277295068d50
  - [net-next,v3,3/4] selftests: drv-net: add a kperf stream test
    https://git.kernel.org/netdev/net-next/c/010bdffec578
  - [net-next,v3,4/4] selftests: drv-net: remove the iperf performance test
    https://git.kernel.org/netdev/net-next/c/f2a7c3fc1f8c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


