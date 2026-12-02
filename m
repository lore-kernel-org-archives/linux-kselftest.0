Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196444;
	b=HHV23rEgceQ/2+rrFAZkNWHUSKkYd5j7lV9JV6XZB49BpBsg05AB+q88JS4HVpXnl3Xd
	 HRvguuyZQrj4oW8NxPHorfUtIaC2BDzPnAGY5UACxBGrJ2rEbGrD+pina/AzAnVwxh2JB
	 9m8sB3lbkMWt6szhoIIzK7/ewRoLQOImNQq5Auw1wN+ctUId50h9zQXBm/iQH/+y48F7+
	 LYuEy3iTk1aWw63NQcGwfNQ44FAO2Vm+21TjefzRHPu3knD7RLjAN+sBv0PlKwd+pUz7X
	 m+Xqhn+oupj+GrpUUwOAJTcG+ACukQKIH/rX7nc62Jsx/a0w9mxb8mh0vNUYUGK1ebg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196444;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CQF5Kpn94/HgSFpJaD9pUq1b9JjZcF3vjLpfeB9ZE7M=;
	b=XnMX9VzO9Jg+E1vy9gZ6wdw5Vc/WXlkp4kR/OXkeUBJi479igfiT3rbqp1ma8E/B7mGt
	 qqcByrvGH+xABKOD5j4g6bFaEPfFKaaGwLHDsm/+m0UVoLmyWVmVo0cTtYw1HcVso5B+4
	 hrocLh0Wy2/L/OUqRMZmrE7K5SzMeTUwSSbVWb7Gv5329r74TEu8O2ARn1fuQvO/IbaUQ
	 tBkAPD/ZOT1qOls+88Yu3qWFXpuaikxsmSoCFjP8hyxZ6cmgPEg15Ckt37fW1d7sDA2n/
	 80TON9+t1WUU/bOlDVIagSzYaeB61zWEbSHQpYr2J1IrXViSrLnlY0O6PJfY3R7BrHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D2KsJ73X;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85B22606A323
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 07:27:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85B22606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D2KsJ73X
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-71ae5389c00so8070292eaf.2
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 23:27:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796196443; x=1796801243; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CQF5Kpn94/HgSFpJaD9pUq1b9JjZcF3vjLpfeB9ZE7M=;
        b=D2KsJ73XeXQGEtmuwlhwE05ROmquBvsNCkqOlRABJc+CYz12ekLnEgv8JtP4KlJ7Jh
         WUoZTC7cIk7yNLnC//pREmcwUjycJ2QAo6cEzWiDCxrMR4i6a6e20XzIjpe+J4gCwPyf
         +8vmUlc4XnNStNon2Mip2VLTUibYDHgZs9vuNLEia05tROj2coGBCQJRlhT8lk3RQKn7
         FKiF4+Hlmk+xFgGoNxdXkS4W5AjQtahjE/479ArCNyiGCIM3nZoN1Xi7zBLRtYvEVapL
         RXQxdZQl+S8C7nJCgk4eaGV4mpd7dMz31rkXN5OqfXfoqpd3TizfJWT3KhYDKeM+ISzC
         u0dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196443; x=1796801243;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CQF5Kpn94/HgSFpJaD9pUq1b9JjZcF3vjLpfeB9ZE7M=;
        b=d8pOhW7V4Lv2p/9KoNMNd1y9dbfVL68TJzllYfV4pFF51W0ZNCStwplvM644SFv6it
         P4/IAY+KUXjftzTbNxYsNrP8EKY4Vmr6rHm4BgouvxCK7T6Ktuo35iuEZmKwlvogF2zn
         AoNFz2jlq2U9uh51TC9Lca5XKw5HMX80iRynb4yNA43AJ/FhN8pWtlndZju+VdY9WSLK
         5Mju4lb9N5pTXwT8p9teXsqzPuQCwhqLoWyVnLfWr+dBCgKZm5uzGxsjEf+xAgSbg4kw
         kOX3YEB09q0PfFXtHQ/GRVcQAwY5sv4zL7Af5FGcvp1bQZDguOie9OmFEoB/RW0gHVQD
         07zg==
X-Forwarded-Encrypted: i=1; AL+hErHXVyZ3SqE5HdiccetaT5rADy8kFflG08SApUsJLg2WPmH/aKTSmVo3dRByZxmw0RZRu7fdNuxZ7ElyWLJzQIg=@vger.kernel.org
X-Gm-Message-State: APuU4Z85T70MECOO4S6IFh2cGgF6k4CRBkB0nOEULE1mAavwstVV7Nq7
	d2T/FigMa4yn2jChcCVbMJMP/NntoaGezOSgbwt/euRTnLjG4l3W5rKG
X-Gm-Gg: AZFdTZcxJrF7oUxJBIr3+KGmM4Q54EX6mKFTM6HMYg7iwnYoUXOC6DCHWWc+jj+XBCH
	UmsGrzdET7WGx4CKKZ+S5lUJnIEuGcWf4JwtZYzOXRKuUhmUSWeD9oros4HwUhkXtByZhGF3XmS
	H0IozcditKVEtgCnkjwsXDYG/cdQX+zP7OW/V/gb+MTwg6bBVhLKEqznuT06WeV3GlFb+rNoEqG
	XwkECNtm7OTaQ0eHtKwmKYBDBvaUSM7pwL358vIWLhlbSohN8uZS3iLpVk1Oifz6SmzU+PFxDgr
	cDDn49HjANATIUIeT0QntsfxYJL+ruYEVfIRTrhT0p8CRtaa0XpfRl8+cqTNXI1n0mVNNwGXZ8E
	pKdOsT8ebblQRn8NddUf2HldHCsz4ove8ro3qw0+cP7JkKRx4VwY/88xlGcThRdJzgQ6vESARyy
	4RHaUPL2K+VBbiQ5m2ptEGxKIC3U82KH2Rvx7qWTzliHVWLsRoMImDArT9sFenWjzPP/M67LkPl
	nJUE17njJ6BXa7NCCB6pWAHW9JV00grHK3Um6ZBfFVIlKJtrZdaCiUbCH5fQTaYxCwWCg+AaI6A
	vt8X48ChYXic2QAeO/Xe+WBxa5EYAn9rMxc8UO4rO5wuYIOfPs7eapJ3bGIyZ/XwicutKz6ZkB2
	JVW/SrYNAIdUAwxPnGK2GpLyboAFpNozRVj8unhy1xoenv87/e5eF42Rabw==
