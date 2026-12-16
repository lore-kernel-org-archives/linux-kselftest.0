Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797411641;
	b=WhswIY461T1eznx7ke6UZBn12aM24r8RkHVIiu0WJLGli1DVDR6sPNnQ77e6ZLBWNhZK
	 v7OmaYlUHTlkHY4mPSzfXaM6lho20DBjYLZV30TnwhxzP7bqBzZX0Wgbn29uA7HPfYn5n
	 uKYkBpQop9rOKjl0D/e5eCDMphVHLfMqKryOs9ChVwjg3PTmrL42X2gQFzjiL4W6LvYbY
	 BD/wbDtHFjOU26yqyAv6I359MpavTwINq69Prhnv+kby5rOXTjxyg2EYk5StuDjhrUcmz
	 KK1Iv195jm9ljMDCixtmyBp2JuZILQ5Vqkkt8lA0434ncNHMZKhGoxfU9OQKD3l2Z3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411641;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=c+VXCwhWCCb9AUWaCgUtK37egp4XRxTyQwTL4o4d3ao=;
	b=h/n18P0XobUv2kiwX/xYj3vfzsMC6KClj1y3GMO3yQQNdfcUuVmI9uccSTU01f0zJuaB
	 tRYluvM1+fRFhUwA/RhiY/kNmBr1DukKVE9muYwOsoIY/TuEPW9Q0iLmSm5uf0S4CK+8B
	 9eH4zTIroghwpdNmvJjQIgM4bklFXXRdzgQrWCHNx/JOTpa/WBZ3qsgM3yCbUU6rCDuEH
	 u0c19YfW4L5+wztCQbcvXnKSYeufzFf6jLyCqEukjITITkzmWKmux73asbglpTd5Z+keL
	 Dp3t34L6D4rmWPo2FqnTn8OQwB1ld79RWIzv+NfNpUE9Qd5hOZ9wYVUvGEO1dFZV6ZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="UV1YV/E6";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADDF0606A683;
	Wed, 16 Dec 2026 09:00:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UV1YV/E6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797411641;
	b=uunSRxaef270jjpz2OSS0PuHgEEnmMg4qscJiTpcFDxunDTP7Vq2kgPIS4GJhKMNsmfX
	 wvyx51Z+ykuIOvYgLOxrY0Z7WiZGtPsSfcUHS7Fr9PRGnEgtYipMYnGGVaH0RiqoUIjdk
	 2IhAre9B6zPfBSu4YELk7I/fOM+a9imI/4GL6Ncy7S4yG9sIngUtbW48yIEpREwU0TTBT
	 QP5lFAWvLhcpI9rEMydIzuR3TnvKsIlKZkaaBHiD0GHwGJeKXws76FW54m9A8USUyfqBK
	 hp8kq7XbHojpPE7kPSTXOhBlZcw/VECcV0zenImFc+s6uIYaqFk+pv/avmlUAVfAEDg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797411641;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=c+VXCwhWCCb9AUWaCgUtK37egp4XRxTyQwTL4o4d3ao=;
	b=dA0oQ8iSxI1Rvvbg5D9CI5NktgJUiLfTEFd+TerkXIRra7Bj9eKx7pPJHmsxw9c3dcK8
	 mJGwWHUNPqLpiJv37e2IZQPMQfrNG0SczVPDscP2olNPtt6l6NWTwN4JN0ddbA6a+yul/
	 +Xecc9rire6D885ascmWFTkdyqgpzYRMZA8pfcpEO5ojejFLbdqsC7p42Ave0wdUzTzs/
	 MbX+8V4TEuDRgzb6muuhCT0Ggp4TyGIlxX7PHGP6VTThHNIqLU3qd30/rph3GgiaelJGZ
	 T2ASTzsCV/MwxWfTTlujFrgIfAqaBdg++2cJwUuTIu4Vhu4votiH0M6HOUrhxzO1F8Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C0F601F00936;
	Wed, 16 Dec 2026 09:00:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797411641;
	bh=c+VXCwhWCCb9AUWaCgUtK37egp4XRxTyQwTL4o4d3ao=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UV1YV/E6Y05Vw6wrXeRb44PoRJPnurGxLLCGEBFYopTDXjXJ7CC4v9GzJ1YxVENHk
	 u+93aqaPHQOV+X345aD2DDcKXtrFIKHO1maVXQprmxyjnzZ40MEIOl3LCQ2xSXrCTy
	 nTbrP0V6bcz4gSmzuW05LtB8Oj4K09pN/Rmp4GW9my77BcD21Q+giulhblvgur9NzZ
	 gcTI1/ld5Nin9mKtBIZr0b/UO6mIr7z+u1wzddYhFNAItWro8VvmXwnbj7f+PuJ58t
	 EwVCmkQ5uoxss5OrltRoegZ0krXLVMj0jl+JQ7wcaa0zB5AgMfVmg5TfXX2txf+KAs
	 6jIDPH82khLdg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 52CF3545C1;
	Wed, 16 Dec 2026 09:00:39 +0000 (UTC)
