Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797163631;
	b=1Q0DOs7YZlKJsdFQCR/BdJjUGHe2nEiUMMGvteCkWL0hK0sPBTwtoI1fUVaxtmsgEupe
	 7Xa5oBXlezW2qR1nCZCcZs23Lvpw/DW+bEdBW5WnnC162VIjtXicF+4e6HGwTVkF49ZL4
	 8XtA1WO+SJJE9x7atRyfY6LaPcwRgjG5wl1mX9d7Q1QuXUbndfEDxe2uA9q2C7XrekDY/
	 4iAYNLk19aHIeyBo50a1S9+zO2SurcvO1H9Ua3jvims6cff1+vkxOf2T02ndgR7dmL0UV
	 dWVSD2ZbApLXONSkp21xG7F3dQpznNFqdViJ1HYO4wZ8W3wXulDRX/okpNYCpdhyWIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797163631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZgZXxEa9mJNU2lTXHKCtbocLwdXcyF39s7VlT0zSaTI=;
	b=yE26QJFiL5r/S4/LU7kp3q2K3LVtn8548VLYgOFF4ANYL9JCdEAGk7mCjfy+aWK/r6UM
	 i3BE+sa49TSYorUivY43od5D9mlxo4sOyIgRq/dCLpEu15SiTeEOEWLBpR+EwTicvJ3I1
	 AqxNJpkHVaMBpyVc0nhOO8GNwpAFWR1DGFt63imprS7lho2zkBiVQ9l/6ET21aPPExQQ6
	 JzW20b1wAcDttgYG6bPFxis3IbXtG5V8jVgMMnSrRkp3+qvpTD67KJa2jpLkz+JKXxUAy
	 veChDS93FmF/kvyozXjF+ctOycSV1HiTBy496o8pkpLADRCZwQ9vgrKlh9zZf5y1uZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=yAaouocY;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D262A606A327
	for <linux-kselftest@vger.kernel.org>; Sun, 13 Dec 2026 12:07:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D262A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=yAaouocY
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-94c3441515fso48133185a.0
        for <linux-kselftest@vger.kernel.org>; Sun, 13 Dec 2026 04:07:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797163630; x=1797768430; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZgZXxEa9mJNU2lTXHKCtbocLwdXcyF39s7VlT0zSaTI=;
        b=yAaouocYppWlHNhMc9wcqL7SfjDqsWTshGDCJX6AqoxDLS1aIvX3fkW5TAHz3xbU2S
         YXBLOzQeB0xYQMYaxwVt/dOE7kQaVP4ct+bw1BusUbKVrBvxepK9Qd3kdb98/opEotly
         PIIIJwjGzWt6Yr2RAYgPOEDeHGwovz5KKondw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797163630; x=1797768430;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZgZXxEa9mJNU2lTXHKCtbocLwdXcyF39s7VlT0zSaTI=;
        b=Y/TFRpEliD2Z5PdLn27GanW/oROriiefn+Odbzz/TUsQ6mS9tvrUKoW0urJzctkU+0
         nGjPUQFqp9r5CEYkNul/HbcVf6aokItXhfKiYOzGMS5X8Y8UjqSKagOl1pCAjoykV96E
         f6n+ZbO4excT123ZFNF+qW889IO236JGPmR/n4ebpFF43jFY5NXFMl8mhDD+4IdUUnHG
         FXOUO4aqjL0CAQvJLhv7W6KCEl1qo+aH5kLOoCg7ndUI12u0eDrqMAqiW9pI9GeuZMQ0
         eJcnBSUGoRC5ExgTml4EMqtNnmwrCiscJOdmrdr9osT2juHNQGXuCFUXcgajg1E6vl1Z
         a7nw==
X-Forwarded-Encrypted: i=1; AL+hErEVs5vvCASYaANeJ10FXEKak/wERmpzheEAGiHwk9+ZdXPVIQ71a/3MsIKdJ/wyclfHyMGjJifY2tvejDh3oHs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Cde5tRTHFCQ4CKrd+Fwrmy59zqiUxJlZnR52O2oNha28bwJt+
	5oxMkBLHa97V1slr6hVB0xeu0tDM3o+iOfL53yzV+4zFOMgBOoRtaEjXkHBn+/fOGg==
