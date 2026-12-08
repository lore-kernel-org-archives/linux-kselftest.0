Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701135;
	b=rbBIdkJLFhPWFUGw/D0b7AtIBTlxey15gCBjzT8A2lwtzsHypNE8BM6TlXv/qGIcQm1Z
	 fLsAnntpnjHjbFDq4ckmjvO9GaCP6qYQKPdVx1d6vMEIoE4sFSPFiilghyf5f4RfHHVmz
	 jgxX/I90TfOvZPk/hq2/rFoGPaXVMV2tXeqR6F2LaAC5jgRxIA1pXcNnlYoCwib8u4jxA
	 tVRAyS9WAXT7U4YEiVhoIoHMLkWvH8NAn28qcUX5uAnwx1cjOBZ5RafmUqdgrykWmqf6v
	 Js4ytGdB55a2+1Wa/xH6Du5D5+mcjJ96sPOquD6uIUEw26A2TsB4kqpjICqlD38jOVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lm+xUOG8NDThpPspNmaTF0oX0xby/geCVNvCOr05JXY=;
	b=rx9jYXaAbz0OrfvI20ZDxWAyuZBbVIfM79H8U0SpC6lcksChwHLiSu6XE9CsUtYRLy/n
	 ccpwUetwF9TkuGV7dYG1dWjUxQTybeKKwAd3dGc1WdCS4+Jt+1tjS8FhmCELpHImnK71e
	 bV8vS7L1uqLZBwUpYvJKuw03aI4NFQjV/SPyAH/GOX9S+KngU1RWz7ipyE0eX2TLaR0Ni
	 KXlPgLoyEcv2BE2BUs9dPtDpFz4NPTPPzfa+2mWaGxRLAOO3qrix0qQ5T4KcucpW7amdG
	 H/AzCf7BeTXRIwNBZhK6nTxx+89kVB1iQ+dTlB5xgzerfMGbYGnocq4CtSF+qToxROQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lXiIrT5k;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E372606A33A
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 03:38:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E372606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lXiIrT5k
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so4769577a12.0
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 19:38:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796701133; x=1797305933; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lm+xUOG8NDThpPspNmaTF0oX0xby/geCVNvCOr05JXY=;
        b=lXiIrT5kXDfh01nhnO+jHeXnFbs+7FmPIflIWIi0rA6bHRGp/RWzFU0KC+HGZ5Mn+l
         LbFJN3gJr+Epk60vZ/jI2m9DkQqxIVj9uYDapcnyZHAwHEjfNsYIYY+WleboQfy1R49t
         U2kYRPHjHXsIF/h2BM+KFyBmKWATanhHJEMsXetU/psJ2mrd6t92q0ECb9f2zlAQmlXB
         VnC2YI+GPL2gqO3xSgKXp+DvFpoyAVKGutrxXPgALLr3nGO3xL/ALKgGyWGClg12OAUB
         GDs8Dw3VsPIn3lQyrIflwJRz0XqzmfElZVM2jCy63UfZlG58VS1FLQegXc2CBC/jfSvo
         VGNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701133; x=1797305933;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lm+xUOG8NDThpPspNmaTF0oX0xby/geCVNvCOr05JXY=;
        b=GZlJTTnrj4jLE2BXD9VsKjAaWmLK9TG1zXz26CQzVRAS4biXWQqLL8J0cseqUimdqj
         a5h0VoNcJ/Gp2dR6UXI6mIuLJZnhYf9BufKFIiaKgdpllR408bvWkuM7Qd4czRBaPxHk
         gvngDhh+V2a3F43KpEe92zkpEELIqyhJyVh/XbLzi63ZuQns1mdCE9fgDV5HyVKsWrCI
         9YAFqCT5MZuZqkosjRDFpb+l2OfofPU9aOf1jG9Jc7SgLFXEsYamJedLEcDr8BpaXyGY
         XO+OC97Dl1HMCKb7uJz6lTMVraas6890eA1JR/H0tb7cyU85al2MW/zX+i9HSthTtXkF
         66pA==
