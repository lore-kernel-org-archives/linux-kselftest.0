Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291321;
	b=PHEl82tPNNnk1+4LDlCjn2F7EQ+stj/Gg7nWCq14nXc6Tz3t6uPR5xD1bvhir4qlG5yn
	 HalsTrxSnfa41m+C0/s0/WlHs1aaqNLiv5/35/GJ+dGtfHPt+miWXqXkDzvMvH0s2wUqO
	 8oFMRjIAVz93xZJ6PyTpWi0cOjsxE+dRga0hjSfMb90arVl6YEUMfSCaCrXOv7ApGYk1N
	 R+KyY/Cre1vV2qy6ZWatTsXGAbTIADD+tQ4mINoiyZTzUNH87tg2El9rbswmiUh+DW6TB
	 WO2N6U+FDtxiM9B4RxaRrmpfh7YAAHSbOZAUnk0aszzfwrVoO8oJijUo4y+e7xvMOEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aunrhcIVko4m6UxisEJYKg1glg7NnLYYbEYCDbuMBuI=;
	b=Xy3MfTpPHIrODA71j8bbi6NJn8xABPn7mO7BfnT0mhVB8Kqpf0+VTEg7YqDLKSAdbsiQ
	 XC7XIQv0isffrRyHmGweqTcpJ3qfTMUV5djEdfqdtiLUcfphJBdjPOWXRmnVImN5q3sTE
	 1ZhJ/Q05nYn6JYjPxuJW+wstnbRYS2yhPUQPUK7cuhnxfxPu35eGEQkn+RiiJJjvycjZx
	 SqYSkXgjXeqf5T6FPgfEITitstls9XxhUcklg6y87/wVo09BUZZOszgez8PtyHap9DVUS
	 N0xBwCdNMDZ6TBUxrNKic8tiwDGbsjzWj7vqj24foFqVM9w3Wa4kP4c2L7Cg8Xq6IWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=Z01ouUJv;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA0FD606A682
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 23:35:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA0FD606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=Z01ouUJv
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38699cf08dfso130324eec.1
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 15:35:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1797291320; x=1797896120; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aunrhcIVko4m6UxisEJYKg1glg7NnLYYbEYCDbuMBuI=;
        b=Z01ouUJv41w2ihKxEwjU5VMwEIxYj6WMF+NpusLDmZQE3R3kGPDbRT68eFZxQXQogz
         Y2VFlxseJkU1+ib7mvDVWGUqcw6O0/LIK2HyA/yh82+hXtRVHOHpQNsXs2WOucl8qPJC
         +qeFqO7iRh7OKYq/rLTBQPQv0kONDqcwlTzFIQJ6upIhkZ+gPrQ6ZEl6ZOw2qLD/bQu2
         Ptrp+6hmCKaEu5GJaq9OgCCxwLGsglhSYrdlqJ5qIiaxix28fcHtv+uBBPwrpQRoHD64
         Tm6MekEfPi4XPD0GO0fnlPZfJDJggqRPoNwaIOrCBZD3b1Eai2qvkEFqwVbhtyD8VF7z
         EnrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291320; x=1797896120;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aunrhcIVko4m6UxisEJYKg1glg7NnLYYbEYCDbuMBuI=;
        b=cZtXIrcnk01aP4MKcoo/7wPrrDO8WFPPliLfrJQamMvVrrFIv1mtPvASi+oE+Jfv8y
         xOox249r50noSY48e0Eltp1bAY/OBICmdiCFewYa4mEEP0pW+wrNQPOFuNN0MuNGcm2B
         1c8AQLSpaRelw+BeKE/D7pZIlBt4bcSSgQEzQ8ypMhHxGPsQpjHNgYIV6nIpj/P0yUu6
         /HoESlvNM0TM4LEnL6ymYFfqkbyjQgAMtbJ4CdzhG/3cZEatxhB4a0nwMl767onZVE2T
         BpVvqa7hgajkwKJNOLpuiL7J7nvF9ziyEvPCIDPNV52kfEjV6w0rT/Dx6F9omgAPE7cZ
         Poug==
X-Forwarded-Encrypted: i=1; AL+hErFN8E/ng7d789infxa8TL7ypCQSu6sKMNbP6koT14xERuPbdi+x9bl+Z8FnChphIcw3u9UfbhbK9LK3HbNY73k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGJOaYueAoFDaDUoIBoHAWSc/36xeM+wtqKmSeggZgW4efLW/l
	UWew7c8/KFltYNvnzzKmdBh+cT/QxrT+WKKVFAAJm/W3FbOYeYIWFSEUYfmtOoAXlCY=
X-Gm-Gg: AZFdTZfK4stEtatKt8sdemIrLuR2rKY55a1pSgWrau7UKnV61yKc5UpCzL+75ra+dKT
	Jpjt2RrG3r6xOmH0cEzdJFKx5PjYHSMjCMvc+zGwjkbhSkubzin93QQ8yRFfkNh4Yj61qmjH6WB
	iYRQ5tW03nOA5q9RJzc5DqJfTCpIZs2JVnW7cup5HWCo6PTHo8+09lFhinXszlzh91O/pPVeuSE
	F2qFcf2HoAHViAFttuQfjQz3ls9zYKUo403GzZUNUpGjGkjV1c2L/srhyFjwE52tRJNTABA/lGL
	98v3+dcBU/mgAnbY6jdmSAGPPiUSZ4QunzOz+dHdUtQYW26cqYrLmRtedQlXvt9dBZeSn02po5R
	cF9kH5+ecHrlGlzygXH6Jt/3e1thaKlRt3EpxDsCLE3WUyGxcYPElM6YFC0Oz/WiHVFspZWf1On
	0saIyTl5C5JMoBMtVnehjsGBvBIR7Jgi6wlEjTieKRTkph+SPEVY+SQbkeffouLMjI1Mu/iF6JW
	JC4M+3E9FYsW9NO0cFaq1semrz9c8+/ELWKJ/NIgliNnfIBHpwKYNzLMsOqGflcQOcfBEjRi2mD
	6I0CNeZwJvnntLaRi2/jd3iE1cMj9VbIfQkHUrV28a2W3lNXjM5xGTMmZR/LfMkbcPKAJZtgW79
	XCMVmkOijRb4Fr1RNFNXmp+5FQsY=
