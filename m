Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974860;
	b=mNJL0UugKZ2hw32pnyzJZXgSijfl72zoGzCk0wJC4JhCAMrkDOO51E2L4MrHdqPyQaXF
	 XXv8DV1lSynlAtYRuQGbbpZkSs7Dai3jNEk0QwcU097ZCH5Sp+ZqUI7jXr0FAYE9P4fLs
	 YIKbBdoiqv3fyKMOuNlLoi5qcQYdO9VSSHDKgf2cN9u4c5SBtX0Ohysg2z12OhUu0a+NY
	 tpy41xzt4mLQaEchdY0R0ete2FCRrxHwApzWXN/o/Ki5c1oII6dFLo0jrByijgzZUSPpc
	 QSqwINw4jjAelxLGgqmldFECX1ETDEnleAq7JhF//ktTx48z3F/JOdl0puUgzQXglfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9SEhi5Ndf28qJ0ridi9IUXG1eDx+8kURmELpuAt/vDo=;
	b=ezBG7LlQF6C5Du9Tt5smYtounwaD8awc0o8sm7frXvKfRXuWYxdFaL0BavuCDxUySzFx
	 BfmbxRLMeIVPJ8Ey92l5r9tn0ualmltZYDH64sPXQOtKTmXsC62KONcKHJQedooJr70Ri
	 Hl2ecO2jkjDUfmH4vG1btgotFBCutJdqQg0xXljPh+wMtFKirKub175PXjozYxl99FRED
	 eCATORRQa+Mu+xmFXvfM3xrfCBKi/wMR40lkiv71WZZqD0j8iRXtSvJQDsvu/oULWzCyn
	 GGYdYfjMavcqqjna/K9IiiNFLn/xWCIkRdGi3eDBmbaEaRjgaxeJaYX37ckOkEfuDFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ONCHnE+y;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2357606A6A2
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 07:40:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2357606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ONCHnE+y
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-492f0a1b685so199821f8f.0
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 23:40:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796974858; x=1797579658; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9SEhi5Ndf28qJ0ridi9IUXG1eDx+8kURmELpuAt/vDo=;
        b=ONCHnE+ylPfaiEgZ4z9PAFgeFmIAjbP3JKBdP7IIiTgATJHalvEuO0lKKhN2k/B9NZ
         2bCbLKCbSOkPfBQsq5IUk2qYbke2nYAwCrZ61FnPFYkXgJHr06hixHwZXz76LxJAtggP
         m0NDcIkpDmA0oIsiKS2ThAbxlEelLXBYWawW0Foe4UziroV1laMbK0Om3AiugSiXdj/i
         gSYavVmor60WBO0kNwDl0r49Rmi88B8IQrW1VZ8GXZf1TC7gIb1HsBn3w78TVRDwMBMg
         kfqeY+qxKZEHaP9Tb+uJlGV3+jQqEeoBSoLBv0k53Yk06UmLxbJ7Dw57ERREc+46lr7W
         XsdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974858; x=1797579658;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9SEhi5Ndf28qJ0ridi9IUXG1eDx+8kURmELpuAt/vDo=;
        b=FjUo7BVpZ48VPE0mcfI1Je5P8lxlkOa3k4cbKtSt+Tcw45VkySD7kuuc0CNnWRkeQu
         tirxNb3SmkAODg1rWij/sEMqqllnfqWW6wHPEHD3BYRg/Y2MWLOeoxgM/sHHT0ibP7Di
         i5fKmTqlXTciWlolDMcI1l8mQ1Wcny5Ht2PoJqM3s4PYOq5yR8ozCowIs/NZlMNCr4LR
         7S3H/0ZQjNl1q+te7Hp+QaS4MemnWtNI6agS/tl340m88Aa/Cd1PqJhVDBGqJxbGaXua
         00tTl9TOyRgUtSRx/1vQ+P4Zv4g8sCVxLQEzMWtNA4D8U0uXQq56HKTm5tTbhkOLJUcm
         Vidg==
