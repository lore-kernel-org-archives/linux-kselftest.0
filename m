Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901934;
	b=lgf5PtSvdxrp5Wb6vRFsZ9X1ghy4cL4HA0FU6Ecn/SQLc5VvFFYV9saaWIdJQSFKKkxm
	 t2RJEJaGLlRFaZwUnn5Yk5I7lx+aKNd+lcTK2tTpLmW7aY6Ae8qYl+ap/vxWDVhJdeGpy
	 etOVE8agfWcvSQg/JkkV/9y8MDKLJXZ2EruJGsEngtyR/9oztnNgLwuevVYmgLLiF4jIP
	 JeuPDwVGGGzs4zsq5MFcYhFIMKsREi549WHNFOU12upLKMww+cdzrRhEQLhHfdSXz9wlG
	 MQ6hkPLrO49MReEVTtawOedqJqA+d36Jw9ECf+NJ2WNEEEiJKaLqK8jQFbQYfF0e2IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901934;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=2qutrOj4qgqcQkf3a16inwvQxj0OEr1m/rZ6GR/GhSM=;
	b=nP4C068AJ1lzBRDxqwIa2pOhIBkTjmWOSUUe8y/inK6Qj+oemE2FYKoZ7ZIbLSP68FCY
	 +prOj1640dfSlftgeeWTYb38fXaew+l9up4+xWuwC9jDcUQ3PaS5ptWwEECIyoEU9WUUG
	 Q3L9lhbWvU83ZnSVMU6voLYbsm5wtCvqaTrBmhkzvDCsRuQLUw+DaW+RJsffh5nt72ANf
	 6JidInMdGwuxa/NaMQuJS2Xa3/i7DnmJPh4ZqeGciYfIrScQq+J98mNrRTFc7ema86ISZ
	 EFjkqWI2vdZC5ib6vLPwJH2WDWFNxZRuBaGjkxuNi5cTMErbv+ggMMoNtW+DsemzoBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iqNVGYcP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FDAC606A31A;
	Thu, 10 Dec 2026 11:25:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iqNVGYcP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CB221F0092B;
	Thu, 10 Dec 2026 11:25:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796901934;
	bh=2qutrOj4qgqcQkf3a16inwvQxj0OEr1m/rZ6GR/GhSM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=iqNVGYcPd66EJaX5Mr7UJQxO6/3aRDSaBScgLo6eYIT3jma2yv+zEqWty45TG8LbN
	 uIyZlTAUAK67RQYNFlu1Gw89ZJVWd52kj8oxLGKWuBHCAFKDCEtjPEyiSFPsrUvnw7
	 yIurnFwg6ir0g4RWXdBytZKHv6Nyvv8aOQ4utVrrWVsB7JMv/v7YyUWOk+VkXYMK5e
	 vRRkBUkv/YlbE5DfNjjKgt3m9rU6frGEP/dVuL3sIz+kMhi09pBKfg7MjYbeZK2F6z
	 87KFRzpZFtUroJRsgiP/YFDbT1vUS+qFOmVSW+eFnuwCJY0U2byx1t0J0H28oVo4wg
	 H/l66vDRmbpzA==
Subject: Re: [PATCH net 1/2] vlan: fix MTU propagation over macsec
From: netdev-bot+sashiko@kernel.org
To: xiaolinkui@126.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, shuah@kernel.org, sd@queasysnail.net,
 netdev@vger.kernel.org, horms@kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, xiaolinkui@kylinos.cn
