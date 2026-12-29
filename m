Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798540066;
	b=jlIQXuw3+wWIV1ouR2RkmP19YshV8bSU2NV5oUGF8W4/lUN+JYFaTstWLEacgvVU4b4U
	 3kGhnq1fd8JEkUwyo4Sz9ESbdLRqTE39iTudRlkIes+pv9ulUpBWPPNW/YyvfRcC4XZrJ
	 PiqMtuhYiGmq25mxtNGjikDFQsQus0ozR55zpcDrxEHpmJbinuo9UnOXqOq3wvDRZfSxz
	 hj30rUL2zzZbMZEqQBPkxVhn5XwOfj76ND8yJF4SZ7imfmsJSdqIpTq1EkBCxytfSHzhR
	 VFAsjmO1Fktlyo0SReRIMb9i30DA937WUNz/Owvg44BdXZXLYn0ZujgFvdyNIKOjKPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798540066;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=RQ2UjZ5nco2pcejM9KwCTjdGTM3X6QPzWrK8c+KXWvQ=;
	b=2Tg46hHPjbE0fOaIe5cgrgbOslqpYw7d4mZRArbEh+rziXD8mTOBlWg0lmyGyFbsHz8K
	 fcCl5jmU/VyTiYh8N9wu2TLCQSZfEY8XZKybXtvxfJR+6Gjuw8AV8sPYjmzL6UCroZoOi
	 q6QqUw1ALvyKi45L+PY5zX5Jy6YU700GziGkntaPmyds9WUHxAENU2i5chkcMEJrrk2ID
	 AR/FfCx52ceNa09IdsmykpfXW8L0MQVk2Hu7rju5C7nzR2ofADPP65PutKZ1X/5w1c/y5
	 9iIfXied3cc3cQIKyRvR+A8iGaK+xKFGU1rGJFKJj+oDnt+h0U/3xh61SDrB+8Og1+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dvh0RAhz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 742AD606A31F;
	Tue, 29 Dec 2026 10:27:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dvh0RAhz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 721E81F000D9;
	Tue, 29 Dec 2026 10:27:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798540066;
	bh=RQ2UjZ5nco2pcejM9KwCTjdGTM3X6QPzWrK8c+KXWvQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=dvh0RAhzdg4la4G7+k0Bx9Hi9rNwEdtrY8OJO50O37ra5BoM0A+o+TNOa1uNfCng0
	 TReI1M+5YbWWnaBYVTdb3lyznsRM0Tlf7Xgfl/ha2rZledjtFsa23mNBeDaLr35gb9
	 tKUH0GMZCZCW1T2BbRNWzffbDvlcyEbrb8NMHKC7p1Ec9mTPzGkgD4sTSBXPJli9Ma
	 Ac0yGbiaCmSnF+oKGbSRVrr3CmWofm6c5U5lhtbsO3CdWq6TlKxXTWYnBxX8GztDd9
	 AwDwpTJiXzI11HyV4dftU2nnkuxGj2VZHy5md/XzAbxCKxBCAHErK0OZhJLoEpn0S4
	 ZS1wX11G+tlwQ==
Subject:
 Re: [PATCH net v3 1/3] vlan: saturate VLAN_HLEN subtraction in the MTU limit
From: netdev-bot+sashiko@kernel.org
To: xiaolinkui@126.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, shuah@kernel.org, sd@queasysnail.net,
 netdev@vger.kernel.org, horms@kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, xiaolinkui@kylinos.cn
Date: Tue, 29 Dec 2026 10:27:44 +0000
Message-ID: <179854006497.2435140.10321003091394999850@kernel.org>
In-Reply-To: <20261225095644.186852-2-xiaolinkui@126.com>
References: <20261225095644.186852-2-xiaolinkui@126.com>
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

Critical: 0 · High: 0 · Medium: 1 (3) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [Medium] At this commit, the limit enforced by vlan_dev_change_mtu()
  (net/8021q/vlan_dev.c:183) disagrees with the two MTU propagation…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but the legacy
  ioctl creation path still ignores the macsec VLAN_HLEN reduction.