X-Received: by 2002:a05:7300:80c7:b0:386:5adb:ac29 with SMTP id 5a478bee46e88-389fc90ac61mr9110747eec.7.1797291319512;
        Mon, 14 Dec 2026 15:35:19 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a3a2d9sm250035eec.19.2026.12.14.15.35.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:35:18 -0800 (PST)
From: Omar Ramadan <omar@blockcast.net>
To: Taehee Yoo <ap420073@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Willem de Bruijn <willemb@google.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>
Subject: [PATCH net-next v7 11/12] selftests: net: add amt_v6.sh for an IPv6 outer transport
Date: Mon, 14 Dec 2026 23:34:53 +0000
Message-ID: <20261214233455.666983-12-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214233455.666983-1-omar@blockcast.net>
References: <20261214233455.666983-1-omar@blockcast.net>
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

Nothing covers the IPv6 outer transport. amt_v6.sh is amt.sh with the
gateway<->relay link moved to IPv6, and a second gateway on it:

  amtg:  mode gateway local 2001:db8:a::1 discovery 2001:db8:a::3
  amtg2: mode gateway local 2001:db8:a::4 discovery 2001:db8:a::3
  amtr:  mode relay   local 2001:db8:a::2

The namespaces, inner addresses, smcroute routes and tools are those of
amt.sh, plus tcpdump for the Discovery checks, which skip without it.
The forwarding checks cover the whole handshake, as the relay forwards
only after the gateway's Update. It checks that:

 - amtg learns 2001:db8:a::2 from an Advertisement requested through the
   relay's second address, so the Advertisement comes from the address
   the Discovery was sent to;
 - IPv4 and IPv6 multicast reach the listener through the tunnel, and
   IPv4 multicast reaches a listener on the second gateway, which shares
   the first one's /64 and port;
 - with max_tunnels 16 the relay allows two tunnels per /64 source: a
   third gateway in it gets no tunnel and no multicast, one in another
   /64 does;
 - the relay's General Queries do not leave through amtr;
 - with the route MTU to the gateway lowered, an IPv6 payload above the
   tunnel MTU is dropped and counted in tx_dropped, neither fragmented
   nor sent to IPv6 output, where it would count in Ip6FragFails;
 - its source is sent a Packet Too Big if the group is SSM, ff3e::5:6,
   and none if it is ASM, ff0e::5:6 (RFC 7450 s5.3.3.6.2.2);
 - with the same route MTU, an IPv4 datagram above the tunnel MTU with
   DF clear arrives whole and intact, the gateway's received-packet
   count (Queries included) rises by at least two, and the relay counts
   no drop; with DF set it does not arrive and the relay counts a drop;
 - a Discovery to ff02::1 draws no reply, while one to the discovery
   address, the positive control, does;
 - a Discovery from the wire with the relay's own address, unicast or
   the subnet-router anycast one, as its source is dropped, counted in
   rx_dropped and not answered on lo, while the same Discovery over lo,
   as from a gateway on the relay's host, is answered;
 - taking amtg down clears the learned relay address, and bringing it up
   discovers the relay again.

