Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467889;
	b=bHl4dQKOAyBBA7O5Nww0N2giFf1SYDGmENpToi4DjOqCihGTtVqTdf7Cy3GEiN/IC1Dv
	 BnemZV2qdwdwWXMUwsR87kvFqxEjWjebvOcccLWlSvOOfOCLYOwigsXH4sn7jbbdZNsNl
	 /jMbWa/ijM+Rry3sdUvOW+A8T24TtkuB3MX7EjGtUk6jafMUh96IZAXHTqcXWO05AKmi/
	 B11py9Z5x3oHfYIGroJHvn/8MamVejRJI3lkvPG0S/5qgnQqb0s4wMOpUxgxeEY7+ZC9l
	 VIe911rb54tRZt6KdADI/6v584+Qrr5f7GlsPuuSP/5zQHmSXJA4hcpp5qLtebz9txw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HE2o/wd0a1JoxqKd5u9sG4fOW4ul3mneN2hm8gHVSGw=;
	b=pkCSY8cE2M0Cij396yYQ8uox2sNydl/Kb19sZIjfUF4mWeiili5NZqSckI/N8JD+u3wa
	 tv1aX83eNo+DW5XjJi0xm7FnySmc/uWJTStEHzDICkT2i+lL1SKd5tPJtcWJ9rH+sajg2
	 3JBP/hGv2Y2MY0kAOZgwV/SkPUr5A+VBCsvZxYDycW26iSxyiQ071fu22mk1UMc+ecZJ1
	 3M6j6VTdRZlTkNBGkfMaAM6iV8lgVslxddSwhOGY0/iRe4mAwb6+933YWfhIbziTN1sEK
	 RykBgIputnT55O7471JQ2+3+oJAH2X9Jlikq09hfGhCR8hby/kn7J2n1opswncq2rag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=mqeAVlFS;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16290606A696
	for <linux-kselftest@vger.kernel.org>; Mon, 28 Dec 2026 14:24:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16290606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=mqeAVlFS
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso5867261a12.3
        for <linux-kselftest@vger.kernel.org>; Mon, 28 Dec 2026 06:24:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798467886; x=1799072686; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HE2o/wd0a1JoxqKd5u9sG4fOW4ul3mneN2hm8gHVSGw=;
        b=mqeAVlFSM71WmW2CA2e5r57NJEW1kwyX7QxdvZ83nOqwm4kN9tB2RHNc4hp6h1dDCi
         Q608i8o5OXmJygkbLsgGSR9uZVOQBppBN6tfiOQzyB2bcBXeNAONsB/tyRdNOAVl80fc
         Ebk/loHZ0YF7rAMQwxrzxBukh1GCGATbDrrYM/o8o6ouWPiwY8UYFI6L1t2zlBzQql0E
         weu5RS+RX3Gq49zSWcXIh7TZm3+B4ltN6q5Cz11lw4oCKdcaAGXUCjj1Y+KbUmgPScx1
         RZ5bONjGRIvH6WfVfsYQjOoQvSEO2AD88tHl/m52Lxar/Sod/PdX788gtZZIMdL6E900
         32eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798467886; x=1799072686;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HE2o/wd0a1JoxqKd5u9sG4fOW4ul3mneN2hm8gHVSGw=;
        b=fMwTRmhbOtfukQnKW8t4UKq+z1SP6GRCR1UFC7pvYuH/9+MEvc8ljZnNZGW7EySu8S
         hFWrkAomVlyo6bswklW3twiy87F4a1HlslBmB2AA/uhhwj6G+giu//x/Vy3IzWhlaCsp
         ZC9e2IjUkPftWGc/3mxRyYUhPBm6I10w+F/s5sKMUcVAvC5f2ZoEy3Jq0KEZEPfL/LvY
         w1zf3bPHK4ZRsxSCaSilKiEk7WKFJ573kbeR2kIOFKziGBz+TyKrkVmKqPnFChovo5XI
         O34J51SPALOK2vtWpJAIqwopToevKYtsNqtIOsRHJC9iqff9b8Xy8shDaeNdLofpoRN+
         0bzw==
