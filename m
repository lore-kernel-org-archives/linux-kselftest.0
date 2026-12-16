Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797464423;
	b=HnopR8gLCAqgW+ZENYFuNYbtk+TFyguI8KPnOalJTikFl0iEsmIK58MkVj1GW7Yk/d/6
	 gR7a7s4ApeCub9qoawzaFy2L33P1ajDz0IzUMu/O9tj/Ah6IlZr+dsZTqCz5XwLGFLErh
	 c9xfFjKyA4YeXaUUwWqNP6oU3Jmdv+ba4sD4c+xVHkOQh9/tEST8vsx9SptmDEbVKATt4
	 HtXztBiombosoEiBB/4lWqAJUwD8hNWjoI47m6lAcwFICI+cqNn+b74sP+H0aDN34At+Z
	 SsihcJf3FSabb2mo10KEgvJqzj4XQe1xaUzzzBtTvoO9KcYaQIWuNF/C4Dd4X4r+CAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797464423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3OfqaH4IrYyoXAyXqvNgdN69RyQzv6ucZ92p9P7euI4=;
	b=Ze+pa0IyDBluB0Wyw1oto24h3jfR3BHDI+07w9GmNZs+Hy6SGghLkH4b7FG7Bgw5v9Nr
	 VvoDm8O5zs1y7tobktAEmDrYii0Mmczts2GHCy2AATqgUwKqEi1z7eOgIyTDDZFdDmzi2
	 G2fwF7x2hqdqndwHKwF+elda6iZiH8Oldrq/KyeZvqSVLFWWlu0mt5oHxzjehyiOdKo3g
	 ThED/Y2TqMmkaQDay7TqgpqIX4TaNJfs8FnCl83j4tJuOEf9f/X/R08mjy0EA1+bFhvjS
	 Z5GWSj2+3YvrZzCKNCOkRDHlSUQnuX95+9mHWKsxRW5ndaSpNnc1r0w1qw/rUqHVPFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b="G+LQ58m/";
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2848F606A322
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 23:40:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2848F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=G+LQ58m/
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so130854a12.1
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 15:40:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1797464421; x=1798069221; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3OfqaH4IrYyoXAyXqvNgdN69RyQzv6ucZ92p9P7euI4=;
        b=G+LQ58m/bpdbdCC65MS7bm58RRN+rtpI5h9vntmarB5ejCx62SrJOuDabCqkgDggke
         v1KJij3fcZCrGmKn9fDEwRWGW0WBhfyBNDNAAzqw5Dg3eVDmxH4A2gO0jL8rhDjyec9N
         zo6x8GGhNMlim6KZicpS+oMZywdxLbHiGSgqHPVOpKUkjJ7C07lJVtlNBoVJEmLZxoqT
         TvysylxNc/DFr7i73eAGBDibsesu8CtO83kJLgDe2FgQiOyNcoW0p93z0a21+5Sbh3ol
         q+A+ZfDsHVUmsrMOYk6hJOJ10ooJb7ER52DS1PZERBFL2A1nV2uQMFZQU7kYnyLkcsHI
         Ji7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797464421; x=1798069221;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3OfqaH4IrYyoXAyXqvNgdN69RyQzv6ucZ92p9P7euI4=;
        b=CwobgWaKmeyHgSU1MVumttOlX9hy3o1iNr063EDXc42/Se0Z0lJ/LFp8JX0wJbg/11
         4J4Ksa4eRlnOqFG3CIFesVyikL4WIHniac2HNnCO5lexKHVYb9Vv/VzwvEFGgypZl8Gi
         ut/lW3KoKNxbw/WvqO3Vpm2KDKcHGY1KIybc/QekiSeXCNERnXPOtY8j+XjofoAGajS7
         aV/cbjTt3J4c0riI6Nj9J2oaqZxER4l98+xHBEkem6PjanOg7F+9hWxeDxmFge5F2wx2
         2zIUBL48C65LLP5QeMcrSdgmLfecIh16EoeGTSKrz1shq5z+zHm7O5kZ6zVqxBG2h8DZ
         XPVw==
X-Forwarded-Encrypted: i=1; AL+hErF+DQUqDHgpwt6VhhX1h30PD4OI065vZIbB/ECtjy2tThRkIkikeKSz2jDncTcbkyiX6wlYXZ8aEH6GyWzJ9So=@vger.kernel.org
X-Gm-Message-State: AB4q+uHn2ir7+fYo0n8EWc0ZbOI+itiI59kzijMvRqbkt/QCm3zCyxDF
	RqPdb2wYAk9voIrjhfhdBjDY59GEgcrKd/IHAB+mgGWi1H9a0sqLWm+AFVuQzlyW+uE=
