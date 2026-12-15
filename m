Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797299340;
	b=nIzPbfGMUoTNCFcpmySM5py8KIAyCQv7xetCqWvHlswztX+y8DjyK2OyzlHqtGNmlzEX
	 daguajfS48UMScakJdQscNsY9EgW1TLJrzH0X59LunqLDzSiF3VC9E+lFXLLFhHYqGCNe
	 Tz9RUGwcaBdPx9+sV9X0dDZcXEyaMJTYJ+E47T7u7eDMDvmL5wPi8plcGRES63h3nAZ5o
	 YOapvz27VBSx6nYKBpCGNj6rLrfrhtd9GCwfh3bl3zjyjBZcD4JJ6dAcb8p7OR6lu9Owb
	 P3/5v+Kh1pTF07xMlcWEkQfSXKoHzU/kRUHI+v4PIWxK/ko9o98c7JeUBLgezwACApQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797299340;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=6VIU8EuqAVG24eoT7dR2yRdqUEZaH5jgQ+GIICDT41o=;
	b=0X4s2Ma0jjwSgL5FCFHssx4IlJkJJbawryWuzjkR1s2gUod5Ltzhq3ZbhXdbK61nyh4P
	 Mn/mOdwuQwI6xb0K0wj7gYqBRKFUf3D064Fi23RW+z338iD0+5ws4bkBmJqzW/kvhOZcp
	 G8SQrHRMEKlWBMxeXcvYdYXy6/P1iiW5I6E1eOd2dqyPJG9BGeG4uA7pqJ5EqOS8Mq1cU
	 ExfDKLSecK5rlC1U1mknJX9tHskLDbqOe7y3E8JlQEFd4rHfs4KSmGAO88IfuZufQ8/eq
	 DrnfO8GTH1IKrw9mZU0mAXNNevkHFUJj2e0FAhkbwmzHi9YVYT+ZaUtK2xwY2OqL6FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SXxEdpAl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3A47606A31D;
	Tue, 15 Dec 2026 01:48:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SXxEdpAl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 924041F00936;
	Tue, 15 Dec 2026 01:48:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797299339;
	bh=6VIU8EuqAVG24eoT7dR2yRdqUEZaH5jgQ+GIICDT41o=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=SXxEdpAlN+hGM5LbU4RgItK74ktpQBNcATZvbKgA1/uAWGsG/EFH/gSTwF+ehuabJ
	 vyUu48a5rvoP+6WmiY3/HyYHwaUzWeRa0JkvuBDPyXb0SC9A+NQvuaq4qRuYGTpDWa
	 b2CIObiBxYzrrvQeuZgxiH430wnP5CL5mMxrfCFxybBr7KO+mCVIOoGDpmJmkCYdI+
	 mTiIobqLyVPgMQ3z/o0HYSowCUxRCM8sarlZWH5e6LDog51yjuP+cGqpYqMWyXX+sn
	 NoBQ54M6bJLJRxpl5dWQjxv/hDYUYS3oS5qxAJFYZNm0JI4h+8jUX/P3r3wmQQRDCk
	 IIf4TxVQxJCSQ==
Subject:
 Re: [PATCH net-next v4 1/5] lisp: add LISP (Locator/ID Separation Protocol)
From: netdev-bot+sashiko@kernel.org
To: vjardin@free.fr
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, donald.hunter@gmail.com,
 nicolas.dichtel@6wind.com, horms@kernel.org, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org, shuah@kernel.org,
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, ast@fiberby.net,
 danieller@nvidia.com, willemb@google.com
Date: Tue, 15 Dec 2026 01:48:58 +0000
Message-ID: <179729933807.3136.1532167951769598731@kernel.org>
In-Reply-To: <20261211-for-upstream-lisp-v1-v4-1-41c75021efae@free.fr>
References: <20261211-for-upstream-lisp-v1-v4-1-41c75021efae@free.fr>
X-sashiko-severity: Critical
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

Critical: 2 · High: 0 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Critical] There is a use-after-free of the iid_ht bucket table in
  drivers/net/lisp.c.
- [Critical] lisp: unbounded recursive unregister_netdevice_many() causes
  stack overflow
- [Medium] The underlay route cache in drivers/net/lisp.c is keyed only
  by the tunnel info, but the lookup that fills it also uses per-device…
- [Medium] lisp: lisp_netdevice_event() does not ignore NETDEV_UNREGISTER
  rebroadcasts

--

lisp: add LISP (Locator/ID Separation Protocol)

This adds a LISP (RFC 9300) data plane tunnel device. It carries IPv4 and
IPv6 packets over UDP port 4341 to an RLOC, which it takes from the
lightweight tunnel encapsulation of the route or nexthop. The UDP sockets
are shared per l3mdev, and incoming packets are matched to a device
through an instance ID rhashtable.

> diff --git a/drivers/net/lisp.c b/drivers/net/lisp.c
> new file mode 100644
> index 0000000000000..51eaf5fd6aaa9
> --- /dev/null
> +++ b/drivers/net/lisp.c
> @@ -0,0 +1,1091 @@

[ ... ]

> +static struct lisp_dev *lisp_lookup(struct lisp_sock *ls, u32 iid)
> +{
> +	struct lisp_dev *lisp;
> +
> +	/* A device that is going down may still be found here. */
> +	lisp = rhashtable_lookup(&ls->iid_ht, &iid, lisp_iid_params);
> +	if (lisp && rcu_access_pointer(lisp->sock) == ls)
> +		return lisp;
> +
> +	return rcu_dereference(ls->md_dev);
> +}

[ ... ]

> +static void lisp_sock_release(struct lisp_sock *ls)
> +{
> +	udp_tunnel_sock_release(ls->sk4);
> +	if (ls->sk6)
> +		udp_tunnel_sock_release(ls->sk6);
> +	rhashtable_destroy(&ls->iid_ht);
> +	kfree_rcu(ls, rcu);
> +}

[Severity: Critical]
Can rhashtable_destroy() free the iid_ht bucket table while
lisp_udp_encap_recv() is still walking it?

udp_tunnel_sock_release() clears sk_user_data and releases the socket,
but it does not wait for a grace period:

net/ipv4/udp_tunnel_core.c:udp_tunnel_sock_release() {
	rcu_assign_sk_user_data(sk, NULL);
	kernel_sock_shutdown(sock, SHUT_RDWR);
	sock_release(sock);
}

rhashtable_destroy()->rhashtable_free_and_destroy()->bucket_table_free()
then kvfree()s the bucket table right away. Only ls itself is deferred,
by kfree_rcu().

A softirq reader that has already loaded ls can still be running:

CPU1 (softirq)                        CPU0
lisp_udp_encap_recv()
  ls = rcu_dereference_sk_user_data()
                                      lisp_stop()
                                        lisp_sock_release(ls)
                                          udp_tunnel_sock_release()
                                          rhashtable_destroy()
                                            kvfree(tbl)
  lisp_lookup(ls, iid)
    rhashtable_lookup(&ls->iid_ht)
      walks the freed tbl

If that memory has been reused, could rhashtable_lookup() return a
garbage pointer? The result is then used as a struct lisp_dev through
lisp->sock, lisp->dev and lisp->gro_cells.

