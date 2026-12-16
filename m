Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797411640;
	b=pjXsnOqRx0qrSwKUD8NxiD/DLOBSVpreEsSpshSoX0+oYX7W5rbEHKKXhyLABtcJkTP9
	 Asf1rsNYfkBenOCwqru3LOsE3y6jhsT3tVGC5IgWdNCnAQQNhNaSCyNWqw2twNfzi1hWW
	 pnJS7+pO8oi1P9EzRWuv4o+m12IeA7lQ8dUM8OpbHLv8bt/Hg3k9ZwimqD2y45UNfmV2B
	 MMd9BsRNTTU4HMcAvDUIEhbeyJOYy1YIFIYgQCS3+LEgt7J68LSgO1di1pnn+BrVOs7U5
	 SGytTFENnk7r8HTuuL6ZJzmUxml4V8vSAupRy5UtT6VsNlAMkCmnxEBAIpT/DPHMqmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411640;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=KjPVJdhZR+XtCbQXOMnDLiKVqxfPLvWTYzY+FKmNrbA=;
	b=WLWmEw423+GFbw4MnGZtxDVBSLRCGHo51lbZCqv6ycEAcHy/rBHxlNuZv2naY1s79rZJ
	 fhBRywTNqP5W49V6fLY+6ww0GH7TFXrJn2zcsVmwKdlKpcAJh8lKu9zLnpp1LjUtGWfiU
	 PQWOz5J5JPg8njFCiw5x+zrRz0OZXLMpAFHT0A0J7DeQHihVUwQAuqXDi/G6Y3Ex0SjBe
	 Z2SLx2DmkpLM9W24luHG3xLluvTlJAt93hfMvHYXny1Ar7KYycSY/zK4+5SZ+Zrrj0utT
	 y6H6JpsfZZYEMqv9lWdDZ5xUBuot0L1/uNLNhznzJfs0RAOAKwNBS2Sq+2mi5ln6O8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cHhpzru2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D1E4606A31F;
	Wed, 16 Dec 2026 09:00:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cHhpzru2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797411639;
	b=KFNiSujKcyaon8dNtdyOdxpYrT+8GdHObckVZFPBn/PS7SjmDA7oKtFeMfUISyKtmDEh
	 NXYeddiEHVOVjMown7PLKX4CImrBOAhVWXVGCAeSqMyN1TIX35azwGXuOwWEdOyGRQcA0
	 poWLfrwkESSF+ckv7W+pLRm4lqHcQXDPESfhob6DsaEJBCoD5YVpvF/ZJUSXGC03q//FO
	 oY4G+Try3mipOyLu4iRMZ7V+wW7DhdK0mD+XI9D3Y4FaIAh1qnKCwe+ldwzDcIWraPqTu
	 t/BdkGbZBPqefpH6NT0P+l4S7AtrK6SSJL52GXh4AJvr+SoouABZBjElNTKAwFgslkQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797411639;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=KjPVJdhZR+XtCbQXOMnDLiKVqxfPLvWTYzY+FKmNrbA=;
	b=pPJ9GjL4mxT2UtBXsBDop+yhFeCYL76QbhwK1lU1E6N1TXFkSbKUOOMWlwBaBx1v/Nj7
	 xDnCvqWgXlmn6PnSAQg1RXitXloRqYuJLg7vQj06Cz+mXhaEJEPuV9U6ISgsI46Q1y5MP
	 nwFbRaUzix7ITh+u9zL4wAVgKvNZVCOrFUk4u4KmC85k9nM4e0hdHEfiye33+ndoL55xh
	 GU//dVUy0mVyS+KXS1caL4XwSchM7wk6ooeczkeJKqb49ZIun3i+Qx5wkBGy/fRHxynFD
	 T99ZPhWExZNm/TOTs0eofivuVTp5styt4WSC6ZUhQvz327AePEnahbs/4pF/bAKDO5g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B972F1F01562;
	Wed, 16 Dec 2026 09:00:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797411639;
	bh=KjPVJdhZR+XtCbQXOMnDLiKVqxfPLvWTYzY+FKmNrbA=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=cHhpzru2XVxzjeIOJp4BrLWfcE0RquxJ5kSCz9ZtzsxbwcGWw+M2HMrqIpLwt//3o
	 Jv0JrLzrP3X1+bAcdKqus62691tFxaeF2dUcsm377wgWBSs2/i6WdWRWlykGS9HgiH
	 m6Lp+EhU1t/uS+5L3sPxsLUMwvVWpxiujMmdb5+9RRV6TmG8SiOLs/1fQx+eyN8DE/
	 x8T39jCo0OgyxQbAnWFqmj3uA1d1VpKt8Gk2XnlfuOWly55rZiirh0sPziXxNHV6Dq
	 r4Zs3u+Vi7DOT2/qUpP1Xu4q1hjBmROH+h61Qgxu4D2VThbLanzCVVitiv27wAShrK
	 7/zb53VAvi9kQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1F19A545B9;
	Wed, 16 Dec 2026 09:00:38 +0000 (UTC)
