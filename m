Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214980;
	b=jMwyR6CIVnB2uJQPEWwfgO3Pvpl9RH4xwCkTDI4Fqe298b8GgWw5pBqTcNyhdG263xkQ
	 pLEYwCz9Z1tXKSdeoDHE4gmQjntq24vfy5yZTCH8ARjDOrkBjeOEAYjPDQXK2t/puHQjF
	 MdCzRCYAB/4fzpWQAPj3xeHZq9uY9zE7QIGLjIrCzxwexOvUx5yKUcCKYswtKu2uC4XV5
	 OEqrL613ICCBo6ulRWpmGgZxxxTdNGpI4+v+3rnfNLFwyL9ODofiTdDn8QvRcMHYhn4fd
	 VoxqDEC6RFIIC+cb2Fqclf0FHxOA5RRS7rfjDyBcNydIcEAJreo4C2Thr9x8ek8pkzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tAaoCixZy5GRXccPe1zkKorN4wQ5BUMlw71Tsl4uIXk=;
	b=nKK7IfEZW57wBtfRLkw+6WjtBC/XNh06uv69Vfv9IBqZMPHooWFEYAqWoHO4P9+Qzwks
	 RTShpCf83ky3A4+G6Wo+2mOtnu1DGuSuSepTnbe29HISz08M9asLUUc+SlF+o/B2uX5P8
	 ZLfEb8dtC0BaE+IdH+THlJx1TeFZwoWvP4Wd/AsuH0M5WIkAz7XLI5xPazjpP/KsqxVfI
	 9VMZYjMdHWV1bAV7rxaiYSutRK+f7pFDZfBBbVms1NkVul894yfSxP8sxyMMrgWBSLHNd
	 yP8PW2icvvN69uqpIVSLC26ayRW4xF14GhEGb6tlX22HLRKzRSUczlFxMfhx7Sh9vuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GkdFeYLy;
	arc=none smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 677D0606A339
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 12:36:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 677D0606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GkdFeYLy
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c14a204305so8744020e87.3
        for <linux-kselftest@vger.kernel.org>; Wed, 02 Dec 2026 04:36:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796214979; x=1796819779; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tAaoCixZy5GRXccPe1zkKorN4wQ5BUMlw71Tsl4uIXk=;
        b=GkdFeYLy1myCuyUrjDQChfCUe4JMoz05409SR+1ZCDVq2NYF/b3vAeTc8DGtaZdv1g
         nJtXu91FnDxd2mmeo37If6sil9hweEpXAaPNtqtNINAVeJvnNfaerUADjUHHbb5WUrXu
         Znb2j2TVJh9RKvKSBhTQG9B8sLf4zPleyeQpZXDldmA6FTP3COKXn/m4Zdd0dW09XqtZ
         Hk1lAb3LI0wM6NBoI0F41Sa7waRQWznEG2670SC0+XhacbRY146hYATmJyXLrSA4fR5T
         AZY7hl8rPyJ5FgvxKg9YGB0oo579LZqdeZaIulEf5GFYloGNTk3RHW/Bmt/RhU/egE1M
         ibCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796214979; x=1796819779;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tAaoCixZy5GRXccPe1zkKorN4wQ5BUMlw71Tsl4uIXk=;
        b=PZdR4R0YnUhTiY4YSgMZDbiGeQfm6KSIQo8LJAIQmYyKX7jJgTSfC/hHeWCvi2ZpWv
         M45owXPMxWiZoKeB3XDfYQ+g7XG8S57lW0QVQMzZefIKIPXTGW/vrE26T/b01nGHbdBr
         zo19F/71sm0ZSr1fvkcpBW5wwrwRdwo8LxNfB+Oa5pGEq+KPhMyt/gCn1iLqdQeKvVI6
         WcIw6VSltF2TjeTLr5Grhr47Z0/ACnj6afX3nouQ1xOBYwrZu/sndxFV2PSqpndB6UOw
         SKZH7l+ibJFw75lk30dIAfF1UGYJXpz4wrKkXjP/zxfQnds7wTtjbdyTBBKtxasmNlyd
         XFQw==
