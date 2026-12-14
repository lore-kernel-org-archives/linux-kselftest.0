Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291311;
	b=yZqZ3dp0MQCWJUurCwt7nGOEUrouCRJBrFd8I2OUpeZAp9f9YocrUapx06KAttHgZ7V5
	 B6dH3t/r3/PGpmb0caLvX+dtoHX6JnbXT3iDC+wmxj95oorLyhtNLmOXp71xCKevx4aU5
	 4//ULFNKV3ME5BDkMOSWocHK9BCH51xI+OSW0Gksrzf2uE3rB6xkD82jTAYQ/sIb8blG/
	 vlrxAB4CNClNnXMY5onVrGxz5J4BXL5WmwTiWOG/PxhzkHxD+gdhWtoNoY2PU/UQhrw/V
	 jgVQcv1ZE+orMb9xvYT8e68L/60qtB59PEHFe1uqGlb0YttOMRvRQVYu90OqnlLSuHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q97vt7ynthASAiyr5IS/mg58e1rUaxfAwnk1tds0g4I=;
	b=BzTig2kgM4McUDaP6XKRuO20zMDh9+1bjEnbmFQz2rKTk1gw6iZ0XRkXh+h6wxipH40j
	 gJGoMSTT1T+1/k9LcPkHbWQvBQ714cUHoV+VxEmlBVXAxksSkBZRyZ47srjtuDL0TS3eS
	 BY6kNPJHmZ28HC4gHvuPd7OITLXa9mmdlFjuegTCw+JbDpSlz+5uW5m/OZPavQQN04O/J
	 TCcQoUTFF/o6rfyOTVGbmS/i8iUVzgwFl6eBgbz2Y/kMy/e/F8KNFkRXeYUsn7mQ6H6Ki
	 YTmsjx05XVRG1Mms/pf51gFF2fDDbCpO9dITfVEFH6Zp7SP4KCYXlBnJrVcXAPCxw2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=K407V2vP;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0045F60A2620
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 23:35:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0045F60A2620
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=K407V2vP
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so226528c88.1
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 15:35:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1797291310; x=1797896110; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q97vt7ynthASAiyr5IS/mg58e1rUaxfAwnk1tds0g4I=;
        b=K407V2vPx+lk2nJsfnwQQBAn/AavXl4etqmeKpAgrSqUUYcdnP9pgdhG7KcHOvPZu5
         Y1XCtcQ5PAi4dwIiOvHueja5+pRmvDHV03Zrxg3WL9ZOtdbajtk2fEU3KS2CdbJTCvoR
         b1b91K/HNgxyWlZpwrYyRqhlIBMmtDEFkfbV/MWRfjrppRh/RWAMU3xicKsbWfhBwrIZ
         ZhGB3/1egN0L0JJDOJ0ChvReW+J/5qcOzzbRhfXqFH6cwiBQIf0FQrOL98M8hRIylCUL
         U//yv5STzceIbxxybPpSP6xsj0r5CzBJVpeqZC/gZfUpXa7gQms4VAPXgtTVPSDFJNHr
         z6dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291310; x=1797896110;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q97vt7ynthASAiyr5IS/mg58e1rUaxfAwnk1tds0g4I=;
        b=TIbBXrlbZYI6biQiG1+wEsyWd2VSibfkOinniB2eocmiJn0P8PfcVDCTd98BHBmE1D
         /23Z9qhS0fNn2QTqTCmGE2kPhmjB2Eo+UQtggmC3kZJao4bl10LGFJQ3yyYwbF9ZW32i
         /hjN/bb6lcGkXFr+VlPiOYH/XFvZ+t8bnvkjokiDa2FxdCa4aqI6k5GDsK0oPLm2NhjS
         M/08Wu9UXlIYOKWYzF4rKasblFYnzP/nX6ma2qk1TExhWtwK8ArBIY95CxkiLhBdaTns
         XTy86wu9uPYLWr3fMuGpNF4W814Hbxsve+ugPAy93+IK7q1tvyzHz/nOubuw7h5Ze1Q9
         6JaQ==
