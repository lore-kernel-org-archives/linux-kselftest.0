Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796552680;
	b=AFazvch2w8lhc5/8JX++NIM62O3I1SCjC5ihXy8bxBSL9N2w2wV8Ln9vcl5B/yiTi8eg
	 pseJfZACDpxOwlUnqULKK7AuBjREXMtmhoifCRL04zsGZpV/R45Kphligy2jJSq79gvIJ
	 dbHk7HcTVkos2FZWTs8MwBv+VvJMwOBUJLvfIarMiv4OmBEOekCWMjQ7z+bG1UUWPbd7e
	 T+4wZFKYkV2uSWRHKOhOo190Y+56ERBNaHMXnhSr+QoRMQFfcmXp9hyNT+ivqD1d3uDJ1
	 C84cDTZ1zhzrjvgUmnoXwisI6hBR/wVjhrSKLfsWlJCJDOywYewLG3TcksrAh7gMpcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796552680;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qbk18rymkFcBSfuaelKGrHhrKPq/xEjILBXOGFI1v5Q=;
	b=GaRN84qOExawv+JprlIdpHYWZRz3ihBdzHjq/Oi1jWrprAytHPxIkirO+tvWJwH18Oj4
	 BzYfk7bzwY9OD65BoiurSzDK7sp7OLFCku3gRU6tE0TQrRD7nDHDl6UgycNvvZaYb1ekG
	 OxxwwegC0pXhgQ9dX+TthLGPLgrCXgY6c04nYXV6WYR8hKhtRXwBfdGwSjko93Cyd78UT
	 SuHV9xTSkoNdEpLkF068VJVpmq/R88WRFA04L+nPJaEvbYALo1751u0bjEaP1A+ymkcDL
	 TZ1izxcGxipWq145IZiRy3pMsW7Mt3INzuqaJBUmbI2MIayiUDGVDTusSn/ledy6njQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fnqp5a3b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD0A6606A326;
	Sun,  6 Dec 2026 10:24:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fnqp5a3b
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796552680;
	b=xGg0Yf07PdqbmJWXQ/c+vIO3YDNJpUDurTEEJDQjxVqZscJYjLIFq6Tm2QU97NHzy6vQ
	 Vb/TEXyrHi+R6HLeh45qFdY/JAY9CU5y2uRAnbAxz9RDU5P04atkBwpmCzMC6E0gKVoU4
	 WJY+feT9lFfBmlKdqrDRvO84WDm12SiyuPt80ZuEjAIB7xHT0uCO3dEFBYJHth/o+41ya
	 OUYadkgeLBR183qz1/aiis6l0HNKCQ/ty8+Mawn0+skqCSSP761pMomIA51pLCMFA3Ldz
	 oOdo2+RoxL9zfJv6cddlT5PNSwdmlEUeM0ScsUHe/dWxdB6gxONobPxTXNpPbcrb4+A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796552680;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qbk18rymkFcBSfuaelKGrHhrKPq/xEjILBXOGFI1v5Q=;
	b=IW9r017/DLaWY/e9xNXvge0BuqHO1TzCwkHfBRXuij92uZ7a/a/A+p+uPKK4WUn0jyyG
	 pAObnjpkw3eXp3nKxlwQpizbplPJKvXUQLDGgG7+SxA1/4DWJ71U9QEOVjwa7m8JZ/sIy
	 IBtXn+smfZEcvNBF0O7LWSbkwqce10F5o+btbrFtYNLsSNO6lE5ZDQp9JKXIabarDkbZL
	 JSq8atyIC0gYbwe1mG6KiygI6jLXMflv4679rJ4JwcJuOJwZJL4b2Fp/2tbwrNh+yFWJ4
	 5ezVFVoLcW7/KemnmUTDJb7pwHmAycKuZeXavBNj8Ql3cA6ANfioxKUdHjJ0BCZJw0Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0653D1F0092B;
	Sun,  6 Dec 2026 10:24:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796552680;
	bh=qbk18rymkFcBSfuaelKGrHhrKPq/xEjILBXOGFI1v5Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fnqp5a3bpOpm3bIHJBBG7g+y4Gemh70G8xkGYBuXilBpLSOTGHyevp9XDdtlEFxE7
	 U/QMlXmEBSMsMiBCbg9qe352G2CaVysyowAwHSYm9/2HLVrtO3tKAXt6c15wN9MLKt
	 Tn34DLdLobFogWOdxmOUrFzICIyGH7xsMGY+xoo/QhwFM4T74isVlimy3FIvhAH/nO
	 rI9ZZtTbadQ6UaxntXfipZDXlOSpHZTLpr1blH0MZPYjX1046cqxBaFkRR3UpZ0FFp
	 frNGpks/O/H7Ud+G9ogc0xBKD7sDC/D79bdxmWu0j2YGeACcEFjlYA7C+P54nwjwmZ
	 5oxM+ARqb9uMw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 87E38506F4;
	Sun,  6 Dec 2026 10:24:39 +0000 (UTC)
