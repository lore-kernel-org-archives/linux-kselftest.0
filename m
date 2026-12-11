Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796959267;
	b=bbRhuBW/MY/7YkGXP/wnVx4n7m8pljm3umaRPmDLlMhlTxe60VaTYKYCa3RYTPPH5z6r
	 m+CNnFDEdov6U5K442dxsycy1wYeqF0Nm8OykYUHciFfDoh6AkZjwsi7j+M1/j7ohU26Z
	 JwEk3HldvXUqbtE5RDTOeZnLNhU5dI/EzwWKJW4JkCYwSVSp7fIuGEORcVchEQKH8wOis
	 ov8cw/RD0m/M/wLS0rrXGCYUT3sx6mTFoaZmmpwr73HIJwo0dHCx54xNN3tRLyBWdX6Hl
	 DQUJ/yPE5Bis5Q5LVWza4SJnSQSCTDQH+x22NbohyGN+q2vPtEbb/VWjkd7+buRRfPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=heeh+yA89FyuocyO7My7o/u0WjE7Lx5OXmdXGO+FGI8=;
	b=t9/A5fpFQal6VAd6CsSlAgTiwptuS3PKmbZxhLkNje/lTbpEZn0+BX7n7uhj+FsV+5CK
	 pZSeKN2ia4J5r9KgvRVDd97vNgQM3sWykiiM/gPU/INQrCUaN1sP23UlVpNt3RiAK1d0w
	 0IKF9c7ZIMKwZY9FineMLuo/x/RCg2J8yCV2pRK0s8tsO76ACCqogLDGTvfiF2y4ukiVH
	 HwvHLR2BUK5jl63Ya32h4usbLTy5NCSLJgsfb8LG3n/Aatv2mVU3+Oym9lBpS4U4xoqpv
	 xescAdRr9SxGy+wbkB8fl1ARhp9QhukNtdOiEwFFQ+g61BF76iLTqhvx9ZuRM4sxEtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=islfJcWf;
	arc=none smtp.remote-ip=209.85.222.200
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1460606A327
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 03:21:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1460606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=islfJcWf
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f2c0e6653so84427385a.1
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 19:21:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796959265; x=1797564065; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=heeh+yA89FyuocyO7My7o/u0WjE7Lx5OXmdXGO+FGI8=;
        b=islfJcWfdHcDATilxUXz1PcHd59ajwzEp7hDvBeDyrkIfZkllLSmLS3+Urup3/N1tY
         GJl1lgAzFn6wb+21/ly+F4vuXhLrJqf3pnSGnB+TtbWk/zaCD7aJOVsGRDz/APJsRBLG
         t7YZAu/oKwBow8a5+qJAuvSo8Bl7za364x5pZoFonL/3LthwaopDTXjoBoV8T7w4iQ1j
         77JLpwtyZMq+7kCGHaDag1qGOkiGQh3tTTo3MHJVczWDtRtNnEA2CZKM4P/8Ad7+XB6m
         hJCq5r1f95rFnS3z16CDusk3dzt5CL0JaoDIAOB15HsNCoX23lYEMYe8Ygmcd+BgUcBI
         84Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796959265; x=1797564065;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=heeh+yA89FyuocyO7My7o/u0WjE7Lx5OXmdXGO+FGI8=;
        b=JOeR/KAtVH9NfILGcA0sRwAro9Mb5p1UgqJPNXrftvbVsvkMXHt39s70LvB0dir6xF
         G6KC6orhEXV/CJUhMAWXQN6HLXBYoNmzpYeex0yeinzHgAc2S9h9puk/qb/b2eO4nT9J
         UdOWGzqiezVhrpLlBQyWn/jp9jVPJNY0K0HEiqT1ApWY9Ehb0kOKKNYrKzUOJt5rV+36
         oI9RBTGTX+N2S35PSAxpT+UC/gNdxI2UQ+U9QBYuC454eqr5IvIILRWsLP03IoyYbnwK
         MOid1n2wpHMzDr2/B3MBG7mY4WnvCoUSrlBnoiHj6PE8zQxpZH4IvigmAC3U1YO6Sg+e
         Kz4A==
X-Forwarded-Encrypted: i=1; AL+hErFsAUQuHGCMqxXrEOwiWY2cElxAtUkV+yaDaT2XqYtbZs+iyqYDOtkYbnimPZxwmj9a5ehl54ktdsg0Cp1R23I=@vger.kernel.org
X-Gm-Message-State: APuU4Z+wFtzTTgIc6QN9twAwUjCyp8kOu1OPfujNLD6rs5lj+GQTFkHK
	Zb2fbpFXFO1dMOCFYnCq22wlu9SWPcdglOIlrKEQyTgLGAwgXL6piVjSqSJjUl3YCef7bTx33T9
	ldaCSydjK7Q==
X-Received: from qknqm12-n2.prod.google.com ([2002:a05:620a:864c:20b0:946:e4b0:d665])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:4406:b0:93e:6620:bde7
 with SMTP id af79cd13be357-94ae6cc307bmr186341285a.20.1796959265460; Thu, 10
 Dec 2026 19:21:05 -0800 (PST)