X-Gm-Gg: AZFdTZd3N2QW+bKD+EfqaPOpai49s5QEbGX7+lK4zH0pxksgFqwp9M7Zm+lRvGbdxjM
	Ou7hAWgmIqXYqDb9qJ5SRj8KpgwkeXZFZFYBlyoVwgo6F76TfeF99Ps42lWqakgx2Ny1q6crbfW
	g2PhalrojdACuY6etDgKwp04KQnEpSWMQ2VYNoWImCdRbkUEPY0/8jpTfn/cb79dMaBS3OC++G9
	JK4YS2wPJ/2yImWBx51k0echpIv8t8c7I/VqQhQoRimhwBxxv3DKQMWc+1IBMpui2sz/Zzs7JbK
	CJZHIjUC/0IBUw8XdmIkBa81kUMrjozfRUdgOA+VglUN9DgqxWb58/mmCObRKbm6TBijDPOIIjM
	bGb+dNJeoz7pQj1amTrbISIdrIo7eQ8eCIXcgWDJpxqyZT4jMhPfBWfOi4+2+b0tBxFttHoi/jE
	o0NdAG5I9Gfx3VXwerBciG+b4YWvgdF308lq7MDZ0b51AhBqjKbmYC3NtnoUsfo+9sjos6jJted
	sT4dzx9F88YQLYWcCD20cRqAyU1yDMlQsZUY3uluNK5+9vK2amvRzLQmpbLk+xUA14+PI19V6FL
	sr3rU66P9Rsc4J/MHApxRpwCLhQpOmqdk/QgeR7M8oLyoihMyAw8jF4yQmhkBDaJClcC/0W7A0p
	TXFQrb9DcEcxjVqdVQZAPlFzEZ3VfbnyYIo05wuQ2dhmfflRhKe/qB1Xt6wEci2m6Gsu8TXthTj
	t+pXr7YyTUIRdj7Xef14A74Ok0obkxaKrv+1r8zkLJQ8oPDcpCOKQtnBaJsOiRNKk=
X-Received: by 2002:a05:620a:1a18:b0:93e:618f:8127 with SMTP id af79cd13be357-94af85aff05mr795039585a.8.1797163629770;
        Sun, 13 Dec 2026 04:07:09 -0800 (PST)
Received: from tg.tail33bf8.ts.net (bras-base-kntaon1621w-grc-19-174-94-28-232.dsl.bell.ca. [174.94.28.232])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c27323300sm139727685a.23.2026.12.13.04.07.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:07:07 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-kselftest@vger.kernel.org,
	Shuah Khan <shuah@kernel.org>,
	Jiri Pirko <jiri@resnulli.us>,
	Victor Nogueira <victor@mojatatu.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [RFC PATCH net-next 2/2] selftests: netdevsim: exercise the modelled transmit ring
Date: Sun, 13 Dec 2026 07:06:44 -0500
Message-ID: <netdevsim_tx_ring_model.v1.r0.20261213064947-2@mojatatu.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <netdevsim_tx_ring_model.v1.r0.20261213064947@mojatatu.com>
References: <netdevsim_tx_ring_model.v1.r0.20261213064947@mojatatu.com>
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

Fill a small ring and check that the queue stops and the qdisc holds the
excess, drive completions and check that the qdisc drains, then force
NETDEV_TX_BUSY and check that the skb is requeued rather than dropped and
is delivered once the ring drains.

Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
 .../selftests/drivers/net/netdevsim/Makefile  |   1 +
 .../drivers/net/netdevsim/tx-ring.sh          | 123 ++++++++++++++++++
 2 files changed, 124 insertions(+)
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
 
