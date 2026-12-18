Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619542;
	b=4mX5prfu1MLwDOB4rW9/zUySKQ21c5NvpGQ2yggU5WTVIeBUHzmJva39qHEWqX9v0Wni
	 A1WHRA7hPUi2cQmWSKmW59v9rqe7TFeujR4/UVOaGI+Y4PK5DDxxLn3SIkqA0tC2KR9wz
	 XAxdNNuUbXy6kLDRLRmL4j68cr438l4E2fd89Av6Olw/5hFk4UqjyV1FvubtI9fXrh61e
	 Q0qpNA+JBTMdj/hCHde+MhSyObLDlkoxs3zj7ozRwGZJlTs7ATuemSz+tDJotxhsdeiiq
	 T4UfgA0ONt0+VFHc0hIRHA3WNi+n9fRotJK1yom2i6thqUYy/4hQhEFr/lvCtemTTbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7U/gpmDFv//XrHLIT6k4u5sAPqZIS8XTYHY9iJkbAys=;
	b=OMP58xaJoF9sfLMrKM/79LJImV5HOangne7wHOlXBuaxhJzvJGOPNyx7Nd8Ya3XY62yi
	 bYjRxoGekf+Kf/b8PHJoPlc88puSMw85dIresQOUUVP2vtY47ip8M3va1SY0jPT4nWXeu
	 zYcX6Koxr0GGH0GQXbp0XlTKI+YXOmB/qMKccOx6575L97kCeMsSQwzpBw/KLWijBdr9Q
	 4G9X8gP7dc4TDsEpSs7sGkcwwbuYPhsPmm9w1wU8LgJRXZjehPYEVXYiv/R9cFa+dBdOF
	 jbdo1tlZy5Bnhm/JEb2iTst1TMqFuq3Yx7wyivFC1vT2FXCqRAjRtRrIxIiGWV7gqIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=NzUsfZcA;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ECD9606A33D
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 18:45:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ECD9606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=NzUsfZcA
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c55e81a5ecbso401351366b.3
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 10:45:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797619540; x=1798224340; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7U/gpmDFv//XrHLIT6k4u5sAPqZIS8XTYHY9iJkbAys=;
        b=NzUsfZcAkXIzL9vMOYxUHbYk83ReO/YSD/Z6d/i3GoFX6SHt/EQjSzuoP34wxKPBYR
         bGKE4sqor43Sk0dKz4xtyT1K74NwWoyyb4+LQJ+oBdPDH8/wsH/aykS7QZC+OLMf1p4D
         JStQb8WSwQPAUhzzg+rURM0sSMZflYuGhA1PMubzcPg7Gs0V8uMI6uZWAhRd/PORUrai
         SgXLoivPdBkFHOL6q7S+tKDd/qu/Ls3BI6OyTsaUVI9rsPPFrKA8qAHwaLO67ZeXPpNR
         KTER45XYpDuZd51B+qCoPZipqbl1/fUN0r5UyqG4d1RRwTzM6w64DLcDIUsR1mRcVD7a
         3mLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797619540; x=1798224340;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7U/gpmDFv//XrHLIT6k4u5sAPqZIS8XTYHY9iJkbAys=;
        b=0l2HWpDLJ292hcpt9vHPKx2nU0HPlMejHhn83h4zYBo9rIEeJaVFI5FM2lA+1RWPB/
         glsGlngOo1oJmnQQ9o7Z5Q9qvQudbUQUK7nrHWOaUgHbzhXjvY1Cl9ykSUrP3B3C4y83
         nSnX7P5/HfB5U+xcGBRwNNXxBW8CoUaFvrRa2OVA1vtZIDGpDVCJJ9i8GiI3vOL+6oJy
         2XRh6TgAYfhyM86/9j//SUK/bCI+9vH5ZItxlPEq0on/pPgN9db1CDNE3VgY/ee1ZJD0
         zA4rrZ/KYXrf4FgzWbowYBHiQ12xfZdNRwgXtObU3GTLwPWZBB3lrcDpRCaVbvT9ZU8N
         sf3w==
X-Forwarded-Encrypted: i=1; AL+hErE2fK009Ur4ndukuDjkqTWPg/bsyixP/8WBNjZXPFS65F/rO1uvw+5oE7HFWT1gjajadxcQvaE7WA6d9H7mov4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHg88VFXjkJapVxWCVfQO7AetCuBYKb4n+YIgD3xOK6W7dXAN/2
	nEpEiakJvMuI0uC0QNJQAnccyH6rOSnuBXV9bjLdvnId//r+9h0qieocgHggPocRaQ==
