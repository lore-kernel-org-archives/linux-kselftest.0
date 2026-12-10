Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884828;
	b=R1dKe5pN3sRMfqMaZe8HzmRZ+PNgLdJ/+j7whWZcMayzH0F9Oqb36x6Ni5wL301G2bpt
	 MUsNFrM5nirzgzkfZHdZLwBcxlrerHcT2dMIFplH6elyCZTyWoDaXA6/M0oDL83hw2jiL
	 XHV9u69Fcix79bvyF6PLh7lrEVvAgrGwWiU8VBASFwnXzjzmMBe5JCccdfvF/78gVLv5/
	 pRNVZOw5A1FEr4oHoMPB94X5zEF6Jpvr1yffvfgHskhdFEEZX/PNLkOqQXr9r8qTfQxdh
	 A7GZLKjDD3WMwsvdHnWbINJPtKQ7sw1VmnM+JEbfAJQ4bSmx0c/ei5v1BE184WoEBeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884828;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=5gDEkICRlb+PjBvjln/ujOKXQlXlTHR8yBmrgCl4OD8=;
	b=2EgnbqfeU01ZMZ1u3iPz49UXSGlMEL8/YhnWNVQxng4BT6xAEj6oI0S64eBhZ8SgcYjS
	 DGLEnN+voDh2mOIEO7GX+cXsV/W9k9H3t515wg1z5jTvN/bx85atKMHyx72GKzy72S3Oh
	 yantpR9g79cR09rEwS8+WEFMNws8EsqwMEprctSU7oXBXeZZFgNh4Ws7mRjAwg34a2Nfr
	 4OefSPEm2t0CBJFmj58GQA88pBpCPgxDs2XFjiN+Jo3Bwx/k3C08/6rfLKY557hw/Y/c2
	 CxwqY0rdZNZos5s8HMn93MvSJvJCbhwZ72PMZ7ZZxor79ZkGccdpav05TSQUkJOszPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LEmv9z2P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F7E7606A31A;
	Thu, 10 Dec 2026 06:40:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LEmv9z2P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 340251F0092B;
	Thu, 10 Dec 2026 06:40:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796884828;
	bh=5gDEkICRlb+PjBvjln/ujOKXQlXlTHR8yBmrgCl4OD8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LEmv9z2PjsdlsU1FBI7SFiy4sKUDE5AJjNAm3WrVWOLnpyKvVWWxu8h2okvGISVdi
	 g/NVu4wSD83DEczEZHK3rClbO1YFhohZZofzcHQ1/5maUyxM75scmRVzb687T2MDwS
	 Xm2Pp+8V6cj8wK82cGY3Z48yRa0kK2RkRfjOAQV2ZTuI7Ep+WW7sNzAPt7wtaeq0L9
	 o11T2CSrhJWPqjgqoFntBsO2nugo5xHbA9wZgkmpw6O2lnbRiOU1F4TnEav7NPIXNP
	 yOkldYXWo/verkReQiBpR/Qd25SrFrPz3CvsUI3B1Hn5+Xlz1kioZSQUf1GcmJPxRa
	 QKKJoJkKMR3iw==
Subject: Re: [PATCH net-next v9 4/5] ip6_gre: use the inner protocol for
 ip6erspan xmit and the MTU floor
From: netdev-bot+sashiko@kernel.org
To: littlesmilingcloud@gmail.com
Cc: netdev@vger.kernel.org, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, davem@davemloft.net, horms@kernel.org, dsahern@kernel.org,
 willemb@google.com, idosch@nvidia.com, fw@strlen.de, u9012063@gmail.com,
 mvohra@vmware.com, matthias.may@westermo.com, mazin@getstate.dev,
 shuah@kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Thu, 10 Dec 2026 06:40:26 +0000
Message-ID: <179688482676.3148.4895249083648492773@kernel.org>
In-Reply-To: <20261208033824.215908-5-littlesmilingcloud@gmail.com>
References: <20261208033824.215908-5-littlesmilingcloud@gmail.com>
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

- [Medium] On -EMSGSIZE, ip6erspan_tunnel_xmit() puts the `mtu` from
  ip6_tnl_xmit() into ICMP Frag Needed (icmp_ndo_send(..., htonl(mtu)))…
- [Low] The commit "ip6_gre: use the inner protocol for ip6erspan xmit
  and the MTU floor" fixes several user-visible bugs in…

--

ip6_gre: use the inner protocol for ip6erspan xmit and the MTU floor

This patch makes ip6erspan_tunnel_xmit() use the classified
payload_protocol instead of skb->protocol for three decisions: the
truncation checks, native transmit dispatch and the ICMP family chosen on
-EMSGSIZE. It also makes ip6_tnl_xmit() use payload_protocol when it picks
the minimum MTU floor.

> diff --git a/net/ipv6/ip6_gre.c b/net/ipv6/ip6_gre.c
> index cc3aa76e37a3d..69f5452f27fce 100644
> --- a/net/ipv6/ip6_gre.c
> +++ b/net/ipv6/ip6_gre.c

[ ... ]

