Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796311671;
	b=48mPaaGeYAuDtsT85spJNtYcm3BC296CdKkyx9JtiuC+hJ59KO9wJfYtrUzzpz1uDMrD
	 jqbTIgnGD5XrnPaH7zbZvMhcud6FfW6FkWy0Cv10K/Y3SWdeVsnhAFUHinjyWaFiP3ldc
	 axMlT5enkdSvzVC7aNzddg6EnTAkbe3gMln5eKNkDxj9yJdrtx2B4oIJyekZ5XqATWijY
	 aB8g8f0hSCJ7M/g4khLZbzqYKGnf8Do5T7SFqrKd9OPfHgPDCGcX9eDNDx0MyVnx96XYD
	 YX7St94FDd+h/bWij0awj30wCDV/pK+Ol7H7f8xxAxutrgVynth1De5NHhSm3eMsVgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311671;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FLr6C33gws2BMjP+eflY/ZmTy7/lq6q4l0nozvvKb18=;
	b=QgS8ndgRIQ/eSAkvA5kqrryZpuMRMyzgAxvaeggybAtLqJo2APm2AAOm7Qyv0KV9QbdQ
	 h98mvJ4/46KPNvR5uuwZFJKdcHyGhBEvEG8jhDswQsjZGxsJc9lGZKdGfyh+xH0OppH8H
	 2C4HMZopmiQw9nIQj8q8+l7Q8DfoBLqhv4Uh8EaMVN5rqMblD2DnUaX500drkNKl3kKFc
	 TV0/Oi0IcZh6Z/n/kjOB46sn+EHaz1Jg3clOBWfdVmrlTbXEkNS395lNBtftprVqzh3F8
	 8HvBXCIxpZtyI9fW/YkpKhv4OZMbj5bwI6ZZg00UEXA2jEozK7nEjygcMh1MO7EVPEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=flRWJmIx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C14F606A32C;
	Thu,  3 Dec 2026 15:27:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=flRWJmIx
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796311670;
	b=R6XY5peSg51rfpslSpClbp5xrQ/NEwY1XD/rYXnVnFAJ2nYj8cZnQWRc4r9EWUPtJ+GH
	 zpSWfTVpUDZ+yjJdVVsMBOz4v+OnELV4Qq3Rl6U2IqKBXUaf1T/7MjAjDyT/8iEoVWXZ7
	 4oOBgRVACUwv7KwKdOGDi5Ee0TP09j6D9Kx+mGESKO+Ps8C/4E7TrL176OSyjMn0H1vr5
	 cMJ55iLfcLYT+kiSFR9csAmC0xJIBOIbdx+qoy+XEcqzi+G1kwRvkbCkUyen0cTxk3WWD
	 eqN5c5TGWM2e2XkmJaEVphusbuI6/izcgM2dBU++8TnEFOqnjAXKNPjqmA8SJofuoZw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796311670;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FLr6C33gws2BMjP+eflY/ZmTy7/lq6q4l0nozvvKb18=;
	b=FaVMrDu/FWULH/WgRCXuUKmZ1tUQsi422qq52V/58StgdHpSi1KqgcNJppk7Ia7D+nHP
	 9xPukyBZit58QBSpO9MXpj1nveGOGQYdFflhDeKU7pe61wymO5Kw5YGwlmYx+l3sXwpa1
	 LZiq0nxGam/GBiBboHyGwE9d8BhuJduWdw0El3gAvOauoPaFe0yieUSrD0WFpwKTFEoHO
	 8QbMNxjqNVDJ9ZO/aZgoL+uULqyQZdOXppukZCTkGDQeRshOF2ve36jQPe3B6I5Sp45Ax
	 y5Fzd4s9jDHTL9sPu3yZ2AWAEC/sWvUsCG/QXpIavgvJrHUqVCI9vwtVKKwyR6y2UcA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8DA371F00893;
	Thu,  3 Dec 2026 15:27:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796311670;
	bh=FLr6C33gws2BMjP+eflY/ZmTy7/lq6q4l0nozvvKb18=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=flRWJmIxfx3NFt0XhNhXEydlTF6I7ctVwZQAiX7Wn4v9Vm+m8FOTARlVzyobJQTF8
	 RSK9Zoa5c2/R+PRUl3LBAVl5EbqpqfBgn4t9edgTRIGzKNI1fbEiIkgJ5dKKI3/wuW
	 agEgTBuopI6ysazlzudESF+uv/OlfeG13E7wrgVBdITQUqRs+NGguIlsOCi1KMCf4G
	 A/9n0XrI/CQk9KvxTFaSft7QzZXdSmfyqFKY8n5ln2Tokutk5uP6KmNaKzsN/y9f0a
	 ytSRfe7YqZecwSnKDtz2vKNeldqLaB97th9blcs8KCC+dhnOSj7/LRGZP+F/ug6AMR
	 mruJnBBax/keg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 21F7D4F9F1;
	Thu,  3 Dec 2026 15:27:44 +0000 (UTC)
