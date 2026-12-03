Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796257972;
	b=Q2KNI70t6E43bpzqFZOYz+u9STCnf0AZt2qldg0TO1FbSY1ws/iKl/2dBm98af3n+t7B
	 XKMTx2dXOA0B0RSBu9hoawDXvNnzDgqNa3zU6rCOrLiuhvk+TGcTYyszjfcDkLFoIvVrQ
	 13sqtPOOvNQI80kTPcU2B///+NYQlKL6XXDtN23mOBYFPR7hwPano4VN1oajG7MwZ4k12
	 8hkmdQa4H6ajEVazeTihuOBClevJm+JwBZxNTlqLVVP6JeGqFx5Q/yQcQ2kIZhP4T2AcF
	 A352nCd30FcEheHJN74JLi3V8j1VTPVQnVeZG9jFheaGhEqtacRRD4tkNH+a82nNkPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796257972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ykeiNOqGL9xrLdsCwsc1NWHvDjvi5MATPT2xc96eWJ0=;
	b=XF12C4FGT5sJ6IHzMa9xOgzV+S5K5V423+82+9wlsKlB/l/rlO7MdiMJE75XjtDcgbQ4
	 Li/ar5TP5oQoV6NupfUp0kVUhpSqYOu90Pn6h7WG2YssdleQbumtwc4CuGQ+f2yEp2iWE
	 y70lyK9udth28QCCNvmf57IxVin1/wxKDbCbj5sLBmniJqViGhY6xhIxAzMN+XMX7O9D+
	 OXYdRDvmJ3OKCRJK7ptqr7td/AP9vEXvRaw/fueXrJOJCBWY1L2PF7e10/sH49cuWZa+B
	 bBYo1F3cy3gijI/GobdVMCUVRNYm7c6obbFxYr5G/CL6GoJty0kNuAf4BaIhpY2z3TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xtv73wyQ;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B17AC606A32C
	for <linux-kselftest@vger.kernel.org>; Thu,  3 Dec 2026 00:32:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B17AC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xtv73wyQ
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-71aea92f666so8773763eaf.2
        for <linux-kselftest@vger.kernel.org>; Wed, 02 Dec 2026 16:32:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796257971; x=1796862771; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ykeiNOqGL9xrLdsCwsc1NWHvDjvi5MATPT2xc96eWJ0=;
        b=xtv73wyQfR/YV7TvDYYLaPQgIXawMTZ8Fz9w/EkbeSL2jkUtG+DcGp8UEbGI8ozZLC
         vdIKWvOVUzUC/wdvUJiRQg6b4DxW13uUCHPhh7oiZRWpIbwxVXXZHbKjS1Y8WJUAleCM
         ZUDDAnUeLvn48WKlDdDhLtHVXnonqYzAvYjAfgfXl7rLMLXOFc0BfL+IZbc3X/duU62/
         Get7NUlCsxTD9hcIxzyom0sHStfmc+6ogBzoItfBgXnEy+IiSnwex44IMi5AtF6p1lPa
         pELf5mqc5s6qDw4E/xGpLKIw5MDF/gG4X337yjkkB0N4y07xe+GDkhS7XLEiDwvyYofA
         9m3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796257971; x=1796862771;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ykeiNOqGL9xrLdsCwsc1NWHvDjvi5MATPT2xc96eWJ0=;
        b=C3WGfqu4wElvsOTnJee+E/Vk9NLqcQXVAJq/Nh0pT709tn0oDSHauOdohFce5S4U3g
         0R2VwLcbFBY2Gk++QYTvGoGkVln/KWqwlWmKtrItU6vqBBdLWWTAgLMpLgg+eUg3y/Y+
         u1rc2SCjQe5s2QCFWuSmLm/wZl7xY0wD35v61cUUiYQKxuqyPWJKm5xzVd0pW/khcCyS
         81n3O9jsozrDXmpTyAo9k4yr67MDPIdkt3pMii8XMwBRe0iYJ3AjzCeSxIiEPKgahEQr
         ResSdZiSrJFb6fliZW0U3teszs64mp4E5yXWwFDm9xW6PY/Vi/sQ4VJRN71wqa3Lu0B2
         zccg==
X-Forwarded-Encrypted: i=1; AL+hErHRU0dijNDTD6nBXuHnsuAYh5XHcve8B69FV8Q/UxfeQFhAufULLWHvR17CzWanfomJqZKcv31lO4d35ewML1o=@vger.kernel.org
X-Gm-Message-State: APuU4Z/d1AcNbAIMHNCjeFu14rs0byE2mFLY6eJGY5ruaUww/uudXHby
	TI2ltmY3U5uwjAuF0kfmskyzSM8WZKVKLWfYFHwOTyTcuGBZYiRlwDjC
