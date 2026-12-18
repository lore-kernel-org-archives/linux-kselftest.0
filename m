Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600094;
	b=kfKbCJQexnjBVfPUHhtrjEAqAh48lEoEWUtW6zzeK7yP6q/WboEdyPgcKsyKYLJ7R+zY
	 3eov3UfvA8P0gm++WXr3SUPsCjcrgZCoKTzPa33KZJlMmZaJ1afpDQsmz04QLnAKfymY9
	 46bpGHijEpF4lqCFOGeoSMD1Z7taCdxzImNrThduQgPRffFxPI1j/f3qIZJWqtayu/kd2
	 vDzhnmgyq+BLH04k+P7SDnVJ5Icail1TJnkn6ndLtA3jacHTGpZJLDq6XGu9S0egJIqU1
	 z+5zXY/+ipzh4mhaVQpH+VH7XsW+20zvEYJlpNJIstynqfsQ32CEhkpdIIn0RueBsdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Hh/Gi0i+sr+dQPebFbSMO5M0PmH2f2hRHhDy0a/Ca94=;
	b=Iws/C/GAvn6I8fUTUS5skT6uF0Fhg+wgW3lHp2M+RwfxBRfd6ZxsOz0kjlEBOhU+9FBv
	 hRV5ej9QIcZ2dYxZ6oowVrS/zPWqoLxlIWcHAWgCPJytdIHJU/qyOd8A7TAMH9KQqXPCf
	 4KPryOl/5WCaw7Cg+g6fPsHq7fmrPhMczHvSxM2iSTQCNy3AVBfYspwjSTAIFhaYkP4kx
	 ztc2wKCkyObV4VKSt6IInakr4yo64lIHN+6bATCF+asYYecJG31TIbgL9nEurlcPFlNl6
	 ffpAksAh1q7g8mgkQjkwxM6hbSnebjD63SAoL5nYCk/5xsUYPfPXs4vZR22E9U6WI+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=CPtsYeEB;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1D7B606A68A
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 13:21:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1D7B606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=CPtsYeEB
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5690bc00e9so332341166b.3
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 05:21:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797600092; x=1798204892; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hh/Gi0i+sr+dQPebFbSMO5M0PmH2f2hRHhDy0a/Ca94=;
        b=CPtsYeEBaTKFvowH9RUGHxA4mo3JIdA48bMTHuZISGOfAfC+ItcyMSfDIOdkHSiSvf
         88MAKDMPPRG0YsHkYinFn1TM0MX0i40iBG50gzzswFtbHU8+1bZPehB2iAJ8U27fDfpW
         LMBCaty4Ecdcsdd0id/28oR2zjysbC1wNZVf4PEUwIrIl4jQx7duJjI4M3NAjvOfkrBy
         FwyRCkrYP4i1DI85UjuDJan8PQ3ghvI0LW0aJCyG/FrkCIcfJbbQJz39cQuG7M1hOe9Y
         A3gUuds+pyXLtXgnMPGvmb849vA98rTN4szs07f6pflXOiGJ8G6gLhj6qNHHXL4IspZl
         kDyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600092; x=1798204892;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hh/Gi0i+sr+dQPebFbSMO5M0PmH2f2hRHhDy0a/Ca94=;
        b=bLfWtA43FFW411pcnESFv9nJBoaDtBsA3tYFxhsSRZMkyhWZfgUGTYa7DpXm1SI+l7
         kqcHmhOWt5DylnFXOkb22k+KpVmqCeLTL8ZFQ9i/mcKB7l8HWtr9nKw/1ZsnlaMXtT1o
         PS5j9FNo5rx9EbDtIQ40j9lS/Zj5IOXk+O5TPRSl3vf+YKJn6lau5PaYJGNmhRjkWXtO
         3fXU1sWdEW04gsctg5E56rYR8eU7fHDI0Y/IJXzF61po028SXUSpJD4Vl/O8dRI54KTN
         tNl5DOz4PgYFt4VtvNodyfyfbevfHzUixHcElacMT5JHVEvfVmU4pKKQVKVp4u+hV3GR
         WOEQ==
X-Forwarded-Encrypted: i=1; AL+hErEnapercyUvimefZvRRkFMmGPhAH+cUJoE0geQNlemEcUPSvp4w3gQSXz4mmd61f28NUf/cETsAY+gLGU7KGgc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkmzxHkuHmEDrFzL+7hVsWbDDeaEg5D1M8uCauYqYzUL++CU8U
	cOFZVNbNPIifuSVJoFQNwGJl1M1NBTkUAZyrVK7Ewa/jMzt7H1FAzVZKYlQI1K1WkQ==
