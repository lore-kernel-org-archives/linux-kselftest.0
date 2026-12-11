Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974862;
	b=EODg2qA2mOefsfQ7ehfTSzwD/opnk46ts7GR0laY1HMoAf5z6JJkEaIqpu4j0tL3broG
	 gfAcjuyfx3KZurPsmcNGsEZB9EH//Cf3ac2UWgjg8PWxIgR7W/R6mBIsfEac/F3LDCVbG
	 PK0HZYwD53hc9wt7xAtGXYKFkD+miAp91MeFr8xcs6ESmCyIObXKICb+FruY5N2Sf9ERP
	 5dtvwGvQWVxZ1rZlVzKqh46H0o5M8e2XulZBj8PU+1VipcIvuEj4Y8eaDVEj6vZudZBm3
	 H2lAWhHS0LJpU/FvcSKpMXaaPtvwzuT3Oc6TFT5rp9H/V3vQ3kxmgX01SlmDUr86kSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tl0oQl6xxiwLuvtpM/4YT4NrJpQCWTMcB1GgvQlJ7/E=;
	b=gvu4yh8dxr3DUfV25ytxZGrMMdWhONoY7A7ih5SC4VC+li+8Gm2EuwxmQeFKW9/+Vgdn
	 owMGmQ5woSXY6fRLGBKADMpfwmaKxMvw8tGih/RX6OV6QWSWoPF0CUzlavHD7Jffmx5hV
	 qVcecVFijN7x0HmEKbo1HvR+o8O3QAV3hTgB+JXM0qfe/+bPYRqyHaiBJnLNGSkMx6Tp2
	 IPNTp5qq3rmmD0zHFga+v89Rfuq+TzILPcWXy7U02ZTtBg0+vDTrthtZ0LDx3lWrxeHJx
	 Zzs7OelBPqCwheS9jx8xnMVrSlG/g4oWrOluhxpa6sQS2DgDGE/nYZ8fN4i6WcCCK1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dxNmLivv;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E09E606A6BB
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 07:41:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E09E606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dxNmLivv
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc20334795so4388345e9.3
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 23:41:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796974860; x=1797579660; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tl0oQl6xxiwLuvtpM/4YT4NrJpQCWTMcB1GgvQlJ7/E=;
        b=dxNmLivvf8Rl+Bn9MMZbR0Tr6EqOBiUqFy6ZppgCiDk6XvnAPtXeA7QQwDJcCL7Ey3
         n3Tj5OB3YQH/OpZ4jmJcTaGWRmGSs3xVBgQ0zx4ed5jH27MaEHk8nqI0kcQwsRazuBEq
         U4ejPSL9Z4JoO3dHct38Xy7nEePi1v8+3fQs3n3TwfFnSe7w6UKzjjaM1luuhfz93YxD
         DuC6fZzGgAbIRgoIOPZgiPLqDZIMA/AgKtuIDzxjWnVs/E3V/gRcTGi9ekf8HNCAxTHj
         jKOr1i26bX2K7EpOzDf45Gbn0w43CKNhcpVA7Dc6GXd8EGLBHQveAIbm0Y8hh2hfVmam
         1SuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974860; x=1797579660;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tl0oQl6xxiwLuvtpM/4YT4NrJpQCWTMcB1GgvQlJ7/E=;
        b=bZdw27cu7WYkpPmtkam58oX0Jh62+OYxOUkVq/+ew2SM+qLxTSY6BTBFTcP7JiQ5U2
         DHSnCPtczZN7CVQNYgyD8qIFWwtZdjcnJ2tL5ChG4mRt17HbvwdDfOt0BIyzvZaO3Aba
         UnJzsTB5mtccj7ktVpQZePq9EfX8wqU1u3rfRN87eaKI/4s1ymOwYmRk56okx5Hr2KVU
         7k9i0L2bTQ7apQVzvgg2LG/xWWk8lQwE133pKOzujWw9wLyHrNKqYOKPtN5T1MXY3Cw9
         H8LJJQYRThhXUAl1MquM0/c/Tno40b1a1IAR3+ihOU+8lsJEFB6MTYjnlEtQivvg4Q7F
         vhEQ==
X-Forwarded-Encrypted: i=1; AL+hErGtc6Cll2FQkkH7wp+mJ3vWa5EHsFdc/zCiS59RXZRkc4ttbOaOUoEmynb/RauG7T8WE12w3NN/LbLiWIU0ey0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+fxP5yWqqjS8I6pUNxZQL44DyX/auAVD6fYSZ7gn8LOjwGGz8D
	c5v33cKRt0H1Ej6o3sjFZERnrktANpsxLTb2Ta6QxoIYfILTGf0CFFWi
