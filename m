Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503849;
	b=d6QfUEb7D6bgVeqPDteVUtqHp9HmIeVDl8QcXTDKq9OBxDtCWMjXZeqL/pETTBC8AS7J
	 w9VkccC33FhiYjpDFA1eRQSjMLaZZwKe45GwvSZltPMgqced4cTgmLpo1date+I/IBn6c
	 k6DQEOYxgmT+yf0Gpii3vXKaVjJr39Q4jxTDQwFnssqoXd1JWpcVSd3OAGMKhTHwMD+NZ
	 YNrmbLY8ywWwoRiqDzIH3aTMdDYQPcbiY45cVa/rQR7xoTqZzoxBl9J9cnx/nqYJE4dbx
	 gIjxYbMXpieJMLW8KjyXzdynn53gcnTSx9qezW32CyNVNnZTVdM9Bi5bAyV89YSNdFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w9MSWk6I372y7vkAvuP4XK5rUcxL4OkXVymJkZ+isjg=;
	b=y4lko/UUDbaNZN4VsIonbIZ/CKSbcVOUmkQBWgb/OzHG3Tarknou3PuWZYoxoNllP8Zz
	 x5mTNzUBahqBFeb0AGWQ/XFoalnflAUoIQGV5sJrzTt77scuEwwhH2gL7mwJrElOMHYyz
	 tKPp/kQSsA+PWPIlxC6Y2nX6am10inunq8DmyezkTm/kR50VjY65G8sfCEO+PPR8Sn6hi
	 qISZ3Gd+ZaQwxEde1YH3RhXmdf52bl6mPvcIotpQgTCjHmLHXbDkU6S87RfXMLD7eSIUR
	 rkpNxgDcF1APWoENYy3nvAxVS65nEOPRPvnE/MigpRuXbvo3Fo5atFI/XZutbyLL84g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=oMGcMTiF;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9575A606A32E
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 10:37:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9575A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=oMGcMTiF
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-9243cfe7ea3so4817736d6.1
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 02:37:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797503847; x=1798108647; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w9MSWk6I372y7vkAvuP4XK5rUcxL4OkXVymJkZ+isjg=;
        b=oMGcMTiFFEYTyE1CVD6WucODcUSX1rQLT6T7QvRCA29C5oGgTeNcF0r6aLhSnF2zvU
         N3TQFeN/aYkq5+ZN71ngExLHvMLv5XudX+EB0m/o+UEFfETZ7kzW/SAkRFPrnD74uW7l
         g/iQDpbMNxXJuZ92a+rFnlkz7uSB/7CoAFaO4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503847; x=1798108647;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w9MSWk6I372y7vkAvuP4XK5rUcxL4OkXVymJkZ+isjg=;
        b=C1U3EAvUQO7hbYdyLUDXHcIfjPMlZX9YG2bOF7esW9o373vkPpx2nBGyB598cLrk1S
         lKWatuQiIFpxRr+26jVbS/rpp+Zu9uBaRjCnfPaVaCTuVbbWuw500yzh/0swDHwPiHQR
         D0ikpZ903T3OTKJMmRv3qIkrlkLZzyiq5Kq0jFXqccaChioZj7k4yNbdI3nC0abSBw5t
         xcdOqJXtEtgod2FnYk/EW2W8LXiIDLCx8Lr3dJGIky0R5EqiKu6DsZJAgRP7vEs9wdzu
         xCJTnUW35kLGBeSopUz8kcSN/PuQbBU0LZTRdW66MZHDW5qqr4zxJ+DVjpBzu+55atB5
         d3xA==
X-Forwarded-Encrypted: i=1; AL+hErG9a2RG6QjwmnbkwvMzm5JADBZULdUZWcUiMyj9k4XcbS+g8tKmgo8BuBrkQP9Ztb1LWs6j0Rh+yNfBlWVO+A8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6bH0cD8ZO3DqjtMKakt0Zv//xsCr3ik0VsfEQ/g/eZTE4cCeC
	lkWCmtxjfD3qF32g4kWmVT1I1CvqHwBDjj9j/WjftZveU2OtqJJo+hClo4Iq89DXZQ==
