Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797299341;
	b=mbclJnVx/Uaoeag3QjPAzVfgZoR3ZUCZQUBN0g6QZF87qK3cEwLoHHw3Iu5CmhhPOWAS
	 CeEV/i2dys/YWVOsqS4QXc3k+jV3L6pFUSI8w+pX8ImFk2Mdfafeg4lFDuTsIFroOGT1X
	 42I+Mj23tkJeKN4uodKfDhWxXGChAMcigXay061LkOER1+Oybq+2HQqD0I84eoNJNYTn6
	 HYl/5/EKjSfQGSfhXgCkX7w4AhI+IcoOlGP2othmYDuIy6eGdDegAVN73nONClxTtmGzy
	 8ZK6fsb1/ncAe9rhB2f/UsDSnJKhg/1YrrH4XBSubs+nDHneJchRP7BujvLOeowB8fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797299341;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=yauXEJsfr1CyRLyRa+1CSaZjETeGtEA2RwaPL8+mo6A=;
	b=LHAXjSji5SoUmgP+QFCeJtjRmmFGwlkX2AWRcPF4dL6hCtaTB0EX1bjvbuDKsfysA0oC
	 1pKpmM5yc+SDdyiovtUAoO++omvU6zNU51KP7+IEdNEx3YEl9IcIcnwQSUzDH+tMpqSXu
	 Ag+e3oVmdc+lHCOqomgDrT48qR9pv0f7NII3uOg85XF3p41T/fwPqDACnfzlPHdvJeNjW
	 Ww9LrzRumx3VLLK2SdTgGla1uX9n2VCdx1xiWlXZr5lzfaYMWMrGoUNMsm/Tf+lB9UPXu
	 QGnwu1oEB2ZOsOaP5OMbf6SKS3ynbZL8/ZKYznZiSK6+twiUjnfX5hL/bG4O5cAzhJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZcXv9m0D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7590606A337;
	Tue, 15 Dec 2026 01:49:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZcXv9m0D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D77C1F00936;
	Tue, 15 Dec 2026 01:49:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797299341;
	bh=yauXEJsfr1CyRLyRa+1CSaZjETeGtEA2RwaPL8+mo6A=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ZcXv9m0DA3vVFNIRnmmV6hQejURxJT9bjmP0SsLjH8j2vjEqYUyPOZC3InV4gP2T+
	 gGb5bXO4sDWte5OdhPYnRU/jtgq0oJTz85WaWBA5a/rhf5icRH0ZyN16/TdyhlV0Od
	 uyrN5Y+EdTN4jd0I5nPWPscWh9Jp9WPzAh5XDyZfLzTUbtBbKGH/u+GalLR8bXQm0c
	 34lnc+j17t/9iQV8oxLjzwWljy2/sRkI5kTHB4M04XL9Yq/3DhcQJUR2aNgbCl1Tgb
	 OjoJf0anSE0sECHqUp39ir0Cm2YT/f8jAjsHQQhthlAc8QsM18YtVQYV2IeRLNQl4L
	 r977AITas/25g==
Subject: Re: [PATCH net-next v4 3/5] docs: net: document the LISP devices
From: netdev-bot+sashiko@kernel.org
To: vjardin@free.fr
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, donald.hunter@gmail.com,
 nicolas.dichtel@6wind.com, horms@kernel.org, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org, shuah@kernel.org,
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, ast@fiberby.net,
 danieller@nvidia.com, willemb@google.com
Date: Tue, 15 Dec 2026 01:49:00 +0000
Message-ID: <179729934002.3136.10621474831288667234@kernel.org>
In-Reply-To: <20261211-for-upstream-lisp-v1-v4-3-41c75021efae@free.fr>
References: <20261211-for-upstream-lisp-v1-v4-3-41c75021efae@free.fr>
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

- [Low] In Documentation/networking/lisp.rst, the `link DEVICE` entry
  tells the reader what to do when DEVICE moves to another VRF: "set the…
- [Low] Documentation/networking/lisp.rst (Devices section, PMTU
  paragraph) says that the sender of a packet too big for the path to…

--

docs: net: document the LISP devices

This commit adds Documentation/networking/lisp.rst. The new file describes
the two kinds of LISP devices, how routes and nexthops give the RLOCs, and
which checks apply to the sources of decapsulated packets. It also adds the
file to the networking index, MAINTAINERS and the LISP Kconfig help text.

