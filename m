Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540460;
	b=yUYkMXgloui5dYcNDuQuokJWWo0W1V1Qbrl6FoswL0ToiaqAD0kewE+xyXuyWcEaAv9D
	 IC8Yxs4I3LGjfsKyELy4d5ViD7vlXbD9tCLnx5my+Fb4uVX63gPyOv8cdzOXU3j5d4CQJ
	 NJYIVS1T5iOqc9h8EhA5kDbs+cZQLoJ5GpDtBrEm8RQNW94lgmcKI3m1/U5w45pLWlG2G
	 IoiZScPKRXIlwwm/VlKdQAVI3yR+GpEjrX8AMEUEY1FYwoKKB+VFck6T+kjVg+7WSgBvU
	 in3vv4IMe8X+sOOoAParpuSvtkqcDtLLqmpzDJ0QcmzGbmWWccxshSYKjU33NnMJu6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540460;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Xn2X5TNjmiuVPFMWGQ9HLFssRQwyCe/2WHGQMPGS4U8=;
	b=UmF3utBZwoZHGQEhnhhVvAJG7D7vjA6hhFAWeAfrDAfa3f0J7G5pOvkDIYundPBkhMdD
	 X+TFrn+3DX6k/FRP5W5hT7FxksdX73cB6k5Ei0slqmNCgBLejEBGoHQjHycqkBVpSCfEQ
	 xC4qYSuD5PlOu8Byuy82mNoGit3pYQbqcPMfb+ighpywFTU0FqsXw2qAnFAkPLdRf+iQG
	 meX/MBnkce1/qen+sETGzHlpJFoBUfzVbRaT1OX1s7R/rnFf6Sm8/tpREZJHoCkGGKjzV
	 ZWFaucWopZu96d+7UrSIb1Y6EkowmhDo2ZbzV+cbvWtz9RmZI4/kO8Y5rJPb1le9b8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WerAFPZN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80B33606A6A1;
	Thu, 17 Dec 2026 20:47:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WerAFPZN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EC7B1F000DA;
	Thu, 17 Dec 2026 20:47:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797540460;
	bh=Xn2X5TNjmiuVPFMWGQ9HLFssRQwyCe/2WHGQMPGS4U8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=WerAFPZNSvmLZcZHXADHRWYxQqtHp1IHMZK1td1pjjxXJ/K+98jgN+o+JK+CzWWXY
	 1ZdMcomH9ub67W3jAd0Nos3S2LeZNw8Uc6MHwbyulFXZkFNZ9yu0fdWhkwwGUmEvj/
	 1Rc2QaB0KZz9RjAMnEZbTzvaoJ7OM2kLyMStqsNME6B52VKRUfZWD6R8zSkshOzUXl
	 hTUSGMpKte/WevkgSG/HwQm4rM3wfRmSyL2TgbM6xKS8+JaJNLAff2PHUI0XnJUXTy
	 4wJIQftK1PwUimUANELalskeT19VOwWMWVcFYXMH6k6iXEMRV/xAd3+zJ8KVB8JmE+
	 Zx3esOuHms3BQ==
Subject: Re: [PATCH net-next v7 07/10] net: add dev_addr_set_sync() for driver
 address updates
From: netdev-bot+sashiko@kernel.org
To: satishkh@cisco.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, sebaddel@cisco.com,
 aradhana@cisco.com, rfaucett@cisco.com, sdf@fomichev.me, shuah@kernel.org,
 linux-kselftest@vger.kernel.org
Date: Thu, 17 Dec 2026 20:47:39 +0000
Message-ID: <179754045905.3147.12422127988378471022@kernel.org>
In-Reply-To: <20261213-b4-enic-sriov-v2-vf-receive-control-v7-7-242d103cf9dc@cisco.com>
References: <20261213-b4-enic-sriov-v2-vf-receive-control-v7-7-242d103cf9dc@cisco.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] dev_addr_set_sync() (net/core/dev_api.c:99-108) changes
  dev->dev_addr and the dev->dev_addrs rbtree while holding only RTNL…
- [Low] The kernel-doc for the newly exported dev_addr_set_sync()
  (net/core/dev_api.c:88-98) calls it a way to 'publish a driver-…

--

net: add dev_addr_set_sync() for driver address updates

This commit adds dev_addr_set_sync(), an exported helper for callers
that already hold RTNL. It takes dev_addr_sem for writing around
dev_addr_set(), so drivers that update the MAC in response to firmware
are serialized with sysfs and SIOCGIFHWADDR readers. Notification and
hardware programming are left to the caller.