X-Forwarded-Encrypted: i=1; AL+hErHIc2c/zIbA1WWA7hPGS8F8+ct9xYPkI/caqzVFWa/nmMPfhgQMUBlw0yp/5EgSyHqGYPOvbIX1xBdUqLbUJEQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8yuwuWPgR0P20wVsy7pkNvLBzsUZuryZM8d/Z21yH9d5E/yDgP
	7DIn4quD0SdsSQTtY+NsOuIHFa6OI4nNqw1TdX0hVfb9UBQskbyivDv7
X-Gm-Gg: AZFdTZdJp/6CGbIzs/jwVcQDAZoL9dmr4RdB7IgU+pH/+Fvs0sgjpPWFT5NZpzNnj61
	20ae0XK7K9h8v+ShUDTkurNcPFzx1oI/LqfrkbcMLRAn+LLPUmLiYHssBtL+6uyVedV3bqBsSYJ
	Orpapm9Y3lkb4ITW3RHdiZ7ypNrIA49438u+QfboMcGPTtYI353I65fRYTZzEDV2+seB76kaI+a
	zyl4QESpNLOdgN78GqNJ/cKLWlGJWDTtI3HjFdFeJR9pVLivD4Xl4nwF7fn//WYpUGtMrKtEXe3
	gv8ALspWZAwYWQB5Z2aPXh4mCpt5gAsrt2zi7IfA0rxBINipDke1iyutH0Fkg0W1ZBDluzHr3CH
	Lu89sCqtBYZ7sn2GsQgEhBVXhvMMnJ9BMcaWx5CaABOi13thlEeyt+JPWYB9cHy/j+JHSIH9REV
	BlZ6J0tV847ELFEytEp6mpmdi8DKAfPxKuE6dZveOcuN+D1f/HT8EzUXps3rD0Fyj33+LbmPAtU
	E05vSZvUqsZaI98y4lrkM41xEEPAIt6tHMIkB8rx4EXOW38t7pr9GpLt/haQj7y0GQpR/VWXZNY
	VwXx46K1GGIKdELESkett2oaE1dZMPtpCSLKcPUuIyoQpsjgQJPr6OmDNOmeAezpJgqVC53hnQ=
	=
X-Received: by 2002:a17:906:9c89:b0:c3f:dce3:20d5 with SMTP id a640c23a62f3a-c52621ff886mr781004066b.22.1796701132927;
        Mon, 07 Dec 2026 19:38:52 -0800 (PST)
Received: from dau-home-pc.. ([95.139.238.191])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b381f73sm483469066b.22.2026.12.07.19.38.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:38:51 -0800 (PST)
From: Anton Danilov <littlesmilingcloud@gmail.com>
To: netdev@vger.kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Florian Westphal <fw@strlen.de>,
	William Tu <u9012063@gmail.com>,
	Meenakshi Vohra <mvohra@vmware.com>,
	Matthias May <matthias.may@westermo.com>,
	Mazin Al Haddad <mazin@getstate.dev>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v9 4/5] ip6_gre: use the inner protocol for ip6erspan xmit and the MTU floor
Date: Tue,  8 Dec 2026 06:38:23 +0300
Message-ID: <20261208033824.215908-5-littlesmilingcloud@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208033824.215908-1-littlesmilingcloud@gmail.com>
References: <20261208033824.215908-1-littlesmilingcloud@gmail.com>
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

ip6erspan_tunnel_xmit() still uses skb->protocol for several decisions
after the inner protocol has been classified. When skb->protocol is a
VLAN EtherType, a tagged IP frame takes the default transmit path and
the inner IP length is skipped when setting the ERSPAN truncation bit.

Use payload_protocol for the inner length checks and for native
ip6erspan transmit dispatch. Tagged IPv4 and IPv6 now use the fixed
or inherited traffic class and the configured or inherited fwmark for
the outer route lookup. Tagged IPv6 also honors flow label inheritance.
An AI review of an earlier version identified the traffic class issue.
In a VM, tagged IPv4 with TOS 0xb8 and tclass inherit went from outer
traffic class 0 to 0xb8 on both ip6erspan v1 and v2.

The native IP paths also apply the configured encapsulation limit when
enabled. Emitting the Tunnel Encapsulation Limit option adds eight
bytes of destination options and reduces the available MTU accordingly.
For tagged IPv6, decrement an existing inner limit or send ICMPv6
Parameter Problem and drop the packet if the limit is zero. The loop
check also drops tagged IPv6 whose source equals the tunnel remote.