- [Medium] This problem wasn't introduced by this patch, but the macsec
  driver has the same kind of non-saturating unsigned subtraction.
- [Medium] This problem wasn't introduced by this patch, but
  vlan_max_mtu() (net/8021q/vlan.h:118-126) only reduces the limit when…

--

vlan: saturate VLAN_HLEN subtraction in the MTU limit

This commit adds a vlan_max_mtu() helper that saturates the VLAN_HLEN
subtraction at 0 when the lower device is macsec. It uses the helper in
vlan_dev_change_mtu() and vlan_newlink(), so a very small macsec MTU no longer
wraps the VLAN limit to a value near UINT_MAX.

Closes: https://lore.kernel.org/netdev/179690193271.3148.7137054189173343652@kernel.org/

> diff --git a/net/8021q/vlan.h b/net/8021q/vlan.h
> index 4930e6e861091..c23704e2a04b9 100644
> --- a/net/8021q/vlan.h
> +++ b/net/8021q/vlan.h
> @@ -115,6 +115,16 @@ static inline netdev_features_t vlan_tnl_features(struct net_device *real_dev)
>  	return 0;
>  }
>  
> +static inline unsigned int vlan_max_mtu(struct net_device *real_dev)
> +{
> +	unsigned int max_mtu = real_dev->mtu;

[Severity: Medium]
This is a pre-existing issue, but can the macsec MTU read here already be
invalid because of a similar unsigned wrap in the macsec driver?

macsec_change_mtu() does:

drivers/net/macsec.c:macsec_change_mtu() {
    ...
	if (macsec->real_dev->mtu - extra < new_mtu)
		return -ERANGE;
    ...
}

If the device under macsec has an MTU below extra (32 bytes with the default
ICV), the subtraction wraps and any MTU up to ETH_MAX_MTU is accepted.

The NETDEV_CHANGEMTU case in macsec_notify() wraps the same way, so the macsec
device isn't clamped:

drivers/net/macsec.c:macsec_notify() {
    ...
			unsigned int mtu = real_dev->mtu - (m->secy.icv_len +
							    macsec_extra_len(true));

			if (dev->mtu > mtu)
				dev_set_mtu(dev, mtu);
    ...
}

For example, with macsec0 on top of dummy0:

  ip link set dummy0 mtu 10
  ip link set macsec0 mtu 65535

The first command leaves the macsec0 MTU unchanged and the second one
succeeds. vlan_max_mtu() then returns 65531 for macsec0, and oversized packets
are dropped in macsec_encrypt().

macsec_newlink() handles the same case with a signed mtu < 0 check. Could the
two sites above saturate in a similar way?

> +
> +	if (netif_reduces_vlan_mtu(real_dev))
> +		max_mtu = max_mtu > VLAN_HLEN ? max_mtu - VLAN_HLEN : 0;

[Severity: Medium]
This isn't a bug introduced by this patch, but does vlan_max_mtu() return too
large a limit for a stacked VLAN (VLAN over VLAN over macsec)?

In that setup real_dev is the inner VLAN, and netif_reduces_vlan_mtu() only
looks at the immediate lower device:

include/linux/netdevice.h:netif_reduces_vlan_mtu() {
	/* TODO: reserve and use an additional IFF bit, if we get more users */
	return netif_is_macsec(dev);
}

This is false for a VLAN device, so the outer VLAN gets the full MTU of the
inner VLAN even though a second 4-byte tag is added.

With a 1500 byte MTU under macsec and the default ICV, macsec gets 1468 and
both the inner and outer VLANs get 1464. A 1464 byte packet on the outer VLAN
becomes:

  1464 + 8 (two tags) + 32 (macsec overhead) = 1504

The software path in macsec_encrypt() then drops it, because 1504 is above
1500.

> +
> +	return max_mtu;
> +}

[ ... ]