X-Received: by 2002:a05:6820:2583:b0:71a:fdba:b61 with SMTP id 006d021491bc7-71b3942fbc5mr25138245eaf.23.1796196443419;
        Tue, 01 Dec 2026 23:27:23 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168bdaf7sm29355597a34.5.2026.12.01.23.27.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:27:23 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Ming Lei <tom.leiming@gmail.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	stable@vger.kernel.org,
	Utkarsh Singh <utsingh@redhat.com>
Subject: [PATCH v3 3/5] ublk: don't complete a short request in full
Date: Wed,  2 Dec 2026 01:27:01 -0600
Message-ID: <20261202072705.1288588-4-tom.leiming@gmail.com>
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

Since commit a8a79eba22dc ("ublk: lift checks out of
ublk_{,un}map_io()"), __ublk_complete_rq() ends the request in full and
ignores io->res when there is nothing to copy back: every WRITE, and
every request on a user copy, zero copy or auto buffer registration
device. A short write or read from the server is reported as complete.
Shmem zero copy requests have had the same problem since commit
4d4a512a1f87 ("ublk: add PFN-based buffer matching in I/O path").

Skip only the copy step, and complete READ and WRITE by io->res through
blk_update_request() again, requeueing the rest. Other requests are
still ended directly, including report zones, whose reply can be short.

Fixes: a8a79eba22dc ("ublk: lift checks out of ublk_{,un}map_io()")
Fixes: 4d4a512a1f87 ("ublk: add PFN-based buffer matching in I/O path")
Cc: stable@vger.kernel.org
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
Reviewed-by: Caleb Sander Mateos <csander@purestorage.com>
Tested-by: Utkarsh Singh <utsingh@redhat.com>
---
 drivers/block/ublk_drv.c | 52 ++++++++++++++++++++++++++--------------
 1 file changed, 34 insertions(+), 18 deletions(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 1a0cbaf5690a..61da50dcc298 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -1569,7 +1569,6 @@ static void ublk_end_request(struct request *req, blk_status_t error)
 	local_bh_enable();
 }
 
-/* todo: handle partial completion */
 static inline void __ublk_complete_rq(struct request *req, struct ublk_io *io,
 				      bool need_map, struct io_comp_batch *iob)
 {
@@ -1594,28 +1593,45 @@ static inline void __ublk_complete_rq(struct request *req, struct ublk_io *io,
 		goto exit;
 	}
 
-	/* shmem zero copy: no data to unmap, pages already shared */
-	if (!need_map || !ublk_need_unmap_req(req) ||
-	    ublk_iod_is_shmem_zc(req->mq_hctx->driver_data, req->tag))
+	/*
+	 * Only READ and WRITE are completed by the byte count in io->res. End
+	 * any other request directly:
+	 *
+	 * - FLUSH, DISCARD, WRITE_ZEROES and zone management usually don't
+	 *   return a byte count
+	 * - the reply of report zones (DRV_IN) can be shorter than the buffer,
+	 *   and a requeued rest would rerun the report
+	 * - a requeued rest of zone append would be appended again at a moved
+	 *   write pointer
+	 */
+	if (req_op(req) != REQ_OP_READ && req_op(req) != REQ_OP_WRITE)
 		goto exit;
 
-	/* for READ request, writing data in iod->addr to rq buffers */
-	unmapped_bytes = ublk_unmap_io(req, io);
-
 	/*
-	 * Extremely impossible since we got data filled in just before
-	 *
-	 * Re-read simply for this unlikely case.
+	 * Only a READ on a device without user copy, zero copy, auto buffer
+	 * registration or shmem zero copy has data to copy back. Either way
+	 * io->res tells how many bytes are done.
 	 */
-	if (unlikely(unmapped_bytes < io->res)) {
-		if (unlikely(!unmapped_bytes ||
-			     !IS_ALIGNED(unmapped_bytes,
-					 queue_logical_block_size(req->q)))) {
-			res = BLK_STS_IOERR;
-			goto exit;
-		}
+	if (need_map && ublk_need_unmap_req(req) &&
+	    !ublk_iod_is_shmem_zc(req->mq_hctx->driver_data, req->tag)) {
+		/* for READ request, writing data in iod->addr to rq buffers */
+		unmapped_bytes = ublk_unmap_io(req, io);
 
-		io->res = unmapped_bytes;
+		/*
+		 * Extremely impossible since we got data filled in just before
+		 *
+		 * Re-read simply for this unlikely case.
+		 */
+		if (unlikely(unmapped_bytes < io->res)) {
+			if (unlikely(!unmapped_bytes ||
+				     !IS_ALIGNED(unmapped_bytes,
+						 queue_logical_block_size(req->q)))) {
+				res = BLK_STS_IOERR;
+				goto exit;
+			}
+
+			io->res = unmapped_bytes;
+		}
 	}
 
 	/*
-- 
2.56.1