From: Ramses de Norre via B4 Relay <devnull+ramses.well-founded.dev@kernel.org>
Date: Sun, 06 Dec 2026 12:24:37 +0200
Subject: [PATCH net-next v3 1/2] bonding: reseed the ARP monitor when it
 starts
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
Message-Id: <20261206-bonding-arp-reseed-v3-1-fb916bc02d26@well-founded.dev>
References: <20261206-bonding-arp-reseed-v3-0-fb916bc02d26@well-founded.dev>
In-Reply-To: <20261206-bonding-arp-reseed-v3-0-fb916bc02d26@well-founded.dev>
To: Jay Vosburgh <jv@jvosburgh.net>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Jiri Bohac <jbohac@suse.cz>, 
 Eric Dumazet <edumazet@kernel.org>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Nikolay Aleksandrov <razor@blackwall.org>, 
 Hangbin Liu <hangbin.liu@linux.dev>, Shuah Khan <shuah@kernel.org>, 
 Ramses de Norre <ramses@well-founded.dev>, 
 Hangbin Liu <hangbin.liu@linux.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796552678; l=6890;
 i=ramses@well-founded.dev; s=20260817; h=from:subject:message-id;
 bh=wt5Y48JjqmHLIYD0qnSoDEMn3AjknhM8yBCPhY94Cgc=;
 b=KrAGxlGY3gnr6t+ialcPyHJ/NiKTqiiDZm2K4ONxIY/e9GHXPMz2rLB9bjwqu0Sp/ofs6IdYL
 Y636JsaJQJGAbVLbL+oMwPa5L9TVUNOFMOOYjLIfjrjhIcX6ED0KhCC
X-Developer-Key: i=ramses@well-founded.dev; a=ed25519;
 pk=1vBXHBVeJBMaC+2Zuonl0QQhEgGIQHERyF5RZNnrCmw=
X-Endpoint-Received: by B4 Relay for ramses@well-founded.dev/20260817 with
 auth_id=957
X-Original-From: Ramses de Norre <ramses@well-founded.dev>
Reply-To: ramses@well-founded.dev
Content-Transfer-Encoding: 7bit

From: Ramses de Norre <ramses@well-founded.dev>

The ARP monitor timestamps are seeded at enslave time. When the monitor
starts later, on bond up or when arp_interval replaces miimon, those
seeds can be arbitrarily old. The first monitor run then takes the UP
slaves down before a single probe went out. With
primary_reselect=failure the bond can stay on the backup.

systemd-networkd hits this with ActivationPolicy=manual.

Reseed the slaves when the monitor starts. Only a slave that is UP and
running gets fresh timestamps. The timestamps of the others only move
back, so an active slave that is not UP cannot look like it got a reply.

