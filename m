Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827122;
	b=MC4d6POsXXFUPlpPZVahT5pec7DnTDyFBmgNO6/kjLq76hhEr8JmhqoIQSSBHeiDwd7A
	 08cpzF3WkIUBJUPhr521Ct0ix2sqAM+vtyZNctXdL2RStdTn7Jb1vlQZoThggdJbh7ui9
	 R5vHtGmOaG6aOgOfDfiltxITt4uEbuQYzrsqiNNl2p+JtoSR56iQIZiBpKorBLoDFYFhY
	 h3qkAEL3HHWIt/2+b3tz7tjEA9TlzOO3QLYIRe6CGVpMbDZk7ZfuTlbzDFSKnxWzgdEwO
	 YRbqRgXv5mK1U7Lm94y8xFUw6HE3Wk8q8aLYEQ7PkACm0PU4KGGAq/GrXMJYtQ5XHcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827122;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=ScYLFO9D6rib3KH5IT+G9PhO0no98z/Xlw3WOr2V1rs=;
	b=taB3rExzirorobLOobtmurHkJY+43Wh9OvTa5TsirFJJqKUMPkAW3Wi9SPWOwQLppJLb
	 sKbwI3x7+v3sUJzph2p2/e5ff+eb2CddqUsYqHbpnT9zPtIWq/uL+7iZqEOdx41lnQcPz
	 rHVjlU7Y/nJmM3rhmQa15gShJfEjZcbBLycnIiEOR9RvVkm6bUI3c2pNUU0Yiiu7uDV7m
	 FaBvxsMtFdfbWWgn1yg6m/unS+vuKTeWmJk8foHkQo/7/pvxa9pMT2L3PNq5ne3RHJxcl
	 3WPWopxm6VxutASigqV6p60XR3TsybURLwF1/21b4v2zNSJCkOtnUJC8q5imryjcmKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=WfmnGGVQ;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE7D3606A32D
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 14:38:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE7D3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=WfmnGGVQ
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 4BA114E4192C;
	Wed,  9 Dec 2026 14:38:40 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 16410601DE;
	Wed,  9 Dec 2026 14:38:40 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A1DE011ED190D;
	Wed, 09 Dec 2026 15:38:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796827118; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=ScYLFO9D6rib3KH5IT+G9PhO0no98z/Xlw3WOr2V1rs=;
	b=WfmnGGVQy5VjDH2XTvY39cLFRHp4YpwJeNTrqRhNF6MlxPaJFU8YUv6C+bsURgZU75OG/V
	9tzuRXfgqAyeG6UpRirJOC6jqLDTD6yppbiGGzEV0Ys/3ze2OWoyIwaeCEHSjbCbuGDuHm
	HMoq9NHqHh51/H3rKp6ZAlUE/iHTNbp3cMSFhtzu0QdB8HE/j+NRkMqYEaNpYfTIqP7T+U
	3LFsdKihZK6x77GKVBIpSTWfHaByzWTFFBCa6Enn/jCAPjFbg3sILTplBN7S8c66S0f+0w
	dVGUGIAme6vWjMl4jeGQ9TsQoppJC3vkBSuoOskD67hkT3bpH+lr1unTuyAuOQ==
Message-ID: <b8b7363f-31de-459b-9afb-8d0055996709@bootlin.com>
Date: Wed, 9 Dec 2026 15:38:29 +0100
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2] selftests: drv-net: pause: ensure the link partner
 sees the link when probed
To: Andrew Lunn <andrew@lunn.ch>, Jakub Kicinski <kuba@kernel.org>,
 davem@davemloft.net, Eric Dumazet <edumazet@kernel.org>,
 Willem de Bruijn <willemb@google.com>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, Russell King <linux@armlinux.org.uk>,
 Shuah Khan <skhan@linuxfoundation.org>,
 Bobby Eshleman <bobbyeshleman@meta.com>, Stanislav Fomichev
 <sdf@fomichev.me>, Breno Leitao <leitao@debian.org>, matttbe@kernel.org
Cc: thomas.petazzoni@bootlin.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
References: <20261128101725.17398-1-maxime.chevallier@bootlin.com>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261128101725.17398-1-maxime.chevallier@bootlin.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On 11/28/26 11:17, Maxime Chevallier (Netdev Foundation) wrote:
> When probing for the kselftest remote in the Pause test, we try to
> detect if it is directly connected to the DUT, or if it's reached
> through switches.
> 
> For that, we trigger a renegotiation on the DUT, and check if the link
> flaps on the remote end. The current implementation may hit a race
> condition if the link flap happens so fast that we don't see it when
> checking on the remote.
> 
> Let's rework the logic by measuring the number of link state changes on
> the remote, then triggering the renegotiation, then re-checking on the
> remote if the link change counter has changed, or changes within the
> timeout window.
> 
> While at it, do a small refactor to store the "get the link change
> counter" command into at dedicated variable that we re-use afterwards.
> 
> This has been found while running the stmmac kernel selftest suite
> between an imx8mp + ksz9131 PHY and a Intel i350-T4 card, the
> renegotiation happened too fast to reliably see it on the intel card
> side.
> 
> Fixes: 8f897f26ef34 ("selftests: drv-net: pause: Validate the pause autonegotiation with a partner")
> Signed-off-by: Maxime Chevallier (Netdev Foundation) <maxime.chevallier@bootlin.com>

It seems to me that this V2 doesn't trigger the problem that
v1 did. Looking at the runner logs, the various runners that fail
the pause tests do so because the driver doesn't behave according
to our expectations:

ice, i40e and apparently mlx5 have the same kind of issues I've
seen with igb and ixgbe, they report the negotiated pause params
instead of the configured ones, and they don't report supporting
Asym while they actually do.

I haven't looked more deeply into the other failures though, but
they pre-date this patch.

To me it seems this V2 is fine, but let me know if there's any
more improvements I can do. In the meantime, I've setup the
fiber runner as Andrew suggested, I'll add it in the remote when
this patch lands,

Thanks,

Maxime

