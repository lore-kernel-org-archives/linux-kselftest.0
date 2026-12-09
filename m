Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785396;
	b=Ubmf718rMK7epMx6DE104N6z5LtOaZFL5g+Udqe+9bLaiiykrbLIdgB/fWswslpLtSK8
	 z9gLnC0r1GGpcrfIva8lAwNhYhY6TXrgky3K5Fr7HQS9UMFjeU5OKQeKOrQh1aCTghzht
	 oPtNUnsxhTz6ANrIHywHCx8dWd4anh+gWLFNFrKY+h7Q7ToRAQf28pFWDhS2F2cs3oZ7t
	 QY1s0yhfQ3HzVBtWqY3jo3DXjsLwSkSiqHm1j1DZCix2W7gpkvEroxMakTdUkvPKUN/HY
	 CutxXG90F3taWST2qun3GIR+5gSdHk9rXWE+xBmNRPD8KaFMuwpnnlbT/fZKKNyjRxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=a4QcpBdCr5GSxLatZUPrH7560U3uQjstH7tENVD6kr8=;
	b=J1FiojfWqZacGlN3lifjA7atYBy1amsIylNHL5xx4coJI5AfGZU++lvA6j+xJwE/koqU
	 29rOwTxk1zpU0ZpTxD31LbdqdlMIhLaO6kzea0hOfS1zfaxxeADfcu7yoewkyyHYECsGc
	 basycMHKLJKsWpI+reRX8ahFcfyE12E3vSZ6sVrnGSowq9zGMzfsTFbFDwD4Wh42cT5kF
	 fZCT3EuS0JPdFzCzO87a2ERGSPHIp7pc70wYLhsfYeFRUfLJBoPryr4lvz7gNLf4H+Tc4
	 zVtatVyIYoGLKqw2T900PilqrU31zidDH/tHZJvgl3TeryulW4sD3scA3zc37D8cmIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b="bs/ntd0M";
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80C7C606A333
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 03:03:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80C7C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=bs/ntd0M
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b41e5a1719so220196a91.3
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 19:03:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796785396; x=1797390196; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a4QcpBdCr5GSxLatZUPrH7560U3uQjstH7tENVD6kr8=;
        b=bs/ntd0MK6IVOR8ZjkcaCpJkQll8mFv0ZAVasmlbXKIBsO4WVVC9RLZ9PZfEm5o3U1
         KJGwIKsgVyrs2GvzZckpmx9QtnjB2YWcvF89Vi+wo1BXCoxRVRr1YkN0GdEZypaqBawE
         1Jh59+G63L0zDf64H9alWZzjPvHZ2iw/q54/xiol0lHlqHZpKUdVf0MMRf5+Ulr39qfN
         yBhDlsMxSkTy6yZ1Jo3+O1OPMeiHZAyGG4fvLIG6zttbqoH1JgtN/AwjBg4u43oyroUX
         AlddZnmUVbHsC7lZUAjlhIUUAn4MDErQxuICeKxS/oRoi8UeOudr9MNLV5KwSEweYIAp
         pnRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785396; x=1797390196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a4QcpBdCr5GSxLatZUPrH7560U3uQjstH7tENVD6kr8=;
        b=Dd71mXu64+GERkPL9nNVdhwQRAACicGh5asvntInD/mVrjH1mbInxJyoqzwVIHyIOL
         IaIVRF5IBZDP3FHFC0eLKjWdwaafS4S53+2PKFjqYbu0XOYrLe1YY32xSCSRK3vWp5Ti
         UGkM00yJkfZ3Fq/n3g2YSoU+k8TJqy/gm8kBz9myRvvqYWKXXnmu4x25bjQ5d0h3OmFu
         TRxtLI+UCkOOc1CLJQk8amT2tm+ttMOMtkNdQBkj8bqraCz0sM8sGNwS7zyL9/eVZSiE
         flU4JuY8ytAh5aiGDCt4Lo28mcruz618nnrdPfiyXbZ5DQMRfDtnmw6v0lBGerpk5IUu
         cXUA==
X-Forwarded-Encrypted: i=1; AL+hErE0sBFowcQf6d3MSqk0VGdHn4RDH8F/+DFXUVggGkgOuwoKnitTXsoMqyPbuSBydsudkpOaHsk5nGP6jeewsps=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNKKKZBCDb79LPO39wm94fkjrVZ7Z09et57EjFjmCYOM9VXt8Y
	fhH5uC4UhuYvDZ/h8NFY7Z37rq7yX1LZiGLdAf00qmbEedFpedxmVsV1G8EGNyRUlJBF2WbtRKL
	h1bFvJFceKnTkezqYTcWuEoHs6vum6EVki2GoHdDYAmnRc2CWESyo