> diff --git a/Documentation/networking/lisp.rst b/Documentation/networking/lisp.rst
> new file mode 100644
> index 0000000000000..300b00f62407f
> --- /dev/null
> +++ b/Documentation/networking/lisp.rst
> @@ -0,0 +1,189 @@

[ ... ]

> +Both kinds take the RLOC from the tunnel metadata of the packet. A packet
> +without metadata, sent by a route that has no encapsulation, is dropped and
> +counted as a transmit error.
> +
> +The sender of a packet that does not fit the path to the RLOC is told the
> +size that fits (:rfc:`9300`, section 7.2), unless the metadata come from a
> +traffic control action or from a BPF program: such a packet has no route that
> +an error can take, it is dropped and counted as a transmit error.

[Severity: Low]
Is the drop-and-count wording accurate here? As written, it suggests that
only packets with tc or BPF metadata are dropped and counted in tx_errors.

In lisp_check_pmtu() in drivers/net/lisp.c, the ICMP path returns
-EMSGSIZE too:

drivers/net/lisp.c:lisp_check_pmtu() {
    ...
	if (!skb_valid_dst(skb))
		return -EMSGSIZE;

	skb_dst_update_pmtu_no_confirm(skb, mtu);

	if (skb->protocol == htons(ETH_P_IP))
		icmp_ndo_send(skb, ICMP_DEST_UNREACH, ICMP_FRAG_NEEDED,
			      htonl(mtu));
	else
		icmpv6_ndo_send(skb, ICMPV6_PKT_TOOBIG, 0, mtu);

	return -EMSGSIZE;
}

lisp_xmit_skb() and lisp6_xmit_skb() pass that error up. lisp_xmit() then
takes the same path in both cases:

drivers/net/lisp.c:lisp_xmit() {
    ...
tx_error:
	dev_kfree_skb(skb);
    ...
	DEV_STATS_INC(dev, tx_errors);
	return NETDEV_TX_OK;
}

So every oversized packet is dropped and counted in tx_errors, including
the ones whose sender got an ICMP reply.

Could the paragraph say that both cases are counted as transmit errors, and
that the only difference is whether the sender is told the size?

> +
> +``id IID``

[ ... ]

> +``link DEVICE``
> +  A generic option of ``ip link add``, before ``type lisp``. The packets are
> +  sent to the RLOCs through ``DEVICE``: by the routes of a VRF when it is a
> +  VRF device, by its own routes otherwise. The LISP device receives what
> +  comes from the VRF that ``DEVICE`` is, or is in. Without link, or with a
> +  link that is in no VRF, the RLOCs are in the main table. That VRF is read
> +  when the LISP device is set up: after ``DEVICE`` moves to another VRF, set
> +  the LISP device down and up. The LISP device is removed with ``DEVICE``::

[Severity: Low]
Should this paragraph warn that setting the device down and up removes its
mappings?

Setting the LISP device down sends NETDEV_DOWN, which nh_netdev_event() in
net/ipv4/nexthop.c handles with:

	case NETDEV_DOWN:
	case NETDEV_UNREGISTER:
		nexthop_flush_dev(dev, event);

This removes every nexthop on the LISP device and the routes that use those
nexthops. The FIB down handling also flushes routes that carry their own
encap through the device.

As a result, following this advice drops all EID mappings of the instance
until user space installs them again. The Mappings section does say "A
nexthop is removed with its routes when the device goes down", but this
paragraph doesn't refer to it.

The workaround is only needed because lisp_netdevice_event() in
drivers/net/lisp.c handles nothing but unregistration of the link:

	if (event != NETDEV_UNREGISTER)
		return NOTIFY_DONE;

Also, lisp_l3mdev() is read only in lisp_open() and lisp_newlink(), where it
picks the bind ifindex of the UDP sockets.

Transmit, however, follows the link's current VRF. lisp_xmit_skb() and
lisp6_xmit_skb() pass lisp->link as the oif to udp_tunnel_dst_lookup() and
udp_tunnel6_dst_lookup(), and l3mdev resolves the link's current master.

Until the device is bounced, it sends in the new VRF of RLOCs and receives
in the old one. The sentence "That VRF is read when the LISP device is set
up" doesn't describe this split.

Could the text warn about the flush where it gives the down/up advice? Or
could the driver handle NETDEV_CHANGEUPPER on the link, so that the advice
is not needed?

> +
> +    ip link add link wan name lisp101 type lisp id 101 local 192.0.2.1

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211-for-upstream-lisp-v1-v4-0-41c75021efae%40free.fr