X-Gm-Gg: AZFdTZdOfASzvgZYeFcgylgyf5ikaaW3OtCrEdOaghYSrnQfkQDOu/HIrvdehYe8Qvx
	yfLK6ycM5FNCL4sLn5yAn4oNlhLX1x0UGN5Db5Ox/XK6cO68p9aBb4AqjUNLHv844ASW4WoSRI6
	jZdgjUkKMN3X66b20YBsT/UWKp7x2irlVDyAXKjFAdrVYJT3JUEwpPHb9f0K+LqqplbTVEFmL+J
	U34eExZ2FxJiKHCv7Vf6fqh7mCYyG65qcSXui9u9iDBB/wVLj73VdLIVI2drh+DtUfonMhjAcQF
	QzrvWlvaDAL4q2LGrV/6U9B8YlDUaNEwzv+TougvFSwNIPQe7MP3F3u6YPWEd+jGnffgVDP9qcx
	X+K3c4i88j6AvIU87eRdj6PKml/6bGfcoeIAP6R2eWK6ZK5D0iWcXN45l43BSKntT50c62LuVqd
	4pokCfsMxs6y4wTlFsSvoLfO0Ho/ooAEmYkOtK8sFFFQBY8i9loiMz+9Tp2A4AUYT8SBBiCmxGq
	3KRyTkneFXpfbJSdeDbSLINGP5Oa23iK2LbuSxS1l+d8NhZ3/ycYi1VlvHvYs1nK+2/Qp0MOQMq
	TCopoX0rNR4urWgjmxsYqP1+3CQ8VsmCH0YCWMZq90hk/CRoGwi8mXqp8nY=
X-Received: by 2002:a05:600c:19cf:b0:4bb:ac6c:de67 with SMTP id 5b1f17b1804b1-4bc27a58b05mr28895945e9.14.1796974859845;
        Thu, 10 Dec 2026 23:40:59 -0800 (PST)
Received: from PWS-DIONISIO-SW.powersoft.it ([151.40.37.34])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b1d99sm3678172f8f.11.2026.12.10.23.40.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:40:59 -0800 (PST)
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
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [RFC net-next 4/4] net: arp: add arp_link_answer_broadcast=2 to also reply unicast
Date: Fri, 11 Dec 2026 08:40:46 +0100
Message-ID: <20261211074049.10123-5-michele.dionisio@gmail.com>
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

Before "net: arp: let broadcast replies to our requests confirm
reachability", a Linux host did not take a broadcast ARP reply as a
confirmation of reachability.  When it talks to a device that broadcasts
its replies for a link-local address, its neighbour entry never becomes
REACHABLE from ARP and is periodically probed, then resolved again.

Devices that run IPv4LL have to talk to such hosts for a long time.  Add
the value 2 to arp_link_answer_broadcast: send the reply as link-layer
broadcast, for conflict detection, and also unicast to the requester, so
that an older requester gets a confirmation.  The unicast reply goes
first, so that the requester gets its answer as fast as before; when the
broadcast copy arrives, an older requester sets NUD_STALE with an
unchanged lladdr, which neigh_update() ignores for a valid entry.

The unicast copy is not what RFC 3927 section 2.5 asks for, and it
doubles the replies, so it is a separate value.  The sysctl now uses the
max of conf/all and conf/<iface>, which is the same as the logical OR for
the values 0 and 1.

Extend the selftest to check that both replies are sent.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Michele Dionisio <michele.dionisio@gmail.com>
---
 Documentation/networking/ip-sysctl.rst        | 11 +++--
 include/linux/inetdevice.h                    |  2 +-
 net/ipv4/arp.c                                | 43 +++++++++++--------
 net/ipv4/devinet.c                            |  2 +-
 .../net/arp_link_answer_broadcast.sh          | 26 +++++++++++
 5 files changed, 60 insertions(+), 24 deletions(-)

diff --git a/Documentation/networking/ip-sysctl.rst b/Documentation/networking/ip-sysctl.rst
index 0518276972e53..4b3f7ca867705 100644
--- a/Documentation/networking/ip-sysctl.rst
+++ b/Documentation/networking/ip-sysctl.rst
@@ -2189,7 +2189,7 @@ arp_ignore - INTEGER
 	The max value from conf/{all,interface}/arp_ignore is used
 	when ARP request is received on the {interface}
 
