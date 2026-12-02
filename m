Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196448;
	b=mLItjaBD9TNDxnMJXRuqBvr9jiMTJnVEBnP+dJJxyfHU7iuaAJlR/L429K3QfinFcHYd
	 Lq5Bp2PEhn5T6vHOKj1y6HbWKmxCkEA3wUu2oorMDHFjrf0OYLk8HA6LULme0teAiBgmW
	 1ZksmGRgZgA5yyokJyusmiyTULRtCKGNf2PtcF64nmuX7FT1LqOnZMIjR0/nwnQZ/m00g
	 v6vzMUso8IDRmS6tlEpYhJKqXzmPMWZvFr/UciGNKwZ4SPqbTaH+xpu1bNpcSVtJP40IS
	 /vywrVqHWKRbNEdviFE6mVWQW07Btg1h8SyPD8cUUC8hOaog1Enwr0b27fPY5dUEKTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MRP70dhh9/3gvegrcp2S3Wyup/dkLABu5ULfx1+QQwU=;
	b=Y5tfaxevlHHMvOnrqr4xJN7irBAef2rR1s6GBFibYvXlEawYgkpT5Dq4xHAjw10kemXW
	 1u1W/jht1aJ3wMBY6TcYriGD/a0JxHcWCCaaX6VVLE16tsMtzVMM0YRcKmpblLd24fWL0
	 fCogFwefULJHKVxKQmI+b4+f09eyqQxNjHeQIDxsp9/VT967Xz9+NeNflX5SeU+Gzjpz/
	 KhuEF1QiYpdj0Q28QswZGZ9OO3cIOjtulzsKpKgI9iWzVRhBWXrZAXhGaRo7srJNW3za6
	 afAqj9N03KVwRM4Vul4jKFXB7rbDzjvNrlLwVOsvUWGKh6boVb5C5NObhOLwERnm0fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IgE08+tI;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2562606A31A
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 07:27:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2562606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IgE08+tI
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-833e671ee9fso10739671a34.0
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 23:27:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796196447; x=1796801247; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MRP70dhh9/3gvegrcp2S3Wyup/dkLABu5ULfx1+QQwU=;
        b=IgE08+tIV1DFXs8a3ssrILRdzBHH4c1dWyh9v6If9RYgTw/n6fbk39w4ja6nzC3oul
         qf2kHm/IC30hRqI8eB55OFZKnHstqrXPLBy3Jehf89gYv81v/sZe9RuvYpuL/DAtQsSy
         ZqB3YzZXDXFg3VRLhoPysZNYVE5Xobbp8AZ3YUOAmqx/f3g6vtjcsgnEKGucarcDjvVl
         /rjKVwyQ02YW9YwVsSP4ywTWk2iUSXFCFnk7Az5chObVIU/DPyrCFaFb4t3cqIOBOmoE
         6XQXyuPVhe/4eKUGfb+gr10jC8aQyh9TEitpzyApzledcm0yYyjswfYqR4VNdT+vXFBI
         jtgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196447; x=1796801247;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MRP70dhh9/3gvegrcp2S3Wyup/dkLABu5ULfx1+QQwU=;
        b=GPIzP5vkFXGcqrI1jhTZMIA42yMRIGPpMxXpDAGj7PBvUeEbk1sq2XaoMADahS6ynv
         yhChK+odqr/fhJs628LICCXoESZj+h2rb8AUZCCvULpr57fFU5PQfCn7pCIzru2dSiX2
         0FvsKK/tz0A6DEx9kGwYMUHZCp0HWEtHsApi3pvMpmXrrH9+FhXbEfYjRPoamS6FuQm4
         llK/ib6gZ5Q86SWdHhjnsdEZzhYjlXuosOHojkQdC/NB4z/JhncIT1/rPxQYFs0Is/W4
         RwjI4lUhMxvaVhAnzAig6Mv+NK1dYgfP3N4o7c7sia/67e9CNA3y5jf35/ntlDhQzYz9
         8G6A==
X-Forwarded-Encrypted: i=1; AL+hErEkNzQa6n0GqfabHz5wAOxm+5Xgrb9bZUz6L6Cbn3DMcBnCTtdjDpEYlqAxx6ChNbTdrgOHYZSkoZRVev8lSw8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+t6XBWA1iUiz1flgYmYaJ36WhWUz8G71Q3FeYRcAcme6n6PpRd
	d2eDpKqNZevJMnwOAhg1VsReuCDHGkW3ZesVrEboo4boYDUJcgKDCPlV
