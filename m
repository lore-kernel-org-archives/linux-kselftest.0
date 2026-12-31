Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798705610;
	b=pmb7iV8XFC1cQrKaXnLfVBoUVHW+CfRYM6BYQJQCWy/cx89iPRWDNKTfR1JF0gBYkj5l
	 5zFb/sT/xcxs/06CWI6IvT86n3d0ngWlcYIlMgvnvBJyyMQC8N2G1SmBll4NSL4jVRCNs
	 lpwsqLJqANa5qI7F6YQVKcCs5Zs6HOnBoHLZ208E44fjcQpx9hEXnVSw5rTCXy5MDWtBr
	 CIG8nT9XKhRXLARyuCUMW6u3PKPWQedrA6oVJ2pIzbnzS9xX4UJZGFj/V3VuzXUAYf+Vn
	 SQ/AtBV6IKqBf5KuLZ0voCJdMwSlksGQW3BypZWFjCKXPWXVYVXTLsmHrQ7a1WkieKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798705610;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=xbFzhZG9lJuzPP+ICefEmeDEN4lkuT6tvFjxQ6RaWMg=;
	b=zEblqo8IeHJ3vAmhn2WQwU+GqpnvhrepvCg7Bysf3nDbw00EbYFTaspsdJh9W2DKZUNW
	 dTzVO/Hejw+6DPMWqCa0Cp/RYW1G8FaRgsvBFBOjvjcW2sLO+RO97c2gKBgi4ycgXemlf
	 z0oN8kt2yoKGyEr7aesUrqrF7VDZ0KylsVW4Kk73KRjiRrk3ryu+R6utqf3jtG2vrh3uK
	 U6XGWhIyWS8f58m89M5ttn6i48uWd+lxZxrpMkTscKKIGvupbL6faNzga2yBQeViD+S7Z
	 TuNIYkMFA4i6k6DHdEfOCRhnFP6PxycjuZ00+Pw+RdkquSCFOjnCPtj+uv/EiWSgbJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QgFfOG1E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BCE0606A31F;
	Thu, 31 Dec 2026 08:26:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QgFfOG1E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1DC11F000DA;
	Thu, 31 Dec 2026 08:26:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798705609;
	bh=xbFzhZG9lJuzPP+ICefEmeDEN4lkuT6tvFjxQ6RaWMg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=QgFfOG1EsbuNEAj11ag/luzp3Rm0H6HCvdyI7tvtuXB7c7ZONXZlEZqvATfWQLWPW
	 vke95LFjM93XoZBDU9WBNG4SPvFmmV+/HGdcRK1YhtOoYvbKmqV6NXijKBLGuoAYr1
	 1TVX5UVouJkCCXIXcxRq5O/KZdxrYjY9EH6J0Z9YtJ4TMhmExl557TgzZLuxWa0cnt
	 MCuBwtWAtPl7ebTxBOHOZy89eJ1C1Cs6bVcPDitSiOtIXFTZOaTl6vMEAhklmk5giK
	 PHF95lNoef3H8xZ8Glg4d0idKagCSt/MHKlY7IB1s654d9dODaxF9aegRkw3cAOwtk
	 Xooc1je5PAOJw==
Subject: Re: [PATCH ipsec-next v4 1/3] xfrm: set the inner transport header in
 BEET mode
From: netdev-bot+sashiko@kernel.org
To: julius@bairaktaris.de
Cc: steffen.klassert@secunet.com, herbert@gondor.apana.org.au,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, willemb@google.com, shuah@kernel.org, cratiu@nvidia.com,
 z2ad0nam@gmail.com, antony@phenome.org, lucien.xin@gmail.com,
 netdev@vger.kernel.org, ipsec@lists.linux.dev,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 31 Dec 2026 08:26:48 +0000
Message-ID: <179870560835.2435140.10602722321552951754@kernel.org>
In-Reply-To: <2d9e524409bc3a44a767d6d0d7f795587dc24f09.1798466595.git.julius@bairaktaris.de>
References: <2d9e524409bc3a44a767d6d0d7f795587dc24f09.1798466595.git.julius@bairaktaris.de>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 (1) · Low: 3 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] The patch saves the inner transport header too late, so BEET GSO
  packets can still be dropped because of the unset…
