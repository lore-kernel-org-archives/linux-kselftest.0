Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489077;
	b=fW4bCDjDS1Fub50/TU7LtI4UVO9wBdgiwd6hZ8/7tG8fHanFqJiBYQgvIO99ky7z2t1M
	 jIItG//Zo89C7gB+lHQf6Sc/rAhjxG2ZN4QBh8+WxmtgINYsvE8MH9TtoIzqS/L93xW+J
	 nu9vM9ykvdAXj90KGLoQuKSsHWo3LYzTssr/U6Mb7nISyiwg6HUmk0I7CK0OyLmAnO4vc
	 7q60vYVZMBX1gkcNWjvNr6KK9MAoKquHt4karE2W8GFq+jHG/2FpVriR0bxMlJIP+1KUZ
	 pXyTmaqG1DbznDAcSG/SnyZRDfd6v4ypI4uxlW4RpFVsZoDszT8zZnQfuaLGWny0jWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=b8uJj9vc8ltKWtSYeeyWR8cRLxNmVlXkHTBKJIUnKYY=;
	b=5UDCXEIukYIczFKzaqjf2+wcgntlChoSLEnm8+y4U5hZVTWqb1xXnE2B0q+1S87tvdGC
	 S0Xgc5SGnJxBJS/FKm4NubBIuMOEhUltfttz6obLLuTK9JAOtnYqrjLxECt0ztqMDLQgl
	 Fh8LJMhSv/aKfvHKbEzLRx8VztOinJubEi7JFg/L3vZhu1FZNBcMlMP+p8O6X3dqO9CPQ
	 3XitqwHrWSqyRoWZdQmr4G6HMuEU3IPJX+hRw0yy+2pzrQwePD4ixWtXM2FZuT+P/nLpk
	 3piI3eedhr1YFP0RD2m4rYomWOuDf1B8G6bbYIBPJ3/Qy3kP+PwvCmnaYzF9xeGhOkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--starchang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ecmclfty;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33BA7606A321
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 06:31:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33BA7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--starchang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ecmclfty
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-57fc242db57so286956b6e.2
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 22:31:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797489076; x=1798093876; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b8uJj9vc8ltKWtSYeeyWR8cRLxNmVlXkHTBKJIUnKYY=;
        b=ecmclftyCtonVfZJb1rinnrnvua/5FTdrjGvGUdIA0+CY/1iNS4Ll9LCVIArZanjQu
         ERB7JNCOIDcPd683z4bwh7s4TwOsKHHgGKHSvbUN3CKO8eblAuTIwm2qgRm9Qiup/CPD
         +9bzUTCqarkxRtzscyVERLEO2owPnnMgQKkFdZLl3JyR7tuwfafDF4PY8aVP+ACcSvgn
         e903oi0mgsHCocNwVOrisJYLBAdafVGOvFm1Cmclvo8HbPFYThzdRF0ApGkHtBeX1Vq+
         CslDZ33CEKeuPGwQcAFXElzfRocw5kW7ZKlvSs/wn7Eyb4gOhZTTKkOChWH/wLjA1xwu
         bdKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489076; x=1798093876;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b8uJj9vc8ltKWtSYeeyWR8cRLxNmVlXkHTBKJIUnKYY=;
        b=LwERBRJm2rFmaHu438QaMSK8xq81eYFA/5twTcOIs5xpuqX/AdAyBPySEblNDEITgU
         aRjGt6wE9O7tVgav38K1/MLsscV8uTuvheSZ8BX5AcmF2bQgCRg79liB3tFhguW5vNdI
         a3MyZrHSfsK7mLoDN4/WDQof0P4U1L5omLBtqcsMxr9zTcs3L6cpbxA7ezp41r+o7Vu1
         UuBPHE4jersoP8YUU3RhUoKvVaPPiXx2gVAH1/OhsktA2ebZ8I7MgcQlqs75EL798rES
         4sic6gbQogkH1nJt1V7Bf4d+ea7KvjwdoTnV0uSKFHRbmKrllQDaY7qYw6LMaCTf27dS
         DcTw==
X-Forwarded-Encrypted: i=1; AL+hErFzrEMcIxz5bj/b7IVSOUhSPYsQ46U1BX2pyStfI8BPYm2dBZaSqdtuYeok/nQ2RzqMXKuLODJCTcJlmVNeQrI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6uY8W8vk+QRIPJlDd11ULXo9PKXe1HZgAaJzILB1TQF/g2Z/f
	RV49eud0jxdCjEGjEFStMKWoV7+j7YfUgAMv5Vyw07L1cvoV5CwmiH8hp85w/Ax63WDQLUjS+vv
	FVwj1gtICVn5S3xqlKA==