From: Ramses de Norre via B4 Relay <devnull+ramses.well-founded.dev@kernel.org>
Date: Thu, 03 Dec 2026 17:27:42 +0200
Subject: [PATCH net-next v2 1/2] bonding: reseed the ARP monitor when it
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
Message-Id: <20261203-bonding-arp-reseed-v2-1-de49c2a3bb1e@well-founded.dev>
References: <20261203-bonding-arp-reseed-v2-0-de49c2a3bb1e@well-founded.dev>
In-Reply-To: <20261203-bonding-arp-reseed-v2-0-de49c2a3bb1e@well-founded.dev>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796311662; l=7953;
 i=ramses@well-founded.dev; s=20260817; h=from:subject:message-id;
 bh=Xjq58B+hMq+xb77SXCLhqfdh8R/k8uebDGGaYZERMB4=;
 b=dVaErEFJBO1o0/KTly1NwaLL7HeXdRAzL3mnqqWfRI+YVsL2CecTh4cXo5nkeNRgw937SZnWa
 PkqnuCgY3QwC2LRH2dTjfuGbEkLmjIaMFCflAIfEp+YZ3PNqyAy5VvH
X-Developer-Key: i=ramses@well-founded.dev; a=ed25519;
 pk=1vBXHBVeJBMaC+2Zuonl0QQhEgGIQHERyF5RZNnrCmw=
X-Endpoint-Received: by B4 Relay for ramses@well-founded.dev/20260817 with
 auth_id=957
X-Original-From: Ramses de Norre <ramses@well-founded.dev>
Reply-To: ramses@well-founded.dev
Content-Transfer-Encoding: 7bit

From: Ramses de Norre <ramses@well-founded.dev>

When a slave is enslaved while the bond is down, the ARP monitor only
starts when the bond is brought up. When it is enslaved while the bond
uses miimon, the ARP monitor only starts when an arp_interval is set. In
both cases the monitor sees the timestamps that were seeded at enslave
time, which can be arbitrarily old. The first monitor run then marks the
UP slaves down before a single probe went out, and the bond comes back
on whichever slave answers first. With primary_reselect=failure it can
stay on the backup.

systemd-networkd hits this with a bond that is brought up separately,
for example with ActivationPolicy=manual.

Reseed the slaves when the ARP monitor goes from off to on. A slave that
is UP and has carrier gets a fresh last_link_up and a full
arp_missed_max window, as at enslave time. The timestamps of the other
slaves are only moved back, out of the up window. Moving them forward
could put last_rx of an active slave that is not UP, for example one in
miimon downdelay, after its last_link_up, and bond_arp_rcv() would then
trust ARPs on the backup slaves too early. Requiring carrier keeps a
slave that lost its link while the bond was down from getting a grace
period.

Changing the interval of a running monitor leaves the timestamps alone.

Link: https://lore.kernel.org/netdev/20261030-bonding-last-rx-v5-0-0b9b653f2f94@well-founded.dev/
Signed-off-by: Ramses de Norre <ramses@well-founded.dev>
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
---
 drivers/net/bonding/bond_main.c    | 90 +++++++++++++++++++++++++++++---------
 drivers/net/bonding/bond_options.c |  6 ++-
 include/net/bonding.h              |  1 +
 3 files changed, 75 insertions(+), 22 deletions(-)

diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
index 754048ef4835d..bc66b130b765e 100644
--- a/drivers/net/bonding/bond_main.c
+++ b/drivers/net/bonding/bond_main.c
@@ -1888,6 +1888,72 @@ void bond_xdp_set_features(struct net_device *bond_dev)
 	xdp_set_features_flag(bond_dev, val);
 }
 
+/* A timestamp outside the up window, see bond_time_in_interval(). */
+static unsigned long bond_arp_down_seed(struct bonding *bond)
+{
+	return jiffies - (2 * msecs_to_jiffies(bond->params.arp_interval) + 1);
+}
+
+/* Seed a slave that is not UP outside the up window. Give a slave that is
+ * UP a full arp_missed_max window.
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
+/* Reseed the slaves when the ARP monitor starts. A slave that is UP and has
+ * carrier gets a full arp_missed_max window from now. The timestamps of the
+ * other slaves are only moved back, out of the up window. Moving them
+ * forward could make an active slave that is not UP look like it got a
+ * reply, see bond_arp_rcv().
+ *
+ * recv_probe can still be set here after a switch from the ARP monitor to
+ * miimon and back. A receive that races with the reseed can then be lost,
+ * the next one updates the timestamps again.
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
+		if (slave->link == BOND_LINK_UP &&
+		    netif_carrier_ok(slave->dev)) {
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
@@ -1896,7 +1962,7 @@ int bond_enslave(struct net_device *bond_dev, struct net_device *slave_dev,
 	const struct net_device_ops *slave_ops = slave_dev->netdev_ops;
 	struct slave *new_slave = NULL, *prev_slave;
 	struct sockaddr_storage ss;
-	int res = 0, i;
+	int res = 0;
 
 	if (slave_dev->type == ARPHRD_CAN ||
 	    slave_dev->type == ARPHRD_IEEE802154 ||
@@ -2158,26 +2224,7 @@ int bond_enslave(struct net_device *bond_dev, struct net_device *slave_dev,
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
@@ -4415,6 +4462,7 @@ static int bond_open(struct net_device *bond_dev)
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