The synchronize_net() in dev_deactivate_many() runs before ndo_stop, so
it does not seem to cover this window.

The other callers of lisp_sock_release() appear to have the same window:

- lisp_sock_create(), when creating the IPv6 socket fails (for example
  because something else holds a v6-only [::]:4341). By then sk4 is
  already hashed with encap_rcv and sk_user_data set.
- The error path at the end of lisp_open().

vxlan and geneve embed their VNI hash heads in the socket struct that
they free with kfree_rcu(), so their lookup structure is RCU-deferred.

Would adding synchronize_net() between releasing the UDP sockets and
rhashtable_destroy() fix this? Another option is to defer the whole
teardown, for example with queue_rcu_work().

[ ... ]

> +/* The route to the RLOC is the one of the DSCP of the outer header. The one
> + * that the encapsulation caches was looked up with its own DSCP.
> + */
> +static struct dst_cache *lisp_dst_cache(const struct sk_buff *skb,
> +					const struct ip_tunnel_info *info,
> +					u8 dsfield)
> +{
> +	if (((dsfield ^ info->key.tos) & ~INET_ECN_MASK) ||
> +	    !ip_tunnel_dst_cache_usable(skb, info))
> +		return NULL;
> +
> +	return (struct dst_cache *)&info->dst_cache;
> +}

[ ... ]

> +	if (!key->u.ipv4.src && lisp->local) {
> +		local_key = *key;
> +		local_key.u.ipv4.src = lisp->local;
> +		key = &local_key;
> +	}
> +
> +	sport = udp_flow_src_port(lisp->net, skb, 0, 0, false);
> +	rt = udp_tunnel_dst_lookup(skb, dev, lisp->net, lisp->link, &saddr,
> +				   key, sport, htons(LISP_UDP_PORT), dsfield,
> +				   lisp_dst_cache(skb, info, dsfield));

[Severity: Medium]
Is it safe to share info->dst_cache between LISP devices here?

The cache belongs to the tunnel info (a metadata dst or the lwtstate).
However, the lookups in lisp_xmit_skb() and lisp6_xmit_skb() that fill it
depend on the device:

- oif is lisp->link,
- the source comes from lisp->local or lisp->local6 through local_key,
- the netns is lisp->net.

On a cache hit, udp_tunnel_dst_lookup() returns early:

net/ipv4/udp_tunnel_core.c:udp_tunnel_dst_lookup() {
	...
	if (dst_cache) {
		rt = dst_cache_get_ip4(dst_cache, saddr);
		if (rt)
			return rt;
	}
	...
}

That return happens before oif, saddr and the netns are used, and before
the rt->dst.dev == dev ELOOP check. udp_tunnel6_dst_lookup() in
lisp6_xmit_skb() behaves the same way.

The same tunnel info can reach two LISP devices. act_tunnel_key attaches
one shared metadata dst with an initialised dst_cache. Some examples:

- tunnel_key set ... mirred mirror dev lispA mirred redirect dev lispB
- a shared action index used by filters that redirect to different
  devices
- a tc egress redirect from lispA to lispB of a packet routed with an
  lwtunnel encap

In these cases, would lispB send its packets with the route, the
VRF/netns and the source RLOC that lispA cached?

The DSCP check in lisp_dst_cache() already skips the cache when the outer
DSCP differs from info->key.tos, but it does not cover oif, saddr or the
netns. In metadata mode, vxlan avoids the oif/saddr part by looking up
with oif 0 and taking the source only from the key.

[ ... ]