- [Medium] The commit message says that before 7fb4c1967011 "the header
  lookup failed and only qdisc_pkt_len() was wrong".
- [Low] The commit message describes the failure only for "a forwarded
  TCP packet that was never encapsulated".
- [Low] The commit message claims the bug covers "every ESP state without
  [an offload device]" because "xfrm_set_type_offload() sets…
- [Low] xfrm: missing skb_transport_header_was_set() check in BEET encap

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but forwarded
  inner IPv6 TCP GSO packets with an extension header other than hop-by-…
- [Low] This problem wasn't introduced by this patch, but BEET output
  leaves inner_network_header unset while xfrm_output() marks the skb…

--

xfrm: set the inner transport header in BEET mode

This commit saves the inner transport header in xfrm4_beet_encap_add() and
xfrm6_beet_encap_add() when no tunnel layer has set it already. Without it,
qdisc_pkt_len_segs_init() sees a negative inner transport offset for BEET
GSO packets and drops them as SKB_DROP_REASON_SKB_BAD_GSO.

> xfrm_output() marks a GSO skb as encapsulated whenever
> xfrm_dev_offload_ok() accepts the state. That covers a state bound to
> an offload device and also every ESP state without one once the ESP
> offload type for its family is registered (esp4_offload/esp6_offload
> built in or loaded): xfrm_set_type_offload() sets x->type_offload for
> every new state, and xfrm_dev_offload_ok() returns true when no device
> is set, so the packet takes the ESP GSO path in software.

[Severity: Low]
This isn't a bug in the code, but is "every ESP state without one" accurate
here?

The only caller of xfrm_set_type_offload() appears to be the netlink state
construction path in net/xfrm/xfrm_user.c. States created through PF_KEY in
net/key/af_key.c, and states created by xfrm_state_migrate_create(), only
call xfrm_init_state(), so x->type_offload stays NULL for them.

xfrm_dev_offload_ok() also rejects software states that use UDP or TCP
encapsulation:

	if (!x->type_offload ||
	    (x->xso.type == XFRM_DEV_OFFLOAD_UNSPECIFIED && x->encap))
		return false;

and it rejects nested transforms through the !xdst->child->xfrm test.

GSO packets for all of these states are segmented in xfrm_output_gso()
before encapsulation and don't hit the described drop. Could the wording be
limited to netlink-created ESP states without UDP/TCP encapsulation or a
nested transform?

> [ ... ] For a forwarded TCP
> packet that was never encapsulated it is unset, and
> qdisc_pkt_len_segs_init() gets a negative inner transport offset.

[Severity: Low]
This isn't a bug in the code, but should the message also mention locally
generated packets?

