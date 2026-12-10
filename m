Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888619;
	b=A/FxYjSgPdNbK/k5hPP9nNUF4oVI0AFj+6UKf1m27Z/AUQXAlcEn/UwRlEQtZzto4ieg
	 O7QvW32bokogxOoWYz/yhXPbnZ1QXBt/c9xLi95y6iLLQZvfTmfTTvDcRcajMvI6yFJiF
	 i0bKdSSeDHeC7X6NLkg4cWyEXmJM9cAAPqMKg1DGw4FAIphZWyf5tq/nrxgrakeJmYqRa
	 T6yZtp1Yhq14El7oUWjsR4oNBNJOJCaDmUDHN3uBYw3HzMzy7HaDngKYrpL8zJSzG+USR
	 wA2JUomfdqVZiY2+CsNQoMikck7DEjiLFSRMEG0c8SoZHiFNXGU4EzvNr5sCnHdaZ9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888619;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AuUB8gOLPb3dXw9wjHxDQ1sZNcfQzxMy5/Uw6V8dKS0=;
	b=OVHlzgAG4qugTxc2szTiww2esp+3kcb/VUwxHovgym4afzpgaz+SwVnDDlvPmL4E+uhO
	 qonGwmpuHhiEFAYV83xUqWin6gYtJCyrBK4qgvzaDAL3kZTdT2IZ32YQscaRJA1OK5Bee
	 LrKd8aYPMpzk5pbFLrTGWA6RZFsDW99W3N6YFYFStsTISzD/6ickPeSUv8Olys7DIEJOj
	 Gsg7Akwix8jyHcL8+natA10dTRR7hQk44UvC6raj00+I+lx+vM23sxZwoj97IXJ0i4Jwe
	 7tdeFmsJJY8M/Oh/BmIgCS54X2zoCasSMqqvQshjFiXMg/k4SkwXnF05mDwAF3dg29w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=bO3YbpKV;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 82200606A339;
	Thu, 10 Dec 2026 07:43:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82200606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=bO3YbpKV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=bO3YbpKVWwjPLTBSzFgzN2Rg/NQCLChUL/745HUbwqRhmy4CPNP/SO63NLjiUMgzZGm2TcezTJjUO
	 GFhQaqAuj8kDPDcXPyAhq4/GLBkDSwg+829RALuMrwxbI6GiQ8H0a/SfoVEUSjJ10AbWhW1YI+BsNt
	 +W11RGJE1aUgNjWs=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app08-12008 (RichMail) with SMTP id 2ee86b1a58268f0-79d2b;
	Thu, 10 Dec 2026 15:43:34 +0800 (CST)
X-RM-TRANSID:2ee86b1a58268f0-79d2b
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from  (unknown[104.224.130.48])
	by rmsmtp-syy-appsvr09-12009 (RichMail) with SMTP id 2ee96b1a5805f7f-7a410;
	Thu, 10 Dec 2026 15:43:34 +0800 (CST)
X-RM-TRANSID:2ee96b1a5805f7f-7a410
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Alice Mikityanska <alice.kernel@fastmail.im>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next 1/2] sit: use gro_cells on receive
Date: Wed,  9 Dec 2026 23:42:59 -0800
Message-ID: <20261210074300.10401-2-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210074300.10401-1-yanhaishuang@cmss.chinamobile.com>
References: <20261210074300.10401-1-yanhaishuang@cmss.chinamobile.com>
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

ipip6_rcv() calls netif_rx() and sit never initializes
tunnel->gro_cells, so unlike ipip, gre and ip6_tunnel, sit does not
aggregate received packets when the underlay did no GRO (e.g. veth).

Initialize gro_cells and use gro_cells_receive() in ipip6_rcv().
sit_tunnel_rcv() already uses them through ip_tunnel_rcv().

Found with big_tcp_tunnels.sh, which saw no packet larger than 1500
bytes on sit. Tested with iperf3 between two netns over veth (sender
GSO off, receiver GRO off): IPv6 over sit goes from 17.9 to 26.7 Gbit/s,
IPv4 over sit from 17.8 to 26.2 Gbit/s.

Link: https://lore.kernel.org/netdev/20261125161807.88675-1-yanhaishuang@cmss.chinamobile.com/
Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
---
 net/ipv6/sit.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/net/ipv6/sit.c b/net/ipv6/sit.c
index 3617f2bb4cd2..2b2148ba9945 100644
--- a/net/ipv6/sit.c
+++ b/net/ipv6/sit.c
@@ -787,7 +787,7 @@ static int ipip6_rcv(struct sk_buff *skb)
 
 		dev_sw_netstats_rx_add(tunnel->dev, skb->len);
 
-		netif_rx(skb);
+		gro_cells_receive(&tunnel->gro_cells, skb);
 
 		return 0;
 	}
@@ -1549,6 +1549,7 @@ static void ipip6_dev_free(struct net_device *dev)
 	parms = rcu_dereference_protected(tunnel->sit_parms, 1);
 	RCU_INIT_POINTER(tunnel->sit_parms, NULL);
 	kfree(parms);
+	gro_cells_destroy(&tunnel->gro_cells);
 	if (tunnel->dst_cache.cache) {
 		dst_cache_destroy(&tunnel->dst_cache);
 		tunnel->dst_cache.cache = NULL;
@@ -1602,6 +1603,13 @@ static int ipip6_tunnel_init(struct net_device *dev)
 	if (err)
 		return err;
 
+	err = gro_cells_init(&tunnel->gro_cells, dev);
+	if (err) {
+		dst_cache_destroy(&tunnel->dst_cache);
+		tunnel->dst_cache.cache = NULL;
+		return err;
+	}
+
 	netdev_hold(dev, &tunnel->dev_tracker, GFP_KERNEL);
 	netdev_lockdep_set_classes(dev);
 	return 0;
-- 
2.43.0



