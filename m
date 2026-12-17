Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523846;
	b=e1XJlkTbAWQ2wXLJD6+lkQs2yBXU2RpiT625phXbhuYBgQkvuwrxGuCF/jZ5C6sKZ+er
	 moRxPy0+WpDOVjTSq9s2WGaAUKCpFw8wKQZGls63nFJww6m2slsy9fMcbvxA+6W3+l7tg
	 4arZjTiT+QfS83Y8Bhz0lLb9XbtYl0Wef08W+57ob2emChEoV2fScfo7BjrivMh6qOxNa
	 /rr73AIUitxUz2vgpVEqBoLLdboYc2U7g8Je98Iz3sdj3BxCJcB3pHbEUnCz3uDBF8MUs
	 LMdlU45ZSAAR7abd0L6h6p3U4zBlPkwj07YFRePKBUboiT0ChBq1PcRzwPlmTg7J0wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523846;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=tZKD1g8pIkPvmFRfu/k0yhQOI68cJi+Hi7g5Su75ieI=;
	b=Zl0AQ9ObkC5tcpkeNLJQRLr/kZCobnAp5kmizI/ksgq71N2rGbrIu9xJzvNHF7tPNzsi
	 GrMZxeHeZj4h6eFJ+dzV+L6gKgwWlf5PYZoFp81cqQWYox62Qllr0L91ljF98EA28HysA
	 ECkLFdz9sfF8S4ZJlgvmxCjFjbEUvvH7iTL3u5zwH8OnvwR+B/ojIbuxgvKBkNyQgrPFT
	 AsecVyZ1cRoQCfCiDmBbUDzVDJGAcGdzN71WNITm6kXLhgVi4Ka2jru02D5ZeNJDJkYvB
	 VREGTVasSBI/h99JQ5swZ60OcAi2BaepE7+DuKUqznP0TtW9q9j9j520+MUNYtGQucA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nA5OB68/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D2D1606A337;
	Thu, 17 Dec 2026 16:10:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nA5OB68/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B545D1F031C9;
	Thu, 17 Dec 2026 16:04:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797523463;
	bh=tZKD1g8pIkPvmFRfu/k0yhQOI68cJi+Hi7g5Su75ieI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=nA5OB68/d3Ih53d+VciEuRRh/54JiHksaRZAjM4zsPby62L9f9/NiLrqmfav/yGUU
	 Ya66mzIK53088HeTdh4tjwK9lRd0+eZPmf40P1OHV/lbgcpOJxLP/iO+vFgPkXEkNW
	 ETJ+3jpJuiGPeqVqH5v66kv+1ItrX7FkOi4uamXB/PnmFKUwjYHH6a9kcJZWeJlJBk
	 suC8HnQ10HqmglekMqC64AOWqSEK+e0hdQpdSKTYI/DWsQ0h94aRMno6SErBv8b8kZ
	 v7FEsYOriV97NDODBwUda4aR2TLBQK/T7jOVYmosjCgikSR1IlT3JBjH/eM4R8Vl8a
	 8UYT536prIaIw==
Subject: Re: [PATCH net v2 2/3] vlan: fix MTU propagation over macsec
From: netdev-bot+sashiko@kernel.org
To: xiaolinkui@126.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, shuah@kernel.org, sd@queasysnail.net,
 netdev@vger.kernel.org, horms@kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, xiaolinkui@kylinos.cn
Date: Thu, 17 Dec 2026 16:04:22 +0000
Message-ID: <179752346228.3147.2240246137327129296@kernel.org>
In-Reply-To: <20261214100406.2291385-3-xiaolinkui@126.com>
References: <20261214100406.2291385-3-xiaolinkui@126.com>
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

