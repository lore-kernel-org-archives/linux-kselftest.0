Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798540067;
	b=lljO9Ofv80p0HLoH0R6Kvy8f/75u4q+/seQaIAq2mrJEZ2W7RRKl1CzpIP3iSjYambRe
	 Gi2zRp8veV+Fj6pvr5E6BFwWK/k0x5hf9zdfpr4QVdpFK3IUlfyjSLRKi3D3403yHa0yx
	 tSjIm4A3r5uy2lhGI2/o8a/8+GNFB4tgWkZRSqLkiOn3K7phpeyua4uH7SAfC+Dv8PJQ4
	 b884envuBNQ5pmtuDvbBm+hRn9n8pnaiF8XAxf3HNKfuBCSaojJB2wIsrFgGAzwWWzC5r
	 VoW1EQ1J85icWuKWbIEMO/M8X5VZwZKzABkWXfNLvJMqXxlAU9a9kjDvueRjNBgMT7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798540067;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=B6a94uqzF9lbNsomdXAIPOlppw9M92kPRHd+iPErZ10=;
	b=CqaD3aX/gx0M7sZVfcvgyKWj3ki6fZPOWM9uMRU1C/trVtKuej2bNbYJ1SAsDXgJ7/dq
	 c7mFu/o7GD326YY60uYgMWncL7VXdiPT4FgRxQktv3D11KgyxnAwRgaYcfYov+n0WS37b
	 a5Q4k9AjL5cFI2WqeOg4oGk2UCkQAUiR/zSdirOKV0szAfEF1n2eNGttxn9cUASwAxPiF
	 CEn61NXZmXvLCsZwyzFDgT4zC9ZHaadaCrVKc0lFoSr/YrplkVCZzUHhINTIY0n9/yk+u
	 ZnnfBVVH/GBaAAR8WjOj0CmY1E2OIT0LPgXT8vsp8Bh0yt+eu3wEQpOeLyMgtLVwgfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ImPFNbd3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80877606A68E;
	Tue, 29 Dec 2026 10:27:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ImPFNbd3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B731B1F000D9;
	Tue, 29 Dec 2026 10:27:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798540067;
	bh=B6a94uqzF9lbNsomdXAIPOlppw9M92kPRHd+iPErZ10=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ImPFNbd39I/qyQ/oT5vi5UMJ4Yx8Lny1h38lKuyKliamiqCA5fM7r/UpdoYIIvvTq
	 SFvrJvsVEi3zfhIisp2sn/bytoprAaao1R5vFMpcTTrnwzoAjpBBDpL8YHlYdd5scy
	 cHmGE8UtqH2NR/rtbAKWqJs/3fx/fVlKUDH1pfLNjfjFZ9+t12C9QtMy7C9JJvq6vF
	 BzCTpkdciCV5m41fUWvjq7PDn5FaaEbElTbxKoJDPK2FDIoGcrWvOXrD4Xic39aU7e
	 TsOgE3/TuPBOXZ7iY8LYKSvw1Gh8jemLJBpfeOfK26SIIhs0er60k5zOrb4T17R3aO
	 IwAsUE6qs4hlw==
Subject: Re: [PATCH net v3 2/3] vlan: fix MTU propagation over macsec
From: netdev-bot+sashiko@kernel.org
To: xiaolinkui@126.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, shuah@kernel.org, sd@queasysnail.net,
 netdev@vger.kernel.org, horms@kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, xiaolinkui@kylinos.cn
Date: Tue, 29 Dec 2026 10:27:46 +0000
Message-ID: <179854006632.2435140.7600000369400430933@kernel.org>
In-Reply-To: <20261225095644.186852-3-xiaolinkui@126.com>
References: <20261225095644.186852-3-xiaolinkui@126.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 (1) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [Medium] The legacy ioctl creation path still ignores the macsec VLAN
  MTU limit.
- [Medium] The new propagation clamp is 4 bytes too high for a VLAN
  stacked on a VLAN over macsec (macsec0 -> vlan10 -> vlan20).
- [Low] The commit message's reason for ignoring the netif_set_mtu()
  return value in vlan_dev_work() is misleading.

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but macsec
  computes its own MTU limit with an unchecked unsigned subtraction.

--

vlan: fix MTU propagation over macsec

This commit makes the automatic MTU shrink propagation use vlan_max_mtu() in
both vlan_device_event() and vlan_dev_work(). A VLAN directly on top of
macsec is now clamped to the macsec MTU minus VLAN_HLEN, instead of keeping
an MTU the lower device can no longer carry.

> Clamping existing VLANs to 0 as well keeps creation, manual changes and
> propagation consistent, and preserves the pre-existing clamp-to-0
> behavior for a macsec device at MTU 0.

[Severity: Medium]
Is creation consistent for the legacy ioctl path as well?

vlan_newlink() uses vlan_max_mtu(real_dev), but register_vlan_device() in
net/8021q/vlan.c still copies the lower device MTU without the adjustment:

	/* need 4 bytes for extra VLAN header info,
	 * hope the underlying device can handle it.
	 */
	new_dev->mtu = real_dev->mtu;

This is reachable with SIOCSIFVLAN and ADD_VLAN_CMD, for example with
vconfig add macsec0 10:

vlan_ioctl_handler()
  register_vlan_device()
    new_dev->mtu = real_dev->mtu

With lower0 at 1500 and macsec0 at 1468, the VLAN created this way starts at
1468, while vlan_newlink() would assign 1464 and vlan_dev_change_mtu() would
reject 1468 with -ERANGE.