X-Forwarded-Encrypted: i=1; AL+hErHKbv5R6f0vZcGWCtSfblB26cmfBxiBGLej4FspQqv82PVvLGElqAtGDf2z+PwxVIUlV0NHgtTbdPhFRU3iinA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9AeKzgF/PFPfR0Pq9k1KIwwB6I7LkqXZmVl9iPxazy6LoUU2Wo
	eKk1PQc/bLFn6x2+vyK1KqISUoI9ar2XWqiE3Q/ry9n9VktcYXemYDfB
X-Gm-Gg: AZFdTZd2Pmlft+QtybI2dlw7PKl8AlekxK6/dC2eaMjixQ9jkv7xlA/dHYCl4DC63kL
	RfyF2lj/eZU8LMdYzqDAaq56qDgF2AAQLoMxjPcN1VsE267r4iKS7zSbi3ffhdn2HYT/g1dXsjs
	gVsXuR3jEJeyr3HAEDrbzC1qBtfHvvh3827U5BgdEwAb6IixSUBMIAGUwGpR4nvJ0WPaDinjT9X
	9CHGCUgUYGRscqugA6gzjrwMU5aBxR2HcCiM7jLi3QctbbzjB41bnanwCx0hsExXzwRw3Jp7uik
	ENtoGntGZm7fz4uRR3YO6ukyU1aDdFlKAg/OF9UOsNnYtkEyoez+Eo2K6xzYAs6KT+K76Y1gSkw
	3xKlxwt2w6YSfHItSVcQO8aua06Tkdd7QyYGl1PpTQ+ZEFV8YmZWJDINttmKXha8i7foxEkvLY6
	yUhR2Mtwp50ZQrKvII/XbU00PVWW5x+IFeLAdBs9T7p9eg4AEe0tma2vsuNWz7ZSk9znnPjI3I1
	H3PndCcrSf4x7SGU1eFgyeHexo1dMaBIkZxf6tP3ze6gyIPH8Si7oM2b5xQeLWjUqw+coD3XxJg
	cmc0EDuTA3ckGvDnFOL+F1Oesh9QIySzOMuvdrmAV8DwMe7YXGU8NSDELEg8nFXQc4WtZYlbe+d
	GC54MasI1GGpAtl18
X-Received: by 2002:a05:6512:3d0f:b0:5c0:4cb:2415 with SMTP id 2adb3069b0e04-5c1bc7c9a8bmr11518444e87.28.1796214978346;
        Wed, 02 Dec 2026 04:36:18 -0800 (PST)
Received: from dau-home-pc.megasoftware.org ([94.28.149.75])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd0171c7sm9529553e87.31.2026.12.02.04.36.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:36:17 -0800 (PST)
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
Subject: [PATCH net-next v8 1/5] erspan: bound the VLAN tag read in erspan_build_header{,_v2}()
Date: Wed,  2 Dec 2026 15:36:09 +0300
Message-ID: <20261202123613.1708463-2-littlesmilingcloud@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202123613.1708463-1-littlesmilingcloud@gmail.com>
References: <20261202123613.1708463-1-littlesmilingcloud@gmail.com>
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

erspan_build_header() and erspan_build_header_v2() decide whether the
mirrored frame is VLAN tagged by reading the EtherType at offset 12
and, for ETH_P_8021Q, the TCI at offset 14, without checking that the
frame is that long. Shorter frames do reach them: the transmit paths
check the length with pskb_inet_may_pull_reason() on IPv4 and
pskb_inet_may_pull() on IPv6. These only make sure that the IPv4 or
IPv6 header announced by skb->protocol is there. A frame
that announces anything else gets through, whatever its length.

syzbot reported the EtherType read for a short frame redirected into
an erspan device by bpf. It does not take bpf: a 10 byte frame
redirected into erspan or ip6erspan by tc mirred from a tun device
gives "KMSAN: uninit-value in erspan_build_header".