X-Gm-Gg: AZFdTZenYB6l0kSc9Ez8oiqpbJIcqo+696Q5juSqhNEPAi4BfVKGTdMSbK7XCvXFVmO
	7c81RCJn7rewBVwvJQOZBfqsSfVJ5ibZ79y4bMcxYkVg1fy/6lpYUqBZ5sx4RZ9exealJFh9pa8
	Ekzq21Rh2duIDpm2mFwq+OmBjq/r6LJlOppMf678CMkrF2Z5U/f5tTw20jZ1Fic0To0WLibJz58
	rQXpcpT/Dje4P8tnNamCVfqTs2+cOg3tj3A7WSG2SmcRoeS+JXbKmc6WwLdzUcewE7/apMSDxeo
	dns/aCYO78cb2T4vPYoVPWWD/jNpB4eybCqFVrqfOJry03hk699JqR00A7z/pzHoqe6i9j7TWZE
	owhg4g4bJIt66gA/fehH2iUXiDjLG3HmyQ4I9ezIOo50gGxcAaeUrcwgmDsv1Az4p38YVoYKgi0
	t0E5kTWpLDfx/m3NQFWi5T2fdWtBg1OQRj/UvmIJcaugsAHQjqxVBjachU4+klIQVIx1Uc8g2rp
	9KNlmhJl+f031yDN0r+U+JTAgxl0IUONDIVkq0LOveU2d/xAnyj2rGpTO0nsb5nl0vhHE/yiyIw
	j6erRNERONlcSozAJehubA6TJzH7Sz8tvn6GZVlaaauPEFhi2DxMECdFPZu8w/+oinuHY/Aucmx
	MGElLTQEhhAZG0aH1jLcxsiIS/Vrvt828EHssVUtycSLYXgehOfdJfpdvJocBM9r5/hqsfAxHUp
	GcJN+Lv9uC5MNxoQpCPdSBUh8llmfVSy3kIzJlAqraXfG483d//3Hb2GEVDIbkVv9CUKGgXMu8t
	mIbQgK9ugXcK5+qgKXr+PfGYbYl8moHcQ2nC2cQN2j2kxXP7GyWteixXPT4ZXLdmoToEBYr8f8V
	sqPbB02UKaYtmaympHfnP7/mWkZyqELIVNY=
X-Received: by 2002:a17:907:3f9a:b0:c52:5860:b90a with SMTP id a640c23a62f3a-c56a379be25mr494094466b.49.1797619539136;
        Fri, 18 Dec 2026 10:45:39 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599117b734sm15305866b.34.2026.12.18.10.45.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:45:38 -0800 (PST)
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
Subject: [PATCH bpf-next 1/3] bpf: lwt: accept IPIP encapsulation of GSO packets
Date: Fri, 18 Dec 2026 19:45:29 +0100
Message-ID: <20261218184532.1340667-2-julius@bairaktaris.de>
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

handle_gso_encap() matches the protocol of the pushed outer header
against IPPROTO_IP, which is 0, instead of IPPROTO_IPIP. An lwt program
that pushes an IPv4 header with protocol IPPROTO_IPIP over a TCP GSO
packet then gets -EPROTONOSUPPORT from bpf_lwt_push_encap(), while the
same header on a packet that is not GSO goes out.

This has been so since commit ca78801a81e0 ("bpf: handle GSO in
bpf_lwt_push_encap").

Match IPPROTO_IPIP, as the IPv6-in-IP case already matches
IPPROTO_IPV6. Under an IPv6 outer header, 0 is NEXTHDR_HOP: a
hop-by-hop options header was taken as the start of an inner IP packet
and now gets -EPROTONOSUPPORT, as every other extension header does.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 net/core/lwt_bpf.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/core/lwt_bpf.c b/net/core/lwt_bpf.c
index 72c86ff2a8472..34eb62da18e29 100644
--- a/net/core/lwt_bpf.c
+++ b/net/core/lwt_bpf.c
@@ -635,7 +635,7 @@ static int handle_gso_encap(struct sk_buff *skb, bool ipv4, int encap_len)
 					       encap_len);
 		return handle_gso_type(skb, SKB_GSO_UDP_TUNNEL, encap_len);
 
-	case IPPROTO_IP:
+	case IPPROTO_IPIP:
 	case IPPROTO_IPV6:
 		if (ipv4)
 			return handle_gso_type(skb, SKB_GSO_IPXIP4, encap_len);
-- 
2.53.0

