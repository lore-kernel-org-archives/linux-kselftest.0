Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796006402;
	b=lXQ+xm5g1/IpEt+jOdrr2LHbA7gsc5WgxpnMV8j5yYGzTD9sQDmEfZ3c5neECm8z//NX
	 vD3rC2VpaaC71J71I4NwDiaNUPkltnp+5Umk8lIdseinSjmNFPOgSV0jVuVX5l3FpVoG6
	 spOYsl/wGSzYUXI2iV0MywzlCvqwph+2w0oam3rQ3o1+mkqy4olf1j50tMtekJzCRw9L0
	 DdDQcHD4qfDwosUnqtvgl+LANCQ+WmwYXqWaTWYs186btmU96rMduSfJbmf0wWXAJSN3u
	 ZfD3m2UwllfFQatpZXBjbHTv671dba8lZiQC7sje27zpry0gzIGGdDZE5i7h385Br3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796006402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eRSkWabK+CsZrT3vKx9U4dPBgxCxfUEzYjPONYJHGr0=;
	b=n9hs1CxezYFIn09+hyAyVrazTOznDXtfOiAebHpaVhNDxo1tcmTl/YnbtZfoJjT7IZH3
	 WkluUzXSg3g+f5SUUC1nDGMsOq7Om0P3vwFeZyegbjH2xTYRgeFscfSmmbiHmR6ntSD+P
	 ZV2jIJtUMw4aAj1XDuv189DFSaqnZrvEE6yi0HOvhfv8y7oIvJhgeuQ9I1TUdlsajWtFa
	 b+/2gBE/7yzu1CUIsLeBTnYcRj4W+Cu/wgKujG9Ug8x80HKgQYqxKDcHJXehtA99eVBPs
	 +deZ6rSPPsu28wlW87e+tclcUChfX5O5q1Ey7/+jEM6Pi9iiUVWRjXjhXGC/Zj5cPGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jO7yHHLw;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5889D606A31C
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 02:40:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5889D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jO7yHHLw
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-86156cf8a7eso7741453a34.1
        for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 18:40:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796006401; x=1796611201; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eRSkWabK+CsZrT3vKx9U4dPBgxCxfUEzYjPONYJHGr0=;
        b=jO7yHHLwDT1nrB1VkZ7XN3s7yHiqExNYaKsvYyEg17Al1vHOD3whl9PbgrCm5SnU39
         JKCNMtA3ej2BpLVY3qeGWunZ5olLAGoPwl7xjxsDMSDzIknP/vsbki+M0a/9r0gFH3w8
         GhIPv/soTYJfiWDMXGE1jGCGXun8wFdRKbFQGu89SQ/QIioWqwRI6Jgy1FdoQ30EhlmG
         391w6tbFiA7wh1uXjch//HOeA52rFiGkFsG2D70svhxtYwkEmRcB7buRHBz0TAkIlkgG
         0M250aJspvBwFcucpc40oVW59SZjBRWvpGG1g3+t251DOZg8Nok+l/y0rvHbP2kOt8kA
         ZmkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796006401; x=1796611201;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eRSkWabK+CsZrT3vKx9U4dPBgxCxfUEzYjPONYJHGr0=;
        b=Kt9d0UzriB02MH+2AUaNNuwWas/m/zgCeQtfBIwzgSTQ5KFOwDGh30kqX1v3jKIWXc
         VBABJYRmbSyAdc9ibrJ698ptFoxwNf4ZJdl3EczSdf+2a74EOZeOEcmfTvaY39YL7F7I
         bnPvphupb/MLEGqaj/+6iUNN8dddkE8E0S16uqoljq+xg+zO8GORuKzhSkqnDBpsRZJP
         hT2cNJKwwL+3JryU7q2qlVi6aE4/VCoAGnfJqKulHWZZxO56ppcDr8/ioiUwnW0t5gU7
         +TZeVmGFebx2TxmCTTdiO6N+2/diKVXC7MaGgYG/T3rrnyWWh5Cfkit1kNmnGXz3VACV
         hmAw==
