Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797193952;
	b=bnFT2dRe0MyGNeHhQrySPxCsyZAGlqw2ySncaCVpNIzp7SOCoIQfhMPLribWWxnIoWHS
	 DDidkRE4ltthve4CPmDLFraGpm3uob3Zj2AZsirgePgetQ+a8U0a/XYW3AYfHu9kwm+fu
	 hUn0AQ4iAwtvALT0l6h1UHCfsAugOg2HRm/boNzSkl05V6ALiUEbd/yKMtyJZpWMBYeFv
	 mHnTP7n0EYnAUzQS92f9f32ae5A0nwWmYYhKKKX4nKH99rnQAjNLTDIdy+zWWUzzuR3jE
	 nO28xJkMVcahHJLtTv3SPAX0NiMWHgv7AKewGs3SozKBfUKAM3MD/6QL/kM0SxKhyWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193952;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3EED47pRhIa2tXq0cj2q4HWBWmoId/5ay5K3nmX/PK8=;
	b=nJpLDGZepEiGv4BSa7XyJtE9e2PoQVL5sFhmmFK9OunqezHW6/mlU1HQ9bYKRyEJDobu
	 YHFKnzzHw97cGOwqR4EKWWO55W61xnbWxw09/DXZi07bOpaXpaoHt8m3l92D77s52LrCN
	 bO6eGoNSrX0f3svvQgB4OCUZWZihDrBJT7lB465eSc36Q8BAXbeGy70VfjydSOFiWZTAR
	 eDUi3mc6YGhXfjWQ4ftC5OJ5f/oYmJYd4zwvE7VJFYDPMT5hc0vbdPeBWJ/HjIRWfZNwX
	 bt/zovkNka3ac+/jDCEOSwKAAeoYT7qtK1FYxKptrVRAdHWLlFmmHrL7e4in5USUAew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BX3PFN6/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F823606A338;
	Sun, 13 Dec 2026 20:32:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BX3PFN6/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797193952;
	b=v4Jrx7PaxX6B0kAEMo+xX1e9Gr436KAZNzbdQ+EIV8iyrbmXAdzg5QtD9b7WA1oeUDfs
	 IPM1dRaQ5WmAMzCT9Z4RkAGOqitSQu0UDDRcnEEH4eA8T5xv/C6rGacXeflyzRkSFeoym
	 Sm+n3WWFBeODJ3qH3gMQo5TatEWRkkyZ3WfL+2BY4+/Qec3LBkW7u3+C/6cWJSwjfHWhp
	 TlptK6yvolrQ6w2FPEqUed1t3ENaz7Bhc9ovcYlAWVdddxaBpYwFXuhbpSA0IfhsmSBhz
	 wfKfdP7eshbTemgG5wGbG+FEGTqMCWmPJuJXwR1YZl2toJK0uf6OEvOJ9BZ/ZT8wBeA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797193952;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3EED47pRhIa2tXq0cj2q4HWBWmoId/5ay5K3nmX/PK8=;
	b=WA1pZKedU1F2COeOBx0+IYDi9k8cPfQ2FUH4BC+0Re5S6gKW5qscxpVMuxrXaRj0jiN5
	 obVTJDWnd31aAbL4H3WbE+MinU83EbSc9IjsyD0N5INSEAznka1wJXN4O/O3GQrCob+Og
	 0lHEb2SPLJpB9Ki7sfwGYvWDxevrH4ZrxBDxMXb1Z96rKkOT5pznAV5Nd+ZRgW9ZBavh+
	 nhdZnG4+vKTT0ZvVYb8k3JyOVXNhgCue59rDdh85as+FagFVgCblwDcYnu+VJoOp1Y06+
	 xouxbL6M4nloTuZV4hDwSJfMBAE/93412XlMkrkkG5TXcKO8KUS/Sw9lQya3gYTDIhw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6C5A91F00936;
	Sun, 13 Dec 2026 20:32:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193952;
	bh=3EED47pRhIa2tXq0cj2q4HWBWmoId/5ay5K3nmX/PK8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BX3PFN6/5TI29Ul0og6LQozSd/lMqzOoxO0MEaVuRDEVE/bSPOylIvledSJMbpasX
	 PYgWcIQazATLLTlNqt6KV1AV0Zr455uT097YR0Ta0K/3mE3fWzfwJByMD06EQ/finz
	 Y8lISmrzn531r3BjXxUmaurhDqvyF19pBf7YNrExXRI6fN0m+/eSHQHu9aRjRwmhm0
	 jupNqa81X3fs1lRgAoWgvexoqYpu9RNMnYCjvHhh5YXDNrJ1HvazFA1b3IIbCoJh2K
	 jRcHRcTK7QZJkQUR3185BTkW6oEPhhwpCBDkC0uWUYBHaq4OWssj+B1bRqFtdMic51
	 jASiS2uMgiXpg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E7787536A6;
	Sun, 13 Dec 2026 20:32:30 +0000 (UTC)