Link: https://lore.kernel.org/netdev/20261030-bonding-last-rx-v5-0-0b9b653f2f94@well-founded.dev/
Signed-off-by: Ramses de Norre <ramses@well-founded.dev>
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
---
 drivers/net/bonding/bond_main.c    | 83 ++++++++++++++++++++++++++++----------
 drivers/net/bonding/bond_options.c |  6 ++-
 include/net/bonding.h              |  1 +
 3 files changed, 68 insertions(+), 22 deletions(-)

diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
index 754048ef4835d..4c1605f60ea9f 100644
--- a/drivers/net/bonding/bond_main.c
+++ b/drivers/net/bonding/bond_main.c
@@ -1888,6 +1888,65 @@ void bond_xdp_set_features(struct net_device *bond_dev)
 	xdp_set_features_flag(bond_dev, val);
 }
 
+/* Too old for the up test in the ARP monitors. */
+static unsigned long bond_arp_down_seed(struct bonding *bond)
+{
+	return jiffies - (2 * msecs_to_jiffies(bond->params.arp_interval) + 1);
+}
+
+/* Keep a slave that is not UP down until it receives traffic. Give a slave
+ * that is UP a full arp_missed_max window.
+ */
+static void bond_arp_seed_slave(struct bonding *bond, struct slave *slave)
+{
+	unsigned long seed;
+	int i;
+
+	if (slave->link == BOND_LINK_UP) {
+		slave->last_link_up = jiffies;
+		seed = slave->last_link_up;
+	} else {
+		seed = bond_arp_down_seed(bond);
+	}
+
+	WRITE_ONCE(slave->last_rx, seed);
+	for (i = 0; i < BOND_MAX_ARP_TARGETS; i++)
+		WRITE_ONCE(slave->target_last_arp_rx[i], seed);
+	WRITE_ONCE(slave->last_tx, seed);
+}
+
+static void bond_arp_age(unsigned long *ts, unsigned long seed)
+{
+	if (time_after(READ_ONCE(*ts), seed))
+		WRITE_ONCE(*ts, seed);
+}
+
+/* Only a slave that is UP and running gets a fresh seed. The timestamps of
+ * the others only move back, see bond_arp_rcv(). recv_probe may already be
+ * set, a racing receive is harmless.
+ */
+void bond_arp_reseed_slaves(struct bonding *bond)
+{
+	unsigned long seed = bond_arp_down_seed(bond);
+	struct list_head *iter;
+	struct slave *slave;
+	int i;
+
+	ASSERT_RTNL();
+
+	bond_for_each_slave(bond, slave, iter) {
+		if (slave->link == BOND_LINK_UP && bond_slave_is_up(slave)) {
+			bond_arp_seed_slave(bond, slave);
+			continue;
+		}
+
+		bond_arp_age(&slave->last_rx, seed);
+		for (i = 0; i < BOND_MAX_ARP_TARGETS; i++)
+			bond_arp_age(&slave->target_last_arp_rx[i], seed);
+		bond_arp_age(&slave->last_tx, seed);
+	}
+}
+
 /* enslave device <slave> to bond device <master> */
 int bond_enslave(struct net_device *bond_dev, struct net_device *slave_dev,
 		 struct netlink_ext_ack *extack)