X-Forwarded-Encrypted: i=1; AL+hErE8eV2cafw1Ue/lvgNezETpkGu0Wa0yBSLdZ4v7NGlcT5fRR9XGVpuLYRx3u3pJf6q8SUmQRdhCkXQQA0pEV/U=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGgWCHXDlvdNF6O8QDUNWfWAfGo9v08JVhdFMCbf8/aY+h5rxy
	zR4woHconwwOIiTHfgFfbIBrx6OwR/6J0SymCYhcRTuqmjWxPMGJE0/V
X-Gm-Gg: AZFdTZdp3cUKzAnfF4KYLkDYqFzyDtFLhrG1oY2bdMH3zz9KJm2NkXA2C3UauDRJ/IL
	RCLXuVGM+7Lwl96yqSP2iwRByXSM5C+Zq6XmDqAAms/eMKg+zOCKtaL2QbQL47W8aEVnsovFi4E
	XArKAe2412MzrWoo0Nhexp6aNeHuOAUpG9ZbaLRMpoBV1xE+FvFnz3q77R2MVl0HzfzODFpwHo+
	nVIllmtofRjOIVfKMx55NnnIYun9oiIG96npRnIodPQINLZq//pZPtb39yGIslUD+WCBgeZ8fER
	Musr03bk1jBnlDl/GXc+lxhPhsJJOVkPVcInyuRRVC0NL69uItn3BCl//bqIHGjwWJRwaUrQkZ2
	3kBIkouwUnCo7ys4wboWVQKTFWI1Qb3oZ3bf7/lbI9tB9DJyLNhVglyXMBGhEYU4pfCORrIMVCc
	6ovso7e3dCXO4J3Jmo2lZFcSt2YMDOsSxU/n//LVZzymoztcBtTNYWkY7hLLegBx1yBViziapev
	LNbxBcgoSzEQZtKe3iBDWAeMCweNr4I/1jkYEr7LBY8rKLrJFk4iCDOdmDPERLOknHU6h2tLAsU
	IbNCJuFSLAwzWwyBvO3PPiS2X8+JA1t/9CYAaXzt90DsbmTvH+H/UnjFow==
X-Received: by 2002:a05:6000:4b15:b0:4c3:5e14:c4 with SMTP id ffacd0b85a97d-4e33cc9ca7cmr2718299f8f.11.1796974857970;
        Thu, 10 Dec 2026 23:40:57 -0800 (PST)
Received: from PWS-DIONISIO-SW.powersoft.it ([151.40.37.34])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b1d99sm3678172f8f.11.2026.12.10.23.40.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:40:57 -0800 (PST)
From: Michele Dionisio <michele.dionisio@gmail.com>
To: netdev@vger.kernel.org
Cc: Sowmini Varadhan <sowmini.varadhan@oracle.com>,
	Michele Dionisio <michele.dionisio@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [RFC net-next 3/4] selftests: net: add test for arp_link_answer_broadcast
Date: Fri, 11 Dec 2026 08:40:45 +0100
Message-ID: <20261211074049.10123-4-michele.dionisio@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211074049.10123-1-michele.dionisio@gmail.com>
References: <20261211074049.10123-1-michele.dionisio@gmail.com>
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

Add a selftest for the new net.ipv4.conf.*.arp_link_answer_broadcast
sysctl.  A device under test with a link-local address (scope link) and
a global address is connected to a peer through a veth pair.  The peer
resolves each address and the destination MAC of the ARP reply is
captured with tcpdump.

The test checks that:
 - with the sysctl off (default), the reply is unicast;
 - with the sysctl on the interface, the reply for the scope link
   address is broadcast;
 - with the sysctl on the interface, the reply for the global address is
   still unicast;
 - with the sysctl set on "all", the reply for the scope link address is
   broadcast;
 - the peer takes the broadcast reply to its own request as a
   confirmation of reachability: its neighbour entry for the DUT is
   REACHABLE after the ping.

The test is skipped if the sysctl is not available.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Michele Dionisio <michele.dionisio@gmail.com>
---
 tools/testing/selftests/net/Makefile          |   1 +
 .../net/arp_link_answer_broadcast.sh          | 216 ++++++++++++++++++
 2 files changed, 217 insertions(+)
 create mode 100755 tools/testing/selftests/net/arp_link_answer_broadcast.sh

