Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499758;
	b=qobvmEH1ZhC7CIDRtK567/AjVos33Vsmh4/KHMneSRocjw2l6r+OALusE2TaPj9FpZBD
	 hE3P9NV9elohjdKUrQodFEaAfucXKgcf1gZSSTZve3KBQShPXtJVj3MTQGfdd7zxe4dOb
	 R1ONp5LlpxJPZjdIVYlAOBXWHWxoP6lgLh0+ZpMTHeyozeuxKvbPzTCjP/2ah9rBTpAk8
	 5MNSiCY7H0s8fXLY8K8jsdxjfPz5w30v//KJdCiCtHbebg4jsUvC2n3pMX1upIO5Gct47
	 Ggg6uXw8siI2l1NUHPVjroZUXHeuKajQ1kKVLSCNkXD0tqVUKteZ1j/b6E1cJxFWKlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499758;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=T9KCcBi98mAR8mshnY/prGywpoLP56Ep/gdqaa+MFCs=;
	b=cYj77/G9gTPfwkH8HmbkSsWr2gjoAYmoqYqKK3LlZHnIpVvM0ROtvZQbd2Wms68ON8Ml
	 DH2qKYS4LXsdja+LpC01Ch/E99gIyNUBVHFnxhWdoyYyOcZffoBcoFBP8OOM0aOzqzqEP
	 ckOm+VumTjt/bHvyNycJ0yodb0rOS8snBNWtjrlFotbNhnj/rUNRWacLNc6kSukg8SkDV
	 PH8VsSMm2artSRQ439L6+5AfFGYpW9N4GvKu6XMrzy1RSnB8tlZ/fKK5Po/HRtWHagPeL
	 FlfC+WlRszBwHxBBHAGkGT4Bz4OVtA2M3odneZ/0oPPWk7QuysGvmzNqi2O6dkmBRRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hX6cD5ky;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09E7E60A3801;
	Thu, 17 Dec 2026 09:29:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hX6cD5ky
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAFF51F01574;
	Thu, 17 Dec 2026 09:29:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797499757;
	bh=T9KCcBi98mAR8mshnY/prGywpoLP56Ep/gdqaa+MFCs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hX6cD5kyHM9886U3F1fXgneGkKY+SfV9KCbMwnkBZddz+t44PTF5WPf73YRh9+J3j
	 5h5HQzG4Kc+gNQgAT2/zSCSjVWOQex7TLMRwlsMKz7U1V9WYH37PJXlrGuDdYXbR5s
	 0crGpxYhK68f6cA+hhHGVUY89o9u1+xUz+m5oG3UxoXjC0QDxbdAYFUbyFSdAMxfhR
	 VfCq6MpmaOnzsQrQI1RUllTVCX8CwVYKz5IiN2maf5f6iLZ7CFW9c8PLkC+yvH96Je
	 6C+Zf3Xvsz+A4mI6zkWyS5CjxZYdc+KfH0S4C6Zl49PCSxSYk42AGjERVENDMnSqKz
	 4W24NvK6/CrPQ==
Subject: Re: [PATCH RESEND net v2] selftests: drv-net: pause: ensure the link
 partner sees the link when probed
From: netdev-bot+sashiko@kernel.org
To: maxime.chevallier@bootlin.com
Cc: andrew@lunn.ch, kuba@kernel.org, davem@davemloft.net, edumazet@kernel.org,
 willemb@google.com, pabeni@redhat.com, horms@kernel.org,
 linux@armlinux.org.uk, skhan@linuxfoundation.org, bobbyeshleman@meta.com,
 sdf@fomichev.me, leitao@debian.org, matttbe@kernel.org,
 thomas.petazzoni@bootlin.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Date: Thu, 17 Dec 2026 09:29:16 +0000
Message-ID: <179749975632.3147.10076586996979080371@kernel.org>
In-Reply-To: <20261216090829.584729-1-maxime.chevallier@bootlin.com>
References: <20261216090829.584729-1-maxime.chevallier@bootlin.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] selftests: drv-net: controllable_lp() exits on carrier-down
  before link-up

--

> diff --git a/tools/testing/selftests/drivers/net/hw/pause.py b/tools/testing/selftests/drivers/net/hw/pause.py
> --- a/tools/testing/selftests/drivers/net/hw/pause.py
> +++ b/tools/testing/selftests/drivers/net/hw/pause.py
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

[Severity: Medium]
On the remote, carrier_changes is carrier_up_count plus
carrier_down_count. That means the counter already moves by one as soon
as the remote driver calls netif_carrier_off(). With this loop, after >
before is true on that first increment, so controllable_lp() can return
while the remote carrier is still down.

This looks like the exact setup the patch is aimed at.
igb_watchdog_task() polls on a 2 second cadence and can spend up to
another 2 seconds waiting for SR_1000T_REMOTE_RX_STATUS before it calls
netif_carrier_on(). Polled phylib PHYs only restore the link on the
next poll tick. wait_for_aneg() only checks the local carrier, so the
DUT can be back up while the partner is still down.

The callers then go on to talk to the remote side.
pause_advertising_test() calls get_peer_pause_lp_advertising() shortly
afterwards. If the link partner fields are absent because the remote
link is down, the EOPNOTSUPP path quietly skips the peer check.
Otherwise the test can fail spuriously on stale or empty modes. The
require_controllable_lp() users also issue remote ethtool commands in
the same window.

Would it make sense to also wait for the remote link to come back? For
example, poll carrier_up_count instead, or poll
/sys/class/net/<remote_ifname>/carrier until it reads 1 once the
counter has moved. Or is there a reason to only look for the down
transition here?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216090829.584729-1-maxime.chevallier%40bootlin.com
