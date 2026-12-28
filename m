Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466058;
	b=HiTPjmGzDZRL8yWzLLK/O3lFmxncnYrfyDlA4Z5GWDiXtUiDOx8FFAcwCnYfhr7Te6y6
	 bPEnefNbmjWBvtXz3qGCioFjSm+7P1RcvaBadtLOX5cbovkQ+Rjy0Zv3sGETU7NB90T5s
	 d5SMu0qMaMReAC9XHjYZDYG7Pe46GbUKzJY0pk5zoRPb2Yfb9JTzmuCPzHsHrY1MI8OKo
	 rS9hzoaVoXMn2OVwR3u0Y2QffSrlWbJm6CLyWaPyT6N+l33ipMAKaEmG6boTjE7X/j8VF
	 raJvAE9pCISHBK+3SNP8XtAzNoduI2/PJnM2+FeiHChE1ZGREuKRIlCbsk7mdhyxMeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SUzysgb4+uarClmUvFp8+qkGeraq0tAnXfEyo6q4UVo=;
	b=SXprJrHRnK1poOTkOS0fCEbbrBGigxE7L3+rYhd3GRGvyKzzvCbpBlUy/Khy2aVEvDhB
	 EagYhJCzLSzO76WhqrByeghPEw+Je1pRZlKF72pCisnUrAb7t7j80mef62fobwbRHdLch
	 ktoB+9VQvIjILfi9XkWZgtDWNySRKRLS+4JKYiP7Aw3Qiwx5BfRv0Je8TxmFLq9MmZIjV
	 4I367EaUQ3fwxc8WrWuTVek4ddHaaTyx/OsrpHH/5IgmFD8AMQE8ojJkJ7FCyYv24u08j
	 uuZbxvNMAoR6PZ/Ibt9DZzVIE0O1eoMtpjdEc24G2D5NjHQbaJLg2IsBqYphXw5jYbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=U3XUcAwr;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3663D606A6B3
	for <linux-kselftest@vger.kernel.org>; Mon, 28 Dec 2026 13:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3663D606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=U3XUcAwr
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5235be7be9so616398366b.2
        for <linux-kselftest@vger.kernel.org>; Mon, 28 Dec 2026 05:54:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798466056; x=1799070856; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SUzysgb4+uarClmUvFp8+qkGeraq0tAnXfEyo6q4UVo=;
        b=U3XUcAwraCEF2jpeYIPftLN2jJgKULG3Kn6Z5zgR/oS/0+xl2+rKTB+D1vBXDH2AaI
         R5ScQJfIJy0afNg/zAEW0hSbsAiFMFU1WHJl9vsnqDqxIPRaovDk0IVd0p7zMkG9yARi
         9MA45WKiKqg7BLT0iWAbROpU1A+IjZCBZuRWzHJGQkslWtS1DjVE2AXdLO9qTQH0hWOv
         LWB8ZtCyJTo+YdwGIr5ZUdEOcaSga6lQZIc8Bifr12M+lPBfnzLPAwXTJvywk9e2j8pb
         eeS3h/sFEF/pgCwP3WdcW4dhBs5Mb+GtHJ4er0QaWlN9vjFN6wbcLirqCZnn/d6+nu7O
         tRfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466056; x=1799070856;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SUzysgb4+uarClmUvFp8+qkGeraq0tAnXfEyo6q4UVo=;
        b=o+d2UWhYKjjDBWyOXgRkKqVAkE5Ioex8UZaq518YcyX6Ziu3UDG7rlUFyOVEp8kmnM
         tmnePlD03Gqth/lWugFSyDAqZ1fcKg8p2KJ7yF4e5m3S0PBmfrl26WJc8qSh4YhJZdYS
         8F2TrXvOQijG5+6imuQMhYSNNtxCsw5WlHoXAVUKQwEpBrzuYkhLmaTmWisdgvC2KPuF
         fWmLr4NzwH/2UXlob0Rx64O2GR9tuIqgCqwKeoZlNblywU5kcHeAoGGQiEGL1+6943tZ
         D/Xx+haetCzIhSJB+fjD29JPAs2WnE8gR5uI4ckAcMiEf7/U+tgjs9fZkqafCIsBvB6m
         gpWw==
