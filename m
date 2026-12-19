Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797705611;
	b=GVY3YWn59DXQDohVW1/vQM+O7ICZ6P2VbR6Cr4f+5/CKiWsMeo5jstd+G65/eZNuzf+K
	 A3rn81Y38lPbZv8BrTvGezMTW22pgcpzKDNvaZDFDcJ8XcBR5IyxF2lv6B6OrU4v23gaU
	 ioSyI1KTqQNjsh1OY1b+Zo4TJgD+e2p5UV6+BV/1ePksB7tMng8EkROIQBiJdpqfDwKFV
	 VPwbM99rpzkQAd5c4BS1v2AZCDnvnyz9OvHkuoxVBylNCIeR7XHBf4VC0O459N8/gtCbb
	 j4axbf4anJfsRCoCgJHXBB4ybvzXGaXXrSjyWqvL+Q156NpkW7WpTdGowlycHCn1B3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797705611;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=SKo9rgP8i3RcLdHWFoqmrtVDwZaw1VxX4sTfBrdpm6w=;
	b=OcFaCo0Db0fW6TZ+O1VplgfM7IUy4s75WB+b0rfGiqEEORAaCTHj79jkkIZ9OGS4Rw5T
	 9oa8qWNct1EKspLinxesDZe1KGDzKYkxsscpDGa/bKNRIHFnVHNlxWHo7T8c3NNsoZAlL
	 wjmwcCF9o31oah0dPG+k3p3KsnEvVOBitRa3yr6Ryo0BtIOV61S4Zk+Xv+ZPKsS0HwtlF
	 5wVlUI3wBLSnDZQbaJ39rBdyUiYMwOzy3MOuQ2BwCS0tibqBxhXdjeDgqiI8TiS2/NMO6
	 1bYjXRT6JFbyDa6cASbS3Yjdg44TM/Av9H94odb0vya4TguqscRkOMEYOdqpNQIkvfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XhBjeWxP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6400E606A332;
	Sat, 19 Dec 2026 18:40:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XhBjeWxP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2E121F000DD;
	Sat, 19 Dec 2026 18:40:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797705611;
	bh=SKo9rgP8i3RcLdHWFoqmrtVDwZaw1VxX4sTfBrdpm6w=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=XhBjeWxP4Stvl7zQiAE9ymiRijHxR1DYN1a922vAuLcj7j7lsG2kjcrrXQNqOrbBH
	 bYHwYFbQUv7aYVYNjhwM8fnkC4oyp5x/XWjNv8um1xJdqcgUofUdCSVQ4BOBVytjEr
	 FjKo/we8xHP55/DspK/AU4ugokWTx4G+xOe6in3OikXLUdUIhmjv8yMvIrapWha9Z7
	 DWoKdpdmJ1t1i9FosxmsDntqJTSYSj3JjPve6lbMTn3yPyRTna38oRI7H8m2M+gOLl
	 BnVQh65Ullo0XCBJVDWzoYCSie8YhtWNrxRo6etWa5OiCheNBgRkBbcHhqyE/E6iw0
	 N2DnO/Rm3dWIA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9E9E39D0C3A;
	Sat, 19 Dec 2026 18:40:10 +0000 (UTC)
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
Subject: Re: [PATCH net-next v3 0/4] netconsole: give the console of each
 target a
 unique name
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179770560949.2433626.3106308994989277659.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 18:40:09 +0000
References: <cover.1797363782.git.chris@chrisdown.name>
In-Reply-To: <cover.1797363782.git.chris@chrisdown.name>
To: Chris Down <chris@chrisdown.name>
Cc: leitao@debian.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 corbet@lwn.net, shuah@kernel.org, skhan@linuxfoundation.org,
 gustavold@gmail.com, horms@kernel.org, rdunlap@infradead.org,
 linux-kselftest@vger.kernel.org, netdev@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, pmladek@suse.com,
 john.ogness@linutronix.de, printk@lists.linux.dev, kernel-team@meta.com,
 andriy.shevchenko@intel.com, sashiko-bot@kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Tue, 15 Dec 2026 19:44:17 +0000 you wrote:
> 0d97bae9abbe ("netconsole: register one console per target") calls the
> console of a target netcons_<target name>, but only 15 characters of
> that fit and a target made through configfs always has index 0, so
> targets whose names start with the same seven characters all register
> a console with the same name and index. At the moment that only means
> that /proc/consoles can't tell them apart, but with the per-console
> loglevel series [0] applied on top, the second such target fails to get
> its directory in /sys/class/console, and the replay trigger planned for
> netconsole [1] would go by the same names.
> 
> [...]

Here is the summary with links:
  - [net-next,v3,1/4] netconsole: give the console of each target a unique name
    https://git.kernel.org/netdev/net-next/c/19d307126e86
  - [net-next,v3,2/4] netconsole: show the console of a target in configfs
    https://git.kernel.org/netdev/net-next/c/254e46d8ea86
  - [net-next,v3,3/4] docs: netconsole: document console_name
    https://git.kernel.org/netdev/net-next/c/1ae9ef3c38ef
  - [net-next,v3,4/4] selftests: netconsole: check that targets get distinct console names
    https://git.kernel.org/netdev/net-next/c/de9ca1b4ba1a

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


