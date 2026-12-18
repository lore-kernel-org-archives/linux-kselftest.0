Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589376;
	b=LAEMWf6nkahytaLOJqkglXoI/BTQnVHSH1uLh8jBjle0AZACPSjQMF/H7JJKohjMg62n
	 eaf1NRbcox1upXwVkawjCDaba3YXCy5KVCAZEmDdYbMisU7Q7OjV4DjpS2bHslDQTJABp
	 kWytN8ulabb7aNe20M1mlnrwu1Q0z5zDigxjLh6d3h6ysKGoTqRiEVpZrSm+DO2DKhkQH
	 RD1gTvFzNFrPH999kBYPtbDOwal5PNCyWC8l5wIOMBc1P00dG13kuXyHfP91S8DjeITRR
	 INGYtrQKrJ0KfsmPmyBQPY4xLR7+VR7LzZEwlNy5PtIBHGmmHMnqf7tzxuTE9Jp1e2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H5hp0ajXeblIsqwQdYKVLxvNAX0J3tkevHU984uCa+0=;
	b=dAl87eiHit6sp4+1DpsswXKEUxTmhmKledAAOE9hx06tPVj3pLuNwD5eMneVLjBLtD9k
	 LXJyzrM5f3HhASZQbLpSJ62y+7VaMkHImfq4CGuWKcJLGpx8PGbaZZHhaoqsSAw5rH5W/
	 DqYycSq65PRcsf55iuqK8IBRawjUdzW3Dg6p6W0NyqcupNJahvUGWMBBDsHH1aboSB9OR
	 He4tMTC4qKafweNqpS/rHKhjUkpSTTRbKLKHExSIrtu7tSobR7QO63GdhOOqfQGzWQLbl
	 4NCUadJK30dH9s0/5J95/Aqt9Z6Ip2X007aDb/i8JGLbHtxvaKCvuGsnkevWuBzJrjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=RzCtUxvW;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B54FF60A2615
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 10:22:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B54FF60A2615
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=RzCtUxvW
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so1916458a12.1
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 02:22:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797589374; x=1798194174; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H5hp0ajXeblIsqwQdYKVLxvNAX0J3tkevHU984uCa+0=;
        b=RzCtUxvWRoJIrGaM1ZIdpZCcCqtoxkQgVytCzcz0U+LbCsUXl5eqlLTdkjoF82WQG/
         Htibikpret2HgVPrrTH7oZcyEOlF6iUiMSPcY9nMe3bLshI4XBqqEAgVpZRx1/tIINq3
         YrYCQHST5X8c6IaFixWcvdF8ZPnGLpbzrGf1QYeVh6CnbuSY11/V05dxE7eZC+1fhtwt
         BO1wgIXYIC/XtKbcHqq11ii9ZPsgYuhSYB3X/MDWULdF6M14XCrUWvZiPpmzlWTY8fiO
         63KVlOXMFkfdWHiaQtXTLfklqCwUtPlVR1R8tJBP+7B7lzRVGhAElk86ASW0bqo7KTMz
         HBBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589374; x=1798194174;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H5hp0ajXeblIsqwQdYKVLxvNAX0J3tkevHU984uCa+0=;
        b=oJUD5g9Qnqw+eY4eqqaO2Yc736uEF14Q1Q/qT2Uw0TrgMkLcWPKTUzn1SVYg0lcYBB
         JmRiu5p0JFdaQUkzzgRxZNocsWlmw3gICpsmEUbE9as6K+wcpmjAim1ywpvM/FFhMxHR
         aO1LW7UCCY3aCZ+u2G50S2aLsLdg2i7b8wAN9sk7s6x5IFq4jmOX9uyfj8xU3+94EXkT
         V8Y9b2McNMtAndlDO38XFeK0P73N67dJdbpjilLEvDQf7iuuYyrprQHQSHkeorGJnpTf
         fys8lv931+v3lrWwMcGDiDaAlVxDNlG7cRMO9pVgqoa7Q386BIQkjBfj8cfQ5rVgwt/s
         ntmQ==
X-Forwarded-Encrypted: i=1; AL+hErEfRLXfcggLQWs+qE8aqKoy/92mK6yZq+dO/IZxqR2xoRk9SHgnUH88jQv+wR8paU6rNlr0lyWLZUChLD0VI70=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3yMQKIY2vQ2c97EUvDtmTHXpThViL54AW7R0vb9c1AngMjfw0
	JuuxikseeZOSow6bMLZrcS4yTn7gfRDnSy/D1GM6VUbUOMD15L+4FIYoUSsQQmwTxA==