X-Forwarded-Encrypted: i=1; AL+hErHJUrcTMN3j7G/mJ6hGCo3hkyZWeaIc6mtkxlaG4aH4YAnVqi2f+1cL7WtLm/Vjz2aJ6AswRTnUK/zccbdbFOs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Td0KmpC3ILGxXH1iMyGVxYzGjDGwS1gkqLQ0677a+8+n7EhgX
	2R5P/C2aHOe6sGECCvkwJZwHIxL8WfISY7TNQpRaqRzG9iyWz9BN9X16Lfi8VMbk
X-Gm-Gg: AZFdTZe8W+sStYz3axjOW6sX30rzcaQz3OEbaeWeS/qZo0ih2TSGc2HkqO7etxEhLkp
	WvzYUoJkCmlleXEQEHuEqS10sz1JkauHxHMpYcbWJMyiQ3fTkMpk2VHTPlhCQEFRQNpCEYknNr/
	x4+yxRUdLx1EFh0i5mg7LgawhTldTyAKj8N2qomN63RfaIdARgCNO1xWlFDfli3W2Ff4WOKmaHr
	HBq9ex+flGMwdZKnscn5mtZbISYrU6FB4NrY3+hB00i+d/NEuFDnElFSrjZI9AsE3/9Svd0VZy+
	TV4t5wnkUWc91SqFK6usQPQZ66z0cMnsM6RMOPBf6CsV/XCgOzAHQPE+BMcUmRrTJzESiBGnoHv
	Lcfv9L2rR+ZOwz80bJ7w+IWKHuTniLo+3GEh91nKZpEA5ovG8615Z8r5J7ljxcPBoPFPmQbO/OF
	8pMLAL1wWP8/bq6uawsnzV5QB7hQ0/1DkkqhiQMipVy1cwWWspxPq22epHXJU2KuK6r2xyDy6z3
	h+d2ZfoZAxwNRI/lkUiVZb+Uw3+9U9mD4ZP5jY/DuyoDVQ7x+JBdzMeP5ZS+d26DRZuKGtdNbhp
	GBiB5PEBfcPGaQP82+7AB5zpdmcseNxkDZTet7jtPn6IDodz9vgQhhb5LhvdCGWderL0l+4LCez
	/BYg5SXYnh2yiedugcN3jExlJqQKNLAQ44fm3padfDuqHjVWU/VvbB5JkQw==
X-Received: by 2002:a05:6830:2b20:b0:862:a53e:6f51 with SMTP id 46e09a7af769-86315674c60mr25536414a34.11.1796006401399;
        Sun, 29 Nov 2026 18:40:01 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86322db2d1asm21254554a34.4.2026.11.29.18.39.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 18:40:01 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Ming Lei <tom.leiming@gmail.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH 4/5] ublk: fail a short zone append
Date: Sun, 29 Nov 2026 20:39:29 -0600
Message-ID: <20261130023937.606428-5-tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130023937.606428-1-tom.leiming@gmail.com>
References: <20261130023937.606428-1-tom.leiming@gmail.com>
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
write pointer, and blk_update_request() then fails the bio anyway.

Fail a short zone append with BLK_STS_IOERR.

Fixes: 29802d7ca33b ("ublk: enable zoned storage support")
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 drivers/block/ublk_drv.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 69778b34ffd0..00ed6d9c8e98 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -1597,11 +1597,18 @@ static inline void __ublk_complete_rq(struct request *req, struct ublk_io *io,
 	 * FLUSH, DISCARD, WRITE_ZEROES and zone management requests usually
 	 * don't return a byte count, so end them directly. So is report zones
 	 * (DRV_IN): its reply can be shorter than the buffer, and a requeued
-	 * rest would rerun the report. So is zone append: a requeued rest would
-	 * be appended again at a moved write pointer.
+	 * rest would rerun the report.
+	 *
+	 * A zone append can't be completed in part: a requeued rest would be
+	 * appended again at a moved write pointer. Fail a short one, as
+	 * blk_update_request() does for a partial zone append.
 	 */
-	if (req_op(req) != REQ_OP_READ && req_op(req) != REQ_OP_WRITE)
+	if (req_op(req) != REQ_OP_READ && req_op(req) != REQ_OP_WRITE) {
+		if (req_op(req) == REQ_OP_ZONE_APPEND &&
+		    (unsigned int)io->res < blk_rq_bytes(req))
+			res = BLK_STS_IOERR;
 		goto exit;
+	}
 
 	/*
 	 * Nothing to copy for WRITE, user copy, zero copy, auto buffer
-- 
2.56.1