X-Gm-Gg: AZFdTZe8tvzlldRIgfS0+Sttz7rQUmDRJ9ZQFWiqckICCstmPJNcZ6xbsJyyoPJi0Nu
	nikzs61KYu9GQ3Jlj0cP84rTyd0pm68iqcl1ExJmnPnXDCA3YvUngapGne8SM3FvEMkSLHz1Z3y
	hc6ceCYHgxMu4UlYwr9q7JlA9pTOcTwiOinhBiRFf6iE56bYJLL/7Msa/LdvrZnJSafvY+0PFxE
	RXa6DYo4JRhbRSxrPSuR4U0FIP1c+spEQt6JsfrJvY4oX5pm/rXdmIakHrl/789Vybf1z2/LWb1
	1Xa16OepLNgJbeWINfF20Gebr4qgCgKW1xSMMW9SxlJ3bFOoZRvnYSGYJg3ZHGaILfuQbHppz42
	+O7z3zXzcGP47lFEQLkbIErogVBZrPg4OuqgPtrCUqGRKk3cpIvitgzYaq6a1SblIMK/X1EsL92
	a4mb49gcg/RxsmVvIxeT7QdrTaJeNUhPQjZ5ed/RShIb2Hn/XK5AWj3zp2TF62svQhud3g3JP9K
	bIKtzonBt1/4tmRXgBC8UIk7tJ/YX+a21rNNr7DIbBqemDNBd6xAPFwOsY086NSfYb3cIQUpdot
	AE0s0xqoRbWJCknuD4WpJPhuAPf4d18Rw5La0dHyjJn8/EhcOI03VziCPu93A68rvrZBengGygQ
	I7OVHEL3fpp70/j+bBZcZfUk/9G+FhkNVdp1RWbN53x2EfuT/6bdaGfOnNA==
X-Received: by 2002:a05:6830:6411:b0:81f:8a6d:7b52 with SMTP id 46e09a7af769-8631593a1cdmr39548256a34.24.1796196446774;
        Tue, 01 Dec 2026 23:27:26 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168bdaf7sm29355597a34.5.2026.12.01.23.27.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:27:26 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Ming Lei <tom.leiming@gmail.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v3 4/5] ublk: fail a short zone append
Date: Wed,  2 Dec 2026 01:27:02 -0600
Message-ID: <20261202072705.1288588-5-tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202072705.1288588-1-tom.leiming@gmail.com>
References: <20261202072705.1288588-1-tom.leiming@gmail.com>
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

A zone append that the server completes short is ended in full, so the
caller is told that the whole bio was written while its tail never was.
Requeueing the rest, as is done for a short write, doesn't work either:
the rest is sent as a new zone append and written again at the moved
write pointer.

blk_update_request() fails a partial zone append, but only if it is
given the short byte count. A zone append is ended by
blk_mq_end_request(), which always passes blk_rq_bytes(), so that check
never sees the short result.

Fail a short zone append with BLK_STS_IOERR.

Fixes: 29802d7ca33b ("ublk: enable zoned storage support")
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
Reviewed-by: Caleb Sander Mateos <csander@purestorage.com>
---
 drivers/block/ublk_drv.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 61da50dcc298..ce4a5fe67b34 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -1602,10 +1602,16 @@ static inline void __ublk_complete_rq(struct request *req, struct ublk_io *io,
 	 * - the reply of report zones (DRV_IN) can be shorter than the buffer,
 	 *   and a requeued rest would rerun the report
 	 * - a requeued rest of zone append would be appended again at a moved
-	 *   write pointer
+	 *   write pointer, so fail a short one here: blk_update_request()
+	 *   fails a partial zone append only if it is given the short byte
+	 *   count, but the request is ended in full from here
 	 */
-	if (req_op(req) != REQ_OP_READ && req_op(req) != REQ_OP_WRITE)
+	if (req_op(req) != REQ_OP_READ && req_op(req) != REQ_OP_WRITE) {
+		if (req_op(req) == REQ_OP_ZONE_APPEND &&
+		    (unsigned int)io->res < blk_rq_bytes(req))
+			res = BLK_STS_IOERR;
 		goto exit;
+	}
 
 	/*
 	 * Only a READ on a device without user copy, zero copy, auto buffer
-- 
2.56.1

