Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796185934;
	b=baLsZhylBZXTx0fUqu0i9JKBjR63CleHX6RvNgIbqdpeMI+qDa6F04zZDYPCFnh478ku
	 RxZeOIx/cSHh7PlNgxLT2G4oi4Zy651Zjsnfh20PEcz7pOHUhW8lujgyVbjfasKXOKnsI
	 O8CI3EgKcF+677AJjsjsWcmvTt3jyiGP+kV2+bN5sYUrxm8xFmoxuWvEydZA+7Hja1r3T
	 n5hf0nXSGvGouqMujVE8q0oPrXKFqhTDKCg2XH06inl/S59HA2VhRgwbl8bZKSbdmrJr1
	 7J5Lqa9u615YA14/UArzmAWIXP6KNFLC1biHqR1WSFhSn5EbwfBn7RYftHBCyAHCUKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796185934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j5i/BMxhlecA1VCT0bRYYgaPKFMuQB5ZNQQlGxm9at4=;
	b=ookBGup3cUJjY3BKsw/0OxuKsXLfONamOxn5SRDXjxJuVsa1ycFJJ5IywPY+mRfMJeFV
	 LLYyQLAFog2S6jMBceaxuuSzXQBsa90koCjh63y5rdKiw52aFiKDS2DNPtcSMaqoTAHp9
	 iWlDfkl31fc5zncAlsl3uiwBi5H8Z491l5DiMgqlAb16L4+47GisFI9IC24Q6rKzZUf+x
	 AFNqz6DVG1XWVbJNFylm3DBiL70a4cFvGU6Nl6bFD9NFfWPKXMBIVFx6jRiANZV2vKfV+
	 Mod1kaBpnBFX2XheXAPRERLFjG7tGZ+5Gt2QbE6dAzcgERG5fbuEKXaGe06R/zLrScA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b="XvCw/WQX";
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8021E606A68B
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 04:32:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8021E606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=XvCw/WQX
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso8021433eec.0
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 20:32:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1796185934; x=1796790734; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j5i/BMxhlecA1VCT0bRYYgaPKFMuQB5ZNQQlGxm9at4=;
        b=XvCw/WQXTTu/TFmMMyhyTgVkMgwp8EUtNY06n/peEmAreoP63vLGIXI4r6BENg/Ass
         RieNQJoFUEAyE3dJaKwQVDKcYEUy5kwzOpoqMws1Bw6KoYufwDTpH79Z8gpL1OH4P4jE
         xCtHiAL2ZLCvvzR6OZj2AOPfLmSzhYe8H1WBUOBnhOE18pTVrJLBmJftZBb40kLeqn+t
         +9AjrxdAuGqPltNjc7PxK1Xb8ruyzskyEpkzQVZNeFAs6qz+eHbXWHRoWsPP1d/3RJ6W
         fJf2RzjfW1BYtgc7KdCM6Ecny0JrGujW0eR7rYr7l9oWZXUeCzO1/XX3cuhd2UPb++LJ
         cabQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796185934; x=1796790734;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j5i/BMxhlecA1VCT0bRYYgaPKFMuQB5ZNQQlGxm9at4=;
        b=gRwxspM8ZGE9trdUGgBZTk4vjcFlFXhDqzjGIsjTI2YT0aD1mxfUX3pGL0kzW+I5ln
         cuqwAxpRB4wc9gB1qgtrIBtjj+yqb2WDm9BVWtiFRisd/A4ulo9XZl1GbcyWNabQuu0n
         WpbnBfUs3lD2XVHJuA/lpYfUKAwmK1orSpBEM69lZAtt2Fn6EXBYqArb3gjUDkXdUDoX
         5Sj0/X+r9pmYDJyP6dOWrmJZO4CbTZek4x6Llh3AchzByY8Aewvifwg6S/9vMJSh2ES0
         nZB/NSwU4BU4ATX71Tclm9DwZrzTTD3vYg7Th48XDVtti5gGQZOKatynJsUmRRAFqpM6
         /spg==
X-Forwarded-Encrypted: i=1; AL+hErGG7WAVmmeuzmgKAP6KHsaiuG+v8f2oAGAix2Hby5Ae4JHVBqUumysWm/rKVayNaDqfy6Jt09Z1T+NKyq4ey0Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z9wYyOzDUGCQnm4NOnOzBZvyaa5f1Y4lQY7+YthAdo6P8JTOp9T
	/3PVhfZke9EraVk0mv6nFbLDBOKvoeQrlsG2jBUebXig1BM7GcFSz56mB4WBfsjtTJY=
X-Gm-Gg: AZFdTZeeOt19fbE9xptlPEt3Hc5/BCIdCXM18I8Qqqx+g67lCIze1Xmmr6v7FTn6n0S
	xLQsFRaG7WSrHcuURr0vy4vczkQZq+Qh1NHiNSvPenIrwPwz2Oh84OxUmhl9hNDC+TpEescSvlf
	wqEsZlzyKc8ZhGR0WR8zhZ5CnqMVKffEjuA0EXD81JO2Y7DpWtyVuIye9BSjL2sTGFHFgYByDel
	5q08y0F9kUDQd51IBrzC0sd5vgnUldoNquAbf719HYmENBJOEkJcmRp2NIqGTrAS1EG7UUQeS3I
	tlAnozpAkEwEVlLpbYCyWl+ghMHLE+LUq3xEbxtoSFaEOaCB9EZpH3KKdQGjZrba03Fdb9usSi0
	2TXYx0iOD9mckqJrx4gCOK30ba6NpdBMek7kLz1EL2j1N+V+O+PCGGOZA8xHzqUT0L3K0un1l8h
	zXfk0jm/D5fiHqTSaMhCsXHnscyjQKeQfQ+R8xCzBVeXmpuQCY8otzzylsgY6pWUJqLN39QCiZw
	gTdJ9LlmYl3n7qYNSRvHN2d01OLFYB+4xZ2s7vcrC7IJZ9Z24NqUJWzVJJVyZkLy7uwV91O7/f0
	RxFCA0AGcD0V/erSs6oq8/tQ+1Z6PmMkjOdM51H3VhJWEbwIcvQ/LHUD4I4cmDwnosa55XbPBit
	GzNjgYddIofDGttc7WKUB9fJfsGQ=
X-Received: by 2002:a05:7300:5994:b0:386:a915:8b97 with SMTP id 5a478bee46e88-386a9158dcamr38121567eec.27.1796185933672;
        Tue, 01 Dec 2026 20:32:13 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386d605c894sm54632028eec.2.2026.12.01.20.32.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 20:32:12 -0800 (PST)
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
Subject: [PATCH net-next v6 06/12] amt: size the encapsulation headroom by the outer IP version
Date: Wed,  2 Dec 2026 04:31:54 +0000
Message-ID: <20261202043200.286260-7-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202043200.286260-1-omar@blockcast.net>
References: <20261202043200.286260-1-omar@blockcast.net>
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
index 1780d3dca..79702b002 100644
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
@@ -3904,10 +3911,10 @@ static int amt_newlink(struct net_device *dev,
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
@@ -3930,10 +3937,10 @@ static int amt_newlink(struct net_device *dev,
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
 
@@ -4054,11 +4061,7 @@ static int amt_device_event(struct notifier_block *unused,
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