A probe creates a throwaway IPv6 relay first and skips when iproute2
does not know amt, when the kernel ignores IFLA_AMT_LOCAL_IP6 ("Local
attribute is required") or has no amt link type ("Unknown device type"),
and when iproute2 cannot pass the address: it rejects the literal
("expected rather than"), or packs it into the 4-byte IFLA_AMT_LOCAL_IP,
which this kernel refuses with "binary attribute size out of range" and
an older one creates as an IPv4 relay, read back as an address without a
colon. Any other failure is a FAIL. The script skips without CONFIG_IPV6
before it creates a link.

A listener that must get nothing has to be alive at the end, so one that
never started cannot pass. disc_answer() and local_src_answers() fail
with a reason, and tcpdump's own text, when tcpdump does not start or
ends early, or a send fails, so a harness failure is not read as "no
reply". gw_l is up before it joins the gateway's bridge, and amtg comes up
only once its bridge port forwards, so that the relay's first Query
reaches the listener. br_gw's MAC is set, as a bridge takes its lowest
port's and a port added later would leave the gateway a stale neighbour
entry for the relay.

The iproute2 side is posted to iproute2-next separately.

Assisted-by: LLM
Signed-off-by: Omar Ramadan <omar@blockcast.net>
---
 tools/testing/selftests/net/Makefile  |   1 +
 tools/testing/selftests/net/amt_v6.sh | 806 ++++++++++++++++++++++++++
 2 files changed, 807 insertions(+)
 create mode 100755 tools/testing/selftests/net/amt_v6.sh

diff --git a/tools/testing/selftests/net/Makefile b/tools/testing/selftests/net/Makefile
index 7f9f95094..f4c3bcd52 100644
--- a/tools/testing/selftests/net/Makefile
+++ b/tools/testing/selftests/net/Makefile
@@ -9,6 +9,7 @@ CFLAGS += -I../
 TEST_PROGS := \
 	altnames.sh \
 	amt.sh \
+	amt_v6.sh \
 	arp_ndisc_evict_nocarrier.sh \
 	arp_ndisc_untracked_subnets.sh \
 	bareudp.sh \
diff --git a/tools/testing/selftests/net/amt_v6.sh b/tools/testing/selftests/net/amt_v6.sh
new file mode 100755
index 000000000..d1aee76e8
--- /dev/null
+++ b/tools/testing/selftests/net/amt_v6.sh
@@ -0,0 +1,806 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# amt.sh with an IPv6 outer transport: the gateways and the relay speak AMT
+# over IPv6 and carry IPv4 and IPv6 multicast inside. The gateway<->relay link
+# differs from amt.sh, and a second gateway shares it:
+#
+#   LISTENER l_gw -- gw_l [br0: gw_l, amtg] GATEWAY gw_relay 2001:db8:a::1
+#                                                        | IPv6 outer
+#                                  [amtg2] GATEWAY2 gw2_relay 2001:db8:a::4
+#                                                        |
+#   SOURCE src_relay -- relay_src [amtr] RELAY br_gw 2001:db8:a::2
+#                                  [br_gw: relay_gw, relay_gw2] 2001:db8:a::3
+#
+# The gateways discover the relay (::2) through 2001:db8:a::3, so the Relay
+# Advertisement has to come from the address the Discovery was sent to.
+
+# shellcheck disable=SC1091 # lib.sh is not followed
+# shellcheck disable=SC2317,SC2329 # trap handler and slowwait callback
+# shellcheck source=lib.sh
+source lib.sh
+# shellcheck disable=SC2154 # set by lib.sh
+KSFT_SKIP=$ksft_skip KSFT_FAIL=$ksft_fail
+
+readonly GW6="2001:db8:a::1"
+readonly GW2_6="2001:db8:a::4"
+readonly RELAY6="2001:db8:a::2"
+readonly DISC6="2001:db8:a::3"
+# A third gateway in the first /64, and one in a /64 of its own.
+readonly GW4_6="2001:db8:a::5"
+readonly GW3_6="2001:db8:b::5"
+readonly DISC6B="2001:db8:b::3"
+# An SSM group (RFC 4607, ff3x::/32), next to the ASM group ff0e::5:6.
+readonly SSM6="ff3e::5:6"
+SMCDIR=
+
+cleanup()
+{
+	cleanup_all_ns
+	[ -n "$SMCDIR" ] && rm -rf "$SMCDIR"
+}
+
+setup_fail()
+{
+	echo "FAIL: setup failed at line $1" >&2
+	exit "$KSFT_FAIL"
+}
+
+amt_field()
+{
+	ip -n "$1" -d -j link show "$2" |
+		jq -r ".[0].linkinfo.info_data.$3 // empty"
+}
+
+# remote_is <addr> [<ns> <dev>]: the relay address a gateway learned.
+remote_is()
+{
+	[ "$(amt_field "${2:-$GATEWAY}" "${3:-amtg}" remote)" = "$1" ]
+}
+
+gw_l_forwarding()
+{
+	[ "$(ip netns exec "$GATEWAY" bridge -j link show dev gw_l |
+	     jq -r '.[0].state')" = forwarding ]
+}
+
+# check_test <message> <test args>: check_err on the status of [ <test args> ].
+check_test()
+{
+	local msg=$1; shift
+
+	[ "$@" ]
+	check_err $? "$msg"
+}
+
+snmp6()
+{
+	# shellcheck disable=SC2016 # an awk program, not shell
+	ip netns exec "$1" awk -v k="$2" '$1 == k { print $2 }' /proc/net/snmp6
+}
+
+setup_links()
+{
+	local ns
+
+	# No DAD: the gateway and relay addresses must not be tentative.
+	# shellcheck disable=SC2153 # RELAY is set by setup_ns
+	for ns in "$LISTENER" "$GATEWAY" "$GATEWAY2" "$RELAY" "$SOURCE"; do
+		ip netns exec "$ns" sysctl -wq \
+			net.ipv6.conf.all.accept_dad=0 \
+			net.ipv6.conf.default.accept_dad=0
+	done
+
+	ip -n "$LISTENER" link add l_gw type veth peer name gw_l \
+		netns "$GATEWAY"
+	ip -n "$GATEWAY" link add gw_relay type veth peer name relay_gw \
+		netns "$RELAY"
+	ip -n "$GATEWAY2" link add gw2_relay type veth peer name relay_gw2 \
+		netns "$RELAY"
+	ip -n "$RELAY" link add relay_src type veth peer name src_relay \
+		netns "$SOURCE"
+
+	ip -n "$GATEWAY" addr add "$GW6/64" dev gw_relay
+	ip -n "$GATEWAY" link set gw_relay up
+	ip -n "$GATEWAY2" addr add "$GW2_6/64" dev gw2_relay
+	ip -n "$GATEWAY2" link set gw2_relay up
+	ip -n "$RELAY" link add br_gw type bridge
+	# A bridge takes its lowest port MAC; a later port must not change it.
+	ip -n "$RELAY" link set br_gw address 02:00:00:00:0a:03
+	ip -n "$RELAY" link set relay_gw master br_gw up
+	ip -n "$RELAY" link set relay_gw2 master br_gw up
+	ip -n "$RELAY" addr add "$RELAY6/64" dev br_gw
+	ip -n "$RELAY" addr add "$DISC6/64" dev br_gw
+	ip -n "$RELAY" link set br_gw up
+}
+
+# Skip only when iproute2 or the kernel lacks IPv6 AMT support: an iproute2
+# without it rejects the literal or packs it into the 4-byte
+# IFLA_AMT_LOCAL_IP (refused here, read back as IPv4 on an older kernel); a
+# kernel without it ignores IFLA_AMT_LOCAL_IP6 or does not know amt.
+probe_v6_relay()
+{
+	local err got
+
+	if ! ip link help 2>&1 | grep -q amt; then
+		echo "SKIP: missing amt support in iproute2"
+		exit "$KSFT_SKIP"
+	fi
+
+	if ! err=$(ip -n "$RELAY" link add amtprobe type amt mode relay \
+		   local "$RELAY6" dev br_gw 2>&1); then
+		case "$err" in
+		*"Local attribute is required"*|*"expected rather than"*|\
+		*"binary attribute size out of range"*|*"Unknown device type"*)
+			echo "SKIP: no IPv6 AMT support: $err"
+			exit "$KSFT_SKIP"
+			;;
+		esac
+		echo "FAIL: cannot create an IPv6 relay: $err"
+		exit "$KSFT_FAIL"
+	fi
+	got=$(amt_field "$RELAY" amtprobe local)
+	ip -n "$RELAY" link del amtprobe
+	if [[ "$got" != *:* ]]; then
+		echo "SKIP: iproute2 lacks IPv6 AMT support (read back '$got')"
+		exit "$KSFT_SKIP"
+	fi
+}
+
+setup_topology()
+{
+	ip -n "$LISTENER" addr add 192.168.0.2/24 dev l_gw
+	ip -n "$LISTENER" addr add 2001:db8::2/64 dev l_gw
+	ip -n "$LISTENER" link set l_gw up
+	ip -n "$LISTENER" route add default via 192.168.0.1 dev l_gw
+	ip -n "$LISTENER" route add default via 2001:db8::1 dev l_gw
+	ip -n "$LISTENER" addr add 239.0.0.1/32 dev l_gw autojoin
+	ip -n "$LISTENER" addr add ff0e::5:6/128 dev l_gw autojoin
+	ip -n "$LISTENER" addr add "$SSM6/128" dev l_gw autojoin
+
+	ip -n "$GATEWAY" addr add 192.168.0.1/24 dev gw_l
+	ip -n "$GATEWAY" addr add 2001:db8::1/64 dev gw_l
+	ip -n "$GATEWAY" link add br0 type bridge
+	ip -n "$GATEWAY" link set br0 up
+	ip -n "$GATEWAY" link set gw_l up
+	ip -n "$GATEWAY" link set gw_l master br0
+	# The relay's first Query must not be flooded past the listener.
+	slowwait 5 gw_l_forwarding
+	ip -n "$GATEWAY" link add amtg master br0 type amt mode gateway \
+		local "$GW6" discovery "$DISC6" dev gw_relay \
+		gateway_port 2268 relay_port 2268
+
+	# rp_filter off: amtg2's listener gets data from a source with no route.
+	ip netns exec "$GATEWAY2" sysctl -wq net.ipv4.conf.all.rp_filter=0 \
+		net.ipv4.conf.default.rp_filter=0
+	ip -n "$GATEWAY2" link add amtg2 type amt mode gateway \
+		local "$GW2_6" discovery "$DISC6" dev gw2_relay \
+		gateway_port 2268 relay_port 2268
+
+	ip -n "$RELAY" link add amtr type amt mode relay local "$RELAY6" \
+		dev br_gw relay_port 2268 max_tunnels 16
+	# max_tunnels 16 allows two tunnels per /64 source (max_tunnels / 8).
+	# Count the IGMP packets and MLD queries leaving through amtr, expected
+	# none.
+	ip netns exec "$RELAY" tc qdisc add dev amtr clsact
+	ip netns exec "$RELAY" tc filter add dev amtr egress pref 1 \
+		protocol ip flower ip_proto 0x2 action pass
+	ip netns exec "$RELAY" tc filter add dev amtr egress pref 2 \
+		protocol ipv6 flower ip_proto icmpv6 type 130 action pass
+	ip -n "$RELAY" addr add 172.17.0.1/24 dev relay_src
+	ip -n "$RELAY" addr add 2001:db8:3::1/64 dev relay_src
+	ip -n "$RELAY" link set relay_src up
+	ip netns exec "$RELAY" sysctl -wq net.ipv4.ip_forward=1
+	ip netns exec "$RELAY" iptables -t mangle -I PREROUTING \
+		-d 239.0.0.1 -j TTL --ttl-set 2
+	# Only the group: a hop limit rewrite would break Neighbour Discovery.
+	ip netns exec "$RELAY" ip6tables -t mangle -I PREROUTING \
+		-d ff0e::5:6 -j HL --hl-set 2
+	ip netns exec "$RELAY" ip6tables -t mangle -I PREROUTING \
+		-d "$SSM6" -j HL --hl-set 2
+
+	ip -n "$SOURCE" addr add 172.17.0.2/24 dev src_relay
+	ip -n "$SOURCE" addr add 2001:db8:3::2/64 dev src_relay
+	ip -n "$SOURCE" link set src_relay up
+	ip -n "$SOURCE" route add default via 172.17.0.1 dev src_relay
+	ip -n "$SOURCE" route add default via 2001:db8:3::1 dev src_relay
+
+	ip -n "$RELAY" link set amtr up
+	ip -n "$GATEWAY" link set amtg up
+	ip -n "$GATEWAY2" link set amtg2 up
+
+	SMCDIR=$(mktemp -d)
+	ip netns exec "$RELAY" smcrouted -P "$SMCDIR/pid" -u "$SMCDIR/sock"
+	slowwait 5 test -S "$SMCDIR/sock"
+	ip netns exec "$RELAY" smcroutectl -u "$SMCDIR/sock" \
+		a relay_src 172.17.0.2 239.0.0.1 amtr
+	ip netns exec "$RELAY" smcroutectl -u "$SMCDIR/sock" \
+		a relay_src 2001:db8:3::2 ff0e::5:6 amtr
+	ip netns exec "$RELAY" smcroutectl -u "$SMCDIR/sock" \
+		a relay_src 2001:db8:3::2 "$SSM6" amtr
+}
+
+test_discovery()
+{
+	RET=0
+	slowwait 10 remote_is "$RELAY6"
+	check_err $? "remote is '$(amt_field "$GATEWAY" amtg remote)'"
+	log_test "IPv6 discovery through a secondary relay address"
+}
+
+# test_forward <ns> <socat address> <port> <group> <source> <description>
+#		[none]
+# The listener gets the data, or, with "none", nothing.
+test_forward()
+{
+	local ns=$1 addr=$2 port=$3 grp=$4 src=$5 desc=$6 want=${7:-data}
+	local out pid rc
+
+	RET=0
+	out=$(mktemp)
+	ip netns exec "$ns" timeout 20 \
+		socat -u "$addr,readbytes=128" - > "$out" &
+	pid=$!
+	wait_local_port_listen "$ns" "$port" udp
+	# Paced to outlast a Request/Query refresh of the gateway.
+	for _ in $(seq 40); do
+		# Nothing sees a datagram sent after the listener has gone.
+		kill -0 "$pid" 2> /dev/null || break
+		ip netns exec "$SOURCE" bash -c \
+			"printf '%s %128s' $src | nc -w 1 -u $grp $port"
+		[ "$want" = data ] && grep -q "$src" "$out" && break
+		sleep 0.25
+	done
+	wait "$pid"
+	rc=$?
+	if [ "$want" = data ]; then
+		grep -q "$src" "$out"
+		check_err $? "nothing from $src reached the listener"
+	else
+		! grep -q "$src" "$out"
+		check_err $? "$src reached a listener that should get no tunnel"
+		# Only the timeout ends a live listener; anything else means it
+		# never ran.
+		[ "$rc" -eq 124 ]
+		check_err $? "listener ended early, status $rc"
+	fi
+	rm -f "$out"
+	log_test "$desc"
+}
+
+# The AMT Multicast Data (and Query) messages amtg has received.
+rx_msgs()
+{
+	ip -n "$GATEWAY" -s -j link show amtg | jq -r '.[0].stats64.rx.packets'
+}
+
+tx_dropped()
+{
+	ip -n "$RELAY" -s -j link show amtr | jq -r '.[0].stats64.tx.dropped'
+}
+
+# With a payload above the tunnel MTU, the relay must drop it without
+# fragmenting it, and send its source a Packet Too Big only for an SSM group
+# (RFC 7450 s5.3.3.6.2.2).
+# test_tmtu <group> <ptb|none> <description>
+test_tmtu()
+{
+	local grp=$1 want=$2 desc=$3
+	local ptb frag fragfail drop
+
+	RET=0
+	ip -n "$RELAY" -6 route add "$GW6/128" dev br_gw mtu 1400
+	ptb=$(snmp6 "$SOURCE" Icmp6InPktTooBigs)
+	frag=$(snmp6 "$RELAY" Ip6FragCreates)
+	fragfail=$(snmp6 "$RELAY" Ip6FragFails)
+	drop=$(tx_dropped)
+	for _ in 1 2 3; do
+		ip netns exec "$SOURCE" bash -c \
+			"printf '%1352s' x | nc -w 1 -u $grp 6000"
+	done
+	# The drops show that the payload reached the tunnel, so that "none" is
+	# not a send that never ran. -gt: the first Packet Too Big caches a path
+	# MTU in the source, so later datagrams may be fragmented, not dropped.
+	check_test "the relay did not drop the payload" \
+		"$(tx_dropped)" -gt "$drop"
+	if [ "$want" = ptb ]; then
+		check_test "the source got no Packet Too Big" \
+			"$(snmp6 "$SOURCE" Icmp6InPktTooBigs)" -gt "$ptb"
+	else
+		check_test "the source of an ASM group got a Packet Too Big" \
+			"$(snmp6 "$SOURCE" Icmp6InPktTooBigs)" -eq "$ptb"
+	fi
+	check_test "the relay fragmented an AMT datagram" \
+		"$(snmp6 "$RELAY" Ip6FragCreates)" -eq "$frag"
+	# amt_udp_xmit() clears ignore_df: an oversized datagram past the tunnel
+	# MTU check would count as a FragFail, not a FragCreate.
+	[ "$(snmp6 "$RELAY" Ip6FragFails)" -eq "$fragfail" ]
+	check_err $? "an oversized AMT datagram reached IPv6 output"
+	ip -n "$RELAY" -6 route del "$GW6/128" dev br_gw mtu 1400
+	log_test "$desc"
+}
+
+# An IPv4 datagram above the tunnel MTU. With DF clear the relay fragments it
+# to the tunnel MTU before encapsulating (RFC 7450 s5.3.3.6.2.1), so the whole
+# datagram arrives, and the AMT datagrams stay within the MTU. With DF set it
+# is dropped. The route MTU of 1400 gives a tunnel MTU of 1350, below the 1408
+# byte packet, which fits the 1440 byte MTU of amtr.
+# test_frag4 <clear|set> <description>
+test_frag4()
+{
+	local df=$1 desc=$2 len=1380 tries=5
+	local out want pid drop frag fragfail msgs
+
+	RET=0
+	ip -n "$RELAY" -6 route add "$GW6/128" dev br_gw mtu 1400
+	out=$(mktemp)
+	# 13 bytes that repeat: 1328 data bytes fit the first fragment, so the
+	# second one starts off the period, and a misplaced one shows.
+	want=$(mktemp)
+	yes 0123456789abc | tr -d '\n' | head -c "$len" > "$want"
+	drop=$(tx_dropped)
+	msgs=$(rx_msgs)
+	frag=$(snmp6 "$RELAY" Ip6FragCreates)
+	fragfail=$(snmp6 "$RELAY" Ip6FragFails)
+	ip netns exec "$LISTENER" timeout 20 \
+		socat -u "UDP4-LISTEN:4000,readbytes=$len" - > "$out" &
+	pid=$!
+	wait_local_port_listen "$LISTENER" 4000 udp
+	# IP_PMTUDISC_DONT for the sockets nc opens: DF clear. With DF set a few
+	# datagrams show that none arrives.
+	if [ "$df" = clear ]; then
+		ip netns exec "$SOURCE" sysctl -wq net.ipv4.ip_no_pmtu_disc=1
+		tries=40
+	fi
+	for _ in $(seq "$tries"); do
+		kill -0 "$pid" 2> /dev/null || break
+		ip netns exec "$SOURCE" nc -w 1 -u 239.0.0.1 4000 < "$want"
+		[ "$(stat -c %s "$out")" -ge "$len" ] && break
+		sleep 0.25
+	done
+	ip netns exec "$SOURCE" sysctl -wq net.ipv4.ip_no_pmtu_disc=0
+	if [ "$df" = clear ]; then
+		wait "$pid"
+		cmp -s "$out" "$want"
+		check_err $? "the datagram did not arrive whole and intact"
+		# One datagram needs two AMT messages at this tunnel MTU.
+		check_test "fewer than two AMT messages reached the gateway" \
+			$(($(rx_msgs) - msgs)) -ge 2
+		check_test "the relay dropped a datagram it can fragment" \
+			"$(tx_dropped)" -eq "$drop"
+	else
+		kill "$pid" 2> /dev/null
+		wait "$pid" 2> /dev/null
+		check_test "a DF-set datagram above the tunnel MTU arrived" \
+			"$(stat -c %s "$out")" -eq 0
+		check_test "the relay did not drop the DF-set datagram" \
+			"$(tx_dropped)" -gt "$drop"
+	fi
+	check_test "the relay fragmented an AMT datagram" \
+		"$(snmp6 "$RELAY" Ip6FragCreates)" -eq "$frag"
+	check_test "an oversized AMT datagram reached IPv6 output" \
+		"$(snmp6 "$RELAY" Ip6FragFails)" -eq "$fragfail"
+	rm -f "$out" "$want"
+	ip -n "$RELAY" -6 route del "$GW6/128" dev br_gw mtu 1400
+	log_test "$desc"
+}
+
+# A second gateway in the same /64 and with the same port needs its own
+# Membership Query: one sent to the wrong gateway fails the nonce check.
+test_second_gateway()
+{
+	RET=0
+	slowwait 10 remote_is "$RELAY6" "$GATEWAY2" amtg2
+	check_err $? "amtg2 remote is '$(amt_field "$GATEWAY2" amtg2 remote)'"
+	log_test "second IPv6 gateway on the link discovers the relay"
+
+	test_forward "$GATEWAY2" \
+		UDP4-RECV:4000,ip-add-membership=239.0.0.1:amtg2 \
+		4000 239.0.0.1 172.17.0.2 \
+		"IPv4 multicast to a second gateway in the same /64"
+}
+
+# amtg and amtg2 hold the two tunnels the relay allows per /64 source. A
+# third gateway in that /64 must get no Query, so no tunnel and no multicast,
+# while one in another /64 does.
+test_source_cap()
+{
+	RET=0
+	# Each extra gateway gets a link of its own, as a gateway binds to its
+	# link.
+	ip -n "$RELAY" addr add "$DISC6B/64" dev br_gw
+	ip -n "$GATEWAY2" link add gw3_relay type veth peer name relay_gw3 \
+		netns "$RELAY"
+	ip -n "$GATEWAY2" link add gw4_relay type veth peer name relay_gw4 \
+		netns "$RELAY"
+	ip -n "$RELAY" link set relay_gw3 master br_gw up
+	ip -n "$RELAY" link set relay_gw4 master br_gw up
+	ip -n "$GATEWAY2" addr add "$GW3_6/64" dev gw3_relay
+	ip -n "$GATEWAY2" addr add "$GW4_6/64" dev gw4_relay
+	ip -n "$GATEWAY2" link set gw3_relay up
+	# The relay answers from its own address in the first /64: reach it here
+	# too.
+	ip -n "$GATEWAY2" route add 2001:db8:a::/64 dev gw3_relay metric 2048
+	ip -n "$GATEWAY2" link set gw4_relay up
+	ip -n "$GATEWAY2" link add amtg3 type amt mode gateway \
+		local "$GW3_6" discovery "$DISC6B" dev gw3_relay \
+		gateway_port 2268 relay_port 2268
+	ip -n "$GATEWAY2" link add amtg4 type amt mode gateway \
+		local "$GW4_6" discovery "$DISC6" dev gw4_relay \
+		gateway_port 2268 relay_port 2268
+	ip -n "$GATEWAY2" link set amtg3 up
+	ip -n "$GATEWAY2" link set amtg4 up
+	slowwait 10 remote_is "$RELAY6" "$GATEWAY2" amtg3
+	check_err $? "amtg3 remote is '$(amt_field "$GATEWAY2" amtg3 remote)'"
+	slowwait 10 remote_is "$RELAY6" "$GATEWAY2" amtg4
+	check_err $? "amtg4 remote is '$(amt_field "$GATEWAY2" amtg4 remote)'"
+	log_test "gateways in the same /64 and in another discover the relay"
+
+	test_forward "$GATEWAY2" \
+		UDP4-RECV:4000,ip-add-membership=239.0.0.1:amtg3 \
+		4000 239.0.0.1 172.17.0.2 \
+		"IPv4 multicast to a gateway in another /64"
+	test_forward "$GATEWAY2" \
+		UDP4-RECV:4000,ip-add-membership=239.0.0.1:amtg4 \
+		4000 239.0.0.1 172.17.0.2 \
+		"a third gateway in a /64 at its cap gets no tunnel" none
+	# amtg4 is refused every time it asks, and each refusal counts in
+	# rx_dropped, which test_local_source() reads.
+	ip -n "$GATEWAY2" link del amtg4
+}
+
+# The relay's General Queries leave through the stream device, not amtr.
+test_query_egress()
+{
+	local jqf='[.[].options.actions[0].stats.packets // empty] | add // 0'
+	local n4 n6
+
+	RET=0
+	n4=$(ip netns exec "$RELAY" tc -s -j filter show dev amtr egress \
+		pref 1 | jq "$jqf")
+	n6=$(ip netns exec "$RELAY" tc -s -j filter show dev amtr egress \
+		pref 2 | jq "$jqf")
+	[ "$n4" -eq 0 ]
+	check_err $? "$n4 IGMP packets left through amtr"
+	[ "$n6" -eq 0 ]
+	check_err $? "$n6 MLD queries left through amtr"
+	log_test "relay queries bypass the amt device"
+}
+
+# Why the last disc_answer() or local_src_answers() failed: DISC_WHY starts
+# with "relay:" or "harness:", DISC_ERR is tcpdump's own text.
+DISC_WHY=
+DISC_ERR=
+
+cap_text()
+{
+	tr '\n' ' ' < "$1" | cut -c1-300
+}
+
+cap_note()
+{
+	echo "${DISC_ERR:+ [tcpdump: $DISC_ERR]}"
+}
+
+# relay_state: the relay's neighbour entry for the gateway, its rx_dropped,
+# br_gw's MAC and the gateway's entry for the discovery address.
+relay_state()
+{
+	echo "relay: neigh $(ip -n "$RELAY" -6 neigh show "$GW6" dev br_gw |
+			     tr '\n' ' ')rx_dropped $(rx_dropped)" \
+	     "br_gw $(ip -n "$RELAY" -j link show br_gw |
+			jq -r '.[0].address')" \
+	     "gateway: neigh $(ip -n "$GATEWAY" -6 neigh show "$DISC6" \
+			     dev gw_relay | tr '\n' ' ')"
+}
+
+disc_msg()
+{
+	echo "$1${DISC_WHY:+ ($DISC_WHY)}$(cap_note)"
+}
+
+why()
+{
+	DISC_WHY="${DISC_WHY:+$DISC_WHY; }$*"
+}
+
+# disc_answer <dst> <filter>: send a Relay Discovery from the gateway to
+# [<dst>]:2268 and wait for gw_relay to see a packet matching <filter>. Returns
+# 0 if it did, 1 if none came, 2 if the harness failed (see DISC_WHY).
+disc_answer()
+{
+	local dst=$1 filter=$2 pid rc st out cap
+	local to="UDP6-SENDTO:[$dst]:2268,sourceport=40000"
+
+	DISC_WHY=
+	DISC_ERR=
+	cap=$(mktemp)
+	ip netns exec "$GATEWAY" timeout 30 \
+		tcpdump -nni gw_relay -c 1 "$filter" > /dev/null 2> "$cap" &
+	pid=$!
+	# Nothing tcpdump reports means anything until it is listening.
+	for _ in $(seq 50); do
+		grep -q "listening on" "$cap" && break
+		kill -0 "$pid" 2> /dev/null || break
+		sleep 0.1
+	done
+	if ! grep -q "listening on" "$cap"; then
+		if kill -0 "$pid" 2> /dev/null; then
+			kill "$pid" 2> /dev/null
+			wait "$pid" 2> /dev/null
+			why "harness: tcpdump never listened within 5s"
+		else
+			wait "$pid"
+			why "harness: tcpdump exited with status $?" \
+			    "before listening"
+		fi
+		DISC_ERR=$(cap_text "$cap")
+		rm -f "$cap"
+		return 2
+	fi
+	# Type 1 (Relay Discovery), version 0, then a nonce.
+	for _ in 1 2 3; do
+		if ! out=$(printf '\x01\x00\x00\x00\x12\x34\x56\x78' |
+			   ip netns exec "$GATEWAY" socat -u - \
+			   "$to,so-bindtodevice=gw_relay" 2>&1); then
+			rc=2
+			why "harness: socat failed to send to $dst:" \
+			    "${out//$'\n'/ }"
+		fi
+		sleep 0.5
+	done
+	# Five seconds after the sends, whatever tcpdump's start-up took;
+	# timeout is only a backstop.
+	for _ in $(seq 50); do
+		kill -0 "$pid" 2> /dev/null || break
+		sleep 0.1
+	done
+	if kill -0 "$pid" 2> /dev/null; then
+		kill "$pid" 2> /dev/null
+		wait "$pid" 2> /dev/null
+		why "relay: no Advertisement within 5s after the sends"
+		DISC_ERR=$(cap_text "$cap")
+		rm -f "$cap"
+		return "${rc:-1}"
+	fi
+	wait "$pid"
+	st=$?
+	DISC_ERR=$(cap_text "$cap")
+	rm -f "$cap"
+	case $st in
+	0) return "${rc:-0}" ;;
+	*)
+		why "harness: tcpdump exited with status $st"
+		return 2
+		;;
+	esac
+}
+
+# The relay's socket also receives a Discovery sent to ff02::1, which must not
+# be answered: a multicast address cannot be a source (RFC 4291 s2.7). The
+# unicast Discovery is the positive control.
+test_mcast_discovery()
+{
+	local rc
+
+	RET=0
+	if ! command -v tcpdump > /dev/null; then
+		log_test_skip "Discovery to ff02::1 is not answered" \
+			"tcpdump not installed"
+		return
+	fi
+	# disc_answer's status: 0 answered, 1 no reply, 2 the harness failed.
+	disc_answer "$DISC6" "udp and src port 2268 and dst port 40000"
+	rc=$?
+	[ $rc -eq 0 ] || why "$(relay_state)"
+	check_err $rc "$(disc_msg "no Advertisement for a unicast Discovery")"
+	disc_answer ff02::1 "udp and src port 2268 and dst port 40000"
+	rc=$?
+	check_test "$(disc_msg "ff02::1 status $rc, want 1")" "$rc" -eq 1
+	log_test "Discovery to ff02::1 is not answered"
+}
+
+# A namespace on the relay's bridge, holding the relay's address on its lo.
+setup_spoof()
+{
+	setup_ns SPOOF
+	# No DAD, as in setup_links(): a tentative fe80:: stalls ND.
+	ip netns exec "$SPOOF" sysctl -wq net.ipv6.conf.all.accept_dad=0 \
+		net.ipv6.conf.default.accept_dad=0
+	ip -n "$SPOOF" link add spoof_relay type veth peer name relay_spoof \
+		netns "$RELAY"
+	ip -n "$RELAY" link set relay_spoof master br_gw up
+	ip -n "$SPOOF" addr add 2001:db8:a::7/64 dev spoof_relay nodad
+	ip -n "$SPOOF" link set spoof_relay up
+	ip -n "$SPOOF" addr add "$RELAY6/128" dev lo nodad
+}
+
+rx_dropped()
+{
+	ip -n "$RELAY" -s -j link show amtr | jq -r '.[0].stats64.rx.dropped'
+}
+
+# local_src_answers <ns> <source> <socat options>: send three Relay Discoveries
+# from <ns>, with <source> as their source, to the relay's second address, and
+# set ANSWERS to the Advertisements seen on the relay's lo. Status 2: the
+# harness failed (see DISC_WHY).
+local_src_answers()
+{
+	local ns=$1 src=$2 opts=$3 pid cap err rc=0 out
+	local to="UDP6-SENDTO:[$DISC6]:2268,bind=[$src]:40000$opts"
+
+	ANSWERS=0
+	DISC_WHY=
+	DISC_ERR=
+	cap=$(mktemp)
+	err=$(mktemp)
+	ip netns exec "$RELAY" timeout 30 tcpdump -nnl -i lo \
+		"udp and src port 2268 and dst port 40000" > "$cap" 2> "$err" &
+	pid=$!
+	for _ in $(seq 50); do
+		grep -q "listening on" "$err" && break
+		kill -0 "$pid" 2> /dev/null || break
+		sleep 0.1
+	done
+	if ! grep -q "listening on" "$err"; then
+		if kill -0 "$pid" 2> /dev/null; then
+			kill "$pid" 2> /dev/null
+			wait "$pid" 2> /dev/null
+			why "harness: tcpdump never listened within 5s"
+		else
+			wait "$pid"
+			why "harness: tcpdump exited with status $?" \
+			    "before listening"
+		fi
+		DISC_ERR=$(cap_text "$err")
+		rm -f "$cap" "$err"
+		return 2
+	fi
+	# Type 1 (Relay Discovery), version 0, then a nonce.
+	for _ in 1 2 3; do
+		if ! out=$(printf '\x01\x00\x00\x00\x12\x34\x56\x78' |
+			   ip netns exec "$ns" socat -u - "$to" 2>&1); then
+			rc=2
+			why "harness: socat failed to send from $src:" \
+			    "${out//$'\n'/ }"
+		fi
+		sleep 0.3
+	done
+	sleep 1
+	# A capture that ended before the sends saw nothing.
+	if ! kill -0 "$pid" 2> /dev/null; then
+		rc=2
+		why "harness: tcpdump ended before the sends were done"
+	fi
+	kill "$pid" 2> /dev/null
+	wait "$pid" 2> /dev/null
+	ANSWERS=$(grep -c "UDP" "$cap")
+	DISC_ERR=$(cap_text "$err")
+	rm -f "$cap" "$err"
+	return "$rc"
+}
+
+# A Discovery from the wire with one of the relay's own addresses as its source
+# is not answered, or the Advertisement would go to this host over lo, which
+# IPv4 input prevents as a martian. SPOOF holds the address on its lo only and
+# sends from its veth; each drop counts in rx_dropped, which shows that the
+# Discovery arrived.
+# test_local_source <source> <description>
+test_local_source()
+{
+	local src=$1 desc=$2
+	local d0 d1 rc
+
+	RET=0
+	if ! command -v tcpdump > /dev/null; then
+		log_test_skip "$desc" "tcpdump not installed"
+		return
+	fi
+	d0=$(rx_dropped)
+	local_src_answers "$SPOOF" "$src" ",so-bindtodevice=spoof_relay"
+	rc=$?
+	check_err $rc "$(disc_msg "capture on lo failed")"
+	d1=$(rx_dropped)
+	check_test "the relay answered $ANSWERS times$(cap_note)" \
+		"$ANSWERS" -eq 0
+	check_test "dropped $((d1 - d0)) of 3 Discoveries$(cap_note)" \
+		$((d1 - d0)) -ge 3
+	log_test "$desc"
+}
+
+# The same address over lo is a gateway on the relay's host, and is answered.
+test_local_source_lo()
+{
+	local desc="Discovery over lo from the relay's own address is answered"
+	local rc
+
+	RET=0
+	if ! command -v tcpdump > /dev/null; then
+		log_test_skip "$desc" "tcpdump not installed"
+		return
+	fi
+	local_src_answers "$RELAY" "$RELAY6" ""
+	rc=$?
+	check_err $rc "$(disc_msg "capture on lo failed")"
+	check_test "a Discovery over lo was not answered$(cap_note)" \
+		"$ANSWERS" -ge 1
+	log_test "$desc"
+}
+
+# The subnet-router anycast address of the stream device's prefix, which the
+# relay holds once forwarding is on, is the relay's too.
+test_local_source_anycast()
+{
+	local desc="Discovery from the relay's anycast address is not answered"
+	local anycast=2001:db8:a:: key=20010db8000a00000000000000000000
+
+	RET=0
+	ip netns exec "$RELAY" sysctl -wq net.ipv6.conf.br_gw.forwarding=1
+	# Fails, not skips, if the relay does not hold the address.
+	ip netns exec "$RELAY" grep -q "$key" /proc/net/anycast6
+	check_err $? "the relay does not hold $anycast as an anycast address"
+	ip -n "$SPOOF" addr add "$anycast/128" dev lo nodad
+	if [ "$RET" -eq 0 ]; then
+		test_local_source "$anycast" "$desc"
+	else
+		log_test "$desc"
+	fi
+	ip netns exec "$RELAY" sysctl -wq net.ipv6.conf.br_gw.forwarding=0
+}
+
+test_down_up()
+{
+	RET=0
+	ip -n "$GATEWAY" link set amtg down
+	remote_is ""
+	check_err $? "relay still reported while down"
+	ip -n "$GATEWAY" link set amtg up
+	slowwait 10 remote_is "$RELAY6"
+	check_err $? "relay not rediscovered after up"
+	log_test "gateway forgets its IPv6 relay on link down"
+}
+
+for cmd in jq socat nc tc smcrouted smcroutectl iptables ip6tables bridge; do
+	require_command "$cmd"
+done
+
+# Without CONFIG_IPV6 setup_links() would fail first and report FAIL.
+if [ ! -e /proc/net/if_inet6 ]; then
+	echo "SKIP: IPv6 support is disabled"
+	exit "$KSFT_SKIP"
+fi
+
+trap cleanup EXIT
+setup_ns LISTENER GATEWAY GATEWAY2 RELAY SOURCE || exit "$KSFT_SKIP"
+
+set -E
+trap 'setup_fail $LINENO' ERR
+setup_links
+trap - ERR
+probe_v6_relay
+trap 'setup_fail $LINENO' ERR
+setup_topology
+trap - ERR
+set +E
+
+test_discovery
+test_forward "$LISTENER" UDP4-LISTEN:4000 4000 239.0.0.1 172.17.0.2 \
+	"IPv4 multicast over an IPv6 tunnel"
+test_forward "$LISTENER" UDP6-LISTEN:6000 6000 ff0e::5:6 2001:db8:3::2 \
+	"IPv6 multicast over an IPv6 tunnel"
+test_second_gateway
+test_source_cap
+test_tmtu "$SSM6" ptb "IPv6 payload above the tunnel MTU, SSM group"
+test_tmtu ff0e::5:6 none "IPv6 payload above the tunnel MTU, ASM group"
+test_frag4 clear "IPv4 datagram above the tunnel MTU, DF clear, arrives whole"
+test_frag4 set "IPv4 datagram above the tunnel MTU, DF set, is dropped"
+test_mcast_discovery
+setup_spoof
+test_local_source "$RELAY6" \
+	"Discovery from the relay's own address is not answered"
+test_local_source_lo
+test_local_source_anycast
+test_down_up
+test_query_egress
+
+exit "$EXIT_STATUS"