From: Vincent Jardin via B4 Relay <devnull+vjardin.free.fr@kernel.org>
Subject: [PATCH net-next v6 0/5] lisp: add a LISP (RFC 9300) tunnel device
Date: Wed, 16 Dec 2026 10:00:30 +0100
Message-Id: <20261216-for-upstream-lisp-v1-v6-0-93df2392ef17@free.fr>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAC5TImsC/33NwWrDMAwG4FcpPs/Fsh3H7qnvMXZwbHk1bEmw0
 9BR8u4TuTQ5pCAE4pc+PVnFkrGyy+nJCs655qGnwXycWLj5/ht5jjQzKaQBkIanofD7WKeC/pf
 /5DryGXinWx+Ms5G2GJ2OBVN+rOwn63HiPT4m9kXJLddpKH/rvxnW/D1NJXirrPS6Cym67poK4
 jmVlZvllrAHhCTCWLRGu6Awyj2hXgS1A0IR0YAw6KMDleKe0BsC4IDQRGgIbSMkYPK4J5otoQ6
 IhggnoAPbeohgX8SyLP8r0on9zAEAAA==
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Vincent Jardin <vjardin@free.fr>, Donald Hunter <donald.hunter@gmail.com>, 
 Nicolas Dichtel <nicolas.dichtel@6wind.com>, 
 Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 =?utf-8?q?Asbj=C3=B8rn_Sloth_T=C3=B8nnesen?= <ast@fiberby.net>, 
 Danielle Ratson <danieller@nvidia.com>, 
 Willem de Bruijn <willemb@google.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797411636; l=9776;
 i=vjardin@free.fr; s=20260525; h=from:subject:message-id;
 bh=rHw1NsG5Vv70Bc1AlrBZLBG0CDDVqJ6QjwwPnrDRL+8=;
 b=uMKuEt593mN+Lx4dOrmUeEJZ61zZawRw+2xZqB93O+DpD+qojIbE5ynh6AXBQ5bywIEZGJYhv
 S0fqoKebe3MCflLB3ckOrdomzwFHIFvfx8OWsBLoi8CiLWVl3lGeIp9
X-Developer-Key: i=vjardin@free.fr; a=ed25519;
 pk=hppgLeFpGpKOi7LNwGEZ4jOYofJCoGd4Jf1ltAabiLw=
X-Endpoint-Received: by B4 Relay for vjardin@free.fr/20260525 with
 auth_id=871
X-Original-From: Vincent Jardin <vjardin@free.fr>
Reply-To: vjardin@free.fr

LISP (Locator/ID Separation Protocol, RFC 9300) carries the packets sent
to an endpoint identifier (EID) over UDP, to a routing locator (RLOC) of
the site of that EID. An EID prefix and its RLOCs are a mapping, which
the LISP control plane (RFC 9301) provides.

This series adds the data plane of a LISP router (xTR): a tunnel device,
link kind "lisp", for IPv4 and IPv6 EIDs over IPv4 and IPv6 RLOCs.

A mapping is a route. The device takes the RLOC of a packet from its
tunnel metadata, which the lwtunnel encapsulation of the route
or of its nexthop provides. A remote site is a nexthop, shared by its
EID prefixes:

  ip link add link wan name lisp101 type lisp id 101 local 192.0.2.1
  ip link set lisp101 master site up
  ip -6 nexthop add id 1 encap ip dst 198.51.100.1 dev lisp101
  ip route add 10.2.0.0/24 vrf site nhid 1
  ip -6 route add 2001:db8:2::/48 vrf site nhid 1

Design:

- The kernel has no map-cache and it does not resolve anything: no
  upcall, no state that the packets of a host create. Its tables are the
  routes and the nexthops, which a control plane in user space writes,
  as it does for any other routing protocol. A packet without RLOC ends
  up dropped.

- A remote site is a nexthop object, not a device: it has been designed
  to scale.

- The common UDP tunnel code is used: its sockets, GRO cells, GSO, the
  dst cache of the encapsulation, and a zero UDP checksum unless the
  encapsulation asks for one.

