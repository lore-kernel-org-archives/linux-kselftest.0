Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727384;
	b=jlQ1zZ4V4IuKCdZ3fQiW3LOnL/K/dxSxgVr6UGOHc86rffyq1UKEj3uyD/r2et+IOu80
	 UKTRXgMDM7WtMbweJWlcJyCceeYDaM7jOn7ME527JM+HrYCOnFV+7nl0FF7TKwJPZoXnw
	 FnrlMLo4GEwL/Ih8odlugIsqFjTNkBuWCdRV8uYsNOFNnL0gKpTYmmrBE66gDV/xRZkAy
	 qk3DUaPR/Zn2Tj01GSFdU5SNrUZcj9W7JSsNLUGw9fjBUq1R/+qXaXxd/H8iKLB7IBPsA
	 OPZ2/D2isjl8C/mTigqXHGM0R5a4cZUBODILFl+N9iydBMsLByzM4jr9ix2D1i/2jzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727384;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=o2SHM6TWDyS5pUnh+tXgPSG8ItRe90v5NZMP0LaFvtM=;
	b=chP4I2lvcq5NSMdZ9gjxCTxeKw9Xgep8/iTAC1CSDMCx2Hq5jMLFdmky/t6wO7V4F7eG
	 8qQcgb8Rei3QjKe0yGYgrPTfENnGnImCw3LFYc4gxp1ZisSCyUvkYMwq97oTf+FSbB1h1
	 97RuSi8jDTHNlUKQZJTQrZPmPROwfG40hkn5FsVd3lmKxlvsdzMa1yDjsydp2LAGSbJzP
	 GKSrbFK7ID/At4rQnD8W6WnYgbEyBjqv8C7CqaWu32wqxOoBVmOHViNycDRUanK823fNy
	 +GjBaO+abdxLFfY5exRphpf5bTt+WB6Hmf5C5qe5Su1UhtAVmpFj/OSPtdxuL1PLesg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UZMv0Vmu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEF9A606A32F;
	Sun, 20 Dec 2026 00:43:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UZMv0Vmu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 887B81F000D9;
	Sun, 20 Dec 2026 00:43:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727384;
	bh=o2SHM6TWDyS5pUnh+tXgPSG8ItRe90v5NZMP0LaFvtM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=UZMv0Vmu/nSeWkv2Ls9bPSynLrekkPwiyjjZYTs3vlCQIUXCGDUJh2jKOtAlFac5U
	 khtanaNxNqwKImDKw244ZsVCru0V7+RK5EGWGE5Tu97ufblz+ssQAKxYoGQVpvoTz4
	 ocy3Tp5o6hqfZErH6TvTUtwanOjkcATRvR3hmPWdZ6Wwd+IvtAzZB/U33WA9t+DH5m
	 SIsFJ7CW4EyBHWsTyIGibm3EPgMO8L5hLrr3SY3QLtuRc5XYz1WFLoDi3VAOqajGvg
	 So0PqCpG9PFhz0X6+b231fm6smy18nY9b74gg4ed5uO61H+2h1NFPGRBde1IwvHE+L
	 pruWwZ6UAgOqg==
Subject: Re: [PATCH net-next v9 1/2] arp: Add arp_no_learn_l2_multicast sysctl
From: netdev-bot+sashiko@kernel.org
To: starchang@google.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 dsahern@kernel.org, idosch@nvidia.com, andrew+netdev@lunn.ch, ja@ssi.bg,
 donald.hunter@gmail.com, corbet@lwn.net, rdunlap@infradead.org,
 skhan@linuxfoundation.org, linux-doc@vger.kernel.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sun, 20 Dec 2026 00:43:03 +0000
Message-ID: <179772738313.3147.1720265183835911379@kernel.org>
In-Reply-To: <20261217063105.1117356-2-starchang@google.com>
References: <20261217063105.1117356-2-starchang@google.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The new ip-sysctl.rst text for arp_no_learn_l2_multicast says the
  knob "prevents stations that can send group-addressed frames but not…

--

arp: Add arp_no_learn_l2_multicast sysctl

This adds a per-device IPv4 sysctl, arp_no_learn_l2_multicast. When it is
set, arp_process() does not create or update neighbour entries from ARP
packets received in link-layer multicast or broadcast frames. Requests for
local and proxied addresses are still answered. The goal is to stop
Hole-196 style ARP cache poisoning by stations that hold the Wi-Fi group
key.

> diff --git a/Documentation/networking/ip-sysctl.rst b/Documentation/networking/ip-sysctl.rst
> index 671011c74e14c..9116f8d89d0f6 100644
> --- a/Documentation/networking/ip-sysctl.rst
> +++ b/Documentation/networking/ip-sysctl.rst
> @@ -2253,6 +2253,34 @@ arp_evict_nocarrier - BOOLEAN
>
>  	Default: 1 (enabled)
>
> +arp_no_learn_l2_multicast - BOOLEAN
> +	Do not create or update neighbour entries from ARP packets that
> +	are received in link-layer multicast or broadcast frames.
> +	ARP requests for local and proxied addresses are still answered,
> +	and neighbours are still learned from ARP packets received in
> +	unicast frames, such as replies to our own requests.
> +
> +	This prevents stations that can send group-addressed frames but
> +	not unicast frames to this host from changing its neighbour
> +	entries, e.g. on Wi-Fi networks with client isolation, where all
> +	stations share the group key. It does not protect against ARP
> +	sent in unicast frames.

[Severity: Low]
Is this paragraph broader than the code? It says the knob stops these
stations "from changing its neighbour entries". The only limitation it
lists is ARP sent in unicast frames.

The patch only gates the IPv4 ARP path in arp_process(). On a dual-stack
host, a station with the group key can still send a group-addressed
Neighbor Solicitation. The NS would be sent to the victim's solicited-node
address, with target set to the victim's address, saddr set to the
router's link-local address, and an SLLAO carrying the attacker's MAC.
ndisc_recv_ns() in net/ipv6/ndisc.c would then do:

    neigh = ipv6_neigh_lookup(dev, saddr);
    if (!neigh && (!inc || lladdr || !dev->addr_len)) {
        neigh = ipv6_neigh_create(dev, saddr);
    ...
    if (neigh)
        ndisc_update(dev, neigh, lladdr, NUD_STALE,
                     NEIGH_UPDATE_F_WEAK_OVERRIDE|
                     NEIGH_UPDATE_F_OVERRIDE,
                     NDISC_NEIGHBOUR_SOLICITATION, &ndopts);

Nothing on that path checks skb->pkt_type, so the router's nd_tbl entry
can still be overridden.

Leaving IPv6 out seems like a reasonable scope choice for an arp_ knob.
Could the text say "IPv4 (ARP) neighbour entries" instead? It could also
note that IPv6 neighbour discovery, such as multicast NS with SLLAO, is
not covered by this setting.

> +
> +	Note that with this set, gratuitous ARP and other broadcast ARP
> +	replies no longer update existing entries or resolve pending
> +	ones, and broadcast requests neither add nor update an entry for
> +	their sender, so traffic to it may need its own ARP resolution.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217063105.1117356-1-starchang%40google.com
