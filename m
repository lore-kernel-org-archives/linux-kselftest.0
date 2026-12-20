Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797779422;
	b=dhy4Mb3E6tZMigaixz6f82Fk2QZMhm1J9cYXd2x1FiM84PYMM26emFtWrGtxKTbVWGRb
	 ds9dEn7j0XGXkVGvRkh1XNfu8c9DATZ1sFvk/oDmkqJjTWloOfTlldX9Cc9W6n4c4nMCa
	 PMri/S3hUvIoLYb3LQZapY97NwNmHgxVEzSg1g8EDfARbGGpd/KPUWVcNSn6rs7jXjF6D
	 tkj9QL4zelf1pPWMr/LvKkfwFMQVO9VkjDaZo7+kfoBzgxKIB4tcfTYn+DTNVGyW/ZnKV
	 FnbYTPduRuXb0zgBVICQ++fQT4VfGsMkiiwm8VJkEhx6GNvK/kva2C3wBCyFRxQI4dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797779422;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=GgMow4FHSvjl0UH8WrXitJIiwAKjrlHoEBot/7n09QU=;
	b=oxAejSK9G/H5Yr2Ss4a8aQ/rcklu7d4slFk6P4DCV/zW7NGI9RoN/F918wppFY5vJFAk
	 sEo7pW4CTfamjxgp5+xTAv7kKZ4v9sqRZtQaIgH1SFOPLyAISsFNTOfaQV93Rj6iUYhEY
	 /jz961wY6//axnsAALuwKwyRWFrdNc9cblCTqsUz2rBauqf+OVBWlrQ/58mCA0fFZgT32
	 k0I7tE0lKasAzryueuQ1H8YtoJXl3sbU4QNNfLUgVlQ5ooJ8Qq9HNwAOLi9CVMhGjGEiM
	 utw0dUg+T3blkB+JrjXiKRLYkRgJyNJyK7NnGrlyksuNq2v2ofu8DIuB9ZEWls3s3hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=loOrm+rU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21187606A33A;
	Sun, 20 Dec 2026 15:10:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=loOrm+rU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B60781F000DB;
	Sun, 20 Dec 2026 15:10:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797779421;
	bh=GgMow4FHSvjl0UH8WrXitJIiwAKjrlHoEBot/7n09QU=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=loOrm+rUnOgkMa6hvlA/ljQr5BJ0OvBzDpEeQXW2fpyKZjzc8/WLFa/uR5tj0tDri
	 3yRqkN3xWYFmRRnuxRqchO/DvW0u1X2FQ73e726eJixodcv9g3rVTCXZ6UeiXunice
	 7lviXunvCiDZDxCto7dG5uHHjZYan3aqyPNyouCspP3Gw8Nd/B8WsDKmMsbeWoN1j2
	 kkJQNhd41XmtJkfDSzJd/og9KAZr4a1xt73R9GaC8MpDnEmW/ZCdkZuEbgN4ZCF8xy
	 MyHOSy9RQX5X5xF1mAYUysRTzs5WuGbOHtW1cHGiu45fpl++srdU8K1sCNpn3xsZWY
	 AlRaQS8pdFI6g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACBA13809A18;
	Sun, 20 Dec 2026 15:10:21 +0000 (UTC)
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
Subject: Re: [PATCH net-next v12 0/4] net/sched: sch_fq_pie: add per-flow
 class
 statistics
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179777942024.2821431.4678420951514000181.git-patchwork-notify@kernel.org>
Date: Sun, 20 Dec 2026 15:10:20 +0000
References: <20261215185434.389210-1-hemendranaik@gmail.com>
In-Reply-To: <20261215185434.389210-1-hemendranaik@gmail.com>
To: Hemendra M. Naik <hemendranaik@gmail.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, jiri@resnulli.us,
 jhs@mojatatu.com, shuah@kernel.org, donald.hunter@gmail.com, ast@fiberby.net,
 toke@redhat.com, liuhangbin@kylinos.cn, j.koeppeler@tu-berlin.de,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 vishy0777@gmail.com, tahiliani@nitk.edu.in

Hello:

This series was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Wed, 16 Dec 2026 00:24:30 +0530 you wrote:
> FQ-PIE runs an independent PIE controller per flow but exposes no
> per-flow statistics. This series wires up fq_pie_class_ops to expose
> per-flow AQM state (prob, delay, deficit, avg_dq_rate) via
> 'tc -s class show', following a similar pattern as FQ-CoDel.
> 
> This patch series is accompanied by a companion iproute2 patch series that
> will be posted on net-next as well.
> 
> [...]

Here is the summary with links:
  - [net-next,v12,1/4] net/sched: sch_fq_pie: add per-flow statistics via class ops
    https://git.kernel.org/netdev/net-next/c/7fb20b4b417a
  - [net-next,v12,2/4] selftests: tc-testing: add fq_pie per-flow class stats test
    https://git.kernel.org/netdev/net-next/c/9a67a643d5a6
  - [net-next,v12,3/4] net/sched: pie: correct tc_pie_xstats field documentation
    https://git.kernel.org/netdev/net-next/c/49f99fe32c65
  - [net-next,v12,4/4] Documentation/netlink/specs: tc: describe fq_pie per-flow class stats
    https://git.kernel.org/netdev/net-next/c/8f76771cd797

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


