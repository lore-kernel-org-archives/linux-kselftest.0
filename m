Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798754833;
	b=PG6014MUJUQ7/4PilxQCpw/8JaVrhpnbWoo+QipPsp5O9CrnXwjgpdoIBJF62c9mI6MJ
	 VX6ykqUxtBKImaRVwwaOX6fCbUqLdPbFl8I1Thm4/45EX7wMfOw9tjuXrH3diHVa7GirK
	 +gRHe47PiYOLF9voKmCUgsPbM3P2EDYEfsGZjGtcOHhZ58uJPY2PjtgMbLJfMV+KFYmq0
	 Q4qC5GhvrRl7L0uxOB8Qxn1akKaj9QoA3f06pdldw+CBlVMe2IfxvjubEIa7YS/br0vBI
	 TRSnl69cZe+4YqLZZDtW32ZdAKErmGpkPloFteFgaORqmWxvb9bfDm/zifG4Yj0v6BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798754833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qgCDEfR+IVJf4d92Z1dCcpWqtsSCF7M0s7pEu0XehOc=;
	b=DYsKn343Ygf3piVMLROKemivWi8MV0ZoZkkL5Vb+RrX/27dSTIejOR0rwdIyRO4nihme
	 05YQw8gmZ54RlR2NFKJP9qdIrN7ijkplGAPXw244e+xOxTO5x1IGrTUp3dl19Su36u51w
	 25/zZ1A8ebWkf840IUtnUpk3wYGe8foz9YNPYX5vIzIVAl5Xz7X4Bt0cHCOhMXm/BNQ4S
	 9wzVKQaFgF21/3xfsBrbAozgDgJIL6Ztqfsb0fkNsiJhh1t3UKlcyrUJZP5AxPGrXxzxU
	 EY7G3SpeZTYX4mO8sm7b/QFaX3Dl6W6J6gixPzOvj5l7e99OwqAnV/S5LY9MlSmMjsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=BFe2r75n;
	arc=none smtp.remote-ip=209.85.215.226
