Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466057;
	b=xccYTBSaqMgH0cwhEjd8iDhFl76cvU9kxPiGvQCmBL8OoDFxiEdjLf4DqQ7yzD67gyrr
	 FMPP2H9irlDcfA4TMtDoN2lniYt8l2guooc5Mb+ZRt1PNFtTU/Gc5WWi04Iua63smgmqB
	 ftmvxX1BxWo6SIVt/s6R/x5Caa6JT7DV5+C6lCpgJreEJXru74KGaksI3O2fYL+MUBGTy
	 ITAJBNwiPdu9+oqyVI+i5wTVU2S7ncXrSJaJeDCSRAAlSZhwZD+c1ikPnmqdfUNuUjv6l
	 F02RdLXPwuYEskrk7JNZ+gakY5vm823jQw1RdWlgr7wDTDrl51OfibZJuod/MUTMrmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LGXdxXS/DqbbFjKotwt6tSUTiXXLd4Wsg5ekpwtr93w=;
	b=M/5lFXDiWjmHFCOTTHA3t6SM2lYPQYZIBtIR4zKB1ywqI27qeUAY+eryrXEewZiB18pV
	 ZnS/YJghr+x3mizDUQ0AeSwGPwn2BhAhsA3/TBGCnc32sBxeQey6meeJw7d6MLECDtcQf
	 vVmskUB38kXMmdatqInJksvKlq8icJkLZ0CAdfv9qsjb/F3Hu8pBpG/u762zc/+aUndYM
	 SvA0azrLy3V3BHu12d13BZymUAIXWkNbQnUVxyUaotT1VhopLDd/gbTO5/6yD53JljihA
	 RpunddaHRH2k//NGIyuHxkNkjBucN5NFzXlMmFKfo9tDXC/Xn43kTf9/bknkUGUNS4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=M0AZyke7;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74EFC606A685
	for <linux-kselftest@vger.kernel.org>; Mon, 28 Dec 2026 13:54:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74EFC606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=M0AZyke7
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5588e01920so835023766b.0
        for <linux-kselftest@vger.kernel.org>; Mon, 28 Dec 2026 05:54:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798466055; x=1799070855; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LGXdxXS/DqbbFjKotwt6tSUTiXXLd4Wsg5ekpwtr93w=;
        b=M0AZyke7+PqwxGa22TIaH9H2/0fitRwFyGejXj+WtrVHlPr8CZzsUF0MhZpufq9cHj
         kEq93Yuu3Q3ZgmrQtv32dBxtpAPVYBQQg8umDZV6lQQa7qsX12A4uVCB93Si3+Opz+lc
         VmbVqaHYZLA0YfJhZ9UK05/hvV9vtfsjKPZ2DvAEe68FU+7C65PNTy0FAJEqQh1Bo3hc
         5ly8wom1AWy1ThxtGryVrK44QMIisbFm1Zx6JXUdGbBiz+0DWQzjf2QPxq7gur+I0UVO
         3zWddbbapg1eMAybjG98yi1HuJ0iclggXq0VVJq07loi3j2h+JngXy7vyNIXsIJdPOtC
         RfJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466055; x=1799070855;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LGXdxXS/DqbbFjKotwt6tSUTiXXLd4Wsg5ekpwtr93w=;
        b=DoWFbOD+OpxOOWtyj/YD1iXYoXzwSXbdJ4TvrMtTVppXh/LCWKqw4fUAq2Z5aOGP+J
         T8yW1nyfcpaSIwBHmMbWZhiIST0uNwURpjqTxNJAiyt+Vt1NjnZv74p+GkfXWCHwaf9U
         XEHsoSv8KboiNESOUh0Sa5sYVoTGBmBa8tteaTCJW3HNTJrPD7xFk6v+CxMopFMgOEOJ
         auEAytNsnGksIcW7Qea2qmH21AY8gCbxYmnw1IlC3mX4NALGQ2BPSDmmyRIBo6Aqk7dI
         UpjU8yy03tQz5plQa4DP/KbclBIrrUKmyZcxR/aJEyrMQyGGFO2sKbi6jAckSB5AYdaU
         atnw==
X-Forwarded-Encrypted: i=1; AL+hErGU/Njlic45D4B039US6P/cSMfGg1tlUrJ0fj351sGUSQS4Z14EZ2xGoBZ/jj39hTX/MN2JJ7Yv2hN3AKpDtgA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0SxNZ8u83sADcSJYh1asHYS3wkxzf3J+m7I3kszkgRqzZZa2X
	10DNwjQUPsqRPdDLJFnrgQCf8xKlgN7n0BHSn0BUJ5FOQ6WdD1KlLwQNRpCKTwzUxw==