X-Forwarded-Encrypted: i=1; AL+hErFNLxmkante8lpZUA9IKY5PUSEy6DipH3ZksTNyXMqRUiJltlzRNYRoKZ94aSK/VDDjn8qTDb1VBGXtbQDAqa0=@vger.kernel.org
X-Gm-Message-State: AB4q+uECuIFaldZUJ0dAmYFirorj/G+0mAxfOYRDaTsSuNIVF1QULzMJ
	cc8deX4urGWhtNt1KQLG4TRP8JQPK6SBWpKp97BDzFBLQRatsjLeR7N/63uMSBrIqw==
X-Gm-Gg: AZFdTZew1Af9eSydKFCwH8WRo+WBCMQaFiOecQYkzqxt9KBU8IpluUnqvrIoAgJTWRX
	nm06EtPxZ02WJxa8NsODtsudG3pzJrKpDGiKpK/a1WzbKubpHxWuGXQBgzAms+QGRGMuOZy0Yz2
	Xhx9WNFfnJheOJVZ4ytCEAo+afrdDHhrNtp7I6aOsFK3s5DUASym7/uREWE5KTJQhvfaBIcSpVY
	T55UNHo49xKFfKktDh1ysunfdBdqFzp0hJjVgjv6q/4Hed9H4KHGqN2crltVH9l5P/uHPBM5Ilh
	pNHh6XU/mX7iV5ePVAJr3sizAmur9fjQifeEJM82yQdVuCMh3ZnzEa2UjXIzruc0oAOicA0fZHb
	AUbGMszII3Q7fPK0d4OjOj6LWDQK42YrSK7bi+z3LCGZtcUxrJf7LdckAickUj3RXgwldd533I2
	0SqG4eNg5iZrnkNYzitowpdep3PEwb22KeSaqBNSKP4dtGnvD3ua5xNJElvQXPLDUm93wlTmjy9
	FD3MtOY67HoFQcVlpHwvGrk1YuiOwDnawFE/BN7Jjh1c/4Wsh+Rh4DmkeAetHMF5vyzZ/8Xk7Km
	flK8Zr28Ma3KuTIjvWlPIc70FunEXLQRXVsrTHa2123IfrWsL4Y+xq1+8FwH4cNKNCyzEbtY95f
	+hko96/N03RqG5kIvTq/9uLUsQrKvq2bpKyC1b9iqwzbv3G/AggEJJTril6pg9nIwkduuuh9x2G
	7bjsAPM+BfhN9b+RswpuAIXtQPkqiNQGy8wdrL4m4MX0u8BfkMLjg9ZXq20R3r88IcogbLSP8yS
	NTqlzgvxdWULTwh7XSmk++fgS4dRNfQD+B6ga+YOKcsDRVB0VK1qgzSB0tHVEIy1T968kers9MX
	p4WoosDA2qql72qhpR6vPPjthNJ0XUeDMcuR5JAlOgMz+NyB1KdRN6095v8PDzadQ64fC3jgCXS
	+dnZf5m2L
X-Received: by 2002:a05:6402:1ed3:b0:6d3:e9b:f3a4 with SMTP id 4fb4d7f45d1cf-6d30e9bfb5cmr9033287a12.40.1798467886379;
        Mon, 28 Dec 2026 06:24:46 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff347.dip0.t-ipconnect.de. [84.175.243.71])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm5725027a12.18.2026.12.28.06.24.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:24:45 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Sanghyun Park <z2ad0nam@gmail.com>,
	Antony Antony <antony@phenome.org>,
	Xin Long <lucien.xin@gmail.com>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH ipsec-next v4 1/3] xfrm: set the inner transport header in BEET mode