X-Forwarded-Encrypted: i=1; AL+hErHbqXBCeWkd5iTQUxtyj+8fWH+O5z6e17qOAtd/IaifCY4uHawGCpKvfqvWQ/MWVCtLskbSddXtwv2Gw8k+5Xk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJO7oViP+g8TRvmgNDo2CKqfGYEFQwEpKmoVRIRitW5rtyS0V7
	XEVKzyj2fOzNRoGlcHbQnzf15UrieTAHZsfclOwQ/Z0nP/bZ+4UgwNJlc9oJGBK74w==
X-Gm-Gg: AZFdTZdTDGMUyHy2bXbAYKRbrVbu8A/rNgm5GZEpQ+ty+QIfCZ1rQEYRIMEE8d75nKb
	+aj9yr1cEIZqlIlP4rPUqryUL0cUpF5ESRuyWvfYcCBleZISmZO11Iqg6T/t5rm/8qeHqITBHij
	S9C8u1T0v+8ZOQZ2s7XWasyY9OTFYmZeLMta+xofgVUu/Wqn8kSK7rjctNhMljKcBntKiC+EIWd
	94+Ep3CKFc7mFsAPt37rvucnDhmkYQ8nxwz3WDOfGkFltFB6lkLl2q19fHdm1G7zL1p5PaOtSMw
	jS4Fkhbc2UZyflC2Vdy+TUG5mdu2be5Q7jSu76iKOcN3oYuDnIIWKZNtcHnlvqXawj98iZeAY9A
	pD5r8weZN2sz6ifRAm+sd8961WGwAbtjhpG+GNCg/1z5fo7NpQ7Tikn8AG41Lrsks5X1jIEdGM/
	PY2U+L6gPIIyqz+aywIVCaMntBPNCsD9nEu0bbJJS6QoTgDVdnJp9U0JsKF0lMUZF5nzT1V/qP8
	+FWgaFFmHGBeTp2zoVrNuTQjP86FIL9mz6BiDZoGH4wxHsz0ADpa+lUuc3DqNkgqXM7A3N6KX72
	7MtVGmcnRPADeiDNJPhCVgIvYVvh/GuznCW/gofulzp5tAeOz1M8HTPRTqNZn8FsrjD4vqA7Fdw
	aLaWljhhsCR26NBsupKGbI3S0zcQGvfpTLVTCiLjHKJNDN0l18qoz+e4vN9WlsPPEXYaI5lgp0M
	MDQyKL3LciwGs0Fk+Fyh0uF2m1LYszrTcA9e+t7N9WnBxj1HFlF4wzdLwWSaMuhD79CYFG7rVDp
	hxrAhXD+VNWW9PL7lm/hNRQ2jnPkGmLbhdOlls6Ay4D7uHIVr6sJGeGIV173aMftY/StxscBNhj
	K9+tmNhysq0K0VpoHqjc6DFyv5BwKt46y5BsMs7nPfeqpGGlFfuU2DH7PTQ+TxU=
X-Received: by 2002:a17:907:dab:b0:c51:982e:28be with SMTP id a640c23a62f3a-c59ea815e86mr1128972166b.26.1798466056287;
        Mon, 28 Dec 2026 05:54:16 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f789sm781973766b.12.2026.12.28.05.54.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:54:15 -0800 (PST)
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
Subject: [PATCH net v2 2/2] selftests: forwarding: add a fraglist GRO forwarding test
Date: Mon, 28 Dec 2026 14:54:10 +0100
Message-ID: <a8b56d563ccaec29ecaee7b3e8a2f359f82329d7.1798465950.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798465950.git.julius@bairaktaris.de>
References: <cover.1798465950.git.julius@bairaktaris.de>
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

Send UDP packets through a router that has rx-gro-list on its ingress
port and check that all of them leave with the decremented TTL or hop
limit, for IPv4 and IPv6, unicast and through a multicast route.

Filters on the egress port count the packets that the router's stack
sends. The test fails when none of them is longer than the MTU, as GRO
did not build any then, and is skipped when more packets arrive than the
stack sent, as the hardware forwards them then.