> @@ -1122,10 +1122,10 @@ static netdev_tx_t ip6erspan_tunnel_xmit(struct sk_buff *skb,
>  	if (err != 0) {
>  		/* XXX: send ICMP error even if DF is not set. */
>  		if (err == -EMSGSIZE) {
> -			if (skb->protocol == htons(ETH_P_IP))
> +			if (payload_protocol == htons(ETH_P_IP))
>  				icmp_ndo_send(skb, ICMP_DEST_UNREACH,
>  					      ICMP_FRAG_NEEDED, htonl(mtu));
> -			else
> +			else if (payload_protocol == htons(ETH_P_IPV6))
>  				icmpv6_ndo_send(skb, ICMPV6_PKT_TOOBIG, 0, mtu);

[Severity: Low]
Should this patch carry Fixes: tags?

It fixes several user visible problems in ip6erspan_tunnel_xmit() and
ip6_tnl_xmit():

  - VLAN tagged IP frames skipped the inner length check that sets the
    ERSPAN truncation bit.
  - Tagged IP frames took the default native path, so they ignored the
    traffic class, fwmark, flow label inheritance and encap limit.
  - Tagged IPv6 on ip6gretap got the IPv4 MTU floor instead of 1280.
  - On -EMSGSIZE, every frame other than untagged IPv4 went to
    icmpv6_ndo_send().

The unconditional else removed here comes from commit 5a963eb61b7c
("ip6_gre: Add ERSPAN native tunnel support"). The switch (skb->protocol)
dispatch comes from commit ef7baf5e083c ("ip6_gre: add ip6 erspan
collect_md mode").

With that else branch, ARP, other non-IP frames and tagged IPv4 had the
bytes at the network header parsed as an IPv6 header to build a Packet
Too Big. The commit message only describes the new behaviour:

  "Oversized ARP frames with and without a VLAN tag were dropped in the
   VM without calling either ICMP handler."

Could it also say that the base kernel sent ICMPv6 PTB built from these
misparsed headers?

The previous patch in the series, "ip6_gre: classify the inner packet
once on transmit", carries Fixes: 3f8a8447fd0b and b09ab9c92e50. It also
says:

  "At this point ip6erspan_tunnel_xmit() still uses skb->protocol for
   the truncation checks, native transmit dispatch and the choice of
   ICMP family on -EMSGSIZE ... The next patch switches those decisions
   to payload_protocol."

If stable picks commits by Fixes: tag, couldn't it take that patch
without this one and leave the incomplete state described above?

>  		}
>  
> diff --git a/net/ipv6/ip6_tunnel.c b/net/ipv6/ip6_tunnel.c
> index 931911b5e8a88..3d8b2d5851ef4 100644
> --- a/net/ipv6/ip6_tunnel.c
> +++ b/net/ipv6/ip6_tunnel.c
> @@ -1227,7 +1227,7 @@ int ip6_tnl_xmit(struct sk_buff *skb, struct net_device *dev, __u8 dsfield,
>  		max_headroom += 8;
>  		mtu -= 8;
>  	}
> -	mtu = max(mtu, skb->protocol == htons(ETH_P_IPV6) ?
> +	mtu = max(mtu, payload_protocol == htons(ETH_P_IPV6) ?
>  		       IPV6_MIN_MTU : IPV4_MIN_MTU);
>  
>  	skb_dst_update_pmtu_no_confirm(skb, mtu);

[Severity: Medium]
Can the mtu reported back to ip6erspan_tunnel_xmit() be larger than
what the length check right after this actually accepts?

ip6_tnl_xmit() computes and checks:

    mtu = dst6_mtu(dst) - eth_hlen - psh_hlen - t->tun_hlen;
    ...
    skb_dst_update_pmtu_no_confirm(skb, mtu);
    if (skb->len - t->tun_hlen - eth_hlen > mtu && !skb_is_gso(skb)) {
        *pmtu = mtu;

For ip6erspan, the ERSPAN header is not counted in tun_hlen:

net/ipv6/ip6_gre.c:ip6erspan_calc_hlen() {
    tunnel->tun_hlen = 8;
    tunnel->hlen = tunnel->tun_hlen + tunnel->encap_hlen +
                   erspan_hdr_len(tunnel->parms.erspan_ver);
    ...
}

The ERSPAN header is still part of skb->len at the check. eth_hlen is
also a fixed ETH_HLEN, while ip6gre_xmit_classify() now puts the network
header after any VLAN tags.

Take an underlay MTU of 1400, ERSPAN v1 and no encap limit. Then
mtu = 1400 - 14 - 40 - 8 = 1338, but the check rejects inner packets
above 1330 untagged and above 1326 with one tag.

The same 1338 is written into the inner dst through
skb_dst_update_pmtu_no_confirm(), and ip6erspan_tunnel_xmit() sends it
back as ICMP_FRAG_NEEDED or ICMPV6_PKT_TOOBIG.

With this patch, tagged IPv4 reaches icmp_ndo_send() for the first time.
A DF sender that gets 1338, retries at 1338 and gets the same Frag
Needed again, so PMTU discovery never settles for that size range. The
commit message notes this:

  "With v8, a tagged IPv4 sender received an advertised MTU of 1338;
   retrying at that size produced another Frag Needed reply."

The untagged mismatch predates this patch. Still, would it be better to
compute the real limit than to start sending a value known to be too
large? That would mean subtracting t->hlen - t->tun_hlen and using the
actual network offset instead of ETH_HLEN.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208033824.215908-1-littlesmilingcloud%40gmail.com