From: Vincent Jardin via B4 Relay <devnull+vjardin.free.fr@kernel.org>
Date: Sun, 13 Dec 2026 21:32:29 +0100
Subject: [PATCH net 2/2] selftests: net: test tunnel metadata after the
 link netns of a device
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
Message-Id: <20261213-vj_udp_tunnel6_md_cache_netns_v1-v1-2-99ce1c07e215@free.fr>
References: <20261213-vj_udp_tunnel6_md_cache_netns_v1-v1-0-99ce1c07e215@free.fr>
In-Reply-To: <20261213-vj_udp_tunnel6_md_cache_netns_v1-v1-0-99ce1c07e215@free.fr>
To: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Vincent Jardin <vjardin@free.fr>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797193949; l=3526;
 i=vjardin@free.fr; s=20260525; h=from:subject:message-id;
 bh=jdFbd7W1sO96Kf5TxOxx0PDExqJ9AVntp89fq5m8ZfE=;
 b=nQCPHka9lVi33NiV9jEDkewucWaheQZbEzt/ro+osC0XZpgnG7b4vaV5cM03TbBFkJaRJRW29
 9uHkEzXV2VsBClEZQgIpitujlKP9E5dl6NQh5xqPmwawB457RGb9/Cz
X-Developer-Key: i=vjardin@free.fr; a=ed25519;
 pk=hppgLeFpGpKOi7LNwGEZ4jOYofJCoGd4Jf1ltAabiLw=
X-Endpoint-Received: by B4 Relay for vjardin@free.fr/20260525 with
 auth_id=871
X-Original-From: Vincent Jardin <vjardin@free.fr>
Reply-To: vjardin@free.fr
Content-Transfer-Encoding: 7bit

From: Vincent Jardin <vjardin@free.fr>

A bareudp device, made in a netns and moved to another, sends from the
first one; a tc tunnel_key action of the second gives it an IPv6 remote.
The first netns is deleted, more netns come and go until its struct net
is freed, then the action is deleted: only KASAN can report the bug.

Signed-off-by: Vincent Jardin <vjardin@free.fr>
---
 tools/testing/selftests/net/Makefile               |  1 +
 tools/testing/selftests/net/udp_tunnel_md_netns.sh | 86 ++++++++++++++++++++++
 2 files changed, 87 insertions(+)

diff --git a/tools/testing/selftests/net/Makefile b/tools/testing/selftests/net/Makefile
index 875ce0443814..57abc7182b4d 100644
--- a/tools/testing/selftests/net/Makefile
+++ b/tools/testing/selftests/net/Makefile
@@ -125,6 +125,7 @@ TEST_PROGS := \
 	tfo_passive.sh \
 	traceroute.sh \
 	txtimestamp.sh \
+	udp_tunnel_md_netns.sh \
 	udpgro.sh \
 	udpgro_bench.sh \
 	udpgro_frglist.sh \
diff --git a/tools/testing/selftests/net/udp_tunnel_md_netns.sh b/tools/testing/selftests/net/udp_tunnel_md_netns.sh
new file mode 100755
index 000000000000..f896df71afb9
--- /dev/null
+++ b/tools/testing/selftests/net/udp_tunnel_md_netns.sh
@@ -0,0 +1,86 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Vincent Jardin <vjardin@free.fr>, Free Mobile
+#
+# A bareudp device that is made in the netns "under" and lives in the netns
+# "over" sends from "under". In "over", a tc tunnel_key action gives its
+# packets an IPv6 remote. "under" goes first, then the action: the tunnel
+# metadata of the action must not have kept a route of "under".
+
+# shellcheck disable=SC2154
+source lib.sh
+
+PORT=6635
+PACKETS=3
+ROUNDS=3
+
+tx_packets()
+{
+	ip netns exec "$over" cat /sys/class/net/bareudp0/statistics/tx_packets
+}
+
+setup()
+{
+	setup_ns under over || return
+
+	ip -n "$under" link add d0 type dummy
+	ip -n "$under" link set d0 up
+	ip -n "$under" addr add 2001:db8:1::1/64 dev d0 nodad
+
+	if ! ip -n "$under" link add bareudp0 type bareudp dstport "$PORT" \
+			ethertype ip; then
+		echo "SKIP: no bareudp device (kernel or iproute2)"
+		return "$ksft_skip"
+	fi
+	ip -n "$under" link set bareudp0 netns "$over" || return
+	ip -n "$over" link set bareudp0 up
+
+	ip -n "$over" link add t0 type dummy
+	ip -n "$over" link set t0 up
+	ip -n "$over" addr add 10.1.0.1/24 dev t0
+	tc -n "$over" qdisc add dev t0 clsact
+	tc -n "$over" filter add dev t0 egress protocol ip flower \
+		action tunnel_key set src_ip 2001:db8:1::1 \
+			dst_ip 2001:db8:1::2 id 1 \
+		action mirred egress redirect dev bareudp0
+}
+
+## Main
+
+require_command tc
+
+trap cleanup_all_ns EXIT
+
+setup
+ret=$?
+if (( ret == ksft_skip )); then
+	exit "$ksft_skip"
+elif (( ret )); then
+	echo "FAIL: the setup of the test failed"
+	exit "$ksft_fail"
+fi
+
+RET=0
+
+ip netns exec "$over" ping -q -c "$PACKETS" -i 0.2 -W 1 10.1.0.2 > /dev/null
+(( $(tx_packets) >= PACKETS ))
+check_err $? "the tunnel does not send"
+
+cleanup_ns "$under"
+busywait "$BUSYWAIT_TIMEOUT" bash -c \
+	"! ip -n $over link show dev bareudp0 > /dev/null 2>&1"
+check_err $? "the device outlives its link netns"
+
+for ((i = 0; i < ROUNDS; i++)); do
+	setup_ns tmp || break
+	cleanup_ns "$tmp"
+	sleep 2
+done
+
+tc -n "$over" filter del dev t0 egress
+check_err $? "the action is not deleted"
+sleep 2
+
+log_test "Tunnel metadata of a tc action after the link netns of its device"
+
+exit "$EXIT_STATUS"

-- 
2.43.0