X-Gm-Gg: AZFdTZfewPZNGfCybv3Z4N5XnLfCdRrTVOGDs+wnhgkZwZz7k1Kkgs+J33rgFM5m23z
	0AHZNULxOHWPzF6sEvs2M0uxY0SkaP+2ZIMty1Jw+HNqxi73pvCjssOsl4wN+QBD0VOK2xOUb9E
	xLrl/lCJPb441tTaq6NxRK03eQ8BjI5GcvgqY7lbkAwlNmRr4n7jx9XHU7gGFFYHoaSckeC0Dzz
	dzbHl6Iglms93DnRwPF+x90y0d3PtsP6GT0j6SlClu+nn+yIM5+2n80rkM5CEh1REvg0URIZNtO
	uZU6/5xEM9YAQRDOhp7s5Fn5bov7s0SwdrJ9OOJh1IpSlSZ+G/Q7ZrfjAOtwgBXopkqO2VHZ2up
	bfv/lqC/h5A74uUJT6G+HkaOyhmPZ/Na6GMzwhcG5TNU05gw47RMowMXEhxCwzYdbfcjWLX1Cgb
	hmJI425vcFAReXK/oqLIUDan9o+szsjCfxB/9i/Nj8EjlXh1+gAypslJIGY+gFikzMlYbu0Vy3r
	UVitHUKeG/Ju7A3zOcVqH/DwAMqJU2XD81junuI49DmIpZl31bOw7hRzjE3gCPHR3W10NWwlP53
	JVK/MPhExXraExDlCXp0bTD67oUPNVNqLkIyvTk1fSXFlzaX2YlrtKKKjVEJ2p2w1AEiXTZL7ft
	Yn+NRC2i2eboWhAQIPxknmKH4kuVOu5xE3JTX1s45Ij5hCysfUUufeRofDD6Aae9/xm/97GVKyJ
	QUKkhuhAwnRklCQCC37lAozyUlEA0l3duVuWSpvgStnvcWWBmdqsO2YYsjb8byexrheFv3GuFgX
	f3MNmF+tiqEQPTsYtp3EEfPi8K/NMfxgxulMlRZzgBI/09PkM0rxfvDbtlXhsDNrQLFHZgodGLd
	MZAh52voYoXFUsdZBjgg/EUKIAAAl5dbiH1OOnymzGDLSZcUyBx8agoHvQR4p1o=
X-Received: by 2002:a17:907:660a:b0:c55:455d:18d1 with SMTP id a640c23a62f3a-c56bfc7b2cbmr182363466b.35.1797600092242;
        Fri, 18 Dec 2026 05:21:32 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513d69.dip0.t-ipconnect.de. [217.81.61.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c569682a870sm160713766b.23.2026.12.18.05.21.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:21:31 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	willemb@google.com,
	willemdebruijn.kernel@gmail.com,
	dsahern@kernel.org,
	idosch@nvidia.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	steffen.klassert@secunet.com,
	nbd@nbd.name,
	kuniyu@google.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 2/2] selftests: forwarding: add a fraglist GRO forwarding test
Date: Fri, 18 Dec 2026 14:21:25 +0100
Message-ID: <c538ba8ee13bd17404fa735a66f109bf7c5f3f40.1797599766.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797599766.git.julius@bairaktaris.de>
References: <cover.1797599766.git.julius@bairaktaris.de>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Forward UDP and TCP over IPv4 and IPv6, unicast and through a multicast
route, with rx-gro-list on the ingress port and software segmentation on
the egress port, and check the TTL or hop limit of every segment that
reaches the receiver. The test also checks that the router forwarded
fraglist GRO packets, by comparing its forwarded datagram counter with
the packets received.

A gro_flush_timeout on the ingress port lets GRO chain packets that
mausezahn sends one at a time. IPv6 UDP packets are built with their
checksum, since GRO does not chain IPv6 UDP packets whose checksum is
0, which is what mausezahn sends.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 .../testing/selftests/net/forwarding/Makefile |   1 +
 .../net/forwarding/router_fraglist_gro.sh     | 334 ++++++++++++++++++
 2 files changed, 335 insertions(+)
 create mode 100755 tools/testing/selftests/net/forwarding/router_fraglist_gro.sh

diff --git a/tools/testing/selftests/net/forwarding/Makefile b/tools/testing/selftests/net/forwarding/Makefile
index 1bdfd141c0fb3..ae2fb1531d54b 100644
--- a/tools/testing/selftests/net/forwarding/Makefile
+++ b/tools/testing/selftests/net/forwarding/Makefile
@@ -75,6 +75,7 @@ TEST_PROGS := \
 	router_bridge_vlan_upper.sh \
 	router_bridge_vlan_upper_pvid.sh \
 	router_broadcast.sh \