-arp_link_answer_broadcast - BOOLEAN
+arp_link_answer_broadcast - INTEGER
 	RFC 3927 section 2.5 requires ARP packets carrying a link-local
 	(169.254.0.0/16) sender address to be sent as link-layer broadcast,
 	including ARP replies.  By default Linux answers ARP requests with a
@@ -2202,12 +2202,17 @@ arp_link_answer_broadcast - BOOLEAN
 	     with scope link (as set by IPv4LL daemons for
 	     169.254.0.0/16).  Replies for addresses with any other
 	     scope are not affected.
+	  2  As 1, and send also the unicast reply to the requester.
+	     Requesters that do not take a broadcast reply as a
+	     confirmation of reachability, as Linux did before, get one
+	     from the unicast reply.  The unicast copy is not what
+	     RFC 3927 asks for, and it doubles the replies.
 	 ==  ==========================================================
 
 	Proxy ARP replies are not affected.
 
-	conf/{all,interface}/arp_link_answer_broadcast is used (logical OR)
-	when an ARP request is received on {interface}.
+	The max value from conf/{all,interface}/arp_link_answer_broadcast
+	is used when an ARP request is received on {interface}.
 
 arp_notify - BOOLEAN
 	Define mode for notification of address and device changes.
diff --git a/include/linux/inetdevice.h b/include/linux/inetdevice.h
index 381ef174cc5de..ad4754e8e5e58 100644
--- a/include/linux/inetdevice.h
+++ b/include/linux/inetdevice.h
@@ -140,7 +140,7 @@ static inline void ipv4_devconf_setall(struct in_device *in_dev)
 #define IN_DEV_ARP_EVICT_NOCARRIER(in_dev) IN_DEV_ANDCONF((in_dev), \
 							  ARP_EVICT_NOCARRIER)
 #define IN_DEV_ARP_LINK_ANSWER_BROADCAST(in_dev) \