X-Received: from jafm6-n1.prod.google.com ([2002:a05:6638:8c46:10b0:624:94c5:dc69])
 (user=starchang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:179f:b0:573:4ad5:7e4d with SMTP id 5614622812f47-582730cb554mr497711b6e.35.1797489075841;
 Wed, 16 Dec 2026 22:31:15 -0800 (PST)
Date: Thu, 17 Dec 2026 06:31:05 +0000
In-Reply-To: <20261217063105.1117356-1-starchang@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217063105.1117356-1-starchang@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217063105.1117356-3-starchang@google.com>
Subject: [PATCH net-next v9 2/2] selftests: net: Add arp_no_learn_l2_multicast test
From: Star Chang <starchang@google.com>
To: netdev@vger.kernel.org
Cc: "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, David Ahern <dsahern@kernel.org>, 
	Ido Schimmel <idosch@nvidia.com>, Andrew Lunn <andrew+netdev@lunn.ch>, Julian Anastasov <ja@ssi.bg>, 
	Donald Hunter <donald.hunter@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
	Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Check that with the knob cleared a broadcast gratuitous ARP updates an
existing entry, and that with net.ipv4.conf.<dev>.arp_no_learn_l2_multicast
set:
 - a broadcast gratuitous ARP does not change an existing entry,
 - a broadcast request for a local address is still answered, and
   neither changes nor creates an entry for the sender,
 - a unicast reply to our own request is still learned.

The settings in conf/{all,default} that affect these checks are cleared
in both namespaces, so the results do not depend on the host.

Signed-off-by: Star Chang <starchang@google.com>
---
 tools/testing/selftests/net/Makefile          |   1 +
 .../net/arp_no_learn_l2_multicast.sh          | 185 ++++++++++++++++++
 2 files changed, 186 insertions(+)
 create mode 100755 tools/testing/selftests/net/arp_no_learn_l2_multicast.sh

diff --git a/tools/testing/selftests/net/Makefile b/tools/testing/selftests/net/Makefile
index 5c9bec88f8c..e85134c884b 100644
--- a/tools/testing/selftests/net/Makefile
+++ b/tools/testing/selftests/net/Makefile
@@ -11,6 +11,7 @@ TEST_PROGS := \
 	amt.sh \
 	arp_ndisc_evict_nocarrier.sh \
 	arp_ndisc_untracked_subnets.sh \
+	arp_no_learn_l2_multicast.sh \
 	bareudp.sh \
 	big_tcp.sh \
 	big_tcp_tunnels.sh \
diff --git a/tools/testing/selftests/net/arp_no_learn_l2_multicast.sh b/tools/testing/selftests/net/arp_no_learn_l2_multicast.sh
new file mode 100755
index 00000000000..a15fcb426e8
--- /dev/null
+++ b/tools/testing/selftests/net/arp_no_learn_l2_multicast.sh
@@ -0,0 +1,185 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# Check that with arp_no_learn_l2_multicast set, ARP packets received in
+# link-layer broadcast frames do not change neighbour entries, while
+# requests for local addresses are still answered and unicast replies
+# are still learned.
+#
+#   victim (veth0, 192.0.2.2) <-> attacker (veth1, uses gateway 192.0.2.1)
+
+source lib.sh
+
+VICTIM_ADDR=192.0.2.2
+GW_ADDR=192.0.2.1
+GW_MAC=02:00:00:00:00:01
+ATTACKER_MAC=02:00:00:00:00:66
+
+ret=0
+
+cleanup()
+{
+	cleanup_ns "${VICTIM_NS}" "${ATTACKER_NS}"
+}
+
+setup()
+{
+	local conf knob ns
+
+	setup_ns VICTIM_NS ATTACKER_NS || exit "$ksft_skip"
+
+	if ! ip netns exec "${VICTIM_NS}" sysctl -q \
+		net.ipv4.conf.all.arp_no_learn_l2_multicast >/dev/null 2>&1; then
+		echo "SKIP: arp_no_learn_l2_multicast is not supported"
+		exit "$ksft_skip"
+	fi
+
+	# A new netns may inherit conf/{all,default} from init_net, and the
+	# veth devices inherit conf/default. Clear the knobs that affect the
+	# checks below so that host settings cannot change the results.
+	for ns in "${VICTIM_NS}" "${ATTACKER_NS}"; do
+		for conf in all default; do
+			for knob in arp_no_learn_l2_multicast drop_gratuitous_arp \
+				    arp_ignore arp_filter; do
+				ip netns exec "${ns}" \
+					sysctl -qw "net.ipv4.conf.${conf}.${knob}=0"
+			done
+		done
+	done
+
+	ip link add veth0 netns "${VICTIM_NS}" type veth \
+		peer name veth1 netns "${ATTACKER_NS}"
+	ip -n "${VICTIM_NS}" addr add "${VICTIM_ADDR}/24" dev veth0
+	ip -n "${VICTIM_NS}" link set veth0 up
+	ip -n "${ATTACKER_NS}" link set veth1 address "${ATTACKER_MAC}"
+	ip -n "${ATTACKER_NS}" addr add "${GW_ADDR}/24" dev veth1
+	ip -n "${ATTACKER_NS}" link set veth1 up
+}
+
+set_knob()
+{
+	ip netns exec "${VICTIM_NS}" \
+		sysctl -qw net.ipv4.conf.veth0.arp_no_learn_l2_multicast="$1"
+}
+
+seed_gw()
+{
+	ip -n "${VICTIM_NS}" neigh replace "${GW_ADDR}" lladdr "${GW_MAC}" \
+		dev veth0 nud stale
+}
+
+gw_lladdr()
+{
+	ip -n "${VICTIM_NS}" neigh show "${GW_ADDR}" dev veth0 | \
+		awk '{for (i = 1; i < NF; i++) if ($i == "lladdr") print $(i + 1)}'
+}
+
+check_lladdr()
+{
+	local desc=$1
+	local expected=$2
+	local got
+
+	got=$(gw_lladdr)
+	if [ "${got}" = "${expected}" ]; then
+		echo "TEST: ${desc} [ OK ]"
+	else
+		echo "TEST: ${desc} [FAIL] (got '${got}', expected '${expected}')"
+		ret=1
+	fi
+}
+
+# Gratuitous ARP (sip == tip), which overrides an existing entry regardless of
+# locktime when it is accepted. The exit status is not checked: the arping
+# variants differ there (Thomas Habets' arping exits 1 when no reply comes
+# back), so the knob=0 test serves as the positive control instead.
+send_garp()
+{
+	ip netns exec "${ATTACKER_NS}" \
+		arping -A -c1 -I veth1 "${GW_ADDR}" >/dev/null 2>&1
+	# A fixed delay, since the negative checks wait for an update that
+	# must not happen
+	sleep 0.5
+}
+
+test_disabled()
+{
+	set_knob 0
+	seed_gw
+	send_garp
+	check_lladdr "knob disabled: broadcast ARP updates entry" \
+		"${ATTACKER_MAC}"
+}
+
+test_bcast_garp_ignored()
+{
+	set_knob 1
+	seed_gw
+	send_garp
+	check_lladdr "broadcast ARP does not update entry" "${GW_MAC}"
+}
+
+test_bcast_request_answered()
+{
+	local desc="broadcast request for local address is answered"
+
+	set_knob 1
+	seed_gw
+	if ip netns exec "${ATTACKER_NS}" \
+		arping -c1 -w2 -I veth1 "${VICTIM_ADDR}" >/dev/null 2>&1; then
+		echo "TEST: ${desc} [ OK ]"
+	else
+		echo "TEST: ${desc} [FAIL]"
+		ret=1
+	fi
+	check_lladdr "broadcast request does not update entry" "${GW_MAC}"
+}
+
+test_bcast_request_no_create()
+{
+	local desc="broadcast request does not create entry"
+
+	set_knob 1
+	ip -n "${VICTIM_NS}" neigh flush dev veth0
+	# The reply shows that the victim processed the request
+	if ! ip netns exec "${ATTACKER_NS}" \
+		arping -c1 -w2 -I veth1 "${VICTIM_ADDR}" >/dev/null 2>&1; then
+		echo "TEST: ${desc} [FAIL] (no reply)"
+		ret=1
+	elif [ -n "$(ip -n "${VICTIM_NS}" neigh show "${GW_ADDR}" dev veth0)" ]; then
+		echo "TEST: ${desc} [FAIL]"
+		ret=1
+	else
+		echo "TEST: ${desc} [ OK ]"
+	fi
+}
+
+test_unicast_reply_learned()
+{
+	set_knob 1
+	ip -n "${VICTIM_NS}" neigh flush dev veth0
+	ip netns exec "${VICTIM_NS}" ping -c1 -W2 "${GW_ADDR}" >/dev/null 2>&1
+	check_lladdr "unicast reply is learned" "${ATTACKER_MAC}"
+}
+
+if [ "$(id -u)" -ne 0 ]; then
+	echo "SKIP: Need root privileges"
+	exit "$ksft_skip"
+fi
+
+if [ ! -x "$(command -v arping)" ]; then
+	echo "SKIP: Could not run test without arping tool"
+	exit "$ksft_skip"
+fi
+
+trap cleanup EXIT
+setup
+
+# Positive control first: without the knob, broadcast ARP does update entries
+test_disabled
+test_bcast_garp_ignored
+test_bcast_request_answered
+test_bcast_request_no_create
+test_unicast_reply_learned
+
+exit "${ret}"
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

