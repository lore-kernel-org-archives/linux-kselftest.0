Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619544;
	b=vFO/e/6j71GLMxVkdKYcKIRWhnO7fGOIRb4zmSXaplqe9qf3zkyUld/2Ekp2JRqGKmnm
	 /OlZr3nKDOWvluRGXcxm+CU+TPiIJB5LGpj+3YL19o3SX9aMX7IZrgVujsyG5sHF9JCLz
	 lha5oHWeF6dTs0CJQzaQE+YRGo7j0dt+5rl7tyerkpJ/wYQD77IMoY2EmqiqDqr3STxr5
	 OdC9c0We8F/xk3HPj1HBn5Z4yxRctKpJO8jgMrWw2aGfYIGmcoPo30Ryta2wTap5mrIFr
	 no8JrQ4OM3GTCQbnbxXpPgWbsOMIdlraRsJq9iDM+Wv/A59krkq5P6+C2GTABkRafAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JWLOgZC2uZ4Xbvk4lKOnsZluWpDTVAk6X/sKCVBjb50=;
	b=hOMncIYk2TqjnIREPbQBgkr4EBe7umIIMuPutGtcZCw1MHBvp6MKLaB1/bXOwcnuD/tW
	 ig3leNkPdA4w3AZ/6Gi8k/MRiP5vusvHajQAPw1xJsJ0t7Mqhq032FFqwlxLaYzNKlNlI
	 GJY1G9MnRSbTRYzzAEGoUGiFl4yVjWVM8xnLqFP+2Fy+94+IbTlqUI5T8szVOfBHuTeSE
	 GeUUl7gG5NEXK3PYGPOBv2W16PFm9B0KluUa8JAX+jKoZ21TK/ml08cuU4dYFmYprRTV+
	 /IQZwDyHoxWf2P/Rcp4zTi3acwNGUX9e2+WzOn9A2yY1a0fCdDvGFPuB/K/2DTijocQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=hhe4rCs6;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E07606A32E
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 18:45:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1E07606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=hhe4rCs6
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c598d65ffddso72478466b.2
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 10:45:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797619542; x=1798224342; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JWLOgZC2uZ4Xbvk4lKOnsZluWpDTVAk6X/sKCVBjb50=;
        b=hhe4rCs6RjnUkwrqi98FqxVo1Yi3+K7islrQtj6xGjSWh4qKndI5JYsMcSQ/Cj5vaj
         174SIqHSlApePRuhjcOmyHMRGFwoRKeRHAcMUWQ3EGmEVrRGSjLci+Vktxib8UZKF9Zn
         7iyXz7tZ6fCzXbegKXnW0YZenqHXzDb2cbWmv5toARj3YCtwK/XNfGVxKdNlaSdz66Oz
         mUnQ6yXt+2ecnMbOSAPmg++fa2O0Li9WP9K0Y5PaM9SBivw6JUwRYOGmdsZC7p7kCR7Y
         hV/B/tuLhN5sX7YnvMBCgkYs5BLu3aILCB97tH3jQBUzS6hvU7NkzbnCOmcL1RdHBQFh
         gGIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797619542; x=1798224342;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JWLOgZC2uZ4Xbvk4lKOnsZluWpDTVAk6X/sKCVBjb50=;
        b=gZb0oFH58XjbmYAUdX05HUDtSQErKqhrZ7tQ54y/DkjgZTyTIY7bFumuM7QhSuJKmu
         U1H9doqceZ5SLgpXKXKS2xTtBIq5+fnYINFTf/bT5hrwYMT4vflA07pSZGOxW7YXQw4S
         Rq6cYRemq3W+yVkYRiJCCCIaCFuJmsDCgu9FjcerA9oKcTvz80PnCS5jXv5gMwr0JpHu
         dEZ7GSNuTF5kADrHammov2Urlucuf0QbD4QVF6+sP1yGdNNFelFcgkWlfHUVKq0WcNDI
         E4P4GPlSG5XiT20q1+eVgISgCMu+npjkD/oTAzgJolApFVE+18O1xlnZ+Fx5gNfTDqUl
         jQTQ==
X-Forwarded-Encrypted: i=1; AL+hErGTMApXKwPzzAGvtsrA+gXvVeP11dEPGP9BfscMeI5k0QlZOEbcdbK4rG1RhRtpbsUpi98GsaMG+BnrrO3Daa0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEo/mScM0h4RP1bO4ch4rlOoAoVRtPQ1j0+PCfhE/2hGeHL7dEK
	Ez3OfFVz2ci/IHsbtvljM7YNjE+XTj++aK3OtO0nJ3Iuir0Nw7Vmj7VHw/dvFVuAeA==