X-Gm-Gg: AZFdTZduARTLRjPl4oWJNeT0xeEi4dO9YJ8IyDKCxUVAttDrMHL9QUyow/w38rYn6kc
	G62rPmswS6dalIiLZC5iXlOZo3TL1waEJuIcMF0UkUpYOsyn/CPEQBOsPWqqt50hc0mX1I8wbNK
	0sOrwdoozlZbC5zVqwmAuZwYh1aHpW0fsGHSLRloeh2hNNAW9qO1vo4CW7j4iyaUx2uL3jMFWwC
	2CkYh91cogeaWrxbu30LEDFamtHHLAcQtYI+Lw3uWmx5iLsMQpdlmcyWDC4uXtveSJTFLuT/ved
	jGeSpf00Zy9U5eYt/258blXvOsdllBxFaJB3pl68RwINYoalDU6YWhHglqajLLWkujzuCFRCxk+
	HyoelbCqRIG94t+9gcY3F
X-Received: by 2002:a17:90a:d88c:b0:3b1:3e7a:6d8e with SMTP id 98e67ed59e1d1-3b86f370f77mr1714731a91.10.1796785395872;
        Tue, 08 Dec 2026 19:03:15 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([2620:125:9017:12:36:3:6:0])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84bddd45asm2643782a91.8.2026.12.08.19.03.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:03:15 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [IPv6:2620:125:9025:23::2ea])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id 3EE9A40117;
	Tue,  8 Dec 2026 20:03:15 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id 3BCB2DCE148; Tue,  8 Dec 2026 20:03:15 -0700 (MST)
From: Rishikesh Jethwani <rjethwani@purestorage.com>
To: netdev@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	John Fastabend <john.fastabend@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Willem de Bruijn <willemb@google.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Joe Damato <joe@dama.to>,
	Alice Mikityanska <alice.kernel@fastmail.im>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Rishikesh Jethwani <rjethwani@purestorage.com>,
	stable@vger.kernel.org
Subject: [PATCH net v4 1/7] tls: device: keep tls_sw_fallback() from encrypting its own output
Date: Tue,  8 Dec 2026 20:01:11 -0700
Message-ID: <20261209030310.1207320-2-rjethwani@purestorage.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261209030310.1207320-1-rjethwani@purestorage.com>
References: <20261209030310.1207320-1-rjethwani@purestorage.com>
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

After the TLS device goes down, tls_validate_xmit_skb_sw() runs
tls_sw_fallback() at both the bond and its slave. The second pass
encrypts ciphertext with the same keystream and can expose plaintext.

Make tls_sw_fallback() pass unmarked skbs through unchanged, and clear
skb->decrypted on its output. Backport commit 7a4b2f431908 ("net: don't
fragment decrypted skbs") first: otherwise fragments of offload
plaintext can also arrive unmarked.

Found by manual inspection. On two mlx5 hosts with TLS 1.2 AES-GCM-128,
both the idle and in-flight bond bounce tests returned a mismatched
echo without the fix and passed with it.

Fixes: c55dcdd435aa ("net/tls: Fix use-after-free after the TLS device goes down and up")
Cc: <stable@vger.kernel.org> # 5.10.x: 7a4b2f431908: net: don't fragment decrypted skbs
Cc: <stable@vger.kernel.org> # 5.10.x: fc6d80eb5044: tcp: prevent collapsing skbs across boundary in rtx queue
Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 net/tls/tls_device_fallback.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/tls/tls_device_fallback.c b/net/tls/tls_device_fallback.c
index b547027cc879..42afbe7e60b5 100644
--- a/net/tls/tls_device_fallback.c
+++ b/net/tls/tls_device_fallback.c
@@ -192,6 +192,9 @@ static void complete_skb(struct sk_buff *nskb, struct sk_buff *skb, int headln)
 	skb->destructor = NULL;
 	skb->sk = NULL;
 
+	/* Ciphertext now: don't encrypt it again */
+	nskb->decrypted = 0;
+
 	update_chksum(nskb, headln);
 
 	/* sock_efree means skb must gone through skb_orphan_partial() */
@@ -371,6 +374,10 @@ static struct sk_buff *tls_sw_fallback(struct sock *sk, struct sk_buff *skb)
 	s32 sync_size = 0;
 	u64 rcd_sn;
 
+	/* Pre-offload data or tls_sw_fallback() output */
+	if (!skb_is_decrypted(skb))
+		return skb;
+
 	/* worst case is:
 	 * MAX_SKB_FRAGS in tls_record_info
 	 * MAX_SKB_FRAGS + 1 in SKB head and frags.
-- 
2.50.1