X-Gm-Gg: AZFdTZf1fNTC7bjdtccdyvDi5erTW6ElUBGkq3UbIe85HY7p+Em/m3qPKbhisDMi4tS
	k1BocsOaGhfahjxvXog/psb5KKVxvDANhDFyagDeGyL2IQrp5rR3+5010BoNyTkPGMH6Tgi1+NQ
	+Ld74ra6UcMxFbb4y8JMULCjwr2/27QINvRtcb7AY1ml2r/J9goHo39Qg7K+7V0HNuvNK/El0L4
	YjzhCSbqkdvjI0h+2VPNVMP793YXHu7mMKlgFIIV77jj//HJqmTK/BtlRzdjlHGEMDqatlv00yt
	y+BsFR5oYcWtD9ecftUm0CGojRchXQzeQcTtezGqRmuNrNSYs3C2Go4X7OvfRo9PoTUqfwSGCKF
	txiY6P0C6xUUvRVsmrtecGPFyrvR2XIjEzPkDwHkq2bPm5OC/2VZwk42f20WXCkpbKjDhyKDfnC
	3/kNl9pw10U9qvkOIGoP7+DIWSLs1J32EtUa3PabVxu1wNVp2DllZ6itFfotJDix4ETwqdko8ZL
	xWG+QLn1dCH2KI/yt6lwxbyArS0Iv1dyGs3W/hVqgh/XYWJp7VId9Bl/PzO6mHX047jumTklNSU
	aQhvC29/8C1rgkVSbde9pShpndVeBhqCvumxAKOh4K37r0CDEeCnTu65wAc/eHx4EfIEVD0aKJ/
	/oySO5EzyYmyf9fFCEd7W5s5nMcHiGStBFzSHfidE/AtLjrWtVOL66c1QhA==
X-Received: by 2002:a05:6820:2209:b0:71b:bfbf:c524 with SMTP id 006d021491bc7-71bbfbfd7dcmr11251563eaf.59.1796257970746;
        Wed, 02 Dec 2026 16:32:50 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863169105b7sm32213309a34.22.2026.12.02.16.32.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 16:32:50 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Ming Lei <tom.leiming@gmail.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 2/5] ublk: fail READ/WRITE if the result from the server is invalid
Date: Wed,  2 Dec 2026 18:32:31 -0600
Message-ID: <20261203003236.1514775-3-tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203003236.1514775-1-tom.leiming@gmail.com>
References: <20261203003236.1514775-1-tom.leiming@gmail.com>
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

__ublk_complete_rq() passes io->res from the server straight to
blk_update_request(). If it isn't a multiple of the logical block size,
the data moves by io->res bytes but the start sector by io->res >> 9,
so the requeued rest is read or written at the wrong place.

Fail a READ or WRITE with -EIO if io->res isn't a multiple of the
logical block size or is larger than the request, as is already done
for a READ that returns 0. Fail a WRITE that returns 0 too, so that it
can't be requeued forever once a short WRITE is completed by io->res
again.

The byte count of a READ's data that is copied only in part from the
server's buffer has the same problem. Fail the READ if that count isn't
a multiple of the logical block size.

Fixes: 71f28f3136af ("ublk_drv: add io_uring based userspace block driver")
Cc: stable@vger.kernel.org
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
Reviewed-by: Caleb Sander Mateos <csander@purestorage.com>
---
 drivers/block/ublk_drv.c | 33 ++++++++++++++++++++++++++++-----
 1 file changed, 28 insertions(+), 5 deletions(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 0699f22714fd..10dd20e7a3de 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -1488,6 +1488,23 @@ static inline bool ublk_need_unmap_req(const struct request *req)
 	       (req_op(req) == REQ_OP_READ || req_op(req) == REQ_OP_DRV_IN);
 }
 
+static inline bool ublk_req_is_rw(const struct request *req)
+{
+	return req_op(req) == REQ_OP_READ || req_op(req) == REQ_OP_WRITE;
+}
+
+/*
+ * A short READ or WRITE is completed by @bytes and its rest is requeued.
+ * @bytes has to be whole logical blocks, so that the rest starts at the
+ * right sector, and not zero, or the request is requeued forever.
+ */
+static inline bool ublk_short_rw_valid(const struct request *req,
+				       unsigned int bytes)
+{
+	return bytes && bytes < blk_rq_bytes(req) &&
+		IS_ALIGNED(bytes, queue_logical_block_size(req->q));
+}
+
 static unsigned int ublk_map_io(const struct request *req,
 				const struct ublk_io *io)
 {
@@ -1577,15 +1594,21 @@ static inline void __ublk_complete_rq(struct request *req, struct ublk_io *io,
 	blk_status_t res = BLK_STS_OK;
 	bool requeue;
 
-	/* failed read IO if nothing is read */
-	if (!io->res && req_op(req) == REQ_OP_READ)
-		io->res = -EIO;
-
 	if (io->res < 0) {
 		res = errno_to_blk_status(io->res);
 		goto exit;
 	}
 
+	/*
+	 * The result of READ and WRITE is the number of bytes done. Fail an
+	 * invalid one: more than the request, not aligned, or nothing done.
+	 */
+	if (unlikely(io->res != blk_rq_bytes(req)) && ublk_req_is_rw(req) &&
+	    !ublk_short_rw_valid(req, io->res)) {
+		res = BLK_STS_IOERR;
+		goto exit;
+	}
+
 	/* shmem zero copy: no data to unmap, pages already shared */
 	if (!need_map || !ublk_need_unmap_req(req) ||
 	    ublk_iod_is_shmem_zc(req->mq_hctx->driver_data, req->tag))
@@ -1600,7 +1623,7 @@ static inline void __ublk_complete_rq(struct request *req, struct ublk_io *io,
 	 * Re-read simply for this unlikely case.
 	 */
 	if (unlikely(unmapped_bytes < io->res)) {
-		if (unlikely(!unmapped_bytes)) {
+		if (!ublk_short_rw_valid(req, unmapped_bytes)) {
 			res = BLK_STS_IOERR;
 			goto exit;
 		}
-- 
2.56.1

