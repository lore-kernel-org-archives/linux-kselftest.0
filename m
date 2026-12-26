Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798329008;
	b=pYmTWF8Siktl32/+iDsovndHDBkZZl/MFC5S7fZV9fXB3ZL5GwQ1ly/oxpV9kgt7+pGC
	 fJd6OuXSq4yyGuE2dm4ehCTxsbWWYpzjP5WuS5YPeRsSdHpYobkLGIIeclQGSlC8/VV29
	 66IqefH7hbjW9nLQuTeNv/xOMhDB9xBJuaowd0t7QP6ufoQ4/pj0GP0iMbIQS0zVrnYnf
	 maSYoXVLAizw8NeWP1NaLIS/JBNPHtuDfT11pQ14D4e371i/04LUkLtNNMxZfcVURv0nh
	 IiWkPjpCnQDB+UnSlPifzdsYfNM4tU5H3fXHwniG3cRNJu6TUHslySND2fMd+Wep33w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798329008;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=HORLuORP5rCVdji8XM5BvwxBed+v7ENUq+J8z359img=;
	b=Ce1WwwYIZxPyA5WPHnMGspw1ZZ2zHtuJZby3nkxPRvr5AxYRCjQQflsTMwUYfmv/5exz
	 EmkrAcKMuIFRL7hntwhubgDPyiTxz35WU7Lz+whnbPDVBghy8HUt0FiKyhZiRYmq2GQ0x
	 N8Jyv52iccp94wgJOtxmjXBaOImtmOR8j4LsE3zABUfPfJrXYFtflMAIRL2xGT7d3lAH9
	 6ZdS1wO43gDIxDrRRc6f9qjKTifN9JcOeBwt22LoZk0lMrRBWNUD8vrFLE2864UvFPHr2
	 tSerKbydiZRLezdeSW0RBOB7IIn7K5i1WiNrHcq/A9+f57qAT6haPaDQ5DNQCcRG3qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FL28w2i0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB018606A31A;
	Sat, 26 Dec 2026 23:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FL28w2i0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48F021F000D9;
	Sat, 26 Dec 2026 23:50:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798329008;
	bh=HORLuORP5rCVdji8XM5BvwxBed+v7ENUq+J8z359img=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=FL28w2i0phXYm4JDy3wRK4xGvhWLtbZ3gztWGa4tZRP0rzTkG2/neZn1KEtuQ0PRx
	 X9VB2vTNfv+kfDUeHD/cjiRSwmfzxPUXpUwOAVmZh0gRZzXKnIffKyEHl6mHdo0xe8
	 /dNHkpfz48cD21XWS3XL6wC2twI6PpK/NHIAt8fWcDfL+34r/+CZDe1nOZMmAjtiyT
	 pz8+gZDaUyz4tA+0Wm5VuYEtUciJun9URvtAYOdmLFa5fDc3dhSnKfT1pIFXlNjqQp
	 oVqOYjHr+AigCGEsrxTvIYPoHRNeeIztv1VigMEK8fP5ATOBdmqXk7+RWMDXzAPtxp
	 cOz0yk67sqvDg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3CEB1392653D;
	Sat, 26 Dec 2026 23:50:08 +0000 (UTC)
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
Subject: Re: [PATCH net] selftests: ovpn: fix socket leak in
 nl_ctx_alloc_flags()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179832900678.1081085.12147471518245985552.git-patchwork-notify@kernel.org>
Date: Sat, 26 Dec 2026 23:50:06 +0000
References: <20261221235701.1021323-1-bailuyao1997@gmail.com>
In-Reply-To: <20261221235701.1021323-1-bailuyao1997@gmail.com>
To: Luyao Bai <bailuyao1997@gmail.com>
Cc: antonio@openvpn.net, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, shuah@kernel.org,
 sd@queasysnail.net, ralf@mandelbit.com, horms@kernel.org,
 netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Mon, 21 Dec 2026 23:57:01 +0000 you wrote:
> nl_ctx_alloc_flags() allocates and connects a netlink socket before it
> resolves the ovpn generic netlink family. When genl_ctrl_resolve()
> fails, for example on a kernel without ovpn support, the code jumps to
> err_free, which only frees ctx, so the socket is not freed. The error
> paths before and after this one go to err_sock. ovpn-cli exits soon
> after this failure, so the leak only shows under a leak checker.
> 
> [...]

Here is the summary with links:
  - [net] selftests: ovpn: fix socket leak in nl_ctx_alloc_flags()
    https://git.kernel.org/netdev/net/c/8714583c5a07

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