X-Gm-Gg: AZFdTZcKEaLUPPrsxsl14LZKg5utagDQG6f4QLirmoDYsN/PrZbfXc3JC2+EbxD1CC0
	kP8SLHF2/dbYORBPU5g9hdOrdnoXHkluOncMEjAwHJ2Y/8b0kJfGnVIB8pAlzQf1A5CVHQ/WGDr
	B1m2mC35Nc5p3u8z/RtQBv7vq3QANX4I5dhLgu4chUWNO5hqKsw2G0EbIoAhGw9qlD9GUHCTJFu
	k5uclnCphCbxW1iaar8BgteV7a1/kTzC56eK+ibzAOeEDo6qx5blizlYk9t5AKKclguz0qW0Fvv
	ARhIJoFOYfyan6/2qseSKIi7BWTJn2gsIXvKEusmxgFZdfKkQqdAMYVheoziFw5f3FYltDrKhFQ
	5anSu2KJ4a+m8rJ0UNWoE8KZwf/M/OdS4LNlTZlAmkOEhkuPzMYsCGmd/L8tyPA/PvfQTgML5fu
	1T2H3toKKhwdgEm4P83/cUyZmf0DmLAPinAR9lqKZcx/l1k69FvAqgePxudoEqT/iia0KQL+7jf
	LcJBhM1oZtoXWEL5+rgul3SuVwV/NxK4yUk7qU8gmaGXMiZATqkvZBPgUYWjbkcu1+OzNKvxgUj
	nL4/gynt0EFhDNpUg7z8m8znUoDm2LnojRZMQtg7QX1w2qTqoKBrrcMA2rH/jzVOassb1F8MHg/
	p/h1wlou87sp4SOKht9ZFPhXmrvMDaPr+TD7cMYSrZZ2EnpL1P/sgtPMtKv+wO4nArXXcW+j9BJ
	odFrpHeRnpSgjGkQ29gzgJzj2iQdOxMUbOQ4x79o7G6NwCfxNTjpyzPVBpwerRvJJ7FpG01S7zT
	EvJHk6PQsZKnQ==
X-Received: by 2002:ad4:594d:0:b0:923:e25e:722a with SMTP id 6a1803df08f44-9245335e8ecmr27741966d6.15.1797503847456;
        Thu, 17 Dec 2026 02:37:27 -0800 (PST)
Received: from tg.tail33bf8.ts.net (bras-base-kntaon1621w-grc-19-174-94-28-232.dsl.bell.ca. [174.94.28.232])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92443d00f62sm24374816d6.28.2026.12.17.02.37.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:37:26 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Jiri Pirko <jiri@resnulli.us>,
	Victor Nogueira <victor@mojatatu.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [RFC PATCH net-next v2 2/2] selftests: netdevsim: exercise the modelled transmit ring
Date: Thu, 17 Dec 2026 05:36:59 -0500
Message-ID: <netdevsim_tx_ring_model.v2.r0.20261217053601-2@mojatatu.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <netdevsim_tx_ring_model.v2.r0.20261217053601@mojatatu.com>
References: <netdevsim_tx_ring_model.v2.r0.20261217053601@mojatatu.com>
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

The selftest:

Add a selftest for the modelled transmit ring in its own network
namespace: size a ring and check that a plain -G does not park traffic,
turn the hold on and check that the queue stops with the qdisc holding the
excess, drive completions and check that every frame is delivered, then
force NETDEV_TX_BUSY and check that the skb is requeued rather than
dropped and is delivered once tx_busy is cleared.

The last case clears tx_busy with no ring armed, where a completion write
is refused and clearing the fault is the only thing that can restart the
queue.

Context note:

Each step reports through log_test, so a failure fails the run.

Reviewed-by: Victor Nogueira <victor@mojatatu.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
v1 -> v2:
 - Run in its own network namespace.
 - Report every step through log_test, so a failure fails the run.
 - Drain to an empty ring before the busy step and assert delivery and a
   requeue rather than only the backlog.
 - Add the no-ring tx_busy and the hold-release cases.
 - Skip cleanly when a prerequisite is missing; enable CONFIG_NET_SCH_FQ_CODEL
   in the netdevsim config fragment.

 .../selftests/drivers/net/netdevsim/Makefile  |   1 +
 .../selftests/drivers/net/netdevsim/config    |   1 +
 .../drivers/net/netdevsim/tx-ring.sh          | 278 ++++++++++++++++++
 3 files changed, 280 insertions(+)
 create mode 100755 tools/testing/selftests/drivers/net/netdevsim/tx-ring.sh

diff --git a/tools/testing/selftests/drivers/net/netdevsim/Makefile b/tools/testing/selftests/drivers/net/netdevsim/Makefile
index bb90fe89d9a1..4b77a2adf669 100644
--- a/tools/testing/selftests/drivers/net/netdevsim/Makefile
+++ b/tools/testing/selftests/drivers/net/netdevsim/Makefile
@@ -15,6 +15,7 @@ TEST_PROGS := \
 	peer.sh \
 	psample.sh \
 	tc-mq-visibility.sh \