From: Vincent Jardin via B4 Relay <devnull+vjardin.free.fr@kernel.org>
Date: Wed, 16 Dec 2026 10:00:33 +0100
Subject: [PATCH net-next v6 3/5] docs: net: document the LISP devices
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
Message-Id: <20261216-for-upstream-lisp-v1-v6-3-93df2392ef17@free.fr>
References: <20261216-for-upstream-lisp-v1-v6-0-93df2392ef17@free.fr>
In-Reply-To: <20261216-for-upstream-lisp-v1-v6-0-93df2392ef17@free.fr>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797411636; l=11242;
 i=vjardin@free.fr; s=20260525; h=from:subject:message-id;
 bh=7bNRTvi6deHJq7EaUYZfUw91N9UG/DyXm4ofKiDbJ1U=;
 b=AG95MRnR9lo3Bzts2rxC2t/XaeG0LsQryZ94F0kkbqVJTbw6n87UiUyNDFDNousthPApeZ+j1
 efsLaV5Mi+KCNht2B08Cy3fg5vlZ3HeccLmE4rwbGlNZzd7detcD3nQ
X-Developer-Key: i=vjardin@free.fr; a=ed25519;
 pk=hppgLeFpGpKOi7LNwGEZ4jOYofJCoGd4Jf1ltAabiLw=
X-Endpoint-Received: by B4 Relay for vjardin@free.fr/20260525 with
 auth_id=871
X-Original-From: Vincent Jardin <vjardin@free.fr>
Reply-To: vjardin@free.fr
Content-Transfer-Encoding: 7bit

From: Vincent Jardin <vjardin@free.fr>

Describe the LISP devices, how the routes and the nexthops
give the RLOCs and what checks the sources of the packets that a
device decapsulates.

Signed-off-by: Vincent Jardin <vjardin@free.fr>
---
 Documentation/networking/index.rst |   1 +
 Documentation/networking/lisp.rst  | 191 +++++++++++++++++++++++++++++++++++++
 MAINTAINERS                        |   1 +
 drivers/net/Kconfig                |   3 +-
 4 files changed, 195 insertions(+), 1 deletion(-)

diff --git a/Documentation/networking/index.rst b/Documentation/networking/index.rst
index 44a422ad3b05..f2bc062f80d8 100644
--- a/Documentation/networking/index.rst
+++ b/Documentation/networking/index.rst
@@ -69,6 +69,7 @@ Contents:
    kcm
    l2tp
    lapb-module
+   lisp
    mac80211-injection
    mctp
    mpls-sysctl