> diff --git a/net/8021q/vlan_dev.c b/net/8021q/vlan_dev.c
> index 50f4446f59a0e..8b92b14b81590 100644
> --- a/net/8021q/vlan_dev.c
> +++ b/net/8021q/vlan_dev.c
> @@ -179,11 +179,8 @@ static netdev_tx_t vlan_dev_hard_start_xmit(struct sk_buff *skb,
>  static int vlan_dev_change_mtu(struct net_device *dev, int new_mtu)
>  {
>  	struct net_device *real_dev = vlan_dev_priv(dev)->real_dev;
> -	unsigned int max_mtu = real_dev->mtu;
>  
> -	if (netif_reduces_vlan_mtu(real_dev))
> -		max_mtu -= VLAN_HLEN;
> -	if (max_mtu < new_mtu)
> +	if (vlan_max_mtu(real_dev) < new_mtu)
>  		return -ERANGE;

[Severity: Medium]
At this point in the series, can this check reject the MTU that the
propagation worker asks for, leaving the VLAN with its old, oversized MTU?

vlan_dev_work() still passes the raw lower device MTU and ignores the result:

net/8021q/vlan_dev.c:vlan_dev_work() {
    ...
	if ((events & VLAN_WORK_MTU) && vlandev->mtu > real_dev->mtu)
		netif_set_mtu(vlandev, real_dev->mtu);
    ...
}

For a macsec lower device with a non-zero MTU, real_dev->mtu is always above
vlan_max_mtu(real_dev), so the call fails with -ERANGE.

Take a VLAN with MTU 1464 when macsec0 is set to MTU 2. Before this patch the
limit wrapped to 0xfffffffe and the VLAN was clamped to 2. With this patch the
limit is 0, so 2 is rejected and the VLAN stays at 1464.

That change in behavior applies to macsec MTUs of 1 to 3. For 4 and above the
clamp already failed before this patch.

The NETDEV_CHANGEMTU handler in vlan_device_event() also compares against the
raw MTU, so it skips VLANs that are above vlan_max_mtu(dev) but not above
dev->mtu:

net/8021q/vlan.c:vlan_device_event() {
    ...
			if (vlandev->mtu <= dev->mtu)
				continue;
    ...
}

Both sites are converted to vlan_max_mtu() later in the series by "vlan: fix
MTU propagation over macsec", so this only affects bisection or a partial
backport. Would it make sense to reorder or combine the two patches?

[ ... ]

> diff --git a/net/8021q/vlan_netlink.c b/net/8021q/vlan_netlink.c
> index 8c0c33cff4539..47fdb14fe0866 100644
> --- a/net/8021q/vlan_netlink.c
> +++ b/net/8021q/vlan_netlink.c
> @@ -178,8 +178,7 @@ static int vlan_newlink(struct net_device *dev,
>  	if (err < 0)
>  		return err;
>  
> -	max_mtu = netif_reduces_vlan_mtu(real_dev) ? real_dev->mtu - VLAN_HLEN :
> -						     real_dev->mtu;
> +	max_mtu = vlan_max_mtu(real_dev);

[Severity: Medium]
This is a pre-existing issue, but should the legacy ioctl creation path use
vlan_max_mtu() as well?

SIOCSIFVLAN with ADD_VLAN_CMD doesn't go through vlan_newlink():

vlan_ioctl_handler()
  register_vlan_device()
    register_vlan_dev()

and register_vlan_device() copies the lower device MTU without the macsec
reduction:

net/8021q/vlan.c:register_vlan_device() {
    ...
	new_dev->mtu = real_dev->mtu;
    ...
}

A VLAN created this way over a macsec device with a non-zero MTU starts above
the limit that vlan_newlink() and vlan_dev_change_mtu() enforce. With a macsec
MTU of 1468 it gets 1468 instead of 1464, and with a macsec MTU of 2 it gets 2
instead of 0.

With a 1500 byte MTU under macsec and the default ICV, a 1468 byte packet on
that VLAN becomes 1468 + 4 + 32 = 1504 bytes, and macsec_encrypt() drops it.

The assignment is unchanged at the end of the series, and the commit message's
"all four sites" doesn't count this one. Would using vlan_max_mtu(real_dev)
here close the gap?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261225095644.186852-1-xiaolinkui%40126.com