sk_setup_caps() only takes the GSO-disabling branch for an xfrm dst when
this is true:

	if (dst->header_len && !xfrm_dst_offload_ok(dst)) {

xfrm_dst_offload_ok() can return true in the software case with no offload
device, so a local TCP socket over a BEET ESP SA keeps GSO enabled.

xfrm_output() then sets skb->encapsulation = 1 while inner_transport_header
is still 0, and qdisc_pkt_len_segs_init() returns the same
SKB_DROP_REASON_SKB_BAD_GSO.

As written, a backporter could conclude that only routers and gateways are
affected. Could the message say that both locally generated and forwarded
GSO packets are dropped?

> [ ... ] Since
> commit 7fb4c1967011 ("net: pull headers in qdisc_pkt_len_segs_init()")
> that drops every such GSO packet as SKB_DROP_REASON_SKB_BAD_GSO, with or
> without crypto offload; before, the header lookup failed and only
> qdisc_pkt_len() was wrong.

[Severity: Medium]
Did the header lookup really fail before 7fb4c1967011?

In the parent of that commit, qdisc_pkt_len_segs_init() passed the negative
offset to skb_header_pointer(), and __skb_header_pointer() accepts it:

	if (likely(hlen - offset >= len))
		return (void *)data + offset;

With a negative offset this test is true, so the lookup returns a pointer
into the skb headroom and __tcp_hdrlen() reads doff from stale bytes.

Was qdisc_pkt_len() the only wrong value? skb_gso_transport_seglen() uses
the same unset inner_transport_header for every encapsulated skb:

	if (skb->encapsulation) {
		thlen = skb_inner_transport_header(skb) -
			skb_transport_header(skb);

That result feeds skb_gso_validate_network_len() in
xfrm4_tunnel_check_size(), xfrm6_tunnel_check_size() and
ip_finish_output_gso(), and skb_gso_validate_mac_len() in sch_tbf and
act_police.

Someone deciding on a backport to a kernel without 7fb4c1967011 could
conclude from this text that only queue length accounting is affected. Could
the description be corrected?

> diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
> index f1f612cd7b438..3a0e8ab44b388 100644
> --- a/net/xfrm/xfrm_output.c
> +++ b/net/xfrm/xfrm_output.c
> @@ -235,6 +235,10 @@ static int xfrm4_beet_encap_add(struct xfrm_state *x, struct sk_buff *skb)
>  	if (unlikely(optlen))
>  		hdrlen += IPV4_BEET_PHMAXLEN - (optlen & 4);
>  
> +	if (!skb->inner_protocol)
> +		skb_set_inner_transport_header(skb,
> +					       skb_transport_offset(skb));
> +

[Severity: Low]
Can skb->transport_header still be unset when skb_transport_offset() is
called here and in xfrm6_beet_encap_add()?

skb_transport_offset() goes through skb_transport_header(), which has:

	DEBUG_NET_WARN_ON_ONCE(!skb_transport_header_was_set(skb));

A truncated packet sent through an AF_PACKET socket on an xfrm interface
seems to get here in that state, for example a bare 40-byte IPv6 header
with nexthdr set to NEXTHDR_DEST:

packet_snd()
  packet_parse_headers()
    skb_probe_transport_header()
      skb_flow_dissect_flow_keys_basic() fails, transport_header
      stays at 0xffff
xfrmi_xmit()
  xfrmi_xmit2()
    xfrm_output()
      xfrm_output_one()
        xfrm_skb_check_space()
        xfrm_outer_mode_output()
          xfrm4_beet_encap_add() or xfrm6_beet_encap_add()

xfrmi_xmit() only validates the L3 header. If the xfrm interface
inherited a large needed_headroom from its underlying device in
xfrmi_dev_init(), xfrm_skb_check_space() has no need to call
pskb_expand_head(), so the 0xffff marker is still intact when the BEET
encap function runs.

With CONFIG_DEBUG_NET this triggers the warning, which is fatal with
panic_on_warn, as fuzzing setups commonly use. In all configurations
0xffff is also copied into skb->inner_transport_header, which was 0
before this patch. That looks harmless today, since these packets are
not GSO and qdisc_pkt_len_segs_init() returns early for them, so this is
mostly about the debug splat.

Would it make sense to test skb_transport_header_was_set(skb) together
with !skb->inner_protocol in both functions? The transport and tunnel
mode code that this follows has the same unguarded call, so should those
places be handled as well, perhaps in a separate patch?

[Severity: High]
Is the inner transport header saved too late here, so that BEET GSO packets
can still be dropped because it is unset?

xfrm_output() sets skb->encapsulation = 1, and the tunnel size check then
runs before either BEET encap function:

xfrm_output()
  skb->encapsulation = 1;
  xfrm_output2()
    xfrm_output_resume()
      xfrm_output_one()
        xfrm_outer_mode_output()
          xfrm4_prepare_output() or xfrm6_prepare_output()
            xfrm_inner_extract_output()
              xfrm4_tunnel_check_size() or xfrm6_tunnel_check_size()
                skb_gso_validate_network_len()
            xfrm4_beet_encap_add() or xfrm6_beet_encap_add()

The check is reached for inner IPv4 with DF set, or for inner IPv6 with
ignore_df clear. With encapsulation set, skb_gso_transport_seglen() does:

		thlen = skb_inner_transport_header(skb) -
			skb_transport_header(skb);

		if (likely(shinfo->gso_type & (SKB_GSO_TCPV4 | SKB_GSO_TCPV6)))
			thlen += inner_tcp_hdrlen(skb);

For a packet that was never encapsulated, inner_tcp_hdrlen() reads doff from
unwritten or stale headroom. The network segment length then becomes:

  gso_size + stale_doff * 4 - (original network header offset from skb->head)

If the network header offset is the larger part, the unsigned value wraps to
nearly 4G and the check fails. For example, a gso_size of 100 with a network
header offset of 270 (256 bytes of XDP headroom plus the MAC header) always
wraps, since doff * 4 is at most 60.

In that case the GSO packet is dropped with -EMSGSIZE, and for forwarded
traffic a bogus ICMP Fragmentation Needed or ICMPv6 Packet Too Big is sent.
If the value doesn't wrap, the length is underestimated and this MTU check
is ineffective.

Could the inner transport header be saved before xfrm_inner_extract_output()
runs, for example where xfrm_output() sets skb->encapsulation = 1? That
would cover both users and replace the two hunks added here. The ordering is
unchanged at the end of the series.

[Severity: Low]
This isn't a bug introduced by this patch, but should inner_network_header
be handled for BEET as well?

Only the inner transport header is recorded in xfrm4_beet_encap_add() and
xfrm6_beet_encap_add(), while xfrm_output() marks the skb with
encapsulation = 1. gso_features_check() in net/core/dev.c then does this for
every SKB_GSO_TCPV4 skb:

		int nhoff = skb->encapsulation ?
			    skb_inner_network_offset(skb) :
			    skb_network_offset(skb);

		iph = skb_header_pointer(skb, nhoff, sizeof(_iph), &_iph);

		if (!iph || !(iph->frag_off & htons(IP_DF)))
			features &= ~dev->mangleid_features;

For a BEET TCP/IPv4 GSO packet that was never encapsulated,
inner_network_header is 0 or only a headroom delta, so nhoff is negative.
The IP_DF test then runs on unrelated headroom bytes, and the decision to
clear dev->mangleid_features is arbitrary.

Would a skb_inner_network_header_was_set() check in gso_features_check(),
falling back to the outer header, be a reasonable fix?

>  	skb_set_network_header(skb, -x->props.header_len - hdrlen +
>  			       (XFRM_MODE_SKB_CB(skb)->ihl - sizeof(*top_iph)));
>  	if (x->sel.family != AF_INET6)
> @@ -369,6 +373,10 @@ static int xfrm6_beet_encap_add(struct xfrm_state *x, struct sk_buff *skb)
>  	if (unlikely(optlen))
>  		hdr_len += IPV4_BEET_PHMAXLEN - (optlen & 4);
>  
> +	if (!skb->inner_protocol)
> +		skb_set_inner_transport_header(skb,
> +					       skb_transport_offset(skb));
> +

[Severity: Medium]
This is a pre-existing issue, but can skb_transport_offset() point at an
IPv6 extension header here, and in xfrm4_beet_encap_add() for inner IPv6
over an IPv4 BEET state?

For forwarded packets, ip6_rcv_core() places the transport header directly
after the fixed IPv6 header and only parses further for NEXTHDR_HOP:

	skb->transport_header = skb->network_header + sizeof(*hdr);

ipv6_gro_receive() can aggregate TCP behind other extension headers through
ipv6_gro_pull_exthdrs(). xfrm_dev_offload_ok() returns true at its if (!dev)
test before it reaches the IPv6 extension header check, so such a packet
takes the software ESP GSO path.

With a Destination Options header, for example, the copied offset points at
that header instead of the TCP header. qdisc_pkt_len_segs_init() then takes
doff from the wrong bytes:

		th = (const struct tcphdr *)(skb->data + hdr_len);
		tlen = __tcp_hdrlen(th);
		if (tlen < sizeof(*th))
			return SKB_DROP_REASON_SKB_BAD_GSO;

If the options header is 8 bytes long, doff comes from the first byte of the
TCP sequence number. The packet is dropped when the apparent header length
is below 20 bytes, and otherwise the computed header length is wrong.

>  	skb_set_network_header(skb, -x->props.header_len - hdr_len);
>  	if (x->sel.family != AF_INET6)
>  		skb->network_header += IPV4_BEET_PHMAXLEN;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1798466594.git.julius%40bairaktaris.de