diff --git a/tools/testing/selftests/net/Makefile b/tools/testing/selftests/net/Makefile
index 875ce04438149..c253eed9f462c 100644
--- a/tools/testing/selftests/net/Makefile
+++ b/tools/testing/selftests/net/Makefile
@@ -9,6 +9,7 @@ CFLAGS += -I../
 TEST_PROGS := \
 	altnames.sh \
 	amt.sh \
+	arp_link_answer_broadcast.sh \
 	arp_ndisc_evict_nocarrier.sh \
 	arp_ndisc_untracked_subnets.sh \
 	bareudp.sh \
diff --git a/tools/testing/selftests/net/arp_link_answer_broadcast.sh b/tools/testing/selftests/net/arp_link_answer_broadcast.sh
new file mode 100755
index 0000000000000..620d01e062bd8
--- /dev/null
+++ b/tools/testing/selftests/net/arp_link_answer_broadcast.sh
@@ -0,0 +1,216 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# Test sysctl net.ipv4.conf.*.arp_link_answer_broadcast.
+#
+# Two namespaces are connected by a veth pair. The device under test (DUT)
+# has a link-local address (169.254.0.0/16, scope link) and a global address
+# on the veth. The peer sends ARP requests for each of them (triggered by a
+# ping) and the destination MAC of the ARP reply is captured on the peer:
+#
+#   arp_link_answer_broadcast=0: replies are unicast to the requester
+#   arp_link_answer_broadcast=1: the reply for the scope link address is
+#                                sent to the broadcast address (RFC 3927
+#                                section 2.5), the reply for the global
+#                                address is still unicast
+#
+# The peer must also take a broadcast reply to its own request as a
+# confirmation of reachability: its neighbour entry for the DUT must be
+# REACHABLE after the ping, not STALE/DELAY.
+
+source lib.sh
+
+ALL_TESTS="
+	test_default_unicast
+	test_enabled_link_broadcast
+	test_enabled_global_unicast
+	test_enabled_via_all
+	test_bcast_reply_confirms_reachability
+"
+
+DUT_IF=veth-dut
+PEER_IF=veth-peer
+DUT_LL_ADDR=169.254.1.1
+PEER_LL_ADDR=169.254.1.2
+DUT_GL_ADDR=10.0.10.1
+PEER_GL_ADDR=10.0.10.2
+BCAST_MAC=ff:ff:ff:ff:ff:ff
+
+TCPDUMP_OUT=
+TCPDUMP_ERR=
+
+cleanup()
+{
+	cleanup_all_ns
+	rm -f "$TCPDUMP_OUT" "$TCPDUMP_ERR"
+}
+
+setup()
+{
+	setup_ns DUT_NS PEER_NS
+
+	ip -n "$DUT_NS" link add name "$DUT_IF" type veth \
+		peer name "$PEER_IF" netns "$PEER_NS"
+
+	ip -n "$DUT_NS" addr add "$DUT_LL_ADDR"/16 dev "$DUT_IF" scope link
+	ip -n "$DUT_NS" addr add "$DUT_GL_ADDR"/24 dev "$DUT_IF"
+	ip -n "$PEER_NS" addr add "$PEER_LL_ADDR"/16 dev "$PEER_IF" scope link
+	ip -n "$PEER_NS" addr add "$PEER_GL_ADDR"/24 dev "$PEER_IF"
+
+	ip -n "$DUT_NS" link set dev "$DUT_IF" up
+	ip -n "$PEER_NS" link set dev "$PEER_IF" up
+
+	TCPDUMP_OUT=$(mktemp)
+	TCPDUMP_ERR=$(mktemp)
+}
+
+dut_sysctl()
+{
+	ip netns exec "$DUT_NS" \
+		sysctl -qw "net.ipv4.conf.$1.arp_link_answer_broadcast=$2"
+	check_err $? "failed to set arp_link_answer_broadcast=$2 on $1"
+}
+
+# Make the peer resolve $1 and print the destination MAC of the first $2
+# ARP replies it received from the DUT, one per line.
+arp_reply_dst_macs()
+{
+	local addr=$1
+	local count=$2
+	local pid
+
+	ip -n "$PEER_NS" neigh flush dev "$PEER_IF"
+	ip -n "$DUT_NS" neigh flush dev "$DUT_IF"
+
+	: > "$TCPDUMP_OUT"
+	: > "$TCPDUMP_ERR"
+	ip netns exec "$PEER_NS" tcpdump -nelt -c "$count" -i "$PEER_IF" \
+		"arp and arp[7] == 2 and src host $addr" \
+		> "$TCPDUMP_OUT" 2> "$TCPDUMP_ERR" &
+	pid=$!
+
+	if ! busywait "$BUSYWAIT_TIMEOUT" grep -q listening "$TCPDUMP_ERR"; then
+		kill "$pid" 2>/dev/null
+		return 1
+	fi
+
+	ip netns exec "$PEER_NS" ping -c 1 -W 1 "$addr" &> /dev/null
+
+	if ! busywait "$BUSYWAIT_TIMEOUT" \
+		bash -c "! kill -0 $pid 2>/dev/null"; then
+		kill "$pid" 2>/dev/null
+		return 1
+	fi
+	wait "$pid" 2>/dev/null
+
+	# with -t: "<src mac> > <dst mac>, ethertype ARP ..."
+	awk '{ sub(",", "", $3); print $3 }' "$TCPDUMP_OUT"
+}
+
+check_reply_dst()
+{
+	local addr=$1
+	local expect=$2
+	local peer_mac dst
+
+	peer_mac=$(ip -n "$PEER_NS" link show dev "$PEER_IF" | \
+		   awk '/link\/ether/ { print $2 }')
+
+	dst=$(arp_reply_dst_macs "$addr" 1)
+	check_err $? "no ARP reply captured for $addr"
+
+	case "$expect" in
+	broadcast)
+		[[ "$dst" == "$BCAST_MAC" ]]
+		check_err $? "ARP reply for $addr sent to $dst, expected broadcast"
+		;;
+	unicast)
+		[[ "$dst" == "$peer_mac" ]]
+		check_err $? "ARP reply for $addr sent to $dst, expected $peer_mac"
+		;;
+	esac
+}
+
+test_default_unicast()
+{
+	RET=0
+
+	dut_sysctl "$DUT_IF" 0
+	dut_sysctl all 0
+
+	check_reply_dst "$DUT_LL_ADDR" unicast
+
+	log_test "arp_link_answer_broadcast=0: link-local reply is unicast"
+}
+
+test_enabled_link_broadcast()
+{
+	RET=0
+
+	dut_sysctl "$DUT_IF" 1
+	dut_sysctl all 0
+
+	check_reply_dst "$DUT_LL_ADDR" broadcast
+
+	log_test "arp_link_answer_broadcast=1: link-local reply is broadcast"
+}
+
+test_enabled_global_unicast()
+{
+	RET=0
+
+	dut_sysctl "$DUT_IF" 1
+	dut_sysctl all 0
+
+	check_reply_dst "$DUT_GL_ADDR" unicast
+
+	log_test "arp_link_answer_broadcast=1: global address reply is unicast"
+}
+
+test_enabled_via_all()
+{
+	RET=0
+
+	dut_sysctl "$DUT_IF" 0
+	dut_sysctl all 1
+
+	check_reply_dst "$DUT_LL_ADDR" broadcast
+
+	log_test "arp_link_answer_broadcast=1 on all: link-local reply is broadcast"
+}
+
+test_bcast_reply_confirms_reachability()
+{
+	local state
+
+	RET=0
+
+	dut_sysctl "$DUT_IF" 1
+	dut_sysctl all 0
+
+	check_reply_dst "$DUT_LL_ADDR" broadcast
+
+	# without confirmation the entry would be STALE, or DELAY once the
+	# ping has used it
+	state=$(ip -n "$PEER_NS" neigh show "$DUT_LL_ADDR" dev "$PEER_IF" | \
+		awk '{ print $NF }')
+	[[ "$state" == REACHABLE ]]
+	check_err $? "neighbour $DUT_LL_ADDR is $state on the peer, expected REACHABLE"
+
+	log_test "broadcast reply to our request confirms reachability"
+}
+
+require_command tcpdump
+
+if [[ ! -e /proc/sys/net/ipv4/conf/all/arp_link_answer_broadcast ]]; then
+	echo "SKIP: net.ipv4.conf.all.arp_link_answer_broadcast not available"
+	exit "$ksft_skip"
+fi
+
+trap cleanup EXIT
+
+setup
+
+tests_run
+
+exit "$EXIT_STATUS"