> @@ -0,0 +1,1091 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/* LISP: data plane of the Locator/ID Separation Protocol, RFC 9300.
> + *
> + * Copyright (c) 2026 Vincent Jardin <vjardin@free.fr>, Free Mobile
> + */
> +
> +#include <linux/icmp.h>
> +#include <linux/icmpv6.h>
> +#include <linux/if_arp.h>
> +#include <linux/ipv6.h>
> +#include <linux/kernel.h>
> +#include <linux/module.h>
> +#include <linux/mutex.h>
> +#include <linux/netdevice.h>
> +#include <linux/rhashtable.h>
> +#include <net/dsfield.h>
> +#include <net/dst_metadata.h>
> +#include <net/gro_cells.h>
> +#include <net/gso.h>
> +#include <net/icmp.h>
> +#include <net/inet_ecn.h>
> +#include <net/ip6_route.h>
> +#include <net/ip_tunnels.h>
> +#include <net/ipv6.h>
> +#include <net/l3mdev.h>
> +#include <net/netns/generic.h>
> +#include <net/rtnetlink.h>
> +#include <net/udp_tunnel.h>
> +
> +/* RFC 9300, section 5.1 */
> +#define LISP_UDP_PORT		4341
> +
> +/* RFC 9300, section 5.3 */
> +struct lisphdr {
> +	u8	flags;
> +	u8	nonce[3];
> +	__be32	iid_lsb;
> +};
> +
> +#define LISP_F_I		0x08	/* an instance ID is present */
> +#define LISP_F_KK		0x03	/* the payload is encrypted, RFC 8061 */
> +#define LISP_IID_SHIFT		8
> +#define LISP_IID_MAX		0xffffff
> +
> +#define LISP_BASE_HLEN		(sizeof(struct udphdr) + sizeof(struct lisphdr))
> +#define LISP_IPV4_HLEN		(sizeof(struct iphdr) + LISP_BASE_HLEN)
> +#define LISP_IPV6_HLEN		(sizeof(struct ipv6hdr) + LISP_BASE_HLEN)
> +
> +static unsigned int lisp_net_id;
> +
> +struct lisp_net {
> +	struct list_head	dev_list;
> +	struct list_head	sock_list;
> +	/* protects the two lists, and the devices of the sockets */
> +	struct mutex		lock;
> +};
> +
> +struct lisp_dev;
> +
> +/* The UDP sockets of an l3mdev, shared by the devices that use it. */
> +struct lisp_sock {
> +	struct sock		*sk4;
> +	struct sock		*sk6;
> +	struct lisp_dev __rcu	*md_dev;
> +	struct list_head	list;
> +	struct rcu_head		rcu;
> +	int			refcnt;
> +	struct rhashtable	iid_ht;
> +};
> +
> +struct lisp_dev {
> +	struct rhash_head	node;
> +	struct list_head	next;
> +	struct net		*net;	/* netns of the RLOCs */
> +	struct net_device	*dev;
> +	struct lisp_sock __rcu	*sock;
> +	struct gro_cells	gro_cells;
> +	struct in6_addr		local6;
> +	__be32			local;
> +	u32			iid;
> +	int			link;
> +	bool			collect_md;
> +	unsigned long		rcu_state;	/* when node left its table */
> +};
> +
> +static const struct rhashtable_params lisp_iid_params = {
> +	.head_offset		= offsetof(struct lisp_dev, node),
> +	.key_offset		= offsetof(struct lisp_dev, iid),
> +	.key_len		= sizeof_field(struct lisp_dev, iid),
> +	.automatic_shrinking	= true,
> +};
> +
> +static struct lisp_dev *lisp_lookup(struct lisp_sock *ls, u32 iid)
> +{
> +	struct lisp_dev *lisp;
> +
> +	/* A device that is going down may still be found here. */
> +	lisp = rhashtable_lookup(&ls->iid_ht, &iid, lisp_iid_params);
> +	if (lisp && rcu_access_pointer(lisp->sock) == ls)
> +		return lisp;
> +
> +	return rcu_dereference(ls->md_dev);
> +}
> +
> +/* RFC 9300, section 5.3: the inner header gets the congestion indication and
> + * the DSCP of the outer header, and its TTL when that one is lower.
> + */
> +static int lisp_decap_fields(struct sk_buff *skb, u8 tos, u8 ttl)
> +{
> +	u8 dscp = tos & ~INET_ECN_MASK;
> +	struct ipv6hdr *ip6h;
> +	struct iphdr *iph;
> +
> +	if (skb->protocol == htons(ETH_P_IP)) {
> +		if (skb_ensure_writable(skb, sizeof(*iph)))
> +			return -ENOMEM;
> +
> +		iph = ip_hdr(skb);
> +		if (INET_ECN_decapsulate(skb, tos, iph->tos) > 1)
> +			return -EINVAL;
> +
> +		ipv4_change_dsfield(iph, INET_ECN_MASK, dscp);
> +		if (ttl < iph->ttl) {
> +			csum_replace2(&iph->check, htons(iph->ttl << 8),
> +				      htons(ttl << 8));
> +			iph->ttl = ttl;
> +		}
> +		return 0;
> +	}
> +
> +	if (skb_ensure_writable(skb, sizeof(*ip6h)))
> +		return -ENOMEM;
> +
> +	ip6h = ipv6_hdr(skb);
> +	if (INET_ECN_decapsulate(skb, tos, ipv6_get_dsfield(ip6h)) > 1)
> +		return -EINVAL;
> +
> +	if (ttl >= ip6h->hop_limit &&
> +	    dscp == (ipv6_get_dsfield(ip6h) & ~INET_ECN_MASK))
> +		return 0;
> +
> +	skb_postpull_rcsum(skb, ip6h, sizeof(*ip6h));
> +	ipv6_change_dsfield(ip6h, INET_ECN_MASK, dscp);
> +	if (ttl < ip6h->hop_limit)
> +		ip6h->hop_limit = ttl;
> +	skb_postpush_rcsum(skb, ip6h, sizeof(*ip6h));
> +
> +	return 0;
> +}
> +
> +static int lisp_udp_encap_recv(struct sock *sk, struct sk_buff *skb)
> +{
> +	unsigned short family = AF_INET6;
> +	struct metadata_dst *tun_dst;
> +	const struct lisphdr *lh;
> +	struct lisp_sock *ls;
> +	struct lisp_dev *lisp;
> +	unsigned int len;
> +	__be16 proto;
> +	u32 iid = 0;
> +	u8 tos, ttl;
> +	u8 version;
> +	int err;
> +
> +	ls = rcu_dereference_sk_user_data(sk);
> +	if (!ls)
> +		goto drop;
> +
> +	if (!pskb_may_pull(skb, LISP_BASE_HLEN))
> +		goto drop;
> +
> +	lh = (const struct lisphdr *)(udp_hdr(skb) + 1);
> +	if (lh->flags & LISP_F_KK)
> +		goto drop;
> +
> +	if (lh->flags & LISP_F_I)
> +		iid = be32_to_cpu(lh->iid_lsb) >> LISP_IID_SHIFT;
> +
> +	lisp = lisp_lookup(ls, iid);
> +	if (!lisp)
> +		goto drop;
> +
> +	if (skb_copy_bits(skb, LISP_BASE_HLEN, &version, sizeof(version)))
> +		goto rx_length_error;
> +
> +	switch (version >> 4) {
> +	case 4:
> +		proto = htons(ETH_P_IP);
> +		break;
> +	case 6:
> +		if (!ipv6_mod_enabled())
> +			goto rx_dropped;
> +		proto = htons(ETH_P_IPV6);
> +		break;
> +	default:
> +		goto rx_frame_error;
> +	}
> +
> +	if (skb->protocol == htons(ETH_P_IP)) {
> +		family = AF_INET;
> +		tos = ip_hdr(skb)->tos;
> +		ttl = ip_hdr(skb)->ttl;
> +	} else {
> +		tos = ipv6_get_dsfield(ipv6_hdr(skb));
> +		ttl = ipv6_hdr(skb)->hop_limit;
> +	}
> +
> +	if (iptunnel_pull_header(skb, LISP_BASE_HLEN, proto,
> +				 !net_eq(lisp->net, dev_net(lisp->dev))))
> +		goto rx_dropped;
> +
> +	if (lisp->collect_md) {
> +		IP_TUNNEL_DECLARE_FLAGS(flags) = { };
> +
> +		__set_bit(IP_TUNNEL_KEY_BIT, flags);
> +		tun_dst = udp_tun_rx_dst(skb, family, flags,
> +					 key32_to_tunnel_id(cpu_to_be32(iid)),
> +					 0);
> +		if (!tun_dst)
> +			goto rx_dropped;
> +
> +		skb_dst_set(skb, &tun_dst->dst);
> +	}
> +
> +	skb->dev = lisp->dev;
> +	skb_reset_mac_header(skb);
> +	skb_reset_network_header(skb);
> +
> +	if (!pskb_inet_may_pull(skb))
> +		goto rx_length_error;
> +
> +	err = lisp_decap_fields(skb, tos, ttl);
> +	if (err == -ENOMEM)
> +		goto rx_dropped;
> +	if (err)
> +		goto rx_frame_error;
> +
> +	len = skb->len;
> +	if (gro_cells_receive(&lisp->gro_cells, skb) == NET_RX_SUCCESS)
> +		dev_dstats_rx_add(lisp->dev, len);
> +
> +	return 0;
> +
> +rx_length_error:
> +	DEV_STATS_INC(lisp->dev, rx_length_errors);
> +	DEV_STATS_INC(lisp->dev, rx_errors);
> +	goto drop;
> +rx_frame_error:
> +	DEV_STATS_INC(lisp->dev, rx_frame_errors);
> +	DEV_STATS_INC(lisp->dev, rx_errors);
> +	goto drop;
> +rx_dropped:
> +	dev_dstats_rx_dropped(lisp->dev);
> +drop:
> +	kfree_skb(skb);
> +	return 0;
> +}
> +
> +static int lisp_udp_encap_err_lookup(struct sock *sk, struct sk_buff *skb)
> +{
> +	return 0;
> +}
> +
> +static struct sock *lisp_udp_sock(struct net *net, int ifindex,
> +				  unsigned short family, struct lisp_sock *ls)
> +{
> +	struct udp_tunnel_sock_cfg tunnel_cfg = { };
> +	struct udp_port_cfg udp_conf = { };
> +	struct socket *sock;
> +	int err;
> +
> +	udp_conf.family = family;
> +	udp_conf.ipv6_v6only = family == AF_INET6;
> +	udp_conf.local_udp_port = htons(LISP_UDP_PORT);
> +	udp_conf.bind_ifindex = ifindex;
> +
> +	err = udp_sock_create(net, &udp_conf, &sock);
> +	if (err < 0)
> +		return ERR_PTR(err);
> +
> +	udp_allow_gso(sock->sk);
> +
> +	tunnel_cfg.sk_user_data = ls;
> +	tunnel_cfg.encap_type = 1;
> +	tunnel_cfg.encap_rcv = lisp_udp_encap_recv;
> +	tunnel_cfg.encap_err_lookup = lisp_udp_encap_err_lookup;
> +	setup_udp_tunnel_sock(net, sock->sk, &tunnel_cfg);
> +
> +	return sock->sk;
> +}
> +
> +static void lisp_sock_release(struct lisp_sock *ls)
> +{
> +	udp_tunnel_sock_release(ls->sk4);
> +	if (ls->sk6)
> +		udp_tunnel_sock_release(ls->sk6);
> +	rhashtable_destroy(&ls->iid_ht);
> +	kfree_rcu(ls, rcu);
> +}
> +
> +/* A socket per family, as vxlan and geneve have: an IPv6 socket only takes
> + * the IPv4 packets too when net.ipv6.bindv6only allows it.
> + */
> +static struct lisp_sock *lisp_sock_create(struct net *net, int ifindex)
> +{
> +	struct lisp_sock *ls;
> +	struct sock *sk;
> +	int err;
> +
> +	ls = kzalloc_obj(*ls);
> +	if (!ls)
> +		return ERR_PTR(-ENOMEM);
> +
> +	err = rhashtable_init(&ls->iid_ht, &lisp_iid_params);
> +	if (err) {
> +		kfree(ls);
> +		return ERR_PTR(err);
> +	}
> +
> +	ls->refcnt = 1;
> +
> +	sk = lisp_udp_sock(net, ifindex, AF_INET, ls);
> +	if (IS_ERR(sk)) {
> +		rhashtable_destroy(&ls->iid_ht);
> +		kfree(ls);
> +		return ERR_CAST(sk);
> +	}
> +	ls->sk4 = sk;
> +
> +	if (!ipv6_mod_enabled())
> +		return ls;
> +
> +	sk = lisp_udp_sock(net, ifindex, AF_INET6, ls);
> +	if (IS_ERR(sk)) {
> +		lisp_sock_release(ls);
> +		return ERR_CAST(sk);
> +	}
> +	ls->sk6 = sk;
> +
> +	return ls;
> +}
> +
> +static int lisp_sock_add(struct lisp_sock *ls, struct lisp_dev *lisp)
> +{
> +	int err;
> +
> +	if (lisp->collect_md) {
> +		if (rcu_access_pointer(ls->md_dev))
> +			return -EBUSY;
> +
> +		rcu_assign_pointer(lisp->sock, ls);
> +		rcu_assign_pointer(ls->md_dev, lisp);
> +		return 0;
> +	}
> +
> +	rcu_assign_pointer(lisp->sock, ls);
> +	err = rhashtable_lookup_insert_fast(&ls->iid_ht, &lisp->node,
> +					    lisp_iid_params);
> +	if (err) {
> +		RCU_INIT_POINTER(lisp->sock, NULL);
> +		return err == -EEXIST ? -EBUSY : err;
> +	}
> +
> +	return 0;
> +}
> +
> +/* The l3mdev of the RLOCs: the link, or the one that the link is in. */
> +static int lisp_l3mdev(const struct lisp_dev *lisp)
> +{
> +	if (!lisp->link)
> +		return 0;
> +
> +	return l3mdev_master_upper_ifindex_by_index(lisp->net, lisp->link);
> +}
> +
> +static int lisp_dev_l3mdev(const struct lisp_net *ln,
> +			   const struct lisp_dev *lisp)
> +{
> +	const struct lisp_sock *ls;
> +
> +	ls = rcu_dereference_protected(lisp->sock, lockdep_is_held(&ln->lock));
> +
> +	return ls ? ls->sk4->sk_bound_dev_if : lisp_l3mdev(lisp);
> +}
> +
> +static int lisp_open(struct net_device *dev)
> +{
> +	struct lisp_dev *lisp = netdev_priv(dev);
> +	struct lisp_sock *ls, *new = NULL;
> +	struct lisp_net *ln;
> +	bool found = false;
> +	int ifindex;
> +	int err;
> +
> +	ifindex = lisp_l3mdev(lisp);
> +
> +	if (!lisp->collect_md && !poll_state_synchronize_rcu(lisp->rcu_state))
> +		synchronize_net();
> +
> +	ln = net_generic(lisp->net, lisp_net_id);
> +	mutex_lock(&ln->lock);
> +
> +	list_for_each_entry(ls, &ln->sock_list, list) {
> +		if (ls->sk4->sk_bound_dev_if == ifindex) {
> +			found = true;
> +			break;
> +		}
> +	}
> +
> +	if (!found) {
> +		new = lisp_sock_create(lisp->net, ifindex);
> +		if (IS_ERR(new)) {
> +			err = PTR_ERR(new);
> +			new = NULL;
> +			goto unlock;
> +		}
> +		ls = new;
> +	}
> +
> +	err = lisp_sock_add(ls, lisp);
> +	if (err)
> +		goto unlock;
> +
> +	if (new) {
> +		list_add(&new->list, &ln->sock_list);
> +		new = NULL;
> +	} else {
> +		ls->refcnt++;
> +	}
> +
> +unlock:
> +	mutex_unlock(&ln->lock);
> +
> +	if (new)
> +		lisp_sock_release(new);
> +
> +	return err;
> +}
> +
> +static int lisp_stop(struct net_device *dev)
> +{
> +	struct lisp_dev *lisp = netdev_priv(dev);
> +	struct lisp_sock *ls;
> +	struct lisp_net *ln;
> +
> +	ln = net_generic(lisp->net, lisp_net_id);
> +	mutex_lock(&ln->lock);
> +
> +	ls = rcu_dereference_protected(lisp->sock, lockdep_is_held(&ln->lock));
> +	RCU_INIT_POINTER(lisp->sock, NULL);
> +	if (lisp->collect_md) {
> +		RCU_INIT_POINTER(ls->md_dev, NULL);
> +	} else {
> +		rhashtable_remove_fast(&ls->iid_ht, &lisp->node,
> +				       lisp_iid_params);
> +		lisp->rcu_state = start_poll_synchronize_rcu();
> +	}
> +
> +	if (--ls->refcnt) {
> +		mutex_unlock(&ln->lock);
> +		return 0;
> +	}
> +
> +	list_del(&ls->list);
> +	mutex_unlock(&ln->lock);
> +
> +	lisp_sock_release(ls);
> +
> +	return 0;
> +}
> +
> +/* RFC 9300, section 7.2: the sender of a packet that does not fit the path to
> + * the RLOC is told what fits, whatever its DF bit. It cannot be told less
> + * than the minimum MTU of its protocol: what is not larger is then sent in
> + * an outer packet that may be fragmented.
> + */
> +static int lisp_check_pmtu(struct sk_buff *skb, const struct dst_entry *dst,
> +			   unsigned int hlen, bool *frag)
> +{
> +	int min_mtu = skb->protocol == htons(ETH_P_IPV6) ? IPV6_MIN_MTU :
> +							   IPV4_MIN_MTU;
> +	int room = dst_mtu(dst) - hlen;
> +	u32 mtu = max(room, min_mtu);
> +
> +	*frag = room < min_mtu;
> +
> +	if (skb_is_gso(skb) ? skb_gso_validate_network_len(skb, mtu) :
> +			      skb->len <= mtu)
> +		return 0;
> +
> +	if (!skb_valid_dst(skb))
> +		return -EMSGSIZE;
> +
> +	skb_dst_update_pmtu_no_confirm(skb, mtu);
> +
> +	if (skb->protocol == htons(ETH_P_IP))
> +		icmp_ndo_send(skb, ICMP_DEST_UNREACH, ICMP_FRAG_NEEDED,
> +			      htonl(mtu));
> +	else
> +		icmpv6_ndo_send(skb, ICMPV6_PKT_TOOBIG, 0, mtu);
> +
> +	return -EMSGSIZE;
> +}
> +
> +/* RFC 9300, section 5.3: the outer header gets the DSCP and the TTL of the
> + * inner header, unless the tunnel metadata sets them.
> + */
> +static u8 lisp_encap_dsfield(const struct sk_buff *skb,
> +			     const struct ip_tunnel_key *key)
> +{
> +	return key->tos ? : ip_tunnel_get_dsfield(ip_hdr(skb), skb);
> +}
> +
> +static void lisp_encap_fields(const struct sk_buff *skb,
> +			      const struct ip_tunnel_key *key, u8 dsfield,
> +			      u8 *tos, u8 *ttl)
> +{
> +	const struct iphdr *iph = ip_hdr(skb);
> +
> +	*tos = ip_tunnel_ecn_encap(dsfield, iph, skb);
> +	*ttl = key->ttl ? : ip_tunnel_get_ttl(iph, skb);
> +}
> +
> +/* The route to the RLOC is the one of the DSCP of the outer header. The one
> + * that the encapsulation caches was looked up with its own DSCP.
> + */
> +static struct dst_cache *lisp_dst_cache(const struct sk_buff *skb,
> +					const struct ip_tunnel_info *info,
> +					u8 dsfield)
> +{
> +	if (((dsfield ^ info->key.tos) & ~INET_ECN_MASK) ||
> +	    !ip_tunnel_dst_cache_usable(skb, info))
> +		return NULL;
> +
> +	return (struct dst_cache *)&info->dst_cache;
> +}
> +
> +static int lisp_build_skb(struct sk_buff *skb, const struct dst_entry *dst,
> +			  unsigned int hlen, u32 iid, bool udp_sum)
> +{
> +	struct lisphdr *lh;
> +	int err;
> +
> +	err = skb_cow_head(skb, LL_RESERVED_SPACE(dst_dev(dst)) +
> +			   dst->header_len + hlen);
> +	if (unlikely(err))
> +		return err;
> +
> +	err = udp_tunnel_handle_offloads(skb, udp_sum);
> +	if (err)
> +		return err;
> +
> +	lh = __skb_push(skb, sizeof(*lh));
> +	memset(lh, 0, sizeof(*lh));
> +	if (iid) {
> +		lh->flags = LISP_F_I;
> +		lh->iid_lsb = cpu_to_be32(iid << LISP_IID_SHIFT);
> +	}
> +	skb_set_inner_protocol(skb, skb->protocol);
> +
> +	return 0;
> +}
> +
> +static int lisp_xmit_skb(struct sk_buff *skb, struct net_device *dev,
> +			 struct sock *sk, const struct ip_tunnel_info *info,
> +			 u32 iid)
> +{
> +	bool udp_sum = test_bit(IP_TUNNEL_CSUM_BIT, info->key.tun_flags);
> +	const struct lisp_dev *lisp = netdev_priv(dev);
> +	bool xnet = !net_eq(lisp->net, dev_net(dev));
> +	const struct ip_tunnel_key *key = &info->key;
> +	u8 dsfield = lisp_encap_dsfield(skb, key);
> +	struct ip_tunnel_key local_key;
> +	struct rtable *rt;
> +	__be16 sport;
> +	__be32 saddr;
> +	u8 tos, ttl;
> +	bool frag;
> +	int err;
> +
> +	if (!key->u.ipv4.src && lisp->local) {
> +		local_key = *key;
> +		local_key.u.ipv4.src = lisp->local;
> +		key = &local_key;
> +	}
> +
> +	sport = udp_flow_src_port(lisp->net, skb, 0, 0, false);
> +	rt = udp_tunnel_dst_lookup(skb, dev, lisp->net, lisp->link, &saddr,
> +				   key, sport, htons(LISP_UDP_PORT), dsfield,
> +				   lisp_dst_cache(skb, info, dsfield));
> +	if (IS_ERR(rt))
> +		return PTR_ERR(rt);
> +
> +	err = lisp_check_pmtu(skb, &rt->dst, LISP_IPV4_HLEN, &frag);
> +	if (err)
> +		goto free_dst;
> +
> +	lisp_encap_fields(skb, key, dsfield, &tos, &ttl);
> +	skb_scrub_packet(skb, xnet);
> +
> +	err = lisp_build_skb(skb, &rt->dst, LISP_IPV4_HLEN, iid, udp_sum);
> +	if (err)
> +		goto free_dst;
> +
> +	udp_tunnel_xmit_skb(rt, sk, skb, saddr, key->u.ipv4.dst, tos, ttl,
> +			    frag ? 0 : htons(IP_DF), sport,
> +			    htons(LISP_UDP_PORT), xnet, !udp_sum, 0);
> +	return 0;
> +
> +free_dst:
> +	dst_release(&rt->dst);
> +	return err;
> +}
> +
> +static int lisp6_xmit_skb(struct sk_buff *skb, struct net_device *dev,
> +			  struct sock *sk, const struct ip_tunnel_info *info,
> +			  u32 iid)
> +{
> +	bool udp_sum = test_bit(IP_TUNNEL_CSUM_BIT, info->key.tun_flags);
> +	const struct lisp_dev *lisp = netdev_priv(dev);
> +	bool xnet = !net_eq(lisp->net, dev_net(dev));
> +	const struct ip_tunnel_key *key = &info->key;
> +	u8 dsfield = lisp_encap_dsfield(skb, key);
> +	struct ip_tunnel_key local_key;
> +	struct dst_entry *dst;
> +	struct in6_addr saddr;
> +	__be16 sport;
> +	u8 tos, ttl;
> +	bool frag;
> +	int err;
> +
> +	if (ipv6_addr_any(&key->u.ipv6.src) && !ipv6_addr_any(&lisp->local6)) {
> +		local_key = *key;
> +		local_key.u.ipv6.src = lisp->local6;
> +		key = &local_key;
> +	}
> +
> +	sport = udp_flow_src_port(lisp->net, skb, 0, 0, false);
> +	dst = udp_tunnel6_dst_lookup(skb, dev, lisp->net, sk, lisp->link,
> +				     &saddr, key, sport, htons(LISP_UDP_PORT),
> +				     dsfield,
> +				     lisp_dst_cache(skb, info, dsfield));
> +	if (IS_ERR(dst))
> +		return PTR_ERR(dst);
> +
> +	err = lisp_check_pmtu(skb, dst, LISP_IPV6_HLEN, &frag);
> +	if (err)
> +		goto free_dst;
> +
> +	lisp_encap_fields(skb, key, dsfield, &tos, &ttl);
> +	skb_scrub_packet(skb, xnet);
> +
> +	err = lisp_build_skb(skb, dst, LISP_IPV6_HLEN, iid, udp_sum);
> +	if (err)
> +		goto free_dst;
> +
> +	skb->ignore_df = frag;
> +	udp_tunnel6_xmit_skb(dst, sk, skb, dev, &saddr, &key->u.ipv6.dst, tos,
> +			     ttl, key->label, sport, htons(LISP_UDP_PORT),
> +			     !udp_sum, 0);
> +	return 0;
> +
> +free_dst:
> +	dst_release(dst);
> +	return err;
> +}
> +
> +static netdev_tx_t lisp_xmit(struct sk_buff *skb, struct net_device *dev)
> +{
> +	const struct ip_tunnel_info *info = skb_tunnel_info(skb);
> +	const struct lisp_dev *lisp = netdev_priv(dev);
> +	const struct lisp_sock *ls;
> +	u32 iid = lisp->iid;
> +	int err = -EINVAL;
> +
> +	if (skb->protocol != htons(ETH_P_IP) &&
> +	    (skb->protocol != htons(ETH_P_IPV6) || !ipv6_mod_enabled()))
> +		goto tx_error;
> +
> +	if (!pskb_inet_may_pull(skb))
> +		goto tx_error;
> +
> +	if (unlikely(!info || !(info->mode & IP_TUNNEL_INFO_TX)))
> +		goto tx_error;
> +
> +	if (lisp->collect_md) {
> +		u64 tun_id = be64_to_cpu(info->key.tun_id);
> +
> +		if (tun_id > LISP_IID_MAX)
> +			goto tx_error;
> +		iid = tun_id;
> +	}
> +
> +	rcu_read_lock();
> +	ls = rcu_dereference(lisp->sock);
> +	if (!ls)
> +		err = -ESHUTDOWN;
> +	else if (ip_tunnel_info_af(info) == AF_INET)
> +		err = lisp_xmit_skb(skb, dev, ls->sk4, info, iid);
> +	else if (IS_ENABLED(CONFIG_IPV6) && ls->sk6)
> +		err = lisp6_xmit_skb(skb, dev, ls->sk6, info, iid);
> +	else
> +		err = -EAFNOSUPPORT;
> +	rcu_read_unlock();
> +
> +	if (likely(!err))
> +		return NETDEV_TX_OK;
> +
> +tx_error:
> +	dev_kfree_skb(skb);
> +
> +	if (err == -ELOOP)
> +		DEV_STATS_INC(dev, collisions);
> +	else if (err == -ENETUNREACH)
> +		DEV_STATS_INC(dev, tx_carrier_errors);
> +
> +	DEV_STATS_INC(dev, tx_errors);
> +	return NETDEV_TX_OK;
> +}
> +
> +static int lisp_init(struct net_device *dev)
> +{
> +	struct lisp_dev *lisp = netdev_priv(dev);
> +	int err;
> +
> +	err = gro_cells_init(&lisp->gro_cells, dev);
> +	if (err)
> +		return err;
> +
> +	netdev_lockdep_set_classes(dev);
> +	return 0;
> +}
> +
> +static void lisp_uninit(struct net_device *dev)
> +{
> +	struct lisp_dev *lisp = netdev_priv(dev);
> +
> +	gro_cells_destroy(&lisp->gro_cells);
> +}
> +
> +static int lisp_get_iflink(const struct net_device *dev)
> +{
> +	const struct lisp_dev *lisp = netdev_priv(dev);
> +
> +	return lisp->link ? : READ_ONCE(dev->ifindex);
> +}
> +
> +static const struct net_device_ops lisp_netdev_ops = {
> +	.ndo_init		= lisp_init,
> +	.ndo_uninit		= lisp_uninit,
> +	.ndo_open		= lisp_open,
> +	.ndo_stop		= lisp_stop,
> +	.ndo_start_xmit		= lisp_xmit,
> +	.ndo_get_iflink		= lisp_get_iflink,
> +};
> +
> +static const struct device_type lisp_type = {
> +	.name = "lisp",
> +};
> +
> +static void lisp_setup(struct net_device *dev)
> +{
> +	dev->netdev_ops = &lisp_netdev_ops;
> +	dev->needs_free_netdev = true;
> +	SET_NETDEV_DEVTYPE(dev, &lisp_type);
> +
> +	dev->features |= NETIF_F_SG | NETIF_F_HW_CSUM | NETIF_F_FRAGLIST;
> +	dev->features |= NETIF_F_RXCSUM;
> +	dev->features |= NETIF_F_GSO_SOFTWARE;
> +	dev->hw_features |= NETIF_F_SG | NETIF_F_HW_CSUM | NETIF_F_FRAGLIST;
> +	dev->hw_features |= NETIF_F_RXCSUM;
> +	dev->hw_features |= NETIF_F_GSO_SOFTWARE;
> +
> +	dev->type = ARPHRD_NONE;
> +	dev->hard_header_len = 0;
> +	dev->addr_len = 0;
> +	dev->needed_headroom = LL_MAX_HEADER + LISP_IPV6_HLEN;
> +	dev->mtu = ETH_DATA_LEN - LISP_IPV6_HLEN;
> +	dev->min_mtu = IPV4_MIN_MTU;
> +	dev->max_mtu = IP_MAX_MTU - LISP_IPV4_HLEN;
> +	dev->flags = IFF_POINTOPOINT | IFF_NOARP;
> +	dev->priv_flags |= IFF_NO_QUEUE;
> +	dev->lltx = true;
> +	dev->pcpu_stat_type = NETDEV_PCPU_STAT_DSTATS;
> +
> +	netif_keep_dst(dev);
> +	netif_set_tso_max_size(dev, GSO_MAX_SIZE);
> +}
> +
> +static const struct netlink_range_validation lisp_iid_range = {
> +	.max = LISP_IID_MAX,
> +};
> +
> +static const struct nla_policy lisp_policy[IFLA_LISP_MAX + 1] = {
> +	[IFLA_LISP_UNSPEC]		= { .strict_start_type = IFLA_LISP_ID },
> +	[IFLA_LISP_ID]			=
> +		NLA_POLICY_FULL_RANGE(NLA_U32, &lisp_iid_range),
> +	[IFLA_LISP_COLLECT_METADATA]	= { .type = NLA_FLAG },
> +	[IFLA_LISP_LOCAL]		= { .type = NLA_BE32 },
> +	[IFLA_LISP_LOCAL6]		=
> +		NLA_POLICY_EXACT_LEN(sizeof(struct in6_addr)),
> +};
> +
> +static int lisp_validate(struct nlattr *tb[], struct nlattr *data[],
> +			 struct netlink_ext_ack *extack)
> +{
> +	if (!data)
> +		return 0;
> +
> +	if (data[IFLA_LISP_LOCAL]) {
> +		__be32 addr = nla_get_in_addr(data[IFLA_LISP_LOCAL]);
> +
> +		if (ipv4_is_zeronet(addr) || ipv4_is_loopback(addr) ||
> +		    ipv4_is_linklocal_169(addr) || ipv4_is_multicast(addr) ||
> +		    ipv4_is_lbcast(addr)) {
> +			NL_SET_ERR_MSG_ATTR(extack, data[IFLA_LISP_LOCAL],
> +					    "The local RLOC is not a global unicast address");
> +			return -EINVAL;
> +		}
> +	}
> +
> +	if (data[IFLA_LISP_LOCAL6]) {
> +		struct in6_addr addr;
> +
> +		if (!ipv6_mod_enabled()) {
> +			NL_SET_ERR_MSG_ATTR(extack, data[IFLA_LISP_LOCAL6],
> +					    "IPv6 support not enabled in the kernel");
> +			return -EPFNOSUPPORT;
> +		}
> +
> +		addr = nla_get_in6_addr(data[IFLA_LISP_LOCAL6]);
> +		if (ipv6_addr_type(&addr) != IPV6_ADDR_UNICAST) {
> +			NL_SET_ERR_MSG_ATTR(extack, data[IFLA_LISP_LOCAL6],
> +					    "The local RLOC is not a global unicast address");
> +			return -EINVAL;
> +		}
> +	}
> +
> +	return 0;
> +}
> +
> +static int lisp_newlink(struct net_device *dev,
> +			struct rtnl_newlink_params *params,
> +			struct netlink_ext_ack *extack)
> +{
> +	struct net *link_net = rtnl_newlink_link_net(params);
> +	struct lisp_net *ln = net_generic(link_net, lisp_net_id);
> +	struct lisp_dev *lisp = netdev_priv(dev);
> +	struct nlattr **data = params->data;
> +	struct nlattr **tb = params->tb;
> +	const struct lisp_dev *tmp;
> +	int ifindex;
> +	int err = 0;
> +
> +	if (!data ||
> +	    !data[IFLA_LISP_ID] == !data[IFLA_LISP_COLLECT_METADATA]) {
> +		NL_SET_ERR_MSG(extack,
> +			       "Either an instance ID or the collection of metadata is required");
> +		return -EINVAL;
> +	}
> +
> +	lisp->net = link_net;
> +	lisp->dev = dev;
> +	INIT_LIST_HEAD(&lisp->next);
> +	lisp->rcu_state = get_completed_synchronize_rcu();
> +
> +	lisp->collect_md = nla_get_flag(data[IFLA_LISP_COLLECT_METADATA]);
> +	lisp->iid = nla_get_u32_default(data[IFLA_LISP_ID], 0);
> +	lisp->local = nla_get_in_addr_default(data[IFLA_LISP_LOCAL], 0);
> +	if (data[IFLA_LISP_LOCAL6])
> +		lisp->local6 = nla_get_in6_addr(data[IFLA_LISP_LOCAL6]);
> +
> +	if (tb[IFLA_LINK]) {
> +		lisp->link = nla_get_u32(tb[IFLA_LINK]);
> +		if (!__dev_get_by_index(link_net, lisp->link)) {
> +			NL_SET_BAD_ATTR(extack, tb[IFLA_LINK]);
> +			return -ENODEV;
> +		}
> +	}
> +
> +	ifindex = lisp_l3mdev(lisp);
> +	mutex_lock(&ln->lock);
> +	list_for_each_entry(tmp, &ln->dev_list, next) {
> +		if (tmp->collect_md != lisp->collect_md ||
> +		    lisp_dev_l3mdev(ln, tmp) != ifindex)
> +			continue;
> +
> +		if (lisp->collect_md) {
> +			NL_SET_ERR_MSG(extack,
> +				       "A LISP device already collects the metadata of these RLOCs");
> +			err = -EEXIST;
> +			break;
> +		}
> +		if (tmp->iid == lisp->iid) {
> +			NL_SET_ERR_MSG(extack,
> +				       "A LISP device already has this instance ID for these RLOCs");
> +			err = -EEXIST;
> +			break;
> +		}
> +	}
> +	if (!err)
> +		list_add(&lisp->next, &ln->dev_list);
> +	mutex_unlock(&ln->lock);
> +	if (err)
> +		return err;
> +
> +	err = register_netdevice(dev);
> +	if (err) {
> +		mutex_lock(&ln->lock);
> +		list_del_init(&lisp->next);
> +		mutex_unlock(&ln->lock);
> +	}
> +
> +	return err;
> +}
> +
> +static void lisp_dellink(struct net_device *dev, struct list_head *head)
> +{
> +	struct lisp_dev *lisp = netdev_priv(dev);
> +	struct lisp_net *ln = net_generic(lisp->net, lisp_net_id);
> +
> +	mutex_lock(&ln->lock);
> +	if (!list_empty(&lisp->next)) {
> +		list_del_init(&lisp->next);
> +		unregister_netdevice_queue_net(dev_net(dev), dev, head);
> +	}
> +	mutex_unlock(&ln->lock);
> +}
> +
> +static size_t lisp_get_size(const struct net_device *dev)
> +{
> +	return nla_total_size(sizeof(u32)) +		/* IFLA_LISP_ID */
> +	       nla_total_size(0) +	/* IFLA_LISP_COLLECT_METADATA */
> +	       nla_total_size(sizeof(struct in_addr)) +	/* IFLA_LISP_LOCAL */
> +	       nla_total_size(sizeof(struct in6_addr));	/* IFLA_LISP_LOCAL6 */
> +}
> +
> +static int lisp_fill_info(struct sk_buff *skb, const struct net_device *dev)
> +{
> +	const struct lisp_dev *lisp = netdev_priv(dev);
> +
> +	if (lisp->collect_md) {
> +		if (nla_put_flag(skb, IFLA_LISP_COLLECT_METADATA))
> +			return -EMSGSIZE;
> +	} else if (nla_put_u32(skb, IFLA_LISP_ID, lisp->iid)) {
> +		return -EMSGSIZE;
> +	}
> +
> +	if (lisp->local &&
> +	    nla_put_in_addr(skb, IFLA_LISP_LOCAL, lisp->local))
> +		return -EMSGSIZE;
> +
> +	if (!ipv6_addr_any(&lisp->local6) &&
> +	    nla_put_in6_addr(skb, IFLA_LISP_LOCAL6, &lisp->local6))
> +		return -EMSGSIZE;
> +
> +	return 0;
> +}
> +
> +static struct net *lisp_get_link_net(const struct net_device *dev)
> +{
> +	const struct lisp_dev *lisp = netdev_priv(dev);
> +
> +	return lisp->net;
> +}
> +
> +static struct rtnl_link_ops lisp_link_ops __read_mostly = {
> +	.kind		= "lisp",
> +	.maxtype	= IFLA_LISP_MAX,
> +	.policy		= lisp_policy,
> +	.priv_size	= sizeof(struct lisp_dev),
> +	.setup		= lisp_setup,
> +	.validate	= lisp_validate,
> +	.newlink	= lisp_newlink,
> +	.dellink	= lisp_dellink,
> +	.get_size	= lisp_get_size,
> +	.fill_info	= lisp_fill_info,
> +	.get_link_net	= lisp_get_link_net,
> +};
> +
> +static __net_init int lisp_init_net(struct net *net)
> +{
> +	struct lisp_net *ln = net_generic(net, lisp_net_id);
> +
> +	INIT_LIST_HEAD(&ln->dev_list);
> +	INIT_LIST_HEAD(&ln->sock_list);
> +	mutex_init(&ln->lock);
> +
> +	return 0;
> +}
> +
> +static void __net_exit lisp_exit_rtnl_net(struct net *net,
> +					  struct list_head *dev_kill_list)
> +{
> +	struct lisp_net *ln = net_generic(net, lisp_net_id);
> +	struct lisp_dev *lisp, *next;
> +
> +	mutex_lock(&ln->lock);
> +	list_for_each_entry_safe(lisp, next, &ln->dev_list, next) {
> +		list_del_init(&lisp->next);
> +		unregister_netdevice_queue_net(net, lisp->dev, dev_kill_list);
> +	}
> +	mutex_unlock(&ln->lock);
> +}
> +
> +static void __net_exit lisp_exit_net(struct net *net)
> +{
> +	struct lisp_net *ln = net_generic(net, lisp_net_id);
> +
> +	WARN_ON_ONCE(!list_empty(&ln->dev_list));
> +	WARN_ON_ONCE(!list_empty(&ln->sock_list));
> +}
> +
> +static int lisp_netdevice_event(struct notifier_block *nb, unsigned long event,
> +				void *ptr)
> +{
> +	struct net_device *link = netdev_notifier_info_to_dev(ptr);
> +	struct net *net = dev_net(link);
> +	struct lisp_dev *lisp, *next;
> +	struct lisp_net *ln;
> +	LIST_HEAD(kill);
> +
> +	if (event != NETDEV_UNREGISTER)
> +		return NOTIFY_DONE;
> +
> +	ln = net_generic(net, lisp_net_id);
> +	mutex_lock(&ln->lock);
> +	list_for_each_entry_safe(lisp, next, &ln->dev_list, next) {
> +		if (lisp->link != link->ifindex)

[Severity: Medium]
Does lisp_netdevice_event() need to ignore the NETDEV_UNREGISTER that
netdev_wait_allrefs_any() sends again for a device it is still waiting
on?

When a link is unregistered, unlist_netdevice() erases its ifindex from
net->dev_by_index, and netdev_run_todo() drops the RTNL while it waits
for the last references. If one is held for more than a second,
netdev_wait_allrefs_any() retakes the RTNL, calls the NETDEV_UNREGISTER
notifiers again for the old device, which is now NETREG_UNREGISTERED,
and releases the RTNL with __rtnl_unlock().

Meanwhile the ifindex can be reused. A new device can be created with
that ifindex, and a new LISP device can take it as IFLA_LINK, since
lisp_newlink() only resolves it with __dev_get_by_index(). On the
repeated event, lisp_netdevice_event() only compares lisp->link with
link->ifindex, so it matches the new LISP device although that one is
not bound to the old link:

netdev_wait_allrefs_any()
  rtnl_lock()
  call_netdevice_notifiers(NETDEV_UNREGISTER, old_link)
    lisp_netdevice_event()
      unregister_netdevice_many(&kill)    /* a live LISP device */
        net_set_todo()
  __rtnl_unlock()
    WARN_ON(!list_empty(&net_todo_list))

Besides tearing down an unrelated device, this leaves it on
net_todo_list until some later rtnl_unlock() runs netdev_run_todo(),
which the comment in __rtnl_unlock() warns against because of the lock
ordering of callers such as cfg80211.

The LISP devices of the old link were already removed from
ln->dev_list on the first NETDEV_UNREGISTER. Would it be enough to
return early when link->reg_state is NETREG_UNREGISTERED, as
ip6_route_dev_notify() does for the same repeated event?

> +			continue;
> +
> +		list_del_init(&lisp->next);
> +		unregister_netdevice_queue_net(net, lisp->dev, &kill);
> +	}
> +	mutex_unlock(&ln->lock);
> +
> +	unregister_netdevice_many(&kill);
> +
> +	return NOTIFY_DONE;
> +}
> +
> +static struct notifier_block lisp_notifier_block __read_mostly = {
> +	.notifier_call = lisp_netdevice_event,
> +};
> +
> +static struct pernet_operations lisp_net_ops = {
> +	.init		= lisp_init_net,
> +	.exit_rtnl	= lisp_exit_rtnl_net,
> +	.exit		= lisp_exit_net,
> +	.id		= &lisp_net_id,
> +	.size		= sizeof(struct lisp_net),
> +};
> +
> +static int __init lisp_init_module(void)
> +{
> +	int err;
> +
> +	err = register_pernet_subsys(&lisp_net_ops);
> +	if (err)
> +		return err;
> +
> +	err = register_netdevice_notifier(&lisp_notifier_block);
> +	if (err)
> +		goto unregister_pernet;
> +
> +	err = rtnl_link_register(&lisp_link_ops);
> +	if (err)
> +		goto unregister_notifier;
> +
> +	return 0;
> +
> +unregister_notifier:
> +	unregister_netdevice_notifier(&lisp_notifier_block);
> +unregister_pernet:
> +	unregister_pernet_subsys(&lisp_net_ops);
> +	return err;
> +}
> +late_initcall(lisp_init_module);
> +
> +static void __exit lisp_cleanup_module(void)
> +{
> +	rtnl_link_unregister(&lisp_link_ops);
> +	unregister_netdevice_notifier(&lisp_notifier_block);
> +	unregister_pernet_subsys(&lisp_net_ops);
> +}
> +module_exit(lisp_cleanup_module);
> +
> +MODULE_ALIAS_RTNL_LINK("lisp");
> +MODULE_LICENSE("GPL");
> +MODULE_AUTHOR("Vincent Jardin <vjardin@free.fr>");
> +MODULE_DESCRIPTION("Data plane of the Locator/ID Separation Protocol (LISP)");

