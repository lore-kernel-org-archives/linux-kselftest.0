Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812697;
	b=MJzcQeH6sFLc9RvTe4coBmvrUSJb5JXXTNRbtJa23hz1YiN9ECjZ2kNkxFniPwemp1Bc
	 7fCSnxmF8ImSoA2RT0kJlROfym4eLhqC/MsREgqoHF/wD9+XxL3j3kmTJysf594dvYnZ5
	 QKeE8D8cPypLu6b/43nxyHghfVJrVsI1uvK24mnP1F//9iY/mgdn8u+mpncaG4wvuuYHy
	 MhniAOMX6fWeCyrSqZI78rl90Wt5mGXkIyucgVtb4az90JEqzhobsKF8wC4vdFOCdUvfE
	 a9c99QJfPBxsnj9OHUE4hgN3kgO130BzvzQSUVJytTc4zjQ1uo6mN9EgCvtbV0sbcVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812697;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=hqtt0pq8vgmS5JHtLBKjaEiHBSiJmQLRV0+3xfwjc1E=;
	b=wp4zNo3zNkqavuLbiW8j9vqDzNd0XK7KDSJAq0A8IeMCh42aOWERoziYSYxuStitRagh
	 S9vDi0dcszRAr1gsGBndoVPxECUqcZu645gzW6iGnY7+340FS25Xoz96ak1UAF7Etv2Nw
	 u7UCPVRR5cYbmtrvu87pNYv0bEAHpBiHKDJKJkqXfxI/XfIc95tm///YnrobPuQ3nd9D2
	 KTpa2M/9Uo2N1gV7HcfpPPjeOFWPy21tR2eGsS5uZBcfgxBr0tOyALdQkcniMkiZM0nEA
	 TU16EMM8Pb9LK/Tzp1oJGkociNAtU0uGlPnbDH1kBXNdEPImhFruUg4WZB1y4GIHAGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=bggoCWYg;
	arc=none smtp.remote-ip=195.10.208.51