X-Gm-Gg: AZFdTZfLfkP7rqMSO+VBUfm0W/Cp7MfLPV737JmBV5FYjygCGcJaJNlbP7xCMk54oJJ
	0y9gmP3CA87nXGjb7WOeC+Ewrmw/LVuTefkVqg8EmbU46al6scNzbR6KPi/cpazuAhtZY2BV/V7
	9W0jvgGGIMNpcGuQeTV2eFI2yZiD0xN/0Bf6UyNtJW1MeYgNE+SSojNFOLvUaOSbuFv1Y20ftU/
	5RtvDG7MPE7OdI0+Qek3B++NNu8CfA1UxTxeP83XOZ1ILm7ECEBxUnpM4MVUgSWYCBvvVJnxEcH
	xCJ69xo2BQgXzH84+QwEGE517QvM8Cc0cOmne6qH6jbGUgDYM3j8fF8Vx56e/IEzKPLawaiMGoI
	ynZbJfwtQh6YeOozJxvbbMBFBGrTj/LmaT+SWmaZ77FRyq2vKxXw/pb/VwjtrkJA7gNKSV0Bvvy
	coFUfxvyoegSN2+UcrcgYm+Si+sClT6P/p70GDH2TdihsMKXZs6Xt3Qq/p8uMN2/5Ig2XqBHbuQ
	kGgM83BZmkh9r8xibRQP8jEZ0D5FsAx9AzN/2Z/jhIj31WshJ/a5CqDoISBHry6i/VSE66CUaIT
	cgqYu2UR/HeqYi1o7RPFtKzAR5KBj0zqQYTs/ck3bNbh/IsKXHVJG2Q0ZVu6j8fwVDNJd+T/r9G
	epzaDU/D1gPDmwwcWnQptrULJdHDcZGjCFoRN+HwiEewH8UKF17VOyW9YzYUlfXH1thlxru3FQI
	kSu4sGLQJ5cAtvkh+fvkie4ymqUS54vbI+PCLZzUZyw8f6lbz3xmVrOvnvk31Ssl2V2UFPDSvTZ
	wDNoe9P+st8xuIJSG0OWm9xg38L/jcR686uS4i0Tb/PcZlM5AEwhp6qGJIYfKslfX3iuCQx6NUl
	1TWFZZaJZImQPYdc3erzTZre5YuiiMwJA4c8+y5ol7dg2iAfeNQm300cKtoBPUo=
X-Received: by 2002:a17:907:d0b:b0:c50:8612:d441 with SMTP id a640c23a62f3a-c59ea8266bdmr1191423266b.21.1798466055443;
        Mon, 28 Dec 2026 05:54:15 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f789sm781973766b.12.2026.12.28.05.54.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:54:15 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	willemb@google.com,
	willemdebruijn.kernel@gmail.com,
	dsahern@kernel.org,
	idosch@nvidia.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	steffen.klassert@secunet.com,
	nbd@nbd.name,
	kuniyu@google.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 1/2] net: gso: give every fraglist segment the TTL of the forwarded packet
Date: Mon, 28 Dec 2026 14:54:09 +0100
Message-ID: <65e4a0a4ad863a8d0147b5d040fd0ca5b3d505f4.1798465950.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798465950.git.julius@bairaktaris.de>
References: <cover.1798465950.git.julius@bairaktaris.de>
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

With rx-gro-list, GRO chains the packets of a flow into one
SKB_GSO_FRAGLIST packet in which each keeps its own headers. Forwarding
decrements the TTL or hop limit in the first header only, and
skb_segment_list() copies the MAC header to the other segments but not
the network header, so all of them leave with the TTL they arrived with.
A DSCP or CE mark set on the way is missing from them as well.

Copy TTL, TOS and DF, or hop limit, traffic class and flow label, from
the first segment to the others in inet_gso_segment() and
ipv6_gso_segment(), which already rewrite the network header of every
segment. GRO chains only packets in which these fields are equal.

Eric Dumazet asked about this in a review. I confirmed it on an IPQ8074
router that runs OpenWrt (kernel 7.3) and has rx-gro-list on its LAN
port: of a routed UDP stream of 4000 datagrams, 37 to 78 per run arrived
with the TTL that the sender had set. With this change none did, over
IPv4 and IPv6 in 3 runs each. The selftest in the next patch fails on an
unmodified net kernel and passes with the fix.