[Severity: Critical]
Can a chain of LISP devices linked through IFLA_LINK make the
unregister path recurse without bound?

lisp_newlink() accepts any device of link_net as IFLA_LINK, including
another LISP device. The driver never calls netdev_upper_dev_link() on
the link, so MAX_NEST_DEV does not apply, and nothing else limits the
depth. lisp_l3mdev() is 0 for all of them, so the devices of a chain
only need distinct instance IDs:

  ip link add lisp1 type lisp id 1
  ip link add link lisp1 name lisp2 type lisp id 2
  ip link add link lisp2 name lisp3 type lisp id 3
  ...

Deleting lisp1 then nests one unregister inside the other, once for
every device of the chain:

unregister_netdevice_many_notify(lisp1)
  call_netdevice_notifiers(NETDEV_UNREGISTER, lisp1)
    lisp_netdevice_event()
      unregister_netdevice_many(&kill)          /* lisp2 */
        unregister_netdevice_many_notify(lisp2)
          call_netdevice_notifiers(NETDEV_UNREGISTER, lisp2)
            lisp_netdevice_event()
              unregister_netdevice_many(&kill)  /* lisp3 */
                ...

Each level adds the frames of these functions and of the notifier
chain, so with a long enough chain this overflows the kernel stack.
Moving lisp1 to another netns sends the same NETDEV_UNREGISTER and
starts the same recursion.

RTM_NEWLINK and RTM_DELLINK only check CAP_NET_ADMIN against the netns,
so an unprivileged user in its own user and net namespace could crash
the host this way.

Does IFLA_LINK need to accept a LISP device at all? Could
lisp_newlink() reject one, or should the driver link to its lower
device with netdev_upper_dev_link() so the usual nesting limit applies?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211-for-upstream-lisp-v1-v4-0-41c75021efae%40free.fr