X-Forwarded-Encrypted: i=1; AL+hErEz8319yzVrb8XkwngKULDfQy4aprhwb4O1WZ30EoyqLFgTb4AuSCmjAZeNNn6LXKn8vi3Cyf3pD56rjLwsyVY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWBwEnlK6i4FEcxzjxi/tdiTPjjK82oro8Xr6ePB5se5ZNcVJN
	3we1/VGWaa8/zWxBNNMqKRo1I964MlrIojAeKuAK4BINpMZmOJefasKAImGFGM4ti70=
X-Gm-Gg: AZFdTZeNKgCDU95ucwXJ1pKjGVNbejM5XuIfA7ph2w5RtHcG+kiQRp6JC4INkgLWp9J
	8pmQQcdKL5kraODQtrNDl3o+70KXvRfmTQgkYdObFFrhU1JlibrLqPV1avitEy2JGQaIZBYLrW3
	r6UJKuMmTKuQ3f/CrAZJh8eclNwteHqm0BJ7y58B8Cm04kCA6mfzqYk14i3bEAACE97Y9lRPUhB
	Mv8RMe99KgDRaQn+Y+k3qMllmHwWD7Mpz1sKm92e37k5E9qWnCzF+FI0nN3ovpO3eOquXm+Za5S
	qHJjQAxtkKmWU4+nAKm+dq6ePNoiF5FRkLpDR4OU9Fi9m4rImM8wGd8oqq5CdRVY2WEh0zWQGbV
	zG+6TQlu00V1OFIKP+1y+iwnvIqc18zLFlt+EpHWpcuFNlXn/8b5pHOL3aPTyi28mFuaTxC4Hjy
	UJcZH5e/HciAwp2xlXTBkn+yEhCu5sliALbyHzdyqWeJU3PwTqzd2F5M5/16CVMwO6d3wYjlJQ3
	5dNgOBBpZFSFrXRI0mf9zx3OUo85hCQn9ZS36z3OXsL3XaCJvhGS+YkRrGylYclVXMh7yxjDoEX
	2uhPOJ7cX5jHiCqokCJ8GMuJAJ84Ev767Q30zUgyOkrhh4IJNIFJdpIUi9CSr8W+EvNlKG1HBAi
	NAG4kjfcu2MGHh8CbkQV/OI62+lM=
X-Received: by 2002:a05:693c:69c5:b0:38a:3d57:ad7 with SMTP id 5a478bee46e88-38a3d571388mr679785eec.0.1797291309926;
        Mon, 14 Dec 2026 15:35:09 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a3a2d9sm250035eec.19.2026.12.14.15.35.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:35:09 -0800 (PST)
From: Omar Ramadan <omar@blockcast.net>
To: Taehee Yoo <ap420073@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Willem de Bruijn <willemb@google.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>
Subject: [PATCH net-next v7 06/12] amt: size the encapsulation headroom by the outer IP version
Date: Mon, 14 Dec 2026 23:34:48 +0000
Message-ID: <20261214233455.666983-7-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214233455.666983-1-omar@blockcast.net>
References: <20261214233455.666983-1-omar@blockcast.net>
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

AMT_RELAY_HLEN and AMT_GW_HLEN, which size the device's headroom and its
MTU below the stream device's, assume a 20-byte IPv4 outer header, 20
bytes short of an IPv6 one. A payload near the device MTU would then
exceed the tunnel MTU that amt_send_multicast_data() computes from the
route and be dropped there.

Add AMT_RELAY_HLEN6 and AMT_GW_HLEN6, pick between them in amt_hlen(),
and use amt_hlen() at newlink and on NETDEV_CHANGEMTU of the stream
device, so that the stack refuses such a payload first.

amt_v6() is still false for every device, so there is no functional
change.

Assisted-by: LLM
Signed-off-by: Omar Ramadan <omar@blockcast.net>
---
 drivers/net/amt.c | 25 ++++++++++++++-----------
 include/net/amt.h |  6 ++++++
 2 files changed, 20 insertions(+), 11 deletions(-)