diff --git a/tools/testing/selftests/drivers/net/netdevsim/tx-ring.sh b/tools/testing/selftests/drivers/net/netdevsim/tx-ring.sh
new file mode 100755
index 000000000000..2dc8ecbc7382
--- /dev/null
+++ b/tools/testing/selftests/drivers/net/netdevsim/tx-ring.sh
@@ -0,0 +1,123 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# Exercise netdevsim's modelled transmit ring: the queue stops when the
+# modelled ring is full, the qdisc holds the excess, an explicitly written
+# completion drains it, and a forced NETDEV_TX_BUSY is requeued (not dropped)
+# and delivered later.
+
+source "$(dirname "$0")/../../../net/lib.sh"
+
+NETDEVSIM_PATH=/sys/bus/netdevsim
+DEBUGFS_PATH=/sys/kernel/debug/netdevsim
+DEV1_ID=$((256 + RANDOM % 256))
+DEV2_ID=$((512 + RANDOM % 256))
+DEV1=""
+DEV2=""
+RING=8
+
+modprobe netdevsim 2>/dev/null || true
+
+cleanup()
+{
+	[ -n "$DEV1" ] && tc qdisc del dev "$DEV1" root 2>/dev/null
+	echo "$DEV1_ID" > "$NETDEVSIM_PATH/del_device" 2>/dev/null
+	echo "$DEV2_ID" > "$NETDEVSIM_PATH/del_device" 2>/dev/null
+}
+trap cleanup EXIT
+
+qlen()
+{
+	tc -s qdisc show dev "$DEV1" | sed -n 's/.* backlog [0-9]*b \([0-9]*\)p.*/\1/p'
+}
+
+send()
+{
+	local n=${1:-1}
+	local i
+
+	for ((i = 0; i < n; i++)); do
+		echo x > /dev/udp/10.10.0.2/9
+	done
+}
+
+drain()
+{
+	local i
+
+	for ((i = 0; i < 64; i++)); do
+		[ "$(qlen)" -eq 0 ] && return 0
+		echo "$RING" > "$DEBUGFS_PATH/netdevsim$DEV1_ID/ports/0/tx_complete"
+		sleep 0.02
+	done
+
+	[ "$(qlen)" -eq 0 ]
+}
+
+port_name()
+{
+	local id=$1
+	local name
+	local i
+
+	# udev renames a new netdevsim port; the sysfs directory follows, so
+	# wait for a name that actually exists under /sys/class/net.
+	for ((i = 0; i < 20; i++)); do
+		name=$(ls "$NETDEVSIM_PATH/devices/netdevsim$id/net/" 2>/dev/null | head -1)
+		[ -n "$name" ] && [ -e "/sys/class/net/$name" ] && {
+			echo "$name"
+			return 0
+		}
+		sleep 0.1
+	done
+
+	return 1
+}
+
+echo "$DEV1_ID" > "$NETDEVSIM_PATH/new_device"
+echo "$DEV2_ID" > "$NETDEVSIM_PATH/new_device"
+check_err $? "failed to create the netdevsim devices"
+
+DEV1=$(port_name "$DEV1_ID")
+DEV2=$(port_name "$DEV2_ID")
+check_err $? "failed to find the netdevsim ports"
+
+exec {NETNS}</proc/self/ns/net
+IF1=$(cat /sys/class/net/"$DEV1"/ifindex)
+IF2=$(cat /sys/class/net/"$DEV2"/ifindex)
+echo "$NETNS:$IF1 $NETNS:$IF2" > "$NETDEVSIM_PATH/link_device"
+check_err $? "failed to link the netdevsim devices"
+
+ip link set dev "$DEV1" up
+ip link set dev "$DEV2" up
+ip addr add 10.10.0.1/24 dev "$DEV1"
+ip neigh add 10.10.0.2 lladdr 02:11:22:33:44:55 dev "$DEV1" nud permanent
+
+tc qdisc add dev "$DEV1" root fq_codel limit 1000
+check_err $? "failed to install the qdisc"
+
+ethtool -G "$DEV1" tx "$RING"
+check_err $? "failed to set the tx ring size"
+
+# Fill the ring: the queue stops and the qdisc parks the excess.
+send $((RING * 4))
+sleep 0.2
+[ "$(qlen)" -gt 0 ]
+check_err $? "the qdisc parked nothing with a full ring"
+
+# Completions free slots; the qdisc drains as they appear.
+drain
+check_err $? "the ring did not drain after the completions"
+
+# A forced busy return leaves the skb to the qdisc, which requeues it.
+echo 1 > "$DEBUGFS_PATH/netdevsim$DEV1_ID/ports/0/tx_busy"
+send 1
+sleep 0.2
+[ "$(qlen)" -ge 1 ]
+check_err $? "a forced NETDEV_TX_BUSY did not requeue the skb"
+
+echo 0 > "$DEBUGFS_PATH/netdevsim$DEV1_ID/ports/0/tx_busy"
+drain
+check_err $? "the requeued skb did not drain"
+
+exit "$EXIT_STATUS"
-- 
2.43.0