Date: Thu, 10 Dec 2026 11:25:32 +0000
Message-ID: <179690193271.3148.7137054189173343652@kernel.org>
In-Reply-To: <20261207082050.1768398-2-xiaolinkui@126.com>
References: <20261207082050.1768398-2-xiaolinkui@126.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 3 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch saturates `mtu - VLAN_HLEN` at 0 only in the two new
  auto-shrink sites (vlan_device_event NETDEV_CHANGEMTU and…
- [Medium] The new check `if (max_mtu && vlandev->mtu > max_mtu)` in
  vlan_dev_work() (net/8021q/vlan_dev.c:1106) applies to every lower…
- [Medium] vlan: unratelimited netdev_warn() in vlan_dev_work() enables
  log flooding
- [Low] vlan: duplicated max_mtu calculation in vlan_device_event() and
  vlan_dev_work()

--

vlan: fix MTU propagation over macsec

This commit changes the NETDEV_CHANGEMTU handler in vlan_device_event()
and the VLAN_WORK_MTU handling in vlan_dev_work(). When the lower device
is macsec, the automatic MTU shrink now clamps to real_dev->mtu -
VLAN_HLEN. The subtraction saturates at 0, the clamp is skipped when the
result is 0, and a warning is printed if netif_set_mtu() fails.

> diff --git a/net/8021q/vlan.c b/net/8021q/vlan.c
> index ec9a7cc8afc74..5eba03831ce3a 100644
> --- a/net/8021q/vlan.c
> +++ b/net/8021q/vlan.c
> @@ -415,14 +415,20 @@ static int vlan_device_event(struct notifier_block *unused, unsigned long event,
>  		}
>  		break;
>  
> -	case NETDEV_CHANGEMTU:
> +	case NETDEV_CHANGEMTU: {
> +		unsigned int max_mtu = dev->mtu;
> +
> +		if (netif_reduces_vlan_mtu(dev))
> +			max_mtu = max_mtu > VLAN_HLEN ? max_mtu - VLAN_HLEN : 0;

[Severity: Low]
This saturating limit is now open-coded twice, here and in
vlan_dev_work(). vlan_dev_change_mtu() and vlan_newlink() each have
their own non-saturating copy of the same limit.

That makes four places computing the largest MTU a VLAN may use over
real_dev. They already disagree on what happens when real_dev->mtu is
at or below VLAN_HLEN.

Would it make sense to add one small inline helper in
net/8021q/vlan.h, something like vlan_max_mtu(real_dev), that does the
netif_reduces_vlan_mtu() check and the saturating subtraction? All four
callers could then use it. That removes the duplication this patch adds
and stops the enforcement paths from drifting apart again.

[Severity: Medium]

The commit message says this is "mirroring vlan_dev_change_mtu()", and that
"vlan_newlink() and vlan_dev_change_mtu() enforce this limit". Neither of
those functions saturates the subtraction, though:

net/8021q/vlan_dev.c:vlan_dev_change_mtu() {
	unsigned int max_mtu = real_dev->mtu;

	if (netif_reduces_vlan_mtu(real_dev))
		max_mtu -= VLAN_HLEN;
	if (max_mtu < new_mtu)
		return -ERANGE;
	...
}

net/8021q/vlan_netlink.c:vlan_newlink() {
	...
	max_mtu = netif_reduces_vlan_mtu(real_dev) ? real_dev->mtu - VLAN_HLEN :
						     real_dev->mtu;
	if (!tb[IFLA_MTU])
		dev->mtu = max_mtu;
	else if (dev->mtu > max_mtu)
		return -EINVAL;
	...
}

macsec_setup() sets min_mtu = 0 and macsec_change_mtu() only checks the
upper bound, so "ip link set macsec0 mtu 2" is accepted. Wouldn't both
sites then wrap to about UINT_MAX?

For example:

  ip link set macsec0 mtu 2
  ip link add link macsec0 name v type vlan id 10

Here v would get an MTU of about 0xfffffffe. That is above its own max_mtu
of ETH_MAX_MTU, and register_netdevice() does not validate it. With an
existing vlan10 over macsec0 at MTU 2, "ip link set vlan10 mtu 9000" would
also get past the -ERANGE check.

The new code also affects this state. vlan_device_event() computes
max_mtu = 0 and schedules VLAN_WORK_MTU, but vlan_dev_work() skips because
of the "max_mtu &&" check. Before this patch, a later lower MTU change
would have clamped the wrapped MTU. Now the wrapped MTU stays until the
macsec MTU goes back above VLAN_HLEN.

The wrapping lines come from 18d3df3eab23, the commit in the Fixes: tag.
This commit message relies on vlan_newlink() and vlan_dev_change_mtu()
enforcing the limit. Should those two sites get the same saturation, so
that all four places compute the limit the same way?

[ ... ]

> diff --git a/net/8021q/vlan_dev.c b/net/8021q/vlan_dev.c
> index 401ae08f16f47..640bdcef938bf 100644
> --- a/net/8021q/vlan_dev.c
> +++ b/net/8021q/vlan_dev.c
> @@ -1096,8 +1096,21 @@ static void vlan_dev_work(struct net_device *vlandev, unsigned long events)
>  		}
>  	}
>  
> -	if ((events & VLAN_WORK_MTU) && vlandev->mtu > real_dev->mtu)
> -		netif_set_mtu(vlandev, real_dev->mtu);
> +	if (events & VLAN_WORK_MTU) {
> +		unsigned int max_mtu = real_dev->mtu;
> +		int err;
> +
> +		if (netif_reduces_vlan_mtu(real_dev))
> +			max_mtu = max_mtu > VLAN_HLEN ? max_mtu - VLAN_HLEN : 0;
> +
> +		if (max_mtu && vlandev->mtu > max_mtu) {

[Severity: Medium]

The "max_mtu &&" check applies to every lower device, not just macsec. For
a non-macsec lower device, max_mtu is simply real_dev->mtu, so a lower MTU
of 0 now skips the clamp. Is that intended?

The old code would call netif_set_mtu(vlandev, 0) here. That succeeds
because vlan_setup() sets min_mtu = 0 and vlan_dev_change_mtu() accepts 0.

Non-macsec devices can reach an MTU of 0. dummy_setup() sets min_mtu = 0
and max_mtu = 0, and VLAN devices (QinQ) also have min_mtu = 0. So after:

  ip link set dummy0 mtu 0

a VLAN on top of dummy0 now stays at 1500. That is above anything its own
vlan_dev_change_mtu() would accept for that lower device. Because the VLAN
is not shrunk below the IPv4/IPv6 minimum, it also keeps its inet
configuration.

In this case vlan_device_event() still schedules VLAN_WORK_MTU, because
vlandev->mtu > 0, and then the work does nothing.

Should the zero skip be limited to the netif_reduces_vlan_mtu() case
described in the commit message?

Also, the comment in net/8021q/vlan.h:

	VLAN_WORK_MTU		= BIT(1), /* clamp mtu to real_dev's */

no longer matches what the work does.

> +			err = netif_set_mtu(vlandev, max_mtu);
> +			if (err)
> +				netdev_warn(vlandev,
> +					    "failed to clamp MTU to %u: %pe\n",
> +					    max_mtu, ERR_PTR(err));
> +		}
> +	}