Date: Mon, 28 Dec 2026 15:24:39 +0100
Message-ID: <2d9e524409bc3a44a767d6d0d7f795587dc24f09.1798466595.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798466594.git.julius@bairaktaris.de>
References: <cover.1798466594.git.julius@bairaktaris.de>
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

xfrm_output() marks a GSO skb as encapsulated whenever
xfrm_dev_offload_ok() accepts the state. That covers a state bound to
an offload device and also every ESP state without one once the ESP
offload type for its family is registered (esp4_offload/esp6_offload
built in or loaded): xfrm_set_type_offload() sets x->type_offload for
every new state, and xfrm_dev_offload_ok() returns true when no device
is set, so the packet takes the ESP GSO path in software.

Transport and tunnel mode save the inner transport header for it since
commit f1bd7d659ef0 ("xfrm: Add encapsulation header offsets while SKB
is not encrypted"). The BEET encap functions do not, so
inner_transport_header keeps whatever the skb had. For a forwarded TCP
packet that was never encapsulated it is unset, and
qdisc_pkt_len_segs_init() gets a negative inner transport offset. Since
commit 7fb4c1967011 ("net: pull headers in qdisc_pkt_len_segs_init()")
that drops every such GSO packet as SKB_DROP_REASON_SKB_BAD_GSO, with or
without crypto offload; before, the header lookup failed and only
qdisc_pkt_len() was wrong.

Save the inner transport header in xfrm4_beet_encap_add() and
xfrm6_beet_encap_add() as transport mode does, unless a tunnel layer
already saved it.

The bug was found while chasing GSO drops on forwarded tunnel traffic and
confirmed in QEMU on an unmodified kernel with the BEET cases of the
selftest that this series extends, with which the fix was tested as well.

Fixes: f1bd7d659ef0 ("xfrm: Add encapsulation header offsets while SKB is not encrypted")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v4: message says how the bug was found and tested; the call moved below
the option length, clear of the check that ipsec adds to
xfrm6_beet_encap_add().
v3: Fixes: f1bd7d659ef0 back: forwarded BEET TCP GSO worked until
7fb4c1967011 (Sashiko).
v2: ipsec-next instead of ipsec, Fixes: tag dropped; name 7fb4c1967011
as the commit since which the packets are dropped (Sashiko).
v3: https://lore.kernel.org/all/b0cc9172db1d419494c8d6e0577af085ef3aa6c8.1797588978.git.julius@bairaktaris.de/

 net/xfrm/xfrm_output.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
index f1f612cd7b438..3a0e8ab44b388 100644
--- a/net/xfrm/xfrm_output.c
+++ b/net/xfrm/xfrm_output.c
@@ -235,6 +235,10 @@ static int xfrm4_beet_encap_add(struct xfrm_state *x, struct sk_buff *skb)
 	if (unlikely(optlen))
 		hdrlen += IPV4_BEET_PHMAXLEN - (optlen & 4);
 
+	if (!skb->inner_protocol)
+		skb_set_inner_transport_header(skb,
+					       skb_transport_offset(skb));
+
 	skb_set_network_header(skb, -x->props.header_len - hdrlen +
 			       (XFRM_MODE_SKB_CB(skb)->ihl - sizeof(*top_iph)));
 	if (x->sel.family != AF_INET6)
@@ -369,6 +373,10 @@ static int xfrm6_beet_encap_add(struct xfrm_state *x, struct sk_buff *skb)
 	if (unlikely(optlen))
 		hdr_len += IPV4_BEET_PHMAXLEN - (optlen & 4);
 
+	if (!skb->inner_protocol)
+		skb_set_inner_transport_header(skb,
+					       skb_transport_offset(skb));
+
 	skb_set_network_header(skb, -x->props.header_len - hdr_len);
 	if (x->sel.family != AF_INET6)
 		skb->network_header += IPV4_BEET_PHMAXLEN;
-- 
2.53.0