> diff --git a/net/core/dev_api.c b/net/core/dev_api.c
> index 437947dd08ed5..d632614f6eafe 100644
> --- a/net/core/dev_api.c
> +++ b/net/core/dev_api.c
> @@ -85,6 +85,29 @@ void dev_set_group(struct net_device *dev, int new_group)
>  	netdev_unlock_ops(dev);
>  }
>  
> +/**
> + * dev_addr_set_sync() - publish a driver-selected device address
> + * @dev: device whose address is being updated
> + * @addr: new address, with dev->addr_len bytes
> + *
> + * Serialize the update with sysfs and SIOCGIFHWADDR readers.
> + * The caller holds RTNL and must hold neither dev_addr_sem nor the
> + * device instance lock.
> + * An ops-locked driver's ndo_work() callback holds the instance lock
> + * and cannot call this helper directly.
> + */

[Severity: Low]
This isn't a bug in the current series, but the kernel-doc only covers
locking. It doesn't say what the caller still has to do after
"publishing" the address.

The peer path netif_set_mac_address() in net/core/dev.c does these steps
around the address change:

	err = netif_pre_changeaddr_notify(dev, ss->__data, extack);
	[ ... ]
	dev->addr_assign_type = NET_ADDR_SET;
	call_netdevice_notifiers(NETDEV_CHANGEADDR, dev);
	add_device_randomness(dev->dev_addr, dev->addr_len);

Only the changelog says "leave notification and hardware programming to
the caller", and the changelog doesn't end up in the tree.

The ENIC caller later in the series sets addr_assign_type and calls
call_netdevice_notifiers(NETDEV_CHANGEADDR) itself, so nothing goes stale
in-tree today.

Could the kernel-doc list these caller duties? A future user of the
exported helper might otherwise leave uppers such as bridge, bond,
macvlan or addrconf with stale state, and leave addr_assign_type wrong.

> +void dev_addr_set_sync(struct net_device *dev, const u8 *addr)
> +{
> +	ASSERT_RTNL();
> +	lockdep_assert_not_held(&dev_addr_sem);
> +	lockdep_assert_not_held(&dev->lock);
> +
> +	down_write(&dev_addr_sem);
> +	dev_addr_set(dev, addr);
> +	up_write(&dev_addr_sem);

[Severity: Medium]
Should this helper also take the instance lock inside the dev_addr_sem
section, like the other writers of the primary address?

dev_set_mac_address_user() in this file does:

	down_write(&dev_addr_sem);
	netdev_lock_ops(dev);
	ret = netif_set_mac_address(dev, ss, extack);

do_setlink() in net/core/rtnetlink.c uses the same order:

		/* dev_addr_sem is an outer lock, enforce proper ordering */
		down_write(&dev_addr_sem);
		netdev_lock_ops(dev);

On ops-locked devices, ndo_set_rx_mode_async() and ndo_work() run with
only the instance lock and without RTNL. For example,
__fbnic_set_rx_mode() in drivers/net/ethernet/meta/fbnic/fbnic_netdev.c
copies netdev->dev_addr into the hardware MAC table while holding only
the instance lock.

The update in dev_addr_mod() takes several steps and is not atomic:

	rb_erase(&ha->node, &dev->dev_addrs.tree);
	memcpy(&ha->addr[offset], addr, len);
	memcpy(&dev->dev_addr_shadow[offset], addr, len);
	WARN_ON(__hw_addr_insert(&dev->dev_addrs, ha, dev->addr_len));

Suppose an ops-locked driver calls dev_addr_set_sync() from a worker
that holds RTNL. Could one of those callbacks then read a half-written
dev->dev_addr, or see dev_addr and dev_addr_shadow disagree, and program
that into hardware?

Documentation/networking/netdevices.rst also says the dev_xxx/netdev_xxx
functions take the instance lock themselves, and every other dev_*
wrapper in dev_api.c calls netdev_lock_ops()/netdev_unlock_ops(). Would
calling netdev_lock_ops() between down_write(&dev_addr_sem) and
dev_addr_set() follow that convention? It would also keep the
RTNL -> dev_addr_sem -> instance lock order that do_setlink() uses.

The only caller in this series, ENIC, is not ops-locked, so
netdev_lock_ops() would be a no-op there and nothing in the series is
affected today. The gap is in the exported API, for future callers.

> +}
> +EXPORT_SYMBOL_GPL(dev_addr_set_sync);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213-b4-enic-sriov-v2-vf-receive-control-v7-0-242d103cf9dc%40cisco.com