TCP is left out. Plain TCP GRO also gives every segment the TTL of the
first, and the packets do not show which of the two GRO types built
them. The code under test is the same for both protocols.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2, all from the Sashiko review except the last one:
 - Drop the TCP cases. They passed with plain TCP GRO, too. The checks of
   the listening socket, the change of the TSO setting and the dependence
   on the default TTL are gone with them.
 - Count the packets of the flow that the stack sends instead of
   comparing the SNMP counters of the namespace, and skip the test when
   the hardware forwards. It passed in that case, and other traffic could
   fail it.
 - Fail when the sender fails.
 - Skip the test without ethtool or when a feature cannot be set, and
   leave a feature alone that has the right value.
 - Drop the UDP packets at H2, which answered them with ICMP errors.
 - Use the adf_ helpers and cleanup() of lib.sh.
 - Silence SC2119 for adf_mcd_start (NIPA shellcheck).

 .../testing/selftests/net/forwarding/Makefile |   1 +
 .../net/forwarding/router_fraglist_gro.sh     | 226 ++++++++++++++++++
 2 files changed, 227 insertions(+)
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
index 0000000000000..01a2739075aea
--- /dev/null
+++ b/tools/testing/selftests/net/forwarding/router_fraglist_gro.sh
@@ -0,0 +1,226 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# With rx-gro-list on $rp1, GRO chains the UDP packets of a flow into one
+# SKB_GSO_FRAGLIST packet. The router forwards it, and as $rp2 has tx-gso-list
+# off, the stack segments it again on the way out. Every segment must leave
+# with the TTL or hop limit that forwarding gave the packet.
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
+	ipv4_unicast
+	ipv6_unicast
+	ipv4_mcast
+	ipv6_mcast
+"
+NUM_NETIFS=4
+source lib.sh
+source tc_common.sh
+
+require_command "$MCD"
+require_command "$MC_CLI"
+require_command dc
+require_command ethtool
+
+TTL=64
+PORT=5000
+PKTS=1000
+
+# Set a feature until the defer scope ends, skip the test if that fails.
+adf_feature_set()
+{
+	local dev=$1; shift
+	local feature=$1; shift
+	local val=$1; shift
+	local orig
+
+	orig=$(ethtool -k "$dev" | awk -v f="$feature:" '$1 == f { print $2 }')
+	[[ $orig == "$val" ]] && return
+
+	if ! ethtool -K "$dev" "$feature" "$val"; then
+		log_test_skip "$dev: cannot turn $feature $val"
+		exit "$EXIT_STATUS"
+	fi
+	defer ethtool -K "$dev" "$feature" "$orig"
+}
+
+router_create()
+{
+	local flush_timeout=/sys/class/net/$rp1/gro_flush_timeout
+
+	adf_ip_link_set_up "$rp1"
+	adf_ip_addr_add "$rp1" 192.0.2.1/28
+	adf_ip_addr_add "$rp1" 2001:db8:1::1/64
+
+	adf_ip_link_set_up "$rp2"
+	adf_ip_addr_add "$rp2" 198.51.100.1/28
+	adf_ip_addr_add "$rp2" 2001:db8:2::1/64
+
+	adf_feature_set "$rp1" generic-receive-offload on
+	adf_feature_set "$rp1" rx-gro-list on
+	adf_feature_set "$rp2" tx-gso-list off
+
+	# Let GRO hold packets for 1 ms after a NAPI poll: veth polls for each
+	# packet that mausezahn sends.
+	defer eval "echo $(< "$flush_timeout") > $flush_timeout"
+	echo 1000000 > "$flush_timeout"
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
+	# shellcheck disable=SC2119 # The ports of the test are enough.
+	adf_mcd_start || exit "$EXIT_STATUS"
+
+	adf_vrf_prepare
+	adf_simple_if_init "$h1" 192.0.2.2/28 2001:db8:1::2/64
+	adf_simple_if_init "$h2" 198.51.100.2/28 2001:db8:2::2/64
+	router_create
+	adf_forwarding_enable
+}
+
+fraglist_ttl_check()
+{
+	local proto=$1; shift
+	local dip=$1; shift
+	local desc=$1; shift
+	local chained single good bad
+
+	RET=0
+
+	tc qdisc add dev "$rp2" clsact
+	defer tc qdisc del dev "$rp2" clsact
+	tc qdisc add dev "$h2" clsact
+	defer tc qdisc del dev "$h2" clsact
+
+	# Count what the stack sends to H2, in segments: rule 101 the packets
+	# that GRO built, as only these are longer than the MTU, and rule 102
+	# all others.
+	tc filter add dev "$rp2" egress protocol "$proto" pref 1 \
+		basic match "meta(pkt_len gt 1500)" action goto chain 1
+	tc filter add dev "$rp2" egress protocol "$proto" chain 1 handle 101 \
+		flower skip_hw dst_ip "$dip" ip_proto udp dst_port "$PORT" \
+		action pass
+	tc filter add dev "$rp2" egress protocol "$proto" pref 2 handle 102 \
+		flower skip_hw dst_ip "$dip" ip_proto udp dst_port "$PORT" \
+		action pass
+
+	# Packets that reach H2 with the forwarded TTL, and all others.
+	tc filter add dev "$h2" ingress protocol "$proto" pref 1 handle 103 \
+		flower dst_ip "$dip" ip_proto udp dst_port "$PORT" \
+		ip_ttl $((TTL - 1)) action drop
+	tc filter add dev "$h2" ingress protocol "$proto" pref 2 handle 104 \
+		flower dst_ip "$dip" ip_proto udp dst_port "$PORT" action drop
+
+	"$@"
+	check_err $? "Could not send the packets"
+	sleep 1
+
+	chained=$(tc_rule_handle_stats_get "dev $rp2 egress chain 1" 101)
+	single=$(tc_rule_handle_stats_get "dev $rp2 egress pref 2" 102)
+	good=$(tc_rule_handle_stats_get "dev $h2 ingress" 103)
+	bad=$(tc_rule_handle_stats_get "dev $h2 ingress" 104)
+
+	if ((chained + single < good + bad)); then
+		log_test_skip "fraglist GRO forwarding: $desc" \
+			"forwarded in hardware"
+		return
+	fi
+
+	((good + bad > 0))
+	check_err $? "No packet reached H2"
+	((chained > 0))
+	check_err $? "The router forwarded no fraglist GRO packet"
+	((bad == 0))
+	check_err $? "$bad of $((good + bad)) packets have the wrong TTL"
+
+	log_test "fraglist GRO forwarding: $desc"
+}
+
+send_ipv4()
+{
+	local dmac=$1; shift
+	local sip=$1; shift
+	local dip=$1; shift
+
+	$MZ "$h1" -c "$PKTS" -d 0 -p 1000 -a own -b "$dmac" \
+		-A "$sip" -B "$dip" -t udp "ttl=$TTL,sp=4000,dp=$PORT" -q
+}
+
+# mausezahn sends IPv6 UDP packets with a checksum of 0, which GRO does not
+# take, hence the UDP header and 1000 bytes of data as a payload.
+send_ipv6()
+{
+	local dmac=$1; shift
+	local sip=$1; shift
+	local dip=$1; shift
+	local udp len pseudohdr checksum
+
+	len=$(u16_to_bytes 1008)
+	udp="$(u16_to_bytes 4000):$(u16_to_bytes "$PORT"):$len:CHECKSUM"
+	udp="$udp$(printf ':00%.0s' $(seq 1000))"
+	pseudohdr="$(ipv6_to_bytes "$sip"):$(ipv6_to_bytes "$dip"):$len:00:11:"
+	checksum=$(payload_template_calc_checksum "$pseudohdr$udp")
+
+	$MZ -6 "$h1" -c "$PKTS" -d 0 -a own -b "$dmac" -A "$sip" -B "$dip" -q \
+		-t ip "hop=$TTL,next=17,p=$(payload_template_expand_checksum \
+					    "$udp" "$checksum")"
+}
+
+ipv4_unicast()
+{
+	fraglist_ttl_check ip 198.51.100.2 "IPv4 unicast" \
+		send_ipv4 "$(mac_get "$rp1")" 192.0.2.2 198.51.100.2
+}
+
+ipv6_unicast()
+{
+	fraglist_ttl_check ipv6 2001:db8:2::2 "IPv6 unicast" \
+		send_ipv6 "$(mac_get "$rp1")" 2001:db8:1::2 2001:db8:2::2
+}
+
+ipv4_mcast()
+{
+	mc_cli add "$rp1" 192.0.2.2 225.1.2.3 "$rp2"
+	defer mc_cli remove "$rp1" 192.0.2.2 225.1.2.3 "$rp2"
+
+	fraglist_ttl_check ip 225.1.2.3 "IPv4 multicast" \
+		send_ipv4 01:00:5e:01:02:03 192.0.2.2 225.1.2.3
+}
+
+ipv6_mcast()
+{
+	mc_cli add "$rp1" 2001:db8:1::2 ff0e::3 "$rp2"
+	defer mc_cli remove "$rp1" 2001:db8:1::2 ff0e::3 "$rp2"
+
+	fraglist_ttl_check ipv6 ff0e::3 "IPv6 multicast" \
+		send_ipv6 33:33:00:00:00:03 2001:db8:1::2 ff0e::3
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