Note: a LISP driver was posted to netdev back to 2014 and was not
merged. It had a device per remote RLOC and IPv4 RLOCs only, and a
map-cache that traffic fills was not accepted.
lwtunnels is an alternative.

This design shall allow routing daemons like FRRouting to support LISP.

Patches:
- patch 1 adds the driver, drivers/net/lisp.c, and its link attributes
- patch 2 describes them in the rt-link netlink spec
- patch 3 adds Documentation/networking/lisp.rst
- patch 4 adds a selftest, lisp.sh
- patch 5 adds a scale selftest, lisp_scale.sh

The series only adds: no existing code path is changed.

The lisp support of iproute2 is a separate series, for
iproute2-next. The tests are skipped without it:

  https://lore.kernel.org/all/20261208-iproute2-lisp-v2-0-2351d992fa39@free.fr/

---
Changes in v6:
- 1/5: lisp_open() no longer uses the iterator of its loop on the
  sockets after that loop (Matthieu B, coccicheck)
- 1/5: lisp_open() waits for the grace period since lisp_stop() even
  when the l3mdev of the device did not change (Sashiko)
- 1/5: only the LISP device of a route uses the dst cache of its
  encapsulation, and not with the metadata of tc or BPF: the lookup that
  fills it depends on the link, the local RLOC and the netns of the
  device (Sashiko on v4)
- 3/5: the sender of a packet too big for the path is told the size to
  send, not the size that fits (Sashiko)
- 3/5: every packet too big for the path is counted as a transmit error,
  whether its sender is told the size or not (Sashiko on v4)
- 3/5: after its link moves to another VRF, the device sends in the new
  one at once, and the down and up that reception needs removes its
  nexthops and routes (Sashiko on v4)
- 4/5: test of the packets that tc redirects to another LISP device
- 4/5: the test of a stack of devices checks that a device was stacked
  on another one, and waits for the whole stack to go (Sashiko)
- 4/5: no VRF, IPv6 or tc piece of the test in the kernel is a skip, as
  in 5/5
- 5/5: no VRF, IPv6, clsact, flower or gact in the kernel is a skip
  (Sashiko)
- Sashiko's review of v4, on the list:
  https://lore.kernel.org/r/179729933807.3136.1532167951769598731@kernel.org
- Sashiko's review of v5:
  https://sashiko.dev/#/patchset/20261213-for-upstream-lisp-v1-v5-0-901b187a1d18%40free.fr
- Link to v5: https://lore.kernel.org/r/20261213-for-upstream-lisp-v1-v5-0-901b187a1d18@free.fr

Changes in v5, mainly Sashiko's comments, some my own tests:
- 1/5: 1 table of instance IDs per netns: the table of a socket was
  freed while the receive path could still read it (Sashiko)
- 1/5: LISP device is stacked on its link, unless that one is a VRF,
  so that the kernel bounds the nesting (Sashiko)
- 1/5: the NETDEV_UNREGISTER sent again for an unregistered link is
  ignored (Sashiko)
- 1/5: the sockets take the UDP GSO packets, not the fraglists, whose
  next packets missed the outer DSCP, ECN and TTL (Sashiko)
- 1/5: the IPv4 floor of the path MTU is net.ipv4.route.min_pmtu:
  up to it, a packet goes in an outer packet that may be fragmented
- 2/5: lisp entries are before the ovpn ones, a series that appends
  its own does not conflict
- 4/5: test the stacking and the min_pmtu path
- 4/5: TCP test files are in their own directory, nstat and tc are
  required, no namespaces is a skip (Sashiko)
- 5/5: churn_test() checks its batches and ends its loops, down_test()
  waits for a packet, tc is required, no namespaces is a skip (Sashiko)
- Sashiko's review of v4:
  https://sashiko.dev/#/patchset/20261211-for-upstream-lisp-v1-v4-0-41c75021efae%40free.fr
- Link to v4: https://lore.kernel.org/r/20261211-for-upstream-lisp-v1-v4-0-41c75021efae@free.fr

Changes in v4:
- 1/5: a packet with the metadata of tc or of BPF gets no ICMP error:
  icmp_ndo_send() needs a route (Willem de Bruijn)
- 1/5: skb_copy_bits() reads the version of the inner header, a LISP
  header without payload is counted (Paolo Abeni)
- 1/5: lisp_newlink() checks the other devices and links the new one
  with one lock, before register_netdevice(): after it, udev would see
  a device that is then refused (Paolo Abeni)
