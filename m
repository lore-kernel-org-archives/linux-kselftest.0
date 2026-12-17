Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526460;
	b=yuaJ5U6r/XD+ku4QbuvoadfmrMbtpjqER48EnWeFO3Fkj0Nn1DIPPnD7kzWjuqg2v6va
	 w9bCE9CkknfopR+NqOQAZU/OANW+13b/F2IBF8QBpxRoRMK+KpN39+a9B5zKZu1g4PFW+
	 GcKcDNuOwFtrZDvqLuMEH0xXizY0UMhAJ9xwE18ZRycZvb363S5PDN1Buh7y2vGav7EUf
	 y3GqAXx6ron0s1rKDR4cZ7PW6DGLWrKXU2yeXFEZYXy7jh81YyBTny6YRXDxl3+VvT9Qq
	 feRcey8f2U4VbnvgT3ndSUmeG6FTrMWP7xIaOvpaZ5/ymQq9GLaK5+48+CcGC3aRC7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526460;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=jCTXtqCIbAX88XAXkMuZzZ5Oj+2TXruOSlLxd7PpJPY=;
	b=pjlDViawz4/SUjUpUQtrjmkDg4W5537zJ5Hl+e13V/xtTY0/sDacKymoEFOo5UmUqRyV
	 dldLqx4wBCAkT7u3b+f8I9BcZXlgPBVdvbbgDElteXIPS3/g4Cv6cE94f3B5f7eck3x6b
	 BYwUVzBQ7qJ4FMo3y+Tw50kgTgit7Km2vbw0BYfCIi87fslbYIgWHImOm38rDdDTt34nu
	 vpMicq5ZvH5jXs+wv942UwsW9zBTScWkVzfuxxwtqNZdWtHXZrAkoFHCVUeccW9w2TKR3
	 otca3ZGkwJplA+UqLMviQEhFG04YzNQicF6aF79clI1bT6buwPvEmHB8Smvpqbo/O0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7B0E3606A6B4;
	Thu, 17 Dec 2026 16:54:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B0E3606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 870F0C9358; Fri, 18 Dec 2026 01:54:15 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: "Michael S . Tsirkin" <mst@redhat.com>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Jason Wang <jasowangio@gmail.com>,
	netdev@vger.kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	"David S . Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Simon Horman <horms@kernel.org>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Richard Weinberger <richard@nod.at>,
	Anton Ivanov <anton.ivanov@cambridgegreys.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chris Arges <carges@cloudflare.com>,
	Paulos Yibelo <habte.yibelo@gmail.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Jiri Pirko <jiri@resnulli.us>,
	Jay Vosburgh <jv@jvosburgh.net>,
	virtualization@lists.linux.dev,
	linux-um@lists.infradead.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH RFC net v14 07/15] bonding: flush senders when a slave changes how frames start
Date: Fri, 18 Dec 2026 01:54:07 +0900
Message-ID: <20261217165415.20980-8-zakinko@snowrabbit.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217165415.20980-1-zakinko@snowrabbit.org>
References: <20261217165415.20980-1-zakinko@snowrabbit.org>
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

A bond takes the type of its first slave.  The next patch makes
af_packet decide from the type how to validate a frame, and for a bond
also from whether every slave builds an Ethernet header, holding the
RCU read lock from there until the frame is queued.

bond_ether_setup() changes the type of a device that stays up.
bond_setup_by_slave() closes the device first, which waits for the
senders there are, but one that checked IFF_UP earlier and slept can
still pick up the old type between the dev_close() and the change.
Either way a frame validated for the old type can be sent through the
new slave.  Call netdev_flush_senders() after the change and before the
slave is attached, as team does.

A slave of the bond's type that builds no Ethernet header, an IFF_TUN
device that TUNSETLINK made ARPHRD_ETHER, changes no type.  af_packet
sees it once it is linked, and from then on it can be picked to
transmit: tlb_get_least_loaded_slave() and bond_get_slave_by_id() walk
the same list.  Link such a slave in the backup state, which
bond_slave_can_tx() refuses, flush, and then make it active if its mode
had.  Only such a slave pays for the wait.

Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 drivers/net/bonding/bond_main.c | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
index 042d7c75548f..079b8b11469b 100644
--- a/drivers/net/bonding/bond_main.c
+++ b/drivers/net/bonding/bond_main.c
@@ -1893,6 +1893,7 @@ int bond_enslave(struct net_device *bond_dev, struct net_device *slave_dev,
 	struct slave *new_slave = NULL, *prev_slave;
 	struct sockaddr_storage ss;
 	int res = 0, i;
+	bool flush, hold;
 
 	if (slave_dev->type == ARPHRD_CAN ||
 	    slave_dev->type == ARPHRD_IEEE802154 ||
@@ -1986,6 +1987,16 @@ int bond_enslave(struct net_device *bond_dev, struct net_device *slave_dev,
 			else
 				bond_ether_setup(bond_dev);
 
+			/* af_packet decides how to validate a frame from
+			 * the device type and keeps the RCU read lock until
+			 * the frame is queued.  bond_ether_setup() does not
+			 * close the device, and a sender can wake between
+			 * the dev_close() in bond_setup_by_slave() and the
+			 * change: leave no frame from before it for the
+			 * slave, as team_dev_type_check_change() does.
+			 */
+			netdev_flush_senders(bond_dev);
+
 			call_netdevice_notifiers(NETDEV_POST_TYPE_CHANGE,
 						 bond_dev);
 		}
@@ -2241,12 +2252,32 @@ int bond_enslave(struct net_device *bond_dev, struct net_device *slave_dev,
 		goto err_detach;
 	}
 
+	/* A slave of the bond's type that builds no Ethernet header, an
+	 * IFF_TUN device that TUNSETLINK made ARPHRD_ETHER: the type does
+	 * not change, what af_packet takes the bond for does, once the
+	 * slave is linked.  From then on the slave can be picked as well:
+	 * tlb_get_least_loaded_slave() walks the list af_packet does.
+	 * Link it in the backup state, which bond_slave_can_tx() refuses,
+	 * until the frames from before the link are gone.  A slave that
+	 * its mode left a backup is not touched: the ARP monitor and the
+	 * 802.3ad mux change that state without RTNL.
+	 */
+	flush = dev_has_eth_header(bond_dev) && !dev_has_eth_header(slave_dev);
+	hold = flush && bond_is_active_slave(new_slave);
+	if (hold)
+		new_slave->backup = BOND_STATE_BACKUP;
+
 	res = bond_master_upper_dev_link(bond, new_slave, extack);
 	if (res) {
 		slave_dbg(bond_dev, slave_dev, "Error %d calling bond_master_upper_dev_link\n", res);
 		goto err_unregister;
 	}
 
+	if (flush)
+		netdev_flush_senders(bond_dev);
+	if (hold)
+		new_slave->backup = BOND_STATE_ACTIVE;
+
 	bond_lower_state_changed(new_slave);
 
 	res = bond_sysfs_slave_add(new_slave);
-- 
2.54.0 (Apple Git-157)