- [Medium] The new guard in vlan_dev_work()
  (net/8021q/vlan_dev.c:1099-1101), `if (vlandev->mtu > max_mtu &&…
- [Low] The updated VLAN_WORK_MTU comment in net/8021q/vlan.h:139 reads
  "clamp mtu to vlan_max_mtu(real_dev)".

--

vlan: fix MTU propagation over macsec

This patch makes vlan_device_event() (NETDEV_CHANGEMTU) and vlan_dev_work()
(VLAN_WORK_MTU) use vlan_max_mtu(). As a result, a VLAN over macsec is
clamped to real_dev->mtu - VLAN_HLEN when the lower device shrinks. The
clamp is skipped when the lower device is macsec and the saturated limit
is 0.

> diff --git a/net/8021q/vlan.h b/net/8021q/vlan.h
> index c23704e2a04b9..a8eae98e11078 100644
> --- a/net/8021q/vlan.h
> +++ b/net/8021q/vlan.h
> @@ -136,7 +136,7 @@ void vlan_filter_drop_vids(struct vlan_info *vlan_info, __be16 proto);
>  /* netdev_work events propagated from the real device, see vlan_dev_work(). */
>  enum {
>  	VLAN_WORK_LINK_STATE	= BIT(0), /* sync up/down with real_dev */
> -	VLAN_WORK_MTU		= BIT(1), /* clamp mtu to real_dev's */
> +	VLAN_WORK_MTU		= BIT(1), /* clamp mtu to vlan_max_mtu(real_dev) */

[Severity: Low]
This isn't a bug, but the commit message says the comment was updated "to
match the new behavior". The new comment describes a clamp that always
happens.

vlan_dev_work() skips the clamp when vlan_max_mtu(real_dev) is 0 and
real_dev is a netif_reduces_vlan_mtu() device:

    (max_mtu || !netif_reduces_vlan_mtu(real_dev))

Should the comment mention that exception?

>  	VLAN_WORK_FEATURES	= BIT(2), /* re-inherit real_dev features */
>  };
>  
> diff --git a/net/8021q/vlan_dev.c b/net/8021q/vlan_dev.c
> index c51a6b9b12560..369aa3cf84e69 100644
> --- a/net/8021q/vlan_dev.c
> +++ b/net/8021q/vlan_dev.c
> @@ -1093,8 +1093,13 @@ static void vlan_dev_work(struct net_device *vlandev, unsigned long events)
>  		}
>  	}
>  
> -	if ((events & VLAN_WORK_MTU) && vlandev->mtu > real_dev->mtu)
> -		netif_set_mtu(vlandev, real_dev->mtu);
> +	if (events & VLAN_WORK_MTU) {
> +		unsigned int max_mtu = vlan_max_mtu(real_dev);
> +
> +		if (vlandev->mtu > max_mtu &&
> +		    (max_mtu || !netif_reduces_vlan_mtu(real_dev)))
> +			netif_set_mtu(vlandev, max_mtu);

[Severity: Medium]
Does this still leave the state the commit message says it fixes, "the
VLAN device keeps an MTU that the lower device can no longer carry", when
the macsec lower device is set to an MTU between 0 and VLAN_HLEN?

macsec_setup() sets min_mtu = 0, so something like
"ip link set macsec0 mtu 2" is accepted. vlan_max_mtu() then saturates to
0 and netif_reduces_vlan_mtu() returns true. netif_set_mtu() is skipped,
so a VLAN at 1464 stays at 1464.

The commit message says there is "no meaningful clamp target" in this
case. But 0 looks like a valid target. vlan_setup() sets min_mtu = 0, and
vlan_dev_change_mtu() accepts new_mtu == 0 when vlan_max_mtu() is 0:

net/8021q/vlan_dev.c:vlan_dev_change_mtu() {
    ...
	if (vlan_max_mtu(real_dev) < new_mtu)
		return -ERANGE;
    ...
}

vlan_newlink() already uses 0 for a VLAN created over the same macsec
device:

net/8021q/vlan_netlink.c:vlan_newlink() {
    ...
	max_mtu = vlan_max_mtu(real_dev);
	if (!tb[IFLA_MTU])
		dev->mtu = max_mtu;
    ...
}

The mtu_limit_no_wrap selftest that goes with "vlan: saturate VLAN_HLEN
subtraction in the MTU limit" expects that.

So a VLAN created over macsec at MTU 2 gets MTU 0. An existing VLAN whose
macsec lower device shrinks to MTU 2 keeps 1464, and
vlan_dev_change_mtu() would reject that value with -ERANGE. Is this
difference intended?

Does this also change behavior when the macsec MTU is exactly 0? Before
this patch, vlan_dev_work() called netif_set_mtu(vlandev, 0) and
vlan_dev_change_mtu() accepted it, so the VLAN went to 0. With this patch
the VLAN keeps its old MTU.

The VLAN MTU never drops below the IPv4/IPv6 minimum, so the IP
configuration on the VLAN is not torn down. Routes keep pointing at a link
that silently drops full-size frames.

vlan_device_event() also has no matching exemption. Every
NETDEV_CHANGEMTU on the macsec device still schedules VLAN_WORK_MTU, and
vlan_dev_work() then does nothing with it.

The later patch "selftests: net: add VLAN over macsec MTU test" does not
change this. Its mtu_shrink_below_vlan_hlen case asserts that the VLAN MTU
stays unchanged.

Would it be simpler to drop the max_mtu/netif_reduces_vlan_mtu() guard and
always clamp to vlan_max_mtu(real_dev)?

> +	}
>  
>  	if (events & VLAN_WORK_FEATURES)
>  		vlan_transfer_features(real_dev, vlandev);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214100406.2291385-1-xiaolinkui%40126.com