Date: Thu, 10 Dec 2026 22:20:16 -0500
In-Reply-To: <20261202043200.286260-1-omar@blockcast.net>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202043200.286260-1-omar@blockcast.net>
Message-ID: <willemb.24374502a8ce6@google.com>
Subject: Re: [PATCH net-next v6 00/12] amt: add an IPv6 outer transport
From: Willem de Bruijn <willemb@google.com>
To: Omar Ramadan <omar@blockcast.net>, Taehee Yoo <ap420073@gmail.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Shuah Khan <shuah@kernel.org>
Cc: Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Willem de Bruijn <willemb@google.com>, David Ahern <dsahern@kernel.org>, 
	Ido Schimmel <idosch@nvidia.com>
Content-Type: text/plain; charset="utf-8"

Omar Ramadan wrote:
> The amt driver runs AMT (RFC 7450) only over IPv4: the relay and the
> gateway bind one AF_INET UDP socket and every message is routed and
> sent with the IPv4 helpers. RFC 7450 defines the protocol over either
> IP version, with an IPv6 form of the Relay Advertisement, so a gateway
> on an IPv6-only access network cannot reach an amt relay today.
> 
> This series adds an IPv6 outer transport to both modes. The outer family
> is fixed when the link is created: an IPv6 local address
> (IFLA_AMT_LOCAL_IP6) selects IPv6, and the inner multicast family stays
> independent, so an IPv6 tunnel carries IGMP/IPv4 and MLD/IPv6 alike.
> 
> Use case, which Jakub asked about on v1: Blockcast runs amt relays and
> gateways to deliver multicast video over networks that do not carry
> multicast natively, and some of those access networks are IPv6-only.
> The gateway side has to reach a relay from such a network, and the
> relay has to answer it, so both ends need the IPv6 form.
> 
> Patches 1-5 convert the relay: the AF_INET6 socket, the IPv6 Relay
> Advertisement, tunnel state keyed on a union amt_addr, and the
> Membership Query, Membership Update and Multicast Data paths, which
> share one amt_udp_xmit() instead of IPv6 twins of each sender. Multicast
> Data over IPv6 is checked against the tunnel MTU and never fragmented,
> and the source of an SSM group is sent a Packet Too Big. Patch 6 sizes
> headroom and MTU for the 40-byte outer header. Patches 7-8 convert the
> gateway; the learned IPv6 relay address is published under a seqlock
> because, unlike the IPv4 one, it cannot be stored in one access. Patch 9
> adds the netlink attributes, last, so that no intermediate commit can
> create a half-working IPv6 device. Patch 10 adds the AMT headers and
> selftests to MAINTAINERS, and patches 11-12 add selftests. amt_v6.sh
> needs the same tools as amt.sh (smcroute, socat, nc, jq, tc), and
> tcpdump for the Discovery checks, which skip without it.
> 
> The series is based on net-next ccb81d5e317b, which carries the
> six-patch "amt: relay tunnel lifetime, validation and request-path
> hardening" series (net v7, merged in 24630ff92eff). It depends on that
> series: the tunnel creation, MAC and per-source cap that patch 3 re-keys
> are the ones it introduced.
> 
> The IPv6 Relay Advertisement is sent from the address the Discovery was
> sent to, as RFC 7450 s5.1.2 requires, so a gateway can discover the
> relay through an anycast or secondary address. A Discovery sent to a
> multicast group, or from ::, is not answered, since neither can be used
> as an address. A relay also drops a packet from the wire whose outer
> source is one of its own addresses, unicast or anycast, as IPv4 input
> does with a martian: it would answer it to itself over lo. 8/12 exports
> ipv6_chk_acast_addr() from net/ipv6/anycast.c for the anycast half, a
> one-line change outside amt. The IPv4 Advertisement has always been sent
> from local_ip, which breaks the same case for an IPv4 gateway. This
> series leaves that alone: it changes the behaviour of existing IPv4
> relays and is not needed by the IPv6 code. The IPv4 control senders also
> look the route up with a zero TOS while the packet carries AMT_TOS,
> which is the mismatch that patch 2 avoids for IPv6; that is a possible
> separate fix for net.
> 
> The IPv6 socket is bound to the underlying link. That makes the IPv6
> route lookups strict about the output interface, as the IPv4 ones
> already are, and keeps link-local peers on other links out of the
> tunnel table. An IPv6 gateway accepts a zero UDP checksum on Multicast
> Data only, as RFC 7450 s5.2.3.3 requires; a relay requires the
> checksum on everything.
> 
> The IPv6 tunnel MTU follows the route's path MTU, as on every IPv6 UDP
> tunnel in the tree. RFC 7450 s5.3.3.6.1 and s6.1 want a relay to offer
> a switch that turns dynamic tunnel MTU adjustment off. The IPv6 stack
> gives a tunnel no way to do that: it records every Packet Too Big in a
> route exception before it looks up the socket, and "mtu lock" does not
> apply to IPv6. So this series does not offer the switch. Patch 5
> explains this in detail, and sends the Packet Too Big only for an SSM
> group, as RFC 7450 s5.3.3.6.2.2 asks.
> 
> Received headers are handled as commit 3656a79f94c4 ("amt: re-read skb
> header pointers after every pull") requires. amt_rcv(),
> amt_request_handler() and amt_update_handler() copy the outer source
> address by value before any pull, or after the last one. The discovery
> and advertisement handlers take header pointers only after their last
> pskb_may_pull(), and the send paths never pull the received skb.

Please fix the shellcheck errors in the new amt_v6.sh and amt_gw_v6.sh
selftests and address or respond to the two Sashiko Medium findings on
Patches 5 and 7 (oversized IPv4 multicast payload handling and
amt_send_ctrl_v6() TX error accounting) in v7.

pw-bot: cr
