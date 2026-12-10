Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796904120;
	b=NNdOYmKcHyC+H+cPt7E8nlESzC28xly+qpWH+cbpecHFZjBv4ldxhSu1cuc9aDbIRhcn
	 cLxlRynBZWZK8OzIw5z5+E7GS4yYf7Nyg6kksfjRsqnGjVZzUhpolN6Vlr6tnvLUZSe30
	 Oc+0BEWRDwAeX2I5CChiVAvcaoY64RTy26CHHqRPGswmF7DnGPP9ew7CJTyiurzaP3opf
	 AzKB0WyA2iinbW3loZ2QdM/d+gVjQdsPzmg5YedxdJl93oGdUJIeggLQz880eNy69SUrG
	 EOS02p1Mm3m2QDPqMgp/tnWE6YoVw4iXvf8X2CA5vDUU06cVLEoWpv4HNv780GhiCmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904120;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qmefO4hRZrxc9soi/v3GsMBTe4LV85i0vsS81zOFvyo=;
	b=SsdiLwdw+9Rnun0JohURteHvMEy6DqITRuYirOHtuFLaM1cREDoK1UoiH95HpbOMWPD6
	 jEOb9BXS6ICU2ePQ2v11olJgc17Ss70JEWvWsIenmQW1ZYBCfBy/mR3af3HJ6F4wzX9wG
	 tBF7NcnjlHwG25CnXttdZAhPrZwIlfUn5MsRRrakBKYaUAMoiWTQeK2Em2ii3MquNHQGm
	 3IvmyYMfPP4SUv+/Ib0JMsU/nmN5tDLKj3p1xEbpuYeu15xSd90+lRXLK0Xlu1tFD2oh6
	 27EdZDFU2CYHu/eDWBqMRm4DOC5DdIpiPVGA51aDX3DXiJ2iMU3fnaKDsKQJMDAtVpg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lqdVLgoc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62324606A31D;
	Thu, 10 Dec 2026 12:02:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lqdVLgoc
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796904120;
	b=zdedWPGbhHoVcdmxS0F1uB5lMKNp0PWJFvxxKXGPc0dNtd7B6xfxuVslU9Dx44XdCRC+
	 T5EjPOdKx+T9QMsecP75jPpoTfl61luxJczkoMNQsVmSHgo5PzL8DfClBWJa1Cm/FvNuo
	 BqT7/gTejQP5UbcEWx/kST4J55gdnWrdXN/U+dTMmqQMU0IPn+AP5BPTmZ97qjC6/ooIQ
	 S1YVk+ZHOx5wKbDSFZHhznd2Q3EjrP7gRkOUQOUb7AD/7PSneh6klSu8U1lBhUVtcN9VR
	 t3kC5Sxip78wMCzo0MJ+5KTL5/U5QKE2E5j63nAhPBWiqVOlM5h18uM6l9QHHoxmtBA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796904120;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qmefO4hRZrxc9soi/v3GsMBTe4LV85i0vsS81zOFvyo=;
	b=YeCXVAQA0zCW5vYrE1tOSKnO1g4XaRh6xTUan02jfP/AQCsd5YN3Dg18Z4cApU11gMth
	 /A7Nld9mPT6tSd/Nt/UG0vMK1+edUIcXeg6LfRG1PQRHUbdlUunhS8Mrbhf7aficWs9Ct
	 PpI1Q1VO6ZSXjBCMclHDamrIxZ1atgq5froC7uE2EKxho41sXxn6zog3hOalr2FrzgSDq
	 v+WllbH4mvb5QtAX6CJf1nCN85mX+OT9m5S6YLGKxS57aZ0/ya2qkiyISTvgImNdlBX5A
	 iUQJEwvtLeDibpgKZKQPCR/OG/w9GhLYtFu7Z9lVBV9dTYXMGxfQUvvnbRYKA52FV4Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 725EB1F00936;
	Thu, 10 Dec 2026 12:01:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904120;
	bh=qmefO4hRZrxc9soi/v3GsMBTe4LV85i0vsS81zOFvyo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lqdVLgocazVITMg90Aq8HbGHlnoRw7ruYsO44mDxXzZ29OIt/YMRSTN78qmEWOvtQ
	 /WUKu+IcZGpQWNssmHDJ3G6fs7MvW1srJPb+VLm+CV+m8s3BMzqhhEK0uyYoOTM3sU
	 /M/9Yl+jDYfV5GrB+DCTaQnNmTW91fCg8TVinYhh8SlypAlPjxKn3BcxZI7BOP2o39
	 AgvdGN7kERe6wBlxifByMcoCRiQBAbN66wBy+il0hIetegJdR3qnXhnjvJahRxjExu
	 WND0PUqCzXxWzDVZF0RzxJyPjsPeiwR48xHhejDzwWA6wscfk22jofoOYVXmK3zNSG
	 AfQvBFKUXYwDw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 01B9551FE8;
	Thu, 10 Dec 2026 12:01:59 +0000 (UTC)
From: Ramses de Norre via B4 Relay <devnull+ramses.well-founded.dev@kernel.org>
Date: Thu, 10 Dec 2026 14:01:51 +0200
Subject: [PATCH net-next v4 1/2] bonding: reseed the ARP monitor when it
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
Message-Id: <20261210-bonding-arp-reseed-v4-1-9c4f41d83123@well-founded.dev>
References: <20261210-bonding-arp-reseed-v4-0-9c4f41d83123@well-founded.dev>
In-Reply-To: <20261210-bonding-arp-reseed-v4-0-9c4f41d83123@well-founded.dev>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796904117; l=6879;
 i=ramses@well-founded.dev; s=20260817; h=from:subject:message-id;
 bh=ADVhCThR7iFta+fPchTnJIVpFyiUVGINpL4M+3pa13E=;
 b=0L1Hi1zUQIBIOddisZPIuWc1iAKGiET4pzzG8vOrdbj4nGwmjex8onPEB0amceWoPMi4yViI1
 K0lvfM9SlFsBdN01tDf9+Lm3e+kTwpMBFEhc5autNJYUJYt/9M0ompM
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
index e6e7a58179d7e..649741a9d8b31 100644
--- a/drivers/net/bonding/bond_main.c
+++ b/drivers/net/bonding/bond_main.c
@@ -1908,6 +1908,65 @@ void bond_xdp_set_features(struct net_device *bond_dev)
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
@@ -1917,7 +1976,7 @@ int bond_enslave(struct net_device *bond_dev, struct net_device *slave_dev,
 	int orig_fail_over_mac = bond->params.fail_over_mac;
 	struct slave *new_slave = NULL, *prev_slave;
 	struct sockaddr_storage ss;
-	int res = 0, i;
+	int res = 0;
 
 	if (slave_dev->type == ARPHRD_CAN ||
 	    slave_dev->type == ARPHRD_IEEE802154 ||
@@ -2185,26 +2244,7 @@ int bond_enslave(struct net_device *bond_dev, struct net_device *slave_dev,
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
@@ -4438,6 +4478,7 @@ static int bond_open(struct net_device *bond_dev)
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