A full-size frame from that VLAN then exceeds the limit in macsec_encrypt()
and is dropped, with OutPktsTooLong incremented:

	if (skb->len - ETH_HLEN > macsec_priv(dev)->real_dev->mtu) {

Should register_vlan_device() use new_dev->mtu = vlan_max_mtu(real_dev)?

> Do not add a warning on netif_set_mtu() failure: it already reports
> validation errors through net_err_ratelimited(), and an extra
> unratelimited print here could be triggered repeatedly from userspace.

[Severity: Low]
Does this rationale cover the failures that matter in vlan_dev_work()?

netif_set_mtu() in net/core/dev.c only prints when an extack message was set:

	err = netif_set_mtu_ext(dev, new_mtu, &extack);
	if (err && extack._msg)
		net_err_ratelimited("%s: %s\n", dev->name, extack._msg);

On this path only dev_validate_mtu() sets one. The -ERANGE from
vlan_dev_change_mtu() that is described as the original problem carries no
message, and neither do errors returned by the NETDEV_PRECHANGEMTU and
NETDEV_CHANGEMTU notifiers.

That -ERANGE should no longer occur here, since vlan_dev_work() and
vlan_dev_change_mtu() now compute the same limit. A failed clamp can still be
silent though, for example when the VLAN is a team port and
team_device_event() returns NOTIFY_BAD.

Could the commit message say this, or could a ratelimited message be added in
vlan_dev_work()?

> diff --git a/net/8021q/vlan.c b/net/8021q/vlan.c
> index ec9a7cc8afc74..de146e27ba814 100644
> --- a/net/8021q/vlan.c
> +++ b/net/8021q/vlan.c
> @@ -415,14 +415,17 @@ static int vlan_device_event(struct notifier_block *unused, unsigned long event,
>  		}
>  		break;
>  
> -	case NETDEV_CHANGEMTU:
> +	case NETDEV_CHANGEMTU: {
> +		unsigned int max_mtu = vlan_max_mtu(dev);
> +

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but can
macsec fail to raise the NETDEV_CHANGEMTU event that this code depends on?

macsec_notify() in drivers/net/macsec.c computes its own limit with an
unchecked unsigned subtraction:

	unsigned int mtu = real_dev->mtu - (m->secy.icv_len +
					    macsec_extra_len(true));

	if (dev->mtu > mtu)
		dev_set_mtu(dev, mtu);

If the lower device MTU is below the macsec overhead (32 bytes with the
default ICV), mtu wraps to nearly UINT_MAX. This can be reached with a dummy
lower device and ip link set lower0 mtu 20.

The dev->mtu > mtu test is then false, so macsec0 keeps its stale MTU, no
event is raised for it, and the VLAN clamp added here never runs.

The -ERANGE check in macsec_change_mtu() wraps in the same way, so it accepts
any MTU up to the device maximum:

	if (macsec->real_dev->mtu - extra < new_mtu)
		return -ERANGE;

macsec_newlink() stores the same subtraction in a signed variable and sets
the MTU to 0 when the result is negative. Should macsec_notify() and
macsec_change_mtu() saturate at 0 too?

>  		vlan_group_for_each_dev(grp, i, vlandev) {
> -			if (vlandev->mtu <= dev->mtu)
> +			if (vlandev->mtu <= max_mtu)
>  				continue;
>  
>  			netdev_work_sched(vlandev, VLAN_WORK_MTU);

[ ... ]

> diff --git a/net/8021q/vlan_dev.c b/net/8021q/vlan_dev.c
> index 8b92b14b81590..1c48f1c4a3409 100644
> --- a/net/8021q/vlan_dev.c
> +++ b/net/8021q/vlan_dev.c
> @@ -1112,8 +1112,12 @@ static void vlan_dev_work(struct net_device *vlandev, unsigned long events)
>  		}
>  	}
>  
> -	if ((events & VLAN_WORK_MTU) && vlandev->mtu > real_dev->mtu)
> -		netif_set_mtu(vlandev, real_dev->mtu);
> +	if (events & VLAN_WORK_MTU) {
> +		unsigned int max_mtu = vlan_max_mtu(real_dev);
> +
> +		if (vlandev->mtu > max_mtu)
> +			netif_set_mtu(vlandev, max_mtu);

[Severity: Medium]
Is this limit 4 bytes too high when a VLAN is stacked on a VLAN over macsec?

vlan_max_mtu() subtracts VLAN_HLEN only when netif_reduces_vlan_mtu() is true,
and that helper in include/linux/netdevice.h tests just the immediate lower
device:

	return netif_is_macsec(dev);

Take lower0 -> macsec0 -> vlan10 -> vlan20, followed by
ip link set lower0 mtu 1400:

  macsec0 is clamped to 1368
  vlan10 is clamped to 1364, since real_dev is macsec
  vlan20 is clamped to 1364, since real_dev is vlan10 and not macsec

A full-size double-tagged frame from vlan20 reaches macsec as
1364 + 14 + 8 = 1386 bytes, and the SecTAG, SCI and ICV bring it to 1418.

macsec_encrypt() then compares 1418 - 14 = 1404 against the lower MTU of 1400
and drops the frame. The usable limit for vlan20 would be 1360.

The one-level check in the helper predates this patch and also affects
creation and manual MTU changes, but the propagation paths now rely on it as
the effective limit.

Could vlan_max_mtu() or netif_reduces_vlan_mtu() account for a macsec device
further down the VLAN stack?

> +	}
>  
>  	if (events & VLAN_WORK_FEATURES)
>  		vlan_transfer_features(real_dev, vlandev);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261225095644.186852-1-xiaolinkui%40126.com
