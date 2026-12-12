Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797093002;
	b=V/L3sk2Rg/+5tAuoyme/EdK7rtoEMhZwi3TUcYs03Jq8uuS0Veo1aQYKCULiwpgAux02
	 Q5aOnRKoLPNBu4wO8Ny+ND32pIkFlzaQecjTGs2bElPBx9Q3GCYzIioPuXS98cCLsX6uB
	 PqWqq207O3AP8lgFk0yuhflVVDYX9lZ4sfZ2PW9r0E9i0Bop3cnmPe5CaOZjoPXuJGRFy
	 WHKFeYOYVjhOTWJrIBppl8KolDDSeA0f/k4zHPYlO6gq14rJ1kSy6TZF4llkop+X7EAOA
	 AA7oUEykoB6z24hub1YW5fdVlKc0Wh7Ybo2bsc9xxMNTkd2W6/r9x1Q7Hl1LlO8unmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oEY6fkvmmXqK+v2DsaiLNNJGc7afVU3ZniSvvQETnvA=;
	b=RsGyV+QJfRFZ8sBSK0NNfFX0yWGPsfutCb40MztERIC3aaVP1pLmj8ZSBxIflov0hSgS
	 Odt4uMXb/sg8W+hA/ca8WFYnN3S2uElaKVut71Kj7JGJbUgkE4w95fb2CoLIHeD61akZd
	 uz5EAikAg0F9Y1HD9MZIDm8QNJpx4zNS0W3XK9ivcSrhbvwXHDThXEBiknRwrZRW1edK/
	 5rtwM+r6iU1OzR25AwdO0x6cLAXt6WkZxYfYAR0fqPUfwA1hXxDIhitXCusD3P2ArvZ/b
	 OQZe+tI8iX1EuceywhDuVs2QVBulGci5hDexb4kiCzRw9GUbw+stl9C1tRixHP1ei/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Gn1xLnio;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C05F8606A33A
	for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 16:30:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C05F8606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Gn1xLnio
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c559e9bf774so291423266b.2
        for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 08:30:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797093000; x=1797697800; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oEY6fkvmmXqK+v2DsaiLNNJGc7afVU3ZniSvvQETnvA=;
        b=Gn1xLniozUydX4A8xUxvGiXWwhDlbCRry/tBA5CdBu4hNV48LIoFoD545IbAu+c4fa
         XkQYQ6A3cdYf9tEJt0quT3WLsxb1tZudcFPD9Vv6On29jHeQfLnOj00c15Sdvf903NTx
         BLTQnUezw2R5AHjn/8aL0942oen6Y1Vz9YGODb7rnIakrSyWjhoqMbICplPtSTGjdLhS
         UtK+sYWMYotgElY3fPOYWEd419V6/6YsLCsXf/B4tAtd5jaOv6PhIwHNYQzSgZeuLMke
         ughCmcn5FGg3cZLHGjWca7wJAKNC5yl0yhDHuLIFu0XYb8hhofw2JCCv+uxAT0n2U+0Y
         9jhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797093000; x=1797697800;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oEY6fkvmmXqK+v2DsaiLNNJGc7afVU3ZniSvvQETnvA=;
        b=fhLmZMVePkARh5DjheCjRUY/HJu3V5rQuARq8Ttox4rePWww6Ft3aIyBkli072pBIc
         y5StRnr5lNFYvGGcYbhperKYHzAPcrg5Jic1y09rZcRxvRrxnqN9hyFolBfDdhN0TnOO
         jDDUOi789QvX+wAym8FC3HMJuB9dp7BHLFG/FPM9bJcfczm0rip4SB7rjMQkbq/rFCwY
         E5yt4kry1EhCcsddp+xXXLtUsZw5Z/11EcGKUan9stK35NkMhhaopqGLiA8oP4zlb5Z8
         3utoOMT9zibHqaT7KwxXnpi/Q8qcwps9Z9KR8950oj2rXYNNy9Fbqgv39mQnmpgIryOP
         7GBw==
X-Forwarded-Encrypted: i=1; AL+hErFw0PmFOcJs8tZzk8HH1dQUkpkCSCLbwI5ePKHhMlCvFWE57YzyWVwpMxJ8+3XEiuMBigdPofdX4G7HqgzPuRY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Fe6GwUVJv52j+76LH0kotevYqYFgKxymcva7eHvAIlN9V4W+o
	fjTSXGG1cD4MpLmr6SF5rz4GoqR5pqGeZ9LhPTPoy7qTA+wUueLGfR/yoyKkSLrHcQ==
X-Gm-Gg: AZFdTZeHr0KzudgvvQq45LXUX5bpA7eCXN0Sn4bppdGIfo9aAl/UMbLW33p7K2K8nIf
	rrt5x/B5sIaXE2pQjgoB0vsTCpkQHxWAjvSinh5IyazSzfOap1G3HX0zVageBdYlacMMqijDPFR
	R4yNr1Bt8fIQX7kSsqsUFa5btXSxUh2X2kIMcFzRxOH/P4mFxoQW2VXzsCJm8KbtH6/V0wnScu8
	NgqXRtyq74u0hEJs38lRekz4IPkUFluf7OExr+g0b667S30djCQvoGd1TpWlXG5ZddwXoo4cgFc
	r+7anU/rVZpQDU3xZ3iVOrQvXkbEHDV7d/iWmUP+BTCEQT3BCwVNW/1hSTKaDoNXtBFnDbRrDQX
	03gZ6VXRHPVTyvKh5JjRDNCHRR1tXp2hS8OrN3IFY6oHIbW/W3j0AIcEriO7zk9Y/QKKKQ7B4du
	WULzOoODqrk8Hdqdd8Klh3F67+AOsB+TTG8FTar1dBtLxbAwADOF1RIH8NTaD/QWrTuGnCHK2S7
	+m+lNJP8K2hSlaPm2jSVjAq1GG8lFvcOCaVHZ8JKeDgF+kAarWhi11i9F/lFITWCLTVr0TRUItb
	CvT/lwSe9M1h5atDUkgN1XhYTR8VGoZX1rb27xTmRY6lye0N4p4g0pMKV5XaawVipMtR0o1QVUp
	u9gqaFJV+o2lCUiOElqQl/8GZMtAUVx86jSc2AKex3uB343r8lHcOWXoAhirOYIjz61R08kFJB9
	ZrE/U3m3GmhhbwopPGiHI0IqLTA0aUZ3Q2la089y/wyB6nAZ0+SYkKhy1QjuMe08bKeOda6rEFh
	4ibfclCuBLhWumShhd9r4WQH0w4XKBRk56pIxEMB04YyhfRRWnjn5OsHE0/i/fU+kJRDahHgGn1
	0Rl+xWYL5ro=
X-Received: by 2002:a17:907:b41a:b0:c52:701c:eab3 with SMTP id a640c23a62f3a-c55f39c7690mr92787266b.43.1797093000191;
        Sat, 12 Dec 2026 08:30:00 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([202.71.146.25])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55f07459a3sm63919166b.5.2026.12.12.08.29.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:29:59 -0800 (PST)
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
Subject: [PATCH ipsec-next v2 1/2] xfrm: set the inner transport header in BEET mode
Date: Sat, 12 Dec 2026 17:29:52 +0100
Message-ID: <7408c42aa63ab4a777222cc3126034ef815b3a45.1797092914.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797092914.git.julius@bairaktaris.de>
References: <cover.1797092914.git.julius@bairaktaris.de>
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

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: ipsec-next instead of ipsec, Fixes: tag dropped; name 7fb4c1967011
as the commit since which the packets are dropped (Sashiko).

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