Received: from mout-b-206.mailbox.org (mout-b-206.mailbox.org [195.10.208.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E90FE606A330;
	Wed,  9 Dec 2026 10:38:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E90FE606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=bggoCWYg
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-206.mailbox.org (Postfix) with ESMTPS id 4jkskF02bwzby;
	Wed, 09 Dec 2026 11:38:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796812693;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hqtt0pq8vgmS5JHtLBKjaEiHBSiJmQLRV0+3xfwjc1E=;
	b=bggoCWYgE5rUMT5E6BfpcvF/FO+RA9hFWZDNGKlpzQk4AT+2wvVNNMIA85ZLVj49i9cgZM
	uLzMFZqWZ2eKfqfcRpq5Q/0fSVIdtId0rSwLraOZDF2sxEgWmnQZSqqBBzxvCW84ykYJ7Q
	+kIgpqCcLTOJ5PqHvcpF4fGz3MJJNZUygJfx4AsXg7aPTvj3BA8MIsJ2WQUxVRRlr9zP3U
	OpaZguq8QBT4fa3r/fHeLytfpIHOOBrGUvxDnfhhVkAnIJz/VLMjkniPJa9dG2Nyeyevo/
	WaNA728dOce0eWrpighks5C7kZxrp+X1eVZ2FyGq4qX1qUl0/NL/Y+euowNktw==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Nicolas Dichtel <nicolas.dichtel@6wind.com>,
	Sabrina Dubroca <sd@queasysnail.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Antonio Quartulli <antonio@mandelbit.com>
Subject: [PATCH ipsec v4 2/2] selftests: net: add a test for xfrm policy removal
Date: Wed,  9 Dec 2026 11:37:53 +0100
Message-ID: <d0446c928d1257025f200b2e71bf8cb5566518da.1796810617.git.ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796810617.git.ralf@mandelbit.com>
References: <cover.1796810617.git.ralf@mandelbit.com>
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
X-Rspamd-Queue-Id: 4jkskF02bwzby

Check that a connected UDP socket that cached its route through an allow
policy stops sending in plaintext once that policy is deleted, deleted
by index, expires or is flushed.

Signed-off-by: Ralf Lici <ralf@mandelbit.com>
Reviewed-by: Nicolas Dichtel <nicolas.dichtel@6wind.com>
---
 tools/testing/selftests/net/Makefile          |   1 +
 tools/testing/selftests/net/config            |   1 +
 .../selftests/net/xfrm_policy_removal.sh      | 236 ++++++++++++++++++
 3 files changed, 238 insertions(+)
 create mode 100755 tools/testing/selftests/net/xfrm_policy_removal.sh

diff --git a/tools/testing/selftests/net/Makefile b/tools/testing/selftests/net/Makefile
index 875ce0443814..5e369d02d8ff 100644
--- a/tools/testing/selftests/net/Makefile
+++ b/tools/testing/selftests/net/Makefile
@@ -139,6 +139,7 @@ TEST_PROGS := \
 	vrf_route_leaking.sh \
 	vrf_strict_mode_test.sh \
 	xfrm_policy.sh \
+	xfrm_policy_removal.sh \
 	xfrm_state.sh \
 # end of TEST_PROGS
 
diff --git a/tools/testing/selftests/net/config b/tools/testing/selftests/net/config
index 3e7ce41bd64d..d7e135046de2 100644
--- a/tools/testing/selftests/net/config
+++ b/tools/testing/selftests/net/config
@@ -18,6 +18,7 @@ CONFIG_DUMMY=y
 CONFIG_GENEVE=m
 CONFIG_GTP=m
 CONFIG_IFB=y
+CONFIG_INET6_ESP=y
 CONFIG_INET_DIAG=y
 CONFIG_INET_ESP=y
 CONFIG_INET_ESP_OFFLOAD=y
diff --git a/tools/testing/selftests/net/xfrm_policy_removal.sh b/tools/testing/selftests/net/xfrm_policy_removal.sh
new file mode 100755
index 000000000000..bbd8e67d57ff
--- /dev/null
+++ b/tools/testing/selftests/net/xfrm_policy_removal.sh
@@ -0,0 +1,236 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# Test that removing an xfrm policy invalidates the routes that sockets
+# cached while it was in place.
+#
+# An allow policy without templates exempts UDP to one port from an ESP
+# policy with a lower priority. A connected UDP socket sends a datagram
+# through the allow policy, caching a plain route, then the allow policy is
+# deleted, deleted by index, expires or is flushed, and the socket sends
+# again. The datagrams sent after the removal must be encrypted, as counted
+# by the SA. For the flush, the output default is block instead of the ESP
+# policy, so these sends must fail.
+
+source lib.sh
+
+NS=""
+SRC=""
+DST=""
+PORT=5002
+COUNT=10
+KEY=0x0102030405060708090a0b0c0d0e0f1011121314
+
+cleanup() {
+	stop_sender
+	cleanup_all_ns
+}
+
+trap cleanup EXIT
+
+# setup creates the namespace, a dummy device with the IPv$1 sender
+# address and the state and policies for removal $2. It returns
+# $ksft_skip if the system lacks something the test needs, and fails if
+# a policy is rejected.
+setup() {
+	local family=$1
+	local mode=$2
+	local addr=(10.0.0.1/24)
+	local limit=()
+
+	SRC=10.0.0.1
+	DST=10.0.0.2
+	if [ "$family" = 6 ]; then
+		SRC=2001:db8::1
+		DST=2001:db8::2
+		addr=(2001:db8::1/64 nodad)
+	fi
+
+	setup_ns NS || return "$ksft_skip"
+	# The datagrams only need to leave the sender: a dummy device drops
+	# them and needs no neighbour resolution for the peer.
+	ip -n "$NS" link add dummy0 type dummy || return "$ksft_skip"
+	# No link-local address: adding its routes would advance the route
+	# generation and hide a missing invalidation.
+	ip -n "$NS" link set dummy0 addrgenmode none
+	ip -n "$NS" link set dummy0 up
+	ip -n "$NS" addr add "${addr[@]}" dev dummy0
+
+	# The SA that the ESP policy requires. Its packet counter tells
+	# which datagrams were encrypted.
+	ip -n "$NS" xfrm state add src "$SRC" dst "$DST" proto esp spi 0x1000 \
+		reqid 1 mode transport aead 'rfc4106(gcm(aes))' "$KEY" 128 ||
+		return "$ksft_skip"
+	if [ "$mode" = flush ]; then
+		# A flush also removes the ESP policy, so rely on the output
+		# default instead.
+		ip -n "$NS" xfrm policy setdefault in accept fwd accept \
+			out block || return "$ksft_skip"
+	else
+		ip -n "$NS" xfrm policy add src "$SRC" dst "$DST" dir out \
+			priority 100 tmpl src "$SRC" dst "$DST" proto esp \
+			reqid 1 mode transport || return 1
+	fi
+	# The allow policy, which takes precedence for the test port.
+	if [ "$mode" = expire ]; then
+		limit=(limit time-hard 3)
+	fi
+	ip -n "$NS" xfrm policy add src "$SRC" dst "$DST" proto udp \
+		dport "$PORT" dir out priority 10 action allow "${limit[@]}" ||
+		return 1
+}
+
+# sender runs in the namespace and keeps one UDP socket connected to
+# $1 port $2, so that the route it caches survives across the removal.
+# For each count it reads, it sends that many datagrams and prints how
+# many sends failed.
+# shellcheck disable=SC2329 # run in the namespace through declare -f
+sender() {
+	local fails
+	local n
+	local i
+
+	exec 3>"/dev/udp/$1/$2" || exit 1
+	while read -r n; do
+		fails=0
+		for ((i = 0; i < n; i++)); do
+			echo >&3 2>/dev/null || fails=$((fails + 1))
+		done
+		echo "$fails"
+	done
+}
+
+start_sender() {
+	coproc SENDER {
+		ip netns exec "$NS" bash -c \
+			"$(declare -f sender); sender $DST $PORT"
+	}
+}
+
+stop_sender() {
+	if [ -n "$SENDER_PID" ]; then
+		kill "$SENDER_PID" 2>/dev/null
+		wait "$SENDER_PID" 2>/dev/null
+	fi
+}
+
+send_datagrams() {
+	local fails
+
+	# Ask the sender for $1 datagrams
+	echo "$1" >&"${SENDER[1]}" || return 1
+	# and print how many of its sends failed.
+	read -r -t 5 fails <&"${SENDER[0]}" || return 1
+	echo "$fails"
+}
+
+# sa_packets prints the number of packets that the SA has encrypted.
+sa_packets() {
+	ip -n "$NS" -s xfrm state |
+		sed -nE 's/^\s*[0-9]+\(bytes\), ([0-9]+)\(packets\)$/\1/p'
+}
+
+# sent_encrypted sends one datagram and succeeds if the SA encrypted it.
+# shellcheck disable=SC2329 # called through slowwait
+sent_encrypted() {
+	local esp
+
+	esp=$(sa_packets)
+	send_datagrams 1 >/dev/null
+	[ "$(sa_packets)" -gt "$esp" ]
+}
+
+# allow_policy_gone succeeds once the allow policy is no longer installed.
+allow_policy_gone() {
+	! ip -n "$NS" xfrm policy list dir out | grep -q "dport $PORT"
+}
+
+remove_allow_policy() {
+	local mode=$1
+	local index
+
+	case $mode in
+	delete)
+		ip -n "$NS" xfrm policy delete src "$SRC" dst "$DST" \
+			proto udp dport "$PORT" dir out
+		;;
+	index)
+		index=$(ip -n "$NS" -s xfrm policy list dir out |
+			grep -A1 "dport $PORT" |
+			sed -nE 's/.* index ([0-9]+) .*/\1/p')
+		ip -n "$NS" xfrm policy delete dir out index "$index"
+		;;
+	expire)
+		slowwait 10 allow_policy_gone
+		;;
+	flush)
+		ip -n "$NS" xfrm policy flush
+		;;
+	esac
+	allow_policy_gone
+}
+
+run_test() {
+	local family=$1
+	local mode=$2
+	local name="IPv$family: send after $3"
+	local plain
+	local fails
+	local sent
+	local esp
+	local ret
+
+	RET=0
+
+	setup "$family" "$mode"
+	ret=$?
+	if [ "$ret" = "$ksft_skip" ]; then
+		log_test_skip "$name"
+		cleanup_all_ns
+		return
+	elif [ "$ret" != 0 ]; then
+		check_err 1 "a policy was rejected"
+		log_test "$name"
+		cleanup_all_ns
+		return
+	fi
+
+	start_sender
+	fails=$(send_datagrams 1)
+	check_err $? "the sender did not answer"
+	check_err "$fails" "the datagram through the allow policy failed"
+	esp=$(sa_packets)
+	check_err "$esp" "the allow policy did not apply"
+
+	remove_allow_policy "$mode"
+	check_err $? "the allow policy was not removed"
+	if [ "$mode" = expire ]; then
+		# An IPv6 expiry invalidates the routes from a work item
+		slowwait 5 sent_encrypted
+		esp=$(sa_packets)
+	fi
+
+	fails=$(send_datagrams "$COUNT")
+	check_err $? "the sender did not answer"
+	if [ "$mode" = flush ]; then
+		sent=$((COUNT - fails))
+		check_err "$sent" "$sent of $COUNT datagrams not blocked"
+	else
+		plain=$((COUNT - fails - $(sa_packets) + esp))
+		check_err "$fails" "$fails of $COUNT sends failed"
+		check_err "$plain" \
+			"$plain of $COUNT datagrams sent in plaintext"
+	fi
+
+	log_test "$name"
+	cleanup
+}
+
+for family in 4 6; do
+	run_test "$family" delete "policy deletion"
+	run_test "$family" index "policy deletion by index"
+	run_test "$family" expire "policy expiry"
+	run_test "$family" flush "policy flush"
+done
+
+exit "$EXIT_STATUS"
-- 
2.56.1