Received: from mail-pg1-f226.google.com (mail-pg1-f226.google.com [209.85.215.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFE22606A687
	for <linux-kselftest@vger.kernel.org>; Thu, 31 Dec 2026 22:07:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFE22606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=BFe2r75n
Received: by mail-pg1-f226.google.com with SMTP id 41be03b00d2f7-ce46f965939so1969152a12.2
        for <linux-kselftest@vger.kernel.org>; Thu, 31 Dec 2026 14:07:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798754832; x=1799359632; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qgCDEfR+IVJf4d92Z1dCcpWqtsSCF7M0s7pEu0XehOc=;
        b=BFe2r75nCjVqHGbMQRFh84jHeCEHHW/Hqsiqe6SsCbr5J4jBmmk4OsPuaYcno7cdCs
         Y7RDsBkn79yOfobiPS2cWSaYI81HxzvSqYHGjMivLreEBLt7ey5+hqUo+ezMcd0H5KJo
         7lPUxGqJ5iStTjKD7yeOa5yglvh7AMcsiguBM3Krht7olqX3s3Cj1gCQ0noXip/TrCQN
         N35QkDHiXN3WuKcFlL2OLAsGMfaFJrwjY4CXN0hyyMAMiVl3odebxVFKoJab53DMQrMX
         NS5dEdEDXWvDidf3XQyNYvi0oZzzM+tADcmCxWuDqeE7k0n9KYP2ORvfHqEmEyYSmuLm
         dlAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798754832; x=1799359632;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qgCDEfR+IVJf4d92Z1dCcpWqtsSCF7M0s7pEu0XehOc=;
        b=oY6km0zjot2ThayH3H1a51YQwtMWWZScZJSFKdNNnmBJf9n8hxHBF4sx1YeDaWoNzg
         1/6UM3tQaAnpLMXspH2oa+O3F+cfP4/C6XBHrQeSLGBhEOzWZOr9R5nrxjzwXAMhkROM
         hotm6Eyi4y5K7RNsWFAOHALB9DLdnWqJdFDL9MIrp1sH1ojmK81BhZNQmcJQF1ryxh6x
         NxT6U+67xW8F23FBLiChh1coH6AdYOTmS8ioQWLfiXXpBCb986n/0SwxCLHCRn1G93iu
         sqUAQEPaAzTaU+eepFOwLJ97WoaKw781y73kk/uIuiPxPy7zufkiVBCLdK+oC9Q4jhqR
         zRRA==
X-Forwarded-Encrypted: i=1; AL+hErER3aUf91tjO2p+xLmn70tPl3N4OOJKRIgDEJ27HZqHgvmNBqp7gHNh3yfjZQ9iQakbFgMR2PHmT6CZw0/bFYE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSvXwSX95pAJ8+x7bGERJ/w6p+65slovGr2UiQlDg8Z38lLg0h
	Mf74X2Q8fgmkLHaNoLPIP9/11dsZvxTDY7dWVekwrbAsFgvN1J3UaCrcF4q2tgjSbCmkaWllvTs
	5u1d3ZjYMbx74ldfMNUir6TXjG70llO/9baZPFfDpEUEHEyVBR/Fg
X-Gm-Gg: AZFdTZdgE3jhVv76JqlF2UVO6MP6JIAq2m/x4W9pPpLAEltj3iRV+6J9CCHoLYHLF1W
	6ZfMYbzUNqQoj8KuVPCyKEIV+KCDHcxAHkwXB0sLoxSkD35XZdmLlVxni6VFmLI3pxZzx8F7bzB
	GoaCJoN/TidWl+bWUfRTsK5fFoD8zy6pkUfSshVbDZaODqm3uWxU59j6BYf27HgWIhnGnV4pqq/
	+4jBrY5ZvSFDzpuyb1JjDp21RKYGerWveP75PRtTow6cKHFEfpgoERSwtsoLSdKR0DPYDzoknCU
	XinGAAZLJ8HxtD3X01kRCGOHQtsn/TgXKguUyjC2OMzUXbWUTgz14AbA1p2LFuc0PTFui4gkjVF
	MPXIUsbILbRcAjFqMYA2D8eAEfOksXg==
X-Received: by 2002:a17:90a:1649:b0:3bc:2517:90e9 with SMTP id 98e67ed59e1d1-3bc25179492mr11254476a91.13.1798754832263;
        Thu, 31 Dec 2026 14:07:12 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([2620:125:9017:12:36:3:6:0])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bd280383bfsm419180a91.2.2026.12.31.14.07.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 14:07:12 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [IPv6:2620:125:9025:23::2ea])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id 67C0840115;
	Thu, 31 Dec 2026 15:07:11 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id 6577FDC08EA; Thu, 31 Dec 2026 15:07:11 -0700 (MST)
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
Subject: [PATCH net v6 02/10] tls: device: keep tls_sw_fallback() from encrypting its own output
Date: Thu, 31 Dec 2026 15:03:39 -0700
Message-ID: <20261231220634.2990932-3-rjethwani@purestorage.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261231220634.2990932-1-rjethwani@purestorage.com>
References: <20261231220634.2990932-1-rjethwani@purestorage.com>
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

After device-down, the bond and its slave can both run fallback on the
same skb. Encrypting twice can expose plaintext. Skip unmarked skbs and
clear skb->decrypted on the ciphertext.

To keep offload plaintext marked, backport "tcp: stop plaintext writers
once TLS device offload owns TX", commit 7a4b2f431908 ("net: don't
fragment decrypted skbs") and commit fc6d80eb5044 ("tcp: prevent
collapsing skbs across boundary in rtx queue") first.

Found by inspection. On two mlx5 hosts (TLS 1.2 AES-GCM-128), a link
flap corrupted the idle echo and caused EBADMSG with data in flight.
Both tests passed with the series.

Fixes: c55dcdd435aa ("net/tls: Fix use-after-free after the TLS device goes down and up")
Cc: <stable@vger.kernel.org> # 6.1.x: 7a4b2f431908: net: don't fragment decrypted skbs
Cc: <stable@vger.kernel.org> # 6.1.x
Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 net/tls/tls_device_fallback.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/tls/tls_device_fallback.c b/net/tls/tls_device_fallback.c
index 49fd9075d235..fcf5c437adbf 100644
--- a/net/tls/tls_device_fallback.c
+++ b/net/tls/tls_device_fallback.c
@@ -194,6 +194,8 @@ static void complete_skb(struct sk_buff *nskb, struct sk_buff *skb, int headln)
 	skb->destructor = NULL;
 	skb->sk = NULL;
 
+	nskb->decrypted = 0;
+
 	update_chksum(nskb, headln);
 
 	/* sock_efree means skb must gone through skb_orphan_partial() */
@@ -373,6 +375,10 @@ static struct sk_buff *tls_sw_fallback(struct sock *sk, struct sk_buff *skb)
 	s32 sync_size = 0;
 	u64 rcd_sn;
 
+	/* Skip pre-offload data and fallback ciphertext. */
+	if (!skb_is_decrypted(skb))
+		return skb;
+
 	/* worst case is:
 	 * MAX_SKB_FRAGS in tls_record_info
 	 * MAX_SKB_FRAGS + 1 in SKB head and frags.
-- 
2.50.1