X-Gm-Gg: AZFdTZcUEloEsWqrcdC6BHWlCAEFUxxagQk2NGUbkktxXz/5o8mzq/Y/LwjOEh2iClY
	ZoEBrZrQIFGo0v20mSZH4/7zGu0wolsv2YM1TSaG7qRC97pcaUAoIQbiB6bAkzMZGD+KLCJdvG+
	gXdvt3Z3kx7pI1k4oXTQGLa+ze1q+OS8DxGDeySrmyYUkYnGO6ydQlJTk61yVZGs6X3X8QMvCBi
	HSAyNjqf0sW7C/XiWHA5CfkRuBy7uTHalLCScOP6udn/kcV5hO58qKR9EjNJPxzqVeFfeynvKL1
	YaJ/8K9x7yNXPHJk7agU754OWJodHT3qlY52a2b4DsYV+yazJ0fWKVJF/WKf6O/Uplr1NUzmefS
	TB9pGwHyWHPB9oJuwpVAYCFCBCWZXZ09dq3pDtKAdg6azm4abVIfOuRlGcTVyqGkj4vJdE3/BZH
	md8K8vq7KXP0+2Xf1LiaYxRZmHW9skzZk/iQnZExYHnYRKDYiWiCdVaH9w0fc/C1IFHNBtKyW5E
	hwYBqeb5G0+kRIL8SmNwmGid2a+wV7+FRfC/nOMGeenAVNTJ0m/QAVh0xF3m3WtmYuYiLv+7aah
	1UJx28H2tnAymZ3UaphTnzwLJNOewV4eBOYVKthRzznz10tr8h8UEGix92/YpWjQ5Lg3H/o3En1
	VM69ExvH5fSZ+xdQE678/fsAuOtfrRfZSg/dbQgvDWULccD0n+dy1Mh3U3YR3XLI05/PIRNShZw
	wlhPGfFuzAhaD2snGCvBPsE2GWw4WwWBOvrfl0Cok49puVkh2LurG2BgyjgUTEr6R3wFq/qofJZ
	oSq+5piDc9Sdo8ooT4fvTigg7IotsXDLe8LLPB2PTxn789LI8nGjcQwcTHoilEIQ4OURs8ulkZ9
	FHElVfDSMKR9eel+uz8M/ChCC//e/Uwp0/Y=
X-Received: by 2002:a17:907:b420:b0:c56:b3da:c0d1 with SMTP id a640c23a62f3a-c56bfc06112mr272044366b.19.1797619541928;
        Fri, 18 Dec 2026 10:45:41 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599117b734sm15305866b.34.2026.12.18.10.45.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:45:41 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: bpf@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	willemb@google.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	shuah@kernel.org,
	posk@google.com,
	dsahern@gmail.com,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf-next 2/3] bpf: lwt: keep the inner transport header of an encapsulated packet
Date: Fri, 18 Dec 2026 19:45:30 +0100
Message-ID: <20261218184532.1340667-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218184532.1340667-1-julius@bairaktaris.de>
References: <20261218184532.1340667-1-julius@bairaktaris.de>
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

bpf_lwt_push_ip_encap() resets the inner headers to the current ones for
every packet. A forwarded IPIP or SIT packet that is GSO already has its
inner transport header on its innermost TCP header. The reset moves it
to the transport header ip_rcv_core() set, the header after the outer
IPv4 header, which is the middle IP header. qdisc_pkt_len_segs_init()
then takes the data offset of a TCP header from the source address of
that IPv4 header: below 80.0.0.0, in 10.0.0.0/8 for example, it is
below 5 and every such GSO packet is dropped as
SKB_DROP_REASON_SKB_BAD_GSO; other addresses give the packet a wrong
length. The reset is there since commit ca78801a81e0 ("bpf: handle GSO
in bpf_lwt_push_encap").

Keep the inner transport header of a packet that is encapsulated
already. Its inner network and mac headers still move to the header the
program pushes the encapsulation in front of: GRE and UDP tunnel GSO
find the next level there, and IPIP GSO segments the middle header as a
packet of its own.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 net/core/lwt_bpf.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/net/core/lwt_bpf.c b/net/core/lwt_bpf.c
index 34eb62da18e29..7cbb701c8c90c 100644
--- a/net/core/lwt_bpf.c
+++ b/net/core/lwt_bpf.c
@@ -685,11 +685,18 @@ int bpf_lwt_push_ip_encap(struct sk_buff *skb, void *hdr, u32 len, bool ingress)
 	if (unlikely(err))
 		return err;
 
-	/* push the encap headers and fix pointers */
-	skb_reset_inner_headers(skb);
+	/* push the encap headers and fix pointers; a packet that is
+	 * encapsulated already keeps the transport header of its innermost
+	 * packet as inner transport header
+	 */
+	if (skb->encapsulation) {
+		skb_set_inner_network_header(skb, skb_network_offset(skb));
+	} else {
+		skb_reset_inner_headers(skb);
+		skb->encapsulation = 1;
+	}
 	skb_reset_inner_mac_header(skb);  /* mac header is not yet set */
 	skb_set_inner_protocol(skb, skb->protocol);
-	skb->encapsulation = 1;
 	skb_push(skb, len);
 	if (ingress)
 		skb_postpush_rcsum(skb, iph, len);
-- 
2.53.0