The TCI read has the same problem two bytes further on. A 14 byte
frame that ends right after the 0x8100 EtherType gets two bytes from
past its end copied into the VLAN field of the ERSPAN header, and KMSAN
reports them when the packet is received on the other side.

Read both fields with skb_header_pointer(), so that a frame too short
to carry a tag is treated as untagged.

The TCI read was found by an AI code review agent, in a review of
another series that touches these functions. Both reads were confirmed
in a VM on an unmodified kernel built with KMSAN, with the two frames
above. With this patch and the next one, which bounds the remaining
read of this kind, the same frames give no report on erspan.

Fixes: 84e54fe0a5ea ("gre: introduce native tunnel support for ERSPAN")
Fixes: f551c91de262 ("net: erspan: introduce erspan v2 for ip_gre")
Reported-by: syzbot+9e27778c0edc62cb97d8@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=9e27778c0edc62cb97d8
Signed-off-by: Anton Danilov <littlesmilingcloud@gmail.com>
---
 include/net/erspan.h | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/include/net/erspan.h b/include/net/erspan.h
index c6209e7b6c96..6bda757b6da2 100644
--- a/include/net/erspan.h
+++ b/include/net/erspan.h
@@ -174,13 +174,12 @@ static inline void erspan_build_header(struct sk_buff *skb,
 				u32 id, u32 index,
 				bool truncate, bool is_ipv4)
 {
-	struct ethhdr *eth = (struct ethhdr *)skb->data;
 	enum erspan_encap_type enc_type;
 	struct erspan_base_hdr *ershdr;
 	struct qtag_prefix {
 		__be16 eth_type;
 		__be16 tci;
-	} *qp;
+	} *qp, _qp;
 	u16 vlan_tci = 0;
 	u8 tos;
 	__be32 *idx;
@@ -194,8 +193,8 @@ static inline void erspan_build_header(struct sk_buff *skb,
 	/* If mirrored packet has vlan tag, extract tci and
 	 * preserve vlan header in the mirrored frame.
 	 */
-	if (eth->h_proto == htons(ETH_P_8021Q)) {
-		qp = (struct qtag_prefix *)(skb->data + 2 * ETH_ALEN);
+	qp = skb_header_pointer(skb, 2 * ETH_ALEN, sizeof(_qp), &_qp);
+	if (qp && qp->eth_type == htons(ETH_P_8021Q)) {
 		vlan_tci = ntohs(qp->tci);
 		enc_type = ERSPAN_ENCAP_INFRAME;
 	}
@@ -268,13 +267,12 @@ static inline void erspan_build_header_v2(struct sk_buff *skb,
 					  u32 id, u8 direction, u16 hwid,
 					  bool truncate, bool is_ipv4)
 {
-	struct ethhdr *eth = (struct ethhdr *)skb->data;
 	struct erspan_base_hdr *ershdr;
 	struct erspan_md2 *md2;
 	struct qtag_prefix {
 		__be16 eth_type;
 		__be16 tci;
-	} *qp;
+	} *qp, _qp;
 	u16 vlan_tci = 0;
 	u8 gra = 0; /* 100 usec */
 	u8 bso = 0; /* Bad/Short/Oversized */
@@ -288,10 +286,9 @@ static inline void erspan_build_header_v2(struct sk_buff *skb,
 	/* Unlike v1, v2 does not have En field,
 	 * so only extract vlan tci field.
 	 */
-	if (eth->h_proto == htons(ETH_P_8021Q)) {
-		qp = (struct qtag_prefix *)(skb->data + 2 * ETH_ALEN);
+	qp = skb_header_pointer(skb, 2 * ETH_ALEN, sizeof(_qp), &_qp);
+	if (qp && qp->eth_type == htons(ETH_P_8021Q))
 		vlan_tci = ntohs(qp->tci);
-	}
 
 	bso = erspan_detect_bso(skb);
 	skb_push(skb, sizeof(*ershdr) + ERSPAN_V2_MDSIZE);
-- 
2.47.3