-	IN_DEV_ORCONF((in_dev), ARP_LINK_ANSWER_BROADCAST)
+	IN_DEV_MAXCONF((in_dev), ARP_LINK_ANSWER_BROADCAST)
 
 struct in_ifaddr {
 	struct hlist_node	addr_lst;
diff --git a/net/ipv4/arp.c b/net/ipv4/arp.c
index 61f694a151dc4..d5d4b44bd8844 100644
--- a/net/ipv4/arp.c
+++ b/net/ipv4/arp.c
@@ -715,27 +715,29 @@ static bool arp_bcast_reply_for_dev(const struct net_device *dev,
 }
 
 /*
- * Whether the ARP reply for one of our own addresses must be sent as
- * link-layer broadcast: arp_link_answer_broadcast is enabled and the
- * address being answered for is configured on this device with scope
- * link, which is how IPv4LL daemons configure 169.254/16.
+ * How the ARP reply for one of our own addresses is sent: 0 unicast to
+ * the requester only, 1 link-layer broadcast only, 2 both.  It is not
+ * unicast only when arp_link_answer_broadcast is enabled and the address
+ * being answered for is configured on this device with scope link, which
+ * is how IPv4LL daemons configure 169.254/16.
  */
-static bool arp_link_answer_broadcast(const struct net_device *dev,
-				      const struct in_device *in_dev,
-				      __be32 tip)
+static int arp_link_answer_broadcast(const struct net_device *dev,
+				     const struct in_device *in_dev,
+				     __be32 tip)
 {
 	const struct in_ifaddr *ifa;
+	int mode;
 
-	if (!IN_DEV_ARP_LINK_ANSWER_BROADCAST(in_dev) ||
-	    !(dev->flags & IFF_BROADCAST))
-		return false;
+	mode = clamp(IN_DEV_ARP_LINK_ANSWER_BROADCAST(in_dev), 0, 2);
+	if (!mode || !(dev->flags & IFF_BROADCAST))
+		return 0;
 
 	in_dev_for_each_ifa_rcu(ifa, in_dev) {
 		if (ifa->ifa_local == tip)
-			return ifa->ifa_scope == RT_SCOPE_LINK;
+			return ifa->ifa_scope == RT_SCOPE_LINK ? mode : 0;
 	}
 
-	return false;
+	return 0;
 }
 
 /*
@@ -743,19 +745,22 @@ static bool arp_link_answer_broadcast(const struct net_device *dev,
  * requires ARP replies carrying a link-local sender address to be sent as
  * link-layer broadcast.  Linux historically replies unicast to the
  * requester; keep that unless arp_link_answer_broadcast() says otherwise.
+ * When both are sent, the unicast reply goes first, so that the requester
+ * gets its answer as fast as before.
  */
 static void arp_send_reply(struct net_device *dev,
 			   const struct in_device *in_dev,
 			   __be32 sip, __be32 tip, const unsigned char *sha,
 			   struct dst_entry *reply_dst)
 {
-	const unsigned char *dest_hw = sha;
-
-	if (arp_link_answer_broadcast(dev, in_dev, tip))
-		dest_hw = dev->broadcast;
-
-	arp_send_dst(ARPOP_REPLY, ETH_P_ARP, sip, dev, tip, dest_hw,
-		     dev->dev_addr, sha, reply_dst);
+	int mode = arp_link_answer_broadcast(dev, in_dev, tip);
+
+	if (mode != 1)
+		arp_send_dst(ARPOP_REPLY, ETH_P_ARP, sip, dev, tip, sha,
+			     dev->dev_addr, sha, reply_dst);
+	if (mode)
+		arp_send_dst(ARPOP_REPLY, ETH_P_ARP, sip, dev, tip,
+			     dev->broadcast, dev->dev_addr, sha, reply_dst);
 }
 
 /*
diff --git a/net/ipv4/devinet.c b/net/ipv4/devinet.c
index ebed0b5de8f8e..53b6dbf608672 100644
--- a/net/ipv4/devinet.c
+++ b/net/ipv4/devinet.c
@@ -2090,7 +2090,7 @@ static const struct nla_policy inet_devconf_policy[IPV4_DEVCONF_MAX + 1] = {
 	[IPV4_DEVCONF_DROP_GRATUITOUS_ARP] = NLA_POLICY_RANGE(NLA_U32, 0, 1),
 	[IPV4_DEVCONF_ARP_EVICT_NOCARRIER] = NLA_POLICY_RANGE(NLA_U32, 0, 1),
 	[IPV4_DEVCONF_ARP_LINK_ANSWER_BROADCAST] =
-		NLA_POLICY_RANGE(NLA_U32, 0, 1),
+		NLA_POLICY_RANGE(NLA_U32, 0, 2),
 };
 
 static int inet_validate_link_af(const struct net_device *dev,
diff --git a/tools/testing/selftests/net/arp_link_answer_broadcast.sh b/tools/testing/selftests/net/arp_link_answer_broadcast.sh
index 620d01e062bd8..3c04b0ee4415f 100755
--- a/tools/testing/selftests/net/arp_link_answer_broadcast.sh
+++ b/tools/testing/selftests/net/arp_link_answer_broadcast.sh
@@ -13,6 +13,8 @@
 #                                sent to the broadcast address (RFC 3927
 #                                section 2.5), the reply for the global
 #                                address is still unicast
+#   arp_link_answer_broadcast=2: the reply for the scope link address is
+#                                sent both unicast and broadcast
 #
 # The peer must also take a broadcast reply to its own request as a
 # confirmation of reachability: its neighbour entry for the DUT must be
@@ -26,6 +28,7 @@ ALL_TESTS="
 	test_enabled_global_unicast
 	test_enabled_via_all
 	test_bcast_reply_confirms_reachability
+	test_both_unicast_and_broadcast
 "
 
 DUT_IF=veth-dut
@@ -200,6 +203,29 @@ test_bcast_reply_confirms_reachability()
 	log_test "broadcast reply to our request confirms reachability"
 }
 
+test_both_unicast_and_broadcast()
+{
+	local peer_mac dsts expect
+
+	RET=0
+
+	dut_sysctl "$DUT_IF" 2
+	dut_sysctl all 0
+
+	peer_mac=$(ip -n "$PEER_NS" link show dev "$PEER_IF" | \
+		   awk '/link\/ether/ { print $2 }')
+	expect=$(printf '%s\n' "$BCAST_MAC" "$peer_mac" | sort | xargs)
+
+	dsts=$(arp_reply_dst_macs "$DUT_LL_ADDR" 2)
+	check_err $? "two ARP replies not captured for $DUT_LL_ADDR"
+	dsts=$(echo "$dsts" | sort | xargs)
+
+	[[ "$dsts" == "$expect" ]]
+	check_err $? "ARP replies for $DUT_LL_ADDR sent to '$dsts', expected '$expect'"
+
+	log_test "arp_link_answer_broadcast=2: link-local reply is unicast and broadcast"
+}
+
 require_command tcpdump
 
 if [[ ! -e /proc/sys/net/ipv4/conf/all/arp_link_answer_broadcast ]]; then