+	router_fraglist_gro.sh \
 	router_mpath_nh.sh \
 	router_mpath_nh_res.sh \
 	router_mpath_seed.sh \
diff --git a/tools/testing/selftests/net/forwarding/router_fraglist_gro.sh b/tools/testing/selftests/net/forwarding/router_fraglist_gro.sh
new file mode 100755
index 0000000000000..5b9173f4d932c
--- /dev/null
+++ b/tools/testing/selftests/net/forwarding/router_fraglist_gro.sh
@@ -0,0 +1,334 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+
+# Forward fraglist GRO packets and check the TTL or hop limit of every
+# segment that leaves the router.
+#
+# With rx-gro-list on $rp1, GRO chains the packets of a flow into one
+# SKB_GSO_FRAGLIST packet, and $rp2, without tx-gso-list, segments it again
+# when the packet leaves. Every segment must leave with the TTL or hop limit
+# that forwarding gave the packet.
+#
+# +--------------------+                     +----------------------+
+# | H1                 |                     |                   H2 |
+# |                    |                     |                      |
+# |              $h1 + |                     | + $h2                |
+# |     192.0.2.2/28 | |                     | | 198.51.100.2/28    |
+# | 2001:db8:1::2/64 | |                     | | 2001:db8:2::2/64   |
+# +------------------|-+                     +-|--------------------+
+#                    |                         |
+# +------------------|-------------------------|--------------------+
+# | ROUTER           |                         |                    |
+# |             $rp1 +                         + $rp2               |
+# |     192.0.2.1/28                             198.51.100.1/28    |
+# | 2001:db8:1::1/64                             2001:db8:2::1/64   |
+# +-----------------------------------------------------------------+
+
+ALL_TESTS="
+	udp4_unicast
+	udp6_unicast
+	udp4_mcast
+	udp6_mcast
+	tcp4_unicast
+	tcp6_unicast
+"
+NUM_NETIFS=4
+source lib.sh
+source tc_common.sh
+
+require_command "$MCD"
+require_command "$MC_CLI"
+require_command socat
+require_command dc
+
+TTL=64
+PORT=5000
+PKTS=1000
+
+h1_create()
+{
+	simple_if_init "$h1" 192.0.2.2/28 2001:db8:1::2/64
+	defer simple_if_fini "$h1" 192.0.2.2/28 2001:db8:1::2/64
+
+	ip -4 route add vrf "v$h1" 198.51.100.0/28 via 192.0.2.1
+	ip -6 route add vrf "v$h1" 2001:db8:2::/64 via 2001:db8:1::1
+
+	tc qdisc add dev "$h1" clsact
+	defer tc qdisc del dev "$h1" clsact
+}
+
+h2_create()
+{
+	simple_if_init "$h2" 198.51.100.2/28 2001:db8:2::2/64
+	defer simple_if_fini "$h2" 198.51.100.2/28 2001:db8:2::2/64
+
+	ip -4 route add vrf "v$h2" 192.0.2.0/28 via 198.51.100.1
+	ip -6 route add vrf "v$h2" 2001:db8:1::/64 via 2001:db8:2::1
+
+	tc qdisc add dev "$h2" clsact
+	defer tc qdisc del dev "$h2" clsact
+}
+
+router_create()
+{
+	ip link set dev "$rp1" up
+	defer ip link set dev "$rp1" down
+	ip link set dev "$rp2" up
+	defer ip link set dev "$rp2" down
+
+	ip address add 192.0.2.1/28 dev "$rp1"
+	defer ip address del 192.0.2.1/28 dev "$rp1"
+	ip address add 2001:db8:1::1/64 dev "$rp1" nodad
+	defer ip address del 2001:db8:1::1/64 dev "$rp1"
+	ip address add 198.51.100.1/28 dev "$rp2"
+	defer ip address del 198.51.100.1/28 dev "$rp2"
+	ip address add 2001:db8:2::1/64 dev "$rp2" nodad
+	defer ip address del 2001:db8:2::1/64 dev "$rp2"
+
+	# Chain the packets of a flow into one fraglist GRO packet. The flush
+	# timeout keeps GRO from flushing after each NAPI poll, so packets
+	# sent one at a time are chained as well.
+	feature_set "$rp1" generic-receive-offload on
+	feature_set "$rp1" rx-gro-list on
+	flush_timeout_set "$rp1" 1000000
+
+	# Segment the fraglist GRO packet in software on the way out.
+	feature_set "$rp2" tx-gso-list off
+}
+
+# feature_set <dev> <feature> <on|off>: set it until the defer scope ends
+feature_set()
+{
+	local dev=$1; shift
+	local feature=$1; shift
+	local val=$1; shift
+	local orig
+
+	orig=$(ethtool -k "$dev" | awk -v f="$feature:" '$1 == f { print $2 }')
+	ethtool -K "$dev" "$feature" "$val"
+	defer ethtool -K "$dev" "$feature" "$orig"
+}
+
+flush_timeout_set()
+{
+	local dev=$1; shift
+	local val=$1; shift
+	local orig
+
+	orig=$(cat "/sys/class/net/$dev/gro_flush_timeout")
+	echo "$val" > "/sys/class/net/$dev/gro_flush_timeout"
+	defer eval "echo $orig > /sys/class/net/$dev/gro_flush_timeout"
+}
+
+setup_prepare()
+{
+	h1=${NETIFS[p1]}
+	rp1=${NETIFS[p2]}
+
+	rp2=${NETIFS[p3]}
+	h2=${NETIFS[p4]}
+
+	adf_mcd_start || exit "$EXIT_STATUS"
+
+	vrf_prepare
+	defer vrf_cleanup
+
+	h1_create
+	h2_create
+	router_create
+
+	forwarding_enable
+	defer forwarding_restore
+}
+
+cleanup()
+{
+	pre_cleanup
+	defer_scopes_cleanup
+}
+
+fwd_datagrams()
+{
+	local family=$1
+
+	if [[ $family == 4 ]]; then
+		awk '/^Ip: [0-9]/ { print $7 }' /proc/net/snmp
+	else
+		awk '$1 == "Ip6OutForwDatagrams" { print $2 }' /proc/net/snmp6
+	fi
+}
+
+# fraglist_ttl_check <4|6> <udp|tcp> <destination> <description> <sender...>
+fraglist_ttl_check()
+{
+	local family=$1; shift
+	local l4=$1; shift
+	local dip=$1; shift
+	local desc=$1; shift
+	local proto=ip
+	local fwd good bad rev
+
+	[[ $family == 6 ]] && proto=ipv6
+
+	RET=0
+
+	# Count the packets that reach H2 with the forwarded TTL (101) and
+	# with any other TTL (102), and the packets of the reverse direction
+	# that the router forwards to H1 (103).
+	tc filter add dev "$h2" ingress protocol "$proto" pref 1 handle 101 \
+		flower dst_ip "$dip" ip_proto "$l4" dst_port "$PORT" \
+		ip_ttl $((TTL - 1)) action pass
+	tc filter add dev "$h2" ingress protocol "$proto" pref 2 handle 102 \
+		flower dst_ip "$dip" ip_proto "$l4" dst_port "$PORT" \
+		action pass
+	tc filter add dev "$h1" ingress protocol "$proto" pref 1 handle 103 \
+		flower ip_proto "$l4" src_port "$PORT" action pass
+
+	fwd=$(fwd_datagrams "$family")
+	"$@"
+	sleep 1
+	fwd=$(($(fwd_datagrams "$family") - fwd))
+
+	good=$(tc_rule_handle_stats_get "dev $h2 ingress" 101)
+	bad=$(tc_rule_handle_stats_get "dev $h2 ingress" 102)
+	rev=$(tc_rule_handle_stats_get "dev $h1 ingress" 103)
+
+	((good + bad > 0))
+	check_err $? "No packet was forwarded"
+	((fwd - rev < good + bad))
+	check_err $? "No fraglist GRO packet was forwarded"
+	((bad == 0))
+	check_err $? "$bad of $((good + bad)) segments kept their TTL"
+
+	tc filter del dev "$h1" ingress protocol "$proto" pref 1 \
+		handle 103 flower
+	tc filter del dev "$h2" ingress protocol "$proto" pref 2 \
+		handle 102 flower
+	tc filter del dev "$h2" ingress protocol "$proto" pref 1 \
+		handle 101 flower
+
+	log_test "fraglist GRO forwarding: $desc"
+}
+
+# UDP header and 1000 bytes of payload, with the checksum over the IPv6
+# pseudo header: GRO does not take an IPv6 UDP packet whose checksum is 0.
+udp6_payload_get()
+{
+	local sip=$1; shift
+	local dip=$1; shift
+	local data udp len sudohdr checksum
+
+	data=$(printf '00:%.0s' {1..1000})
+	# Source port, destination port, length, checksum, data.
+	udp="$(u16_to_bytes 4000):$(u16_to_bytes "$PORT"):$(u16_to_bytes 1008)"
+	udp="$udp:CHECKSUM:$data"
+	len=$(u16_to_bytes "$(payload_template_nbytes "$udp")")
+	# Source, destination, upper-layer length, zero and next header.
+	sudohdr="$(ipv6_to_bytes "$sip"):$(ipv6_to_bytes "$dip"):$len:00:11:"
+	checksum=$(payload_template_calc_checksum "$sudohdr$udp")
+
+	payload_template_expand_checksum "${udp%:}" "$checksum"
+}
+
+mz_udp()
+{
+	local family=$1; shift
+	local dmac=$1; shift
+	local sip=$1; shift
+	local dip=$1; shift
+	local payload
+
+	if [[ $family == 4 ]]; then
+		$MZ "$h1" -c "$PKTS" -d 0 -p 1000 -a own -b "$dmac" \
+			-A "$sip" -B "$dip" \
+			-t udp "ttl=$TTL,sp=4000,dp=$PORT" -q
+	else
+		payload=$(udp6_payload_get "$sip" "$dip")
+		$MZ -6 "$h1" -c "$PKTS" -d 0 -a own -b "$dmac" \
+			-A "$sip" -B "$dip" \
+			-t ip "hop=$TTL,next=17,p=$payload" -q
+	fi
+}
+
+udp4_unicast()
+{
+	fraglist_ttl_check 4 udp 198.51.100.2 "UDP IPv4 unicast" \
+		mz_udp 4 "$(mac_get "$rp1")" 192.0.2.2 198.51.100.2
+}
+
+udp6_unicast()
+{
+	fraglist_ttl_check 6 udp 2001:db8:2::2 "UDP IPv6 unicast" \
+		mz_udp 6 "$(mac_get "$rp1")" 2001:db8:1::2 2001:db8:2::2
+}
+
+udp4_mcast()
+{
+	mc_cli add "$rp1" 192.0.2.2 225.1.2.3 "$rp2"
+	fraglist_ttl_check 4 udp 225.1.2.3 "UDP IPv4 multicast" \
+		mz_udp 4 01:00:5e:01:02:03 192.0.2.2 225.1.2.3
+	mc_cli remove "$rp1" 192.0.2.2 225.1.2.3 "$rp2"
+}
+
+udp6_mcast()
+{
+	mc_cli add "$rp1" 2001:db8:1::2 ff0e::3 "$rp2"
+	fraglist_ttl_check 6 udp ff0e::3 "UDP IPv6 multicast" \
+		mz_udp 6 33:33:00:00:00:03 2001:db8:1::2 ff0e::3
+	mc_cli remove "$rp1" 2001:db8:1::2 ff0e::3 "$rp2"
+}
+
+tcp_listening()
+{
+	ss -Hltn "sport = :$PORT" | grep -q LISTEN
+}
+
+tcp_stream()
+{
+	local family=$1; shift
+	local dip=$1; shift
+	local listen=TCP4-LISTEN connect="TCP4:$dip:$PORT"
+	local pid
+
+	if [[ $family == 6 ]]; then
+		listen=TCP6-LISTEN
+		connect="TCP6:[$dip]:$PORT"
+	fi
+
+	ip vrf exec "v$h2" socat -u "$listen:$PORT,reuseaddr" OPEN:/dev/null &
+	pid=$!
+	if ! busywait "$BUSYWAIT_TIMEOUT" tcp_listening; then
+		kill_process "$pid"
+		return 1
+	fi
+	# The segments of H1's GSO packets reach the router back to back.
+	if ! head -c 4000000 /dev/zero | \
+	     ip vrf exec "v$h1" socat -u STDIN "$connect"; then
+		kill_process "$pid"
+		return 1
+	fi
+	wait "$pid"
+}
+
+tcp4_unicast()
+{
+	feature_set "$h1" tcp-segmentation-offload off
+	fraglist_ttl_check 4 tcp 198.51.100.2 "TCP IPv4 unicast" \
+		tcp_stream 4 198.51.100.2
+}
+
+tcp6_unicast()
+{
+	feature_set "$h1" tcp-segmentation-offload off
+	fraglist_ttl_check 6 tcp 2001:db8:2::2 "TCP IPv6 unicast" \
+		tcp_stream 6 2001:db8:2::2
+}
+
+trap cleanup EXIT
+
+setup_prepare
+setup_wait
+
+tests_run
+
+exit "$EXIT_STATUS"
-- 
2.53.0