X-Gm-Gg: AZFdTZd11hoTr6NbPK6WezkutyaN/F4neXjTe7eKySXHl4C1DKHZquzWrsJbDIG9xPZ
	2RWeMwv+6yiWaEbFdP4hwV+5SOYc+EUBo0sSKN4KESY7LJ+491oArvj55FIDIgYzRBcoBykvtSV
	L835/SYsxXSmb2DSjSCDTg5rTCCLLAwNwawKmcPmZlzjtn6QXeE3FDT4grb9AmKSfcj6fzX18nZ
	blGrBBfTOWGBz12EfIJfBFpYfrRjSkLTthL5ioszLIg1HZeSxoAjnDSpu5ejscc0xA7lWoFH08F
	TW2Y+Z2k62K5ruAU8Q5ywGwnQ+WSnodju5sUXJ4rbGQxnGir/MNjjweMSTrhmOCyND4keAvDdiZ
	SDyuT00xflG9izSlOZfbrofUPa/2NgkNEzmZzlXCzfQQHcAPuRG4+Ho5zB7uwmyFk0M32MWgvuq
	M3IbaF1Ef15MMGTTlWVVCRVuHSxwx3ZdyixzsEqtJnoxUEV3qQ3B/MuYT1gsBBPfjQMCUoNdK6o
	SV4yMVg8619hNPjZUvRBGl8MqbocNCiS1DKAvmdwnZZyUyjJsG9qykqlRrRP+V4ZaDeLQ4qfFTW
	54lVnUCHv+hwwlzEOYE5r81gYdqeCLKDB4VpuuAbxNIKk+bfSpOxs9+Li/I+tvpv26xi876DeRr
	1zRm0rUrzgEJU6w==
X-Received: by 2002:a05:6402:e05:b0:6b7:bffa:6f24 with SMTP id 4fb4d7f45d1cf-6cb2ed4518bmr80331a12.0.1797464421606;
        Wed, 16 Dec 2026 15:40:21 -0800 (PST)
Received: from L9JK9NPFH9 ([2a09:bac6:37ad:1e5a::306:a])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b28675sm2215923a12.20.2026.12.16.15.40.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 15:40:20 -0800 (PST)
From: Tianyi Gao <tianyi@cloudflare.com>
To: netdev@vger.kernel.org,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Simon Horman <horms@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Shuah Khan <shuah@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	Slawomir Stepien <sst@poczta.fm>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	Jakub Sitnicki <jakub@cloudflare.com>,
	kernel-team@cloudflare.com,
	Tianyi Gao <tianyi.gao@linux.dev>,
	Tianyi Gao <tianyi@cloudflare.com>
Subject: [RFC PATCH net-next 2/4] veth: move the xdp_buff setup out of veth_convert_skb_to_xdp_buff()
Date: Wed, 16 Dec 2026 23:40:06 +0000
Message-ID: <fe16e98705ec67357d78bc8ad1314b39fac5db23.1797463846.git.tianyi@cloudflare.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1797463846.git.tianyi@cloudflare.com>
References: <cover.1797463846.git.tianyi@cloudflare.com>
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

veth_convert_skb_to_xdp_buff() copies the skb if needed, then sets up
the xdp_buff from it. A following patch also needs the second step for
a copy made after the XDP program runs. Move it into a helper,
veth_xdp_init_buff().

No functional change.

Signed-off-by: Tianyi Gao <tianyi@cloudflare.com>
---
 drivers/net/veth.c | 35 +++++++++++++++++++++--------------
 1 file changed, 21 insertions(+), 14 deletions(-)

diff --git a/drivers/net/veth.c b/drivers/net/veth.c
index 601019ea1e82..62dedac69d8c 100644
--- a/drivers/net/veth.c
+++ b/drivers/net/veth.c
@@ -780,26 +780,15 @@ static void veth_xdp_get(struct xdp_buff *xdp)
 		netmem_inc_ref(skb_frag_netmem(&sinfo->frags[i]));
 }
 
-static int veth_convert_skb_to_xdp_buff(struct veth_rq *rq,
-					struct xdp_buff *xdp,
-					struct sk_buff **pskb)
+static void veth_xdp_init_buff(struct xdp_buff *xdp,
+			       struct xdp_rxq_info *rxq, struct sk_buff *skb)
 {
-	struct sk_buff *skb = *pskb;
 	u32 frame_sz;
 
-	if (skb_shared(skb) || skb_head_is_locked(skb) ||
-	    skb_is_nonlinear(skb) ||
-	    skb_headroom(skb) < XDP_PACKET_HEADROOM) {
-		if (skb_pp_cow_data(rq->page_pool, pskb, XDP_PACKET_HEADROOM))
-			goto drop;
-
-		skb = *pskb;
-	}
-
 	/* SKB "head" area always have tailroom for skb_shared_info */
 	frame_sz = skb_end_pointer(skb) - skb->head;
 	frame_sz += SKB_DATA_ALIGN(sizeof(struct skb_shared_info));
-	xdp_init_buff(xdp, frame_sz, &rq->xdp_rxq);
+	xdp_init_buff(xdp, frame_sz, rxq);
 	xdp_prepare_buff(xdp, skb->head, skb_headroom(skb),
 			 skb_headlen(skb), true);
 
@@ -809,6 +798,24 @@ static int veth_convert_skb_to_xdp_buff(struct veth_rq *rq,
 	} else {
 		xdp_buff_clear_frags_flag(xdp);
 	}
+}
+
+static int veth_convert_skb_to_xdp_buff(struct veth_rq *rq,
+					struct xdp_buff *xdp,
+					struct sk_buff **pskb)
+{
+	struct sk_buff *skb = *pskb;
+
+	if (skb_shared(skb) || skb_head_is_locked(skb) ||
+	    skb_is_nonlinear(skb) ||
+	    skb_headroom(skb) < XDP_PACKET_HEADROOM) {
+		if (skb_pp_cow_data(rq->page_pool, pskb, XDP_PACKET_HEADROOM))
+			goto drop;
+
+		skb = *pskb;
+	}
+
+	veth_xdp_init_buff(xdp, &rq->xdp_rxq, skb);
 	*pskb = skb;
 
 	return 0;
-- 
2.56.0