diff --git a/drivers/net/amt.c b/drivers/net/amt.c
index 87d89420f..aeb768ce0 100644
--- a/drivers/net/amt.c
+++ b/drivers/net/amt.c
@@ -101,6 +101,13 @@ static unsigned int amt_ip_hlen(const struct amt_dev *amt)
 	return amt_v6(amt) ? sizeof(struct ipv6hdr) : sizeof(struct iphdr);
 }
 
+static unsigned int amt_hlen(const struct amt_dev *amt)
+{
+	if (amt->mode == AMT_MODE_RELAY)
+		return amt_v6(amt) ? AMT_RELAY_HLEN6 : AMT_RELAY_HLEN;
+	return amt_v6(amt) ? AMT_GW_HLEN6 : AMT_GW_HLEN;
+}
+
 static void amt_outer_saddr(const struct amt_dev *amt,
 			    const struct sk_buff *skb, union amt_addr *addr)
 {
@@ -3993,10 +4000,10 @@ static int amt_newlink(struct net_device *dev,
 		amt->qrv = READ_ONCE(amt->net->ipv4.sysctl_igmp_qrv);
 		amt->qri = 10;
 		dev->needed_headroom = amt->stream_dev->needed_headroom +
-				       AMT_RELAY_HLEN;
-		dev->mtu = amt->stream_dev->mtu - AMT_RELAY_HLEN;
+				       amt_hlen(amt);
+		dev->mtu = amt->stream_dev->mtu - amt_hlen(amt);
 		dev->max_mtu = dev->mtu;
-		dev->min_mtu = ETH_MIN_MTU + AMT_RELAY_HLEN;
+		dev->min_mtu = ETH_MIN_MTU + amt_hlen(amt);
 	} else {
 		if (!data[IFLA_AMT_DISCOVERY_IP]) {
 			NL_SET_ERR_MSG_ATTR(extack, tb[IFLA_AMT_DISCOVERY_IP],
@@ -4019,10 +4026,10 @@ static int amt_newlink(struct net_device *dev,
 		}
 
 		dev->needed_headroom = amt->stream_dev->needed_headroom +
-				       AMT_GW_HLEN;
-		dev->mtu = amt->stream_dev->mtu - AMT_GW_HLEN;
+				       amt_hlen(amt);
+		dev->mtu = amt->stream_dev->mtu - amt_hlen(amt);
 		dev->max_mtu = dev->mtu;
-		dev->min_mtu = ETH_MIN_MTU + AMT_GW_HLEN;
+		dev->min_mtu = ETH_MIN_MTU + amt_hlen(amt);
 	}
 	amt->qi = AMT_INIT_QUERY_INTERVAL;
 
@@ -4143,11 +4150,7 @@ static int amt_device_event(struct notifier_block *unused,
 			amt_dellink(amt->dev, &list);
 			break;
 		case NETDEV_CHANGEMTU:
-			if (amt->mode == AMT_MODE_RELAY)
-				new_mtu = dev->mtu - AMT_RELAY_HLEN;
-			else
-				new_mtu = dev->mtu - AMT_GW_HLEN;
-
+			new_mtu = dev->mtu - amt_hlen(amt);
 			dev_set_mtu(amt->dev, new_mtu);
 			break;
 		}
diff --git a/include/net/amt.h b/include/net/amt.h
index 82ab63876..726026259 100644
--- a/include/net/amt.h
+++ b/include/net/amt.h
@@ -429,9 +429,15 @@ struct amt_dev {
 #define AMT_GW_HLEN (sizeof(struct iphdr) + \
 		     sizeof(struct udphdr) + \
 		     sizeof(struct amt_gw_headers))
+#define AMT_GW_HLEN6 (sizeof(struct ipv6hdr) + \
+		      sizeof(struct udphdr) + \
+		      sizeof(struct amt_gw_headers))
 #define AMT_RELAY_HLEN (sizeof(struct iphdr) + \
 		     sizeof(struct udphdr) + \
 		     sizeof(struct amt_relay_headers))
+#define AMT_RELAY_HLEN6 (sizeof(struct ipv6hdr) + \
+			 sizeof(struct udphdr) + \
+			 sizeof(struct amt_relay_headers))
 
 static inline bool netif_is_amt(const struct net_device *dev)
 {
