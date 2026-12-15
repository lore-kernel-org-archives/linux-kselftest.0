Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339248;
	b=LI1f2PaQKrjbrFd/eeeWBtgDrq78892PrFl3dixzWh+WXxkUzW/ZiTnq3Yg42sZ5KmFa
	 J9r9OV/xRIlAiqCroTJZI9xbAyvXcWiVgWtEhxV2WM4R7S7wI4C565z9P02BOW/B/fIuy
	 IR7b5q6qKfY2ni+FS1xn1KvZfOZXGYRLnJVbf+3bOuMhXIYKiBYGCVXH0X9If/VZWEUTf
	 XjHNPkJQTnZxJzzXl3UkzGdJHzE1mMsOti/KZgVPV+w4TQpjzPyQOb8ci3pD2yFNaDKMo
	 gcTbat9QZ6Roib4NHSCjWIg4IYIadGk5HC5VLtqGNK1PB/+9SWoUY0hzfsAiiCgOJ8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339248;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=zIXYHFQtcoVg7GlzZQPSDxFK+K+JcOgtdyuCq6St9g0=;
	b=rGGIda0ETlewydbZKc1uu3zRzwEYpimk0Wgddk2aVhTXRDsjnqr/oVY+j1B1EK57oX7E
	 1EsRL3my7yT+/DfEab2530vZLi3ELyXXyzOxiR/tvSV+EtZWbbExeisFKljFa4thWMGte
	 2IK7OsacoL2RJ8obuzdTWtSLbtD46szh200LgBFAkBwalUONlBGVcSKRIVnGl0W99s2ip
	 l2h6S/JF+L8QTtX4bb1ef6fro2oS6geXpADEiH5XOAQBoZkwJPqPEuNNDRxhR9im1QE7+
	 suYoiqeoYX/uroAV+lFo6RiAFQJJFfBk/tIEQlH8QKHIihwys6kdQWvvyuoLCEnLeWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=i0sAT4OT;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E820606A31D;
	Tue, 15 Dec 2026 12:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E820606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=i0sAT4OT
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id A0BB04E419C9;
	Tue, 15 Dec 2026 12:54:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6D0E660080;
	Tue, 15 Dec 2026 12:54:05 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7FA3C103C10AE;
	Tue, 15 Dec 2026 13:53:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797339244; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=zIXYHFQtcoVg7GlzZQPSDxFK+K+JcOgtdyuCq6St9g0=;
	b=i0sAT4OTlyvcLdOq6LgsjgtUKFQy7LOHePxP9OQCOZE9ZFbohlAYaiRS/jtT0Ak/mJQ3GJ
	EN0GMdm8mUHU/3MWTPCfpRi7iklQqzvVT0t4BWTakuKkrYokpkPKmE9xK7PCEbtZ9bm5VD
	rwMZaBfVfVy4egjuhPcENKRdoL+Pxu8STjnrFSizpjKZDIcn/L8H+b+9qmqBlqgnS2ZuSK
	5waL6DhzfR4hkX8i+xaqB2SD6/7HyHvCJOM3AWcr1ieK+hSK6wAtgBWgORCpbdv22gnRfG
	29W8R7h+HpIKOV4aepwgCNjxVl/3EgO5dtB2F9P0+7O7gSVhr2JCZ18wE0365Q==
Message-ID: <a288a416-0b2b-4b7f-b4d0-f081306169b9@bootlin.com>
Date: Tue, 15 Dec 2026 13:53:48 +0100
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
 <sdf@fomichev.me>, Breno Leitao <leitao@debian.org>, matttbe@kernel.org,
 Nicolai Buchwitz <nb@tipi-net.de>
Cc: thomas.petazzoni@bootlin.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
References: <20261128101725.17398-1-maxime.chevallier@bootlin.com>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261128101725.17398-1-maxime.chevallier@bootlin.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi folks,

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

This patch seems to have gone under the radar, understandably.

The EEE kselftest series [1] relies on this patch's changes,
as it uses the same peer detection logic.

Should I resend it ?

Maxime

[1]: https://lore.kernel.org/r/20261210155631.149671-1-maxime.chevallier@bootlin.com

> ---
>  tools/testing/selftests/drivers/net/hw/pause.py | 15 +++++++++++----
>  1 file changed, 11 insertions(+), 4 deletions(-)
> 
> diff --git a/tools/testing/selftests/drivers/net/hw/pause.py b/tools/testing/selftests/drivers/net/hw/pause.py
> index ca4a55e59c30..5d7518f33e83 100755
> --- a/tools/testing/selftests/drivers/net/hw/pause.py
> +++ b/tools/testing/selftests/drivers/net/hw/pause.py
> @@ -8,6 +8,7 @@ Driver-related behavior tests for Pause-based Flow Control.
>  import errno
>  import json
>  import os
> +import time
>  
>  from lib.py import KsftFailEx, KsftNamedVariant, KsftSkipEx
>  from lib.py import NetDrvEpEnv
> @@ -99,8 +100,8 @@ def controllable_lp(cfg):
>      if controllable is not None:
>          return controllable
>  
> -    before = int(cmd(f"cat /sys/class/net/{cfg.remote_ifname}/carrier_changes",
> -                     host=cfg.remote).stdout)
> +    carrier_changes_cmd = f"cat /sys/class/net/{cfg.remote_ifname}/carrier_changes"
> +    before = int(cmd(carrier_changes_cmd, host=cfg.remote).stdout)
>  
>      ret, _ = ethtool_ret(f"-r {cfg.ifname}", is_get=False)
>      if ret != 0:
> @@ -108,8 +109,14 @@ def controllable_lp(cfg):
>  
>      wait_for_aneg(cfg, link_drop=True)
>  
> -    cfg.lp_controllable = int(cmd(f"cat /sys/class/net/{cfg.remote_ifname}/carrier_changes",
> -                                  host=cfg.remote).stdout) > before
> +    link_changed = False
> +    end = time.monotonic() + 5
> +    while not link_changed and time.monotonic() < end:
> +        time.sleep(0.1)
> +        after = int(cmd(carrier_changes_cmd, host=cfg.remote).stdout)
> +        link_changed = after > before
> +
> +    cfg.lp_controllable = link_changed
>      return cfg.lp_controllable
>  
>  def require_controllable_lp(cfg):