[Severity: Medium]
This warning is not ratelimited, and userspace can make
netif_set_mtu() fail here over and over.

One way: dummy_setup() sets max_mtu = 0, so dummy0 accepts an MTU of
100000. A VLAN created on it without IFLA_MTU gets dev->mtu = 100000
from vlan_newlink(). That value is never checked against the VLAN's
own max_mtu of ETH_MAX_MTU.

After that, every MTU change on dummy0 below 100000 schedules
VLAN_WORK_MTU. Each time, netif_set_mtu() fails in dev_validate_mtu()
with -EINVAL and this warning fires again.

Another way: a VLAN enslaved to a team device. team_device_event()
returns NOTIFY_BAD for NETDEV_PRECHANGEMTU unless
port_mtu_change_allowed is set, so the clamp fails with -EPERM every
time.

vlan_device_event() schedules the work for every VLAN in the group. A
single MTU change on the lower device can therefore print one line per
VLAN, which can be thousands.

All of this is reachable with CAP_NET_ADMIN in an unprivileged user
namespace. vlan_dev_work() runs under RTNL, so with a slow serial or
netconsole the printing can stall RTNL for the whole host.

netif_set_mtu() already reports its own extack message through
net_err_ratelimited(). In the dev_validate_mtu() case that already
explains the failure. Should this use a ratelimited variant as well,
for example net_warn_ratelimited()? Or is the extra warning needed at
all when netif_set_mtu() already reports the reason?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207082050.1768398-1-xiaolinkui%40126.com