Use the classified protocol for the minimum MTU in ip6_tnl_xmit().
This also affects ip6gretap: tagged IPv6 now gets the same 1280-byte
floor as untagged IPv6. On -EMSGSIZE, ip6erspan sends Fragmentation
Needed for IPv4 and Packet Too Big for IPv6. Oversized ARP frames
with and without a VLAN tag were dropped in the VM without calling
either ICMP handler.

The advertised MTU can still be too large. With native ip6erspan v1,
underlay MTU 1400 and encaplimit none, the tested base
(3a3cf3118f1f) and v8 delivered inner IP packets up to 1330 bytes
untagged and 1326 with one 802.1Q tag. One more byte was dropped in
each case, for both IPv4 (DF) and IPv6. For tagged IPv4 the tested base
sent no Frag Needed to the sender.
With v8, a tagged IPv4 sender received an advertised MTU of 1338;
retrying at that size produced another Frag Needed reply. The tested
base already advertised the same oversized MTU for untagged IPv4
and for IPv6 with or without a tag.

Signed-off-by: Anton Danilov <littlesmilingcloud@gmail.com>
---
 net/ipv6/ip6_gre.c    | 10 +++++-----
 net/ipv6/ip6_tunnel.c |  2 +-
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/net/ipv6/ip6_gre.c b/net/ipv6/ip6_gre.c
index cc3aa76e37a3..69f5452f27fc 100644
--- a/net/ipv6/ip6_gre.c
+++ b/net/ipv6/ip6_gre.c
@@ -1011,11 +1011,11 @@ static netdev_tx_t ip6erspan_tunnel_xmit(struct sk_buff *skb,
 	}
 
 	nhoff = skb_network_offset(skb);
-	if (skb->protocol == htons(ETH_P_IP) &&
+	if (payload_protocol == htons(ETH_P_IP) &&
 	    (ntohs(ip_hdr(skb)->tot_len) > skb->len - nhoff))
 		truncate = true;
 
-	if (skb->protocol == htons(ETH_P_IPV6)) {
+	if (payload_protocol == htons(ETH_P_IPV6)) {
 		int thoff;
 
 		if (skb_transport_header_was_set(skb))
@@ -1077,7 +1077,7 @@ static netdev_tx_t ip6erspan_tunnel_xmit(struct sk_buff *skb,
 			goto tx_err;
 		}
 	} else {
-		switch (skb->protocol) {
+		switch (payload_protocol) {
 		case htons(ETH_P_IP):
 			memset(&(IPCB(skb)->opt), 0, sizeof(IPCB(skb)->opt));
 			prepare_ip6gre_xmit_ipv4(skb, dev, &fl6,
@@ -1122,10 +1122,10 @@ static netdev_tx_t ip6erspan_tunnel_xmit(struct sk_buff *skb,
 	if (err != 0) {
 		/* XXX: send ICMP error even if DF is not set. */
 		if (err == -EMSGSIZE) {
-			if (skb->protocol == htons(ETH_P_IP))
+			if (payload_protocol == htons(ETH_P_IP))
 				icmp_ndo_send(skb, ICMP_DEST_UNREACH,
 					      ICMP_FRAG_NEEDED, htonl(mtu));
-			else
+			else if (payload_protocol == htons(ETH_P_IPV6))
 				icmpv6_ndo_send(skb, ICMPV6_PKT_TOOBIG, 0, mtu);
 		}
 
diff --git a/net/ipv6/ip6_tunnel.c b/net/ipv6/ip6_tunnel.c
index 931911b5e8a8..3d8b2d5851ef 100644
--- a/net/ipv6/ip6_tunnel.c
+++ b/net/ipv6/ip6_tunnel.c
@@ -1227,7 +1227,7 @@ int ip6_tnl_xmit(struct sk_buff *skb, struct net_device *dev, __u8 dsfield,
 		max_headroom += 8;
 		mtu -= 8;
 	}
-	mtu = max(mtu, skb->protocol == htons(ETH_P_IPV6) ?
+	mtu = max(mtu, payload_protocol == htons(ETH_P_IPV6) ?
 		       IPV6_MIN_MTU : IPV4_MIN_MTU);
 
 	skb_dst_update_pmtu_no_confirm(skb, mtu);
-- 
2.47.3