X-Gm-Gg: AZFdTZfzXOxb9YsaC2RVciUilr62jXyraFlKEq3BWnAKn04D6VCjEM5VLm+cj/1Bdiz
	L51da6j1DU31ZG8NlBqZpg7aZ49eJwv/0y2hiCQWi9nEuWML9llyohexTT22OTqD+jMwIPTiHo+
	XOHPJ0UcZWGZqWxX49IE2FJhBcFXRNeQ7LpsRESyyupRXM/ikDLJHzpmM26do//3VndVsTyEF6S
	6kapssCE40Vg3fOz+dLSDYx7VGLT/pzPxipDmhfwOU/vjhiEqvanrvtMoVtHN0DQgw6Vorpbs0m
	QdqiRSSetKFc8MmftfYm1lPJEURlJHcw7CAu+LG3956W8k9/zVMhCBSoopNbo+Ea79wZSvCVqy9
	wGo616ReaoL5HqACAkS2L8jIwTaxFGkvlMQNrF9QR81nusSx/EFpZLWO/4mH3EkGlppicJLg4tw
	spp/lq193bDupCLZRECBCfqVCzWQsR/hTm8Z2vCPlNeqspWSG2v+9+Nv6XliY4SSDJGXglsly/g
	+1/FtFteIk6f0IdHmmwWG/UiIxsMygeXK30crm+kAv+x2+atYoB0B4DAvXi137LJHnZppWLLMhX
	oxbvFauifoXX/VFGTLOJdzJohopV1t52+0ISCoUjrXIjx/TYZb450N/wTUP6mcCbhLNfb3rgzN3
	1ATSu3vfLx3z3H91u6rQL1AGQfqBebo9N2x1wR5dcqe8Du0/EEGKV+zuFUfIizoZIOtzKqtuTX9
	Ks1ykTHCxMmE1WMp8vTVGqDT/MZP8DF2N3tBN8uE01VKnXFEasVIMcGfrmioR7XrAea/7f7tH9C
	A6DUEeq9HPtcR6WkeLvLuAahP1hbSf10bLBM0AFr/BB/ofCGTAwNlbCE0EU3qCc6G+tXoELb7QJ
	vbTtx4ZDSsVKzRJmqjQ5mlMpdiktlq9VIB0bAPuqvXlDwPSVnSrmVsRb
X-Received: by 2002:a05:6402:1e92:b0:6c8:4b60:c848 with SMTP id 4fb4d7f45d1cf-6cb348bdfaamr2611748a12.9.1797589374004;
        Fri, 18 Dec 2026 02:22:54 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805c1d950sm3891592a12.21.2026.12.18.02.22.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:22:52 -0800 (PST)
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
	Ilan Tayari <ilant@mellanox.com>,
	Antony Antony <antony@phenome.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH ipsec-next v3 1/2] xfrm: set the inner transport header in BEET mode
Date: Fri, 18 Dec 2026 11:22:51 +0100
Message-ID: <b0cc9172db1d419494c8d6e0577af085ef3aa6c8.1797588978.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797588978.git.julius@bairaktaris.de>
References: <cover.1797588978.git.julius@bairaktaris.de>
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

Fixes: f1bd7d659ef0 ("xfrm: Add encapsulation header offsets while SKB is not encrypted")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v3: Fixes: f1bd7d659ef0 back: forwarded BEET TCP GSO worked until
7fb4c1967011 (Sashiko).
v2: ipsec-next instead of ipsec, Fixes: tag dropped; name 7fb4c1967011
as the commit since which the packets are dropped (Sashiko).
v2: https://lore.kernel.org/all/7408c42aa63ab4a777222cc3126034ef815b3a45.1797092914.git.julius@bairaktaris.de/

 net/xfrm/xfrm_output.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
index f1f612cd7b438..b77c2dbf30e02 100644
--- a/net/xfrm/xfrm_output.c
+++ b/net/xfrm/xfrm_output.c
@@ -230,6 +230,10 @@ static int xfrm4_beet_encap_add(struct xfrm_state *x, struct sk_buff *skb)
 	struct iphdr *top_iph;
 	int hdrlen, optlen;
 
+	if (!skb->inner_protocol)
+		skb_set_inner_transport_header(skb,
+					       skb_transport_offset(skb));
+
 	hdrlen = 0;
 	optlen = XFRM_MODE_SKB_CB(skb)->optlen;
 	if (unlikely(optlen))
@@ -364,6 +368,10 @@ static int xfrm6_beet_encap_add(struct xfrm_state *x, struct sk_buff *skb)
 	struct ip_beet_phdr *ph;
 	int optlen, hdr_len;
 
+	if (!skb->inner_protocol)
+		skb_set_inner_transport_header(skb,
+					       skb_transport_offset(skb));
+
 	hdr_len = 0;
 	optlen = XFRM_MODE_SKB_CB(skb)->optlen;
 	if (unlikely(optlen))
-- 
2.53.0