+	tx-ring.sh \
 	udp_tunnel_nic.sh \
 # end of TEST_PROGS
 
diff --git a/tools/testing/selftests/drivers/net/netdevsim/config b/tools/testing/selftests/drivers/net/netdevsim/config
index 5117c78ddf0a..dc74c706d0ff 100644
--- a/tools/testing/selftests/drivers/net/netdevsim/config
+++ b/tools/testing/selftests/drivers/net/netdevsim/config
@@ -5,6 +5,7 @@ CONFIG_MACSEC=m
 CONFIG_NETDEVSIM=m
 CONFIG_NET_SCH_MQPRIO=y
 CONFIG_NET_SCH_MULTIQ=y
+CONFIG_NET_SCH_FQ_CODEL=y
 CONFIG_NET_SCH_PRIO=y
 CONFIG_PSAMPLE=y
 CONFIG_PTP_1588_CLOCK_MOCK=y
diff --git a/tools/testing/selftests/drivers/net/netdevsim/tx-ring.sh b/tools/testing/selftests/drivers/net/netdevsim/tx-ring.sh
new file mode 100755
index 000000000000..0867a4506010
--- /dev/null
+++ b/tools/testing/selftests/drivers/net/netdevsim/tx-ring.sh
@@ -0,0 +1,278 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# Exercise netdevsim's modelled transmit ring.  A ring sized with ethtool -G
+# must not change the behaviour of a caller that did not ask to hold it; with
+# the tx_hold knob set, the queue stops when the ring runs out, the qdisc
+# parks the excess, an explicitly written completion frees slots and delivers,
+# and a forced NETDEV_TX_BUSY is requeued rather than dropped.  The last case
+# clears tx_busy with no ring armed, which must still restart the queue.
+
+source "$(dirname "$0")/../../../net/lib.sh"
+
+NSIM_PATH=/sys/bus/netdevsim
+DEBUGFS_PATH=/sys/kernel/debug/netdevsim
+PORT=ports/0
+RING=8
+NS=txring
+
+DEV1_ID=$((256 + RANDOM % 256))
+DEV2_ID=$((512 + RANDOM % 256))
+DEV1=""
+DEV2=""
+CREATED=""
+
+cleanup()
+{
+	[ -n "$DEV1" ] && ip netns exec "$NS" tc qdisc del dev "$DEV1" root \
+		2>/dev/null
+	ip netns del "$NS" 2>/dev/null
+	for id in $CREATED; do
+		echo "$id" > "$NSIM_PATH/del_device" 2>/dev/null
+	done
+}
+trap cleanup EXIT INT TERM
+
+nsim()
+{
+	ip netns exec "$NS" "$@"
+}
+
+qlen()
+{
+	local q
+
+	q=$(nsim tc -s qdisc show dev "$DEV1" | \
+	    sed -n 's/.* backlog [0-9]*b \([0-9]*\)p.*/\1/p' | head -1)
+	echo "${q:-0}"
+}
+
+requeues()
+{
+	local r
+
+	r=$(nsim tc -s qdisc show dev "$DEV1" | \
+	    sed -n 's/.* requeues \([0-9]*\).*/\1/p' | head -1)
+	echo "${r:-0}"
+}
+
+tx_packets()
+{
+	nsim cat /sys/class/net/"$DEV1"/statistics/tx_packets
+}
+
+# wait_for_qlen <op> <value>: poll the qdisc backlog, true once it matches.
+wait_for_qlen()
+{
+	local op=$1 want=$2 i
+
+	for ((i = 0; i < 250; i++)); do
+		[ "$(qlen)" "-$op" "$want" ] && return 0
+		sleep 0.02
+	done
+	[ "$(qlen)" "-$op" "$want" ]
+}
+
+send()
+{
+	local n=$1
+
+	nsim bash -c '
+		i=0
+		while [ "$i" -lt '"$n"' ]; do
+			echo x > /dev/udp/10.10.0.2/9 || exit 1
+			i=$((i + 1))
+		done'
+}
+
+complete()
+{
+	echo "$RING" > "$DEBUGFS_PATH/netdevsim$DEV1_ID/$PORT/tx_complete" \
+		2>/dev/null
+}
+
+# Drain the qdisc, then free whatever slots are still held.  The extra
+# completions matter: the last batch of frames fills the ring again, so a
+# backlog of zero alone does not mean the ring is empty.
+drain()
+{
+	local i
+
+	for ((i = 0; i < 250; i++)); do
+		complete
+		[ "$(qlen)" -eq 0 ] && break
+		sleep 0.02
+	done
+	complete
+	complete
+	sleep 0.2
+}
+
+port_name()
+{
+	local id=$1 name
+
+	name=$(find "$NSIM_PATH/devices/netdevsim$id/net" -maxdepth 1 \
+		-type d ! -path "$NSIM_PATH/devices/netdevsim$id/net" \
+		-exec basename {} \; 2>/dev/null | head -1)
+	[ -n "$name" ] && echo "$name"
+}
+
+require_command ethtool
+require_command tc
+
+if [ ! -d "$NSIM_PATH" ] && ! modprobe netdevsim 2>/dev/null; then
+	echo "SKIP: netdevsim is not available"
+	exit $ksft_skip
+fi
+
+if [ ! -d "$DEBUGFS_PATH" ]; then
+	echo "SKIP: debugfs is not mounted at $DEBUGFS_PATH"
+	exit $ksft_skip
+fi
+
+RET=0
+if echo "$DEV1_ID" > "$NSIM_PATH/new_device"; then
+	CREATED="$DEV1_ID"
+else
+	check_err 1 "cannot create netdevsim$DEV1_ID"
+fi
+if echo "$DEV2_ID" > "$NSIM_PATH/new_device"; then
+	CREATED="$CREATED $DEV2_ID"
+else
+	check_err 1 "cannot create netdevsim$DEV2_ID"
+fi
+log_test "create the netdevsim devices"
+
+RET=0
+command -v udevadm > /dev/null && udevadm settle
+DEV1=$(port_name "$DEV1_ID")
+DEV2=$(port_name "$DEV2_ID")
+[ -n "$DEV1" ] && [ -n "$DEV2" ] || \
+	check_err 1 "cannot find the netdevsim ports"
+log_test "find the netdevsim ports"
+[ $RET -eq 0 ] || exit "$EXIT_STATUS"
+
+RET=0
+ip netns add "$NS" || check_err 1 "cannot create the test namespace"
+ip link set dev "$DEV1" netns "$NS" || check_err 1 "cannot move $DEV1"
+ip link set dev "$DEV2" netns "$NS" || check_err 1 "cannot move $DEV2"
+exec {NSFD}<"/var/run/netns/$NS"
+IF1=$(nsim cat /sys/class/net/"$DEV1"/ifindex)
+IF2=$(nsim cat /sys/class/net/"$DEV2"/ifindex)
+echo "$NSFD:$IF1 $NSFD:$IF2" > "$NSIM_PATH/link_device" || \
+	check_err 1 "cannot link the two ports"
+log_test "set up an isolated namespace with two linked ports"
+[ $RET -eq 0 ] || exit "$EXIT_STATUS"
+
+# IPv6 duplicate address detection would emit unsolicited frames on these
+# ports and land in the delivery counts below.
+nsim sysctl -q -w net.ipv6.conf.all.disable_ipv6=1
+nsim sysctl -q -w net.ipv6.conf.default.disable_ipv6=1
+nsim ip link set dev "$DEV1" up
+nsim ip link set dev "$DEV2" up
+nsim ip addr add 10.10.0.1/24 dev "$DEV1"
+nsim ip neigh add 10.10.0.2 lladdr 02:11:22:33:44:55 dev "$DEV1" nud permanent
+# Let any remaining stack traffic (link-local setup, timers) settle before
+# the first delivery baseline is taken.
+sleep 0.5
+
+RET=0
+nsim tc qdisc add dev "$DEV1" root fq_codel limit 1000 || \
+	check_err 1 "cannot install fq_codel (is CONFIG_NET_SCH_FQ_CODEL set?)"
+log_test "install a qdisc that can hold the excess"
+[ $RET -eq 0 ] || exit "$EXIT_STATUS"
+
+# A ring sized by a plain -G must not park traffic: only tx_hold turns the
+# modelled slots into backpressure.
+RET=0
+nsim ethtool -G "$DEV1" tx "$RING" || \
+	check_err 1 "cannot set the tx ring size"
+sleep 0.2
+TX0=$(tx_packets)
+send $((RING * 4)) || check_err 1 "cannot send"
+wait_for_qlen eq 0 || check_err 1 "qlen stayed above zero: $(qlen)p"
+sleep 0.2
+TX1=$(tx_packets)
+[ $((TX1 - TX0)) -lt $((RING * 4)) ] && \
+	check_err 1 "only $((TX1 - TX0)) of $((RING * 4)) frames were delivered"
+log_test "an armed ring does not park traffic while tx_hold is off"
+
+# With the hold on, the queue stops at the ring size and the qdisc parks the
+# rest; the frames are delivered only as completions are written.
+RET=0
+echo 1 > "$DEBUGFS_PATH/netdevsim$DEV1_ID/$PORT/tx_hold" || \
+	check_err 1 "cannot set tx_hold"
+sleep 0.2
+TX0=$(tx_packets)
+send $((RING * 4)) || check_err 1 "cannot send"
+wait_for_qlen gt 0 || check_err 1 "the qdisc parked nothing with a full ring"
+log_test "a held ring stops the queue and parks the excess"
+
+RET=0
+drain
+[ "$(qlen)" -eq 0 ] || check_err 1 "the qdisc did not drain: $(qlen)p"
+TX1=$(tx_packets)
+[ $((TX1 - TX0)) -ne $((RING * 4)) ] && \
+	check_err 1 "$((TX1 - TX0)) of $((RING * 4)) frames were delivered"
+log_test "completions drain the ring and deliver every frame"
+
+# A forced busy return leaves the skb with the qdisc, which requeues it; the
+# requeue counter proves the BUSY path was taken, and clearing tx_busy must
+# deliver the frame without a completion.
+RET=0
+echo 1 > "$DEBUGFS_PATH/netdevsim$DEV1_ID/$PORT/tx_busy" || \
+	check_err 1 "cannot set tx_busy"
+sleep 0.2
+RQ0=$(requeues)
+TX0=$(tx_packets)
+send 1 || check_err 1 "cannot send"
+wait_for_qlen gt 0 || check_err 1 "the busy return dropped the skb"
+RQ1=$(requeues)
+[ "$RQ1" -le "$RQ0" ] && check_err 1 "the skb was not requeued"
+log_test "a forced NETDEV_TX_BUSY requeues the skb"
+
+RET=0
+echo 0 > "$DEBUGFS_PATH/netdevsim$DEV1_ID/$PORT/tx_busy" || \
+	check_err 1 "cannot clear tx_busy"
+wait_for_qlen eq 0 || check_err 1 "the requeued skb did not drain"
+TX1=$(tx_packets)
+[ $((TX1 - TX0)) -ne 1 ] && check_err 1 "the requeued skb was not delivered"
+log_test "clearing tx_busy restarts the queue and delivers the skb"
+
+# With no ring armed, tx_complete refuses the write, so clearing tx_busy is
+# the only thing that can restart the stopped queue.
+RET=0
+nsim ethtool -G "$DEV1" tx 0 || check_err 1 "cannot disarm the tx ring"
+echo 1 > "$DEBUGFS_PATH/netdevsim$DEV1_ID/$PORT/tx_busy" || \
+	check_err 1 "cannot set tx_busy"
+sleep 0.2
+TX0=$(tx_packets)
+send 1 || check_err 1 "cannot send"
+wait_for_qlen gt 0 || check_err 1 "the busy return dropped the skb"
+echo 0 > "$DEBUGFS_PATH/netdevsim$DEV1_ID/$PORT/tx_busy" || \
+	check_err 1 "cannot clear tx_busy"
+wait_for_qlen eq 0 || check_err 1 "the queue stayed stopped: $(qlen)p"
+TX1=$(tx_packets)
+[ $((TX1 - TX0)) -ne 1 ] && check_err 1 "the skb was not delivered"
+log_test "clearing tx_busy restarts a queue with no ring armed"
+
+# Releasing the hold must give the parked slots back.
+RET=0
+nsim ethtool -G "$DEV1" tx "$RING" || \
+	check_err 1 "cannot re-arm the tx ring"
+echo 1 > "$DEBUGFS_PATH/netdevsim$DEV1_ID/$PORT/tx_hold" || \
+	check_err 1 "cannot set tx_hold"
+sleep 0.2
+TX0=$(tx_packets)
+send $((RING * 2)) || check_err 1 "cannot send"
+wait_for_qlen gt 0 || check_err 1 "the qdisc parked nothing with a full ring"
+echo 0 > "$DEBUGFS_PATH/netdevsim$DEV1_ID/$PORT/tx_hold" || \
+	check_err 1 "cannot clear tx_hold"
+wait_for_qlen eq 0 || check_err 1 "qlen stayed above zero: $(qlen)p"
+TX1=$(tx_packets)
+[ $((TX1 - TX0)) -ne $((RING * 2)) ] && \
+	check_err 1 "$((TX1 - TX0)) of $((RING * 2)) frames were delivered"
+log_test "releasing the hold returns the parked slots"
+
+exit "$EXIT_STATUS"
-- 
2.43.0