Fixes: 9fd1ff5d2ac7 ("udp: Support UDP fraglist GRO/GSO.")
Fixes: bee88cd5bd83 ("net: add support for segmenting TCP fraglist GSO packets")
Reported-by: Eric Dumazet <edumazet@kernel.org>
Closes: https://lore.kernel.org/netdev/CAL4Wiiq+z9rcCXUWyscc1=EJPaDwvHBNbXRbFunSurVy2wiuew@mail.gmail.com/
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2:
 - Read SKB_GSO_FRAGLIST at the declaration of the flag. v1 did not apply
   next to the pending "net: keep the TCP fixed-ID flags on the header
   they describe" (NIPA).
 - Shorten the comments, and say in the message how the bug was
   confirmed and the fix tested.

 net/ipv4/af_inet.c     | 14 ++++++++++++++
 net/ipv6/ip6_offload.c | 13 +++++++++++++
 2 files changed, 27 insertions(+)

diff --git a/net/ipv4/af_inet.c b/net/ipv4/af_inet.c
index 5d03a9149b40f..4dc5041c6656d 100644
--- a/net/ipv4/af_inet.c
+++ b/net/ipv4/af_inet.c
@@ -1364,8 +1364,10 @@ void inet_sk_state_store(struct sock *sk, int newstate)
 struct sk_buff *inet_gso_segment(struct sk_buff *skb,
 				 netdev_features_t features)
 {
+	bool fraglist = skb_shinfo(skb)->gso_type & SKB_GSO_FRAGLIST;
 	bool udpfrag = false, fixedid = false, gso_partial, encap;
 	struct sk_buff *segs = ERR_PTR(-EINVAL);
+	const struct iphdr *iph0 = NULL;
 	const struct net_offload *ops;
 	unsigned int offset = 0;
 	struct iphdr *iph;
@@ -1424,6 +1426,18 @@ struct sk_buff *inet_gso_segment(struct sk_buff *skb,
 	skb = segs;
 	do {
 		iph = (struct iphdr *)(skb_mac_header(skb) + nhoff);
+		/* Forwarding updated the first header only. GRO required
+		 * these fields to be equal.
+		 */
+		if (fraglist) {
+			if (iph0) {
+				iph->tos = iph0->tos;
+				iph->ttl = iph0->ttl;
+				iph->frag_off = iph0->frag_off;
+			} else {
+				iph0 = iph;
+			}
+		}
 		if (udpfrag) {
 			iph->frag_off = htons(offset >> 3);
 			if (skb->next)
diff --git a/net/ipv6/ip6_offload.c b/net/ipv6/ip6_offload.c
index 01642900c0fa3..be43e88cd6467 100644
--- a/net/ipv6/ip6_offload.c
+++ b/net/ipv6/ip6_offload.c
@@ -100,7 +100,9 @@ static int ipv6_gso_pull_exthdrs(struct sk_buff *skb, int proto)
 static struct sk_buff *ipv6_gso_segment(struct sk_buff *skb,
 	netdev_features_t features)
 {
+	bool fraglist = skb_shinfo(skb)->gso_type & SKB_GSO_FRAGLIST;
 	struct sk_buff *segs = ERR_PTR(-EINVAL);
+	const struct ipv6hdr *ipv6h0 = NULL;
 	struct ipv6hdr *ipv6h;
 	const struct net_offload *ops;
 	int proto;
@@ -156,6 +158,17 @@ static struct sk_buff *ipv6_gso_segment(struct sk_buff *skb,
 
 	for (skb = segs; skb; skb = skb->next) {
 		ipv6h = (struct ipv6hdr *)(skb_mac_header(skb) + nhoff);
+		/* Forwarding updated the first header only. GRO required
+		 * these fields to be equal.
+		 */
+		if (fraglist) {
+			if (ipv6h0) {
+				*(__be32 *)ipv6h = *(const __be32 *)ipv6h0;
+				ipv6h->hop_limit = ipv6h0->hop_limit;
+			} else {
+				ipv6h0 = ipv6h;
+			}
+		}
 		if (gso_partial && skb_is_gso(skb))
 			payload_len = skb_shinfo(skb)->gso_size +
 				      SKB_GSO_CB(skb)->data_offset +
-- 
2.53.0