- 1/5: rhashtable of the instance IDs of a socket (Paolo Abeni)
- 1/5: a local IPv4 RLOC cannot be a loopback nor a link-local address,
  as an IPv6 one (Sashiko)
- 1/5: for the instance IDs that are taken, the VRF of a device that is
  up is the one that it was set up with (Sashiko)
- 2/5, 3/5: document these rules
- 4/5: test them; a device that is created by mistake does not fail the
  next checks (Sashiko)
- 5/5: setup() installs the sites, a test runs without the others
  (Sashiko)
- 5/5: run time on the CI of netdev (Paolo Abeni)
- rebase on net-next, link to the v2 of the iproute2 series
- Sashiko's review of v3:
  https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261202-for-upstream-lisp-v1-v3-0-5106ead913fd%40free.fr
- Link to v3: https://lore.kernel.org/r/20261202-for-upstream-lisp-v1-v3-0-5106ead913fd@free.fr

Some of the following are based on
  https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261128-for-upstream-lisp-v1-v2-0-68e8649c3ed2%40free.fr
reviews.

Changes in v3:
- 1/5: a local IPv6 RLOC is refused when IPv6 is not enabled
- 2/5: checks of id and of local6, either id or collect-metadata
- 3/5: the VRF of the RLOCs is read when the device is set up
- 3/5: udp_l3mdev_accept with the RLOCs in the main table
- 3/5: the remote RLOC of the examples is not the local one, only the
  IPv4 routes are compared with each other
- 3/5: rp_filter of a device without IPv4 address: 2 is the same check,
  "all" is left as it is (Sashiko)
- 3/5: the checks of the sources do not see the instance ID of a device
  that collects metadata (Sashiko)
- 3/5: the device that collects metadata sends with the id of the
  encapsulation, the RLOC of a packet is not authenticated (Sashiko)
- 4/5: the change of a local RLOC is refused by the kernel, not by ip
- 4/5: flush the path MTU of x1 in the VRF of its RLOCs (Sashiko)
- 5/5: withdraw_test() checks IPv4 and IPv6 apart (Sashiko)
- Cc Willem de Bruijn
- Link to v2: https://lore.kernel.org/r/20261128-for-upstream-lisp-v1-v2-0-68e8649c3ed2@free.fr

Changes in v2, based on CI's checks:
- 1/5: fix to 80 columns
- 4/5, 5/5: fix shellcheck report
- 4/5, 5/5: wrap the lines to 80 columns
- Cc recent contributors of rt-link.yaml

Changes in v2, based on Sashiko's review:
- 1/5: link an instance device again only after an RCU grace period
  since it left its chain (lisp_stop(), lisp_open())
- 1/5: fix build without CONFIG_IPV6
- 3/5: device with an instance ID that is down leaves its packets to
  the device that collects metadata
- 3/5: rp_filter is the larger of the value of "all" and of the device,
  ip6tables rpfilter or the nftables fib expression for IPv6
- 4/5: flush the path MTU of the host on each pass of mtu_test()
- 5/5: churn_test() improvements
- Link to v1: https://lore.kernel.org/r/20261126-for-upstream-lisp-v1-v1-0-7382a4bcfd9b@free.fr

---
Vincent Jardin (5):
      lisp: add LISP (Locator/ID Separation Protocol)
      netlink: specs: rt-link: add the lisp link type
      docs: net: document the LISP devices
      selftests: net: add a test of the LISP devices
      selftests: net: add a scale test for LISP

 Documentation/netlink/specs/rt-link.yaml  |   43 +
 Documentation/networking/index.rst        |    1 +
 Documentation/networking/lisp.rst         |  191 ++++
 MAINTAINERS                               |    8 +
 drivers/net/Kconfig                       |   20 +
 drivers/net/Makefile                      |    1 +
 drivers/net/lisp.c                        | 1141 ++++++++++++++++++++++++
 include/uapi/linux/if_link.h              |   12 +
 tools/testing/selftests/net/Makefile      |    2 +
 tools/testing/selftests/net/config        |    4 +
 tools/testing/selftests/net/lisp.sh       | 1341 +++++++++++++++++++++++++++++
 tools/testing/selftests/net/lisp_scale.sh |  586 +++++++++++++
 12 files changed, 3350 insertions(+)
---
base-commit: 5d3c93171e62a9892679b0c19d591533521a24bc
change-id: 20261126-for-upstream-lisp-v1-b47ac698d026

Best regards,
-- 
Vincent Jardin <vjardin@free.fr>