@@ -1896,7 +1955,7 @@ int bond_enslave(struct net_device *bond_dev, struct net_device *slave_dev,
 	const struct net_device_ops *slave_ops = slave_dev->netdev_ops;
 	struct slave *new_slave = NULL, *prev_slave;
 	struct sockaddr_storage ss;
-	int res = 0, i;
+	int res = 0;
 
 	if (slave_dev->type == ARPHRD_CAN ||
 	    slave_dev->type == ARPHRD_IEEE802154 ||
@@ -2158,26 +2217,7 @@ int bond_enslave(struct net_device *bond_dev, struct net_device *slave_dev,
 					  BOND_SLAVE_NOTIFY_NOW);
 	}
 
-	/* The ARP monitor's up test includes arp_interval/2 of slack, see
-	 * bond_time_in_interval(). Seed a slave that starts DOWN outside
-	 * that window, so it stays DOWN until it receives traffic.
-	 */
-	if (new_slave->link == BOND_LINK_DOWN) {
-		new_slave->last_rx = jiffies -
-			(2 * msecs_to_jiffies(bond->params.arp_interval) + 1);
-	} else {
-		/* Give a slave that starts UP a full arp_missed_max window.
-		 * Not seeding it later than last_link_up keeps bond_arp_rcv()
-		 * from trusting ARPs on backup slaves before the active one
-		 * got a reply.
-		 */
-		new_slave->last_link_up = jiffies;
-		new_slave->last_rx = new_slave->last_link_up;
-	}
-	for (i = 0; i < BOND_MAX_ARP_TARGETS; i++)
-		new_slave->target_last_arp_rx[i] = new_slave->last_rx;
-
-	new_slave->last_tx = new_slave->last_rx;
+	bond_arp_seed_slave(bond, new_slave);
 
 	slave_dbg(bond_dev, slave_dev, "Initial state of slave is BOND_LINK_%s\n",
 		  new_slave->link == BOND_LINK_DOWN ? "DOWN" :
@@ -4415,6 +4455,7 @@ static int bond_open(struct net_device *bond_dev)
 		queue_delayed_work(bond->wq, &bond->mii_work, 0);
 
 	if (bond->params.arp_interval) {  /* arp interval, in milliseconds. */
+		bond_arp_reseed_slaves(bond);
 		queue_delayed_work(bond->wq, &bond->arp_work, 0);
 		WRITE_ONCE(bond->recv_probe, bond_rcv_validate);
 	}
diff --git a/drivers/net/bonding/bond_options.c b/drivers/net/bonding/bond_options.c
index 9efadeff6a223..1f40adc0b7fb1 100644
--- a/drivers/net/bonding/bond_options.c
+++ b/drivers/net/bonding/bond_options.c
@@ -1128,6 +1128,8 @@ static int bond_option_use_carrier_set(struct bonding *bond,
 static int bond_option_arp_interval_set(struct bonding *bond,
 					const struct bond_opt_value *newval)
 {
+	bool start = !bond->params.arp_interval && newval->value;
+
 	netdev_dbg(bond->dev, "Setting ARP monitoring interval to %llu\n",
 		   newval->value);
 	WRITE_ONCE(bond->params.arp_interval, newval->value);
@@ -1150,9 +1152,11 @@ static int bond_option_arp_interval_set(struct bonding *bond,
 				WRITE_ONCE(bond->recv_probe, NULL);
 			cancel_delayed_work_sync(&bond->arp_work);
 		} else {
+			cancel_delayed_work_sync(&bond->mii_work);
+			if (start)
+				bond_arp_reseed_slaves(bond);
 			/* arp_validate can be set only in active-backup mode */
 			WRITE_ONCE(bond->recv_probe, bond_rcv_validate);
-			cancel_delayed_work_sync(&bond->mii_work);
 			queue_delayed_work(bond->wq, &bond->arp_work, 0);
 		}
 	}
diff --git a/include/net/bonding.h b/include/net/bonding.h
index 5980df71a358e..fbd49a52b7378 100644
--- a/include/net/bonding.h
+++ b/include/net/bonding.h
@@ -708,6 +708,7 @@ int bond_release(struct net_device *bond_dev, struct net_device *slave_dev);
 u32 bond_xmit_hash(struct bonding *bond, struct sk_buff *skb);
 int bond_set_carrier(struct bonding *bond);
 void bond_select_active_slave(struct bonding *bond);
+void bond_arp_reseed_slaves(struct bonding *bond);
 void bond_change_active_slave(struct bonding *bond, struct slave *new_active);
 void bond_create_debugfs(void);
 void bond_destroy_debugfs(void);

-- 
2.56.1