diff --git a/Documentation/networking/lisp.rst b/Documentation/networking/lisp.rst
new file mode 100644
index 000000000000..080adf4d013f
--- /dev/null
+++ b/Documentation/networking/lisp.rst
@@ -0,0 +1,191 @@
+.. SPDX-License-Identifier: GPL-2.0
+.. Copyright (c) 2026 Vincent Jardin <vjardin@free.fr>, Free Mobile
+
+=============================================
+Locator/ID Separation Protocol (LISP) devices
+=============================================
+
+LISP separates the addresses of the hosts, the endpoint identifiers (EIDs),
+from the addresses of the routers that the hosts are reachable through, the
+routing locators (RLOCs). A LISP router, an xTR, carries the packets that are
+sent to a remote EID over UDP to an RLOC of the site of that EID (:rfc:`9300`).
+
+A LISP device is the data plane of an xTR. It encapsulates IPv4 and IPv6
+packets in a LISP header, UDP port 4341, and an IPv4 or IPv6 header, and it
+decapsulates what it receives. The family of the RLOCs is independent from the
+family of the EIDs.
+
+The kernel has no LISP control plane and no map-cache: the association of an
+EID prefix with its RLOCs, a mapping, is a route. Its nexthop gives the RLOC as
+a lightweight tunnel encapsulation, ``encap ip`` for an IPv4 RLOC and ``encap
+ip6`` for an IPv6 one, and has the LISP device as output device. The routes are
+configured, or installed by a LISP control plane in user space (:rfc:`9301`)
+as any routing daemon does. A packet whose destination has no route with an
+RLOC is not resolved by the kernel.
+
+Devices
+=======
+
+There are two kinds of LISP devices.
+
+A device (1) with an instance ID sends and receives the packets of that instance::
+
+  ip link add site type vrf table 10
+  ip link set site up
+  ip link add lisp101 type lisp id 101
+  ip link set lisp101 master site up
+
+It is meant to be in the VRF of the EIDs of the instance: what it receives is
+routed in that VRF, and the routes of that VRF send to it. A site has one
+device per instance, whatever the number of remote sites.
+
+A device (2) that collects metadata receives the packets of all the instance
+IDs that have no device of their own::
+
+  ip link add lisp0 type lisp external
+  ip link set lisp0 up
+
+The instance ID then comes with the RLOC, as the ``id`` of the encapsulation
+of the nexthop. The packets that the device receives have it in their tunnel
+metadata, where a routing rule (``ip rule add tun_id``), a traffic control
+filter or a BPF program finds it.
+
+The device sends with the ``id`` of the encapsulation, from 0 to 16777215,
+even when another device has that instance ID: what comes back is then
+received by that other device. A packet with a larger ``id`` is dropped and
+counted as a transmit error.
+
+A device with an instance ID takes the packets of its instance only while it
+is up: while it is down, they go to the device that collects metadata, if
+there is one.
+
+Both kinds take the RLOC from the tunnel metadata of the packet. A packet
+without metadata, sent by a route that has no encapsulation, is dropped and
+counted as a transmit error.
+
+A packet that does not fit the path to the RLOC is dropped and counted as a
+transmit error. Its sender is told the size to send (:rfc:`9300`, section
+7.2), unless the metadata come from a traffic control action or from a BPF
+program, which give the packet no route that an error can take.
+
+``id IID``
+  The instance ID, from 0 to 16777215. The header of the packets of the
+  instance 0 has no instance ID, and a packet without instance ID is received
+  by the instance 0.
+
+``external``
+  The device collects metadata.
+
+``local ADDR``
+  The source address of the packets that are sent to an RLOC of the same
+  family, a local RLOC. It can be given once per family, and it is a unicast
+  address of global scope: a loopback or a link-local address is refused. A
+  source address in the encapsulation of the nexthop is used instead. Without
+  either, the route to the RLOC gives the source address.
+
+``link DEVICE``
+  A generic option of ``ip link add``, before ``type lisp``. The packets are
+  sent to the RLOCs through ``DEVICE``: by the routes of a VRF when it is a
+  VRF device, by its own routes otherwise. The LISP device receives what
+  comes from the VRF that ``DEVICE`` is, or is in. Without link, or with a
+  link that is in no VRF, the RLOCs are in the main table. The LISP device
+  sends through the VRF that ``DEVICE`` is in now, but receives from the one
+  it was in when the LISP device went up: after ``DEVICE`` moves to another
+  VRF, set the LISP device down and up, then install its nexthops and routes
+  again, which the down removed. The LISP device is removed with ``DEVICE``::
+
+    ip link add link wan name lisp101 type lisp id 101 local 192.0.2.1
+
+The devices that have the same VRF of RLOCs share their UDP sockets, one per
+address family. The sockets are in the network namespace of ``DEVICE``: the
+one that the LISP device is created from, unless ``link-netns`` names another
+one, which the LISP device is then removed with. Per VRF of RLOCs, one device
+has a given instance ID and one device collects metadata: the VRF that a
+device was set up with while it is up, the one of ``DEVICE`` otherwise. The
+sockets of a VRF and those of the main table cannot coexist: the RLOCs of a
+network namespace are either in VRFs or in the main table.
+
+Mappings
+========
+
+The RLOC of an EID prefix is a nexthop, shared by the prefixes of the same
+site, or a group of nexthops for the RLOCs that share the traffic::
+
+  ip -6 nexthop add id 1 encap ip dst 198.51.100.1 dev lisp101
+  ip -6 nexthop add id 2 encap ip6 dst 2001:db8::1 dev lisp101
+  ip nexthop add id 3 group 1,3/2,1
+
+  ip route add 10.1.0.0/16 vrf site nhid 1
+  ip -6 route add 2001:db8:1::/48 vrf site nhid 3
+
+An IPv6 nexthop is used by IPv4 and IPv6 routes. With the device that
+collects metadata, the nexthop gives the instance ID too::
+
+  ip -6 nexthop add id 4 encap ip id 102 dst 198.51.100.1 dev lisp0
+
+A route can carry the encapsulation itself, without nexthop object. This does
+not scale with the number of RLOCs: the IPv4 routes that only differ by their
+encapsulation are compared with each other when one is added.
+
+A group counts the packets that it forwards to each of its nexthops
+(``ip -s nexthop``).
+
+A nexthop is removed with its routes when the device goes down.
+
+Checking the IP sources
+=======================
+
+The device decapsulates what comes for its instance ID, from any RLOC: it
+does not check the source of a packet. What the kernel has for any device
+applies to it.
+
+The reverse path filter of IPv4 checks the source EID. With ``rp_filter`` set
+to 1 for a device with an instance ID, a packet is dropped unless the route to
+its source sends to that device, that is, unless its source has a mapping in
+that instance. The packets that it drops are counted as
+``IPReversePathFilter``::
+
+  sysctl -w net.ipv4.conf.lisp101.rp_filter=1
+
+The kernel uses the larger of the value of the device and of ``all``. The
+value 2, the loose check that some distributions set for ``all``, differs only
+for a device that has an IPv4 address: without one, as in these examples, it
+is the same check.
+
+IPv6 has no ``rp_filter``: the ``rpfilter`` match of ip6tables, or the ``fib``
+expression of nftables, makes the same check::
+
+  ip6tables -t raw -A PREROUTING -i lisp101 -m rpfilter --invert -j DROP
+
+These checks do not look at the RLOC that a packet comes from. With mappings
+that user space installs when packets need them, they drop what a site sends
+until the mapping of that site is there.
+
+They do not look at the instance ID either: their lookup has no tunnel
+metadata, which a routing rule with ``tun_id`` needs. With a device that
+collects metadata, the source is checked in the tables that the other rules
+give, not in the table of the instance of the packet.
+
+The packets that a device that collects metadata receives have the RLOC that
+they come from and their instance ID in their tunnel metadata, which a traffic
+control filter matches with the source EID. These filters accept an EID
+prefix from the RLOC of its site and drop what else the device receives,
+which the last one counts::
+
+  tc qdisc add dev lisp0 clsact
+  tc filter add dev lisp0 ingress protocol ip pref 10 flower \
+      enc_key_id 102 enc_src_ip 198.51.100.1 src_ip 10.1.0.0/16 action pass
+  tc filter add dev lisp0 ingress pref 100 matchall action drop
+
+A device with an instance ID gives its packets no tunnel metadata: nothing
+checks the RLOC that they come from.
+
+LISP does not authenticate the RLOC that a packet comes from: any host that
+reaches the UDP port 4341 of the xTR, at any of its addresses in the VRF of
+the RLOCs, can send to an instance, with a source EID that these checks
+accept. Where the RLOCs of the sites are known, filter that port to them, with
+netfilter or in the network of the RLOCs.
+
+With the RLOCs in the main table and ``net.ipv4.udp_l3mdev_accept`` set to 1,
+the sockets also receive what comes to that port in any VRF, the VRFs of the
+EIDs included: leave it at 0, or filter the port in these VRFs.
diff --git a/MAINTAINERS b/MAINTAINERS
index 2f3f48cacded..4fd5dc8737a8 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -15509,6 +15509,7 @@ LISP DATA PLANE DRIVER
 M:	Vincent Jardin <vjardin@free.fr>
 L:	netdev@vger.kernel.org
 S:	Maintained
+F:	Documentation/networking/lisp.rst
 F:	drivers/net/lisp.c
 
 LIST KUNIT TEST
diff --git a/drivers/net/Kconfig b/drivers/net/Kconfig
index 16f398a7a87f..c18fdb9817ee 100644
--- a/drivers/net/Kconfig
+++ b/drivers/net/Kconfig
@@ -280,7 +280,8 @@ config LISP
 	  (LISP, RFC 9300): a tunnel device that carries the IPv4 and IPv6
 	  packets of an instance ID over UDP, to the routing locator (RLOC)
 	  that the route or the nexthop of their destination gives as a
-	  lightweight tunnel encapsulation.
+	  lightweight tunnel encapsulation. See
+	  Documentation/networking/lisp.rst.
 
 	  The mappings of the destinations to the RLOCs come from user space,
 	  from a LISP control plane or from the configuration.

-- 
2.43.0


