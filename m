Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196441;
	b=tvaCDbWF05qdIya0+ZeHt4DYOUg7au51rpjrzjiBiGag9CdBZIQH5FOfzqCRv+ncRD7q
	 KLzIS9PjcL6mi7xIMfOVCnxR0g+4TEhFPdM1D/LYWtXNsVHTfMDNmsMVhkJuwTvrLnlRu
	 B3PQIw1wNfa2FHkc9EuiJpiQrVMhT0SFJs8D92qICJ58JbZMNyTVus4t0YtJGLEi/vaGL
	 vh37vx3TQVmEZ76bOCju53LJ91zTGzLUKA4gpYOpJ8JYLnqeMJJqqXqn6YSvy+L291SNi
	 +rk2koNayR8+cgUG/gjCABMeuyqUUqzpPwWttlyWJ9x1LLzTFrce8fcwrmSeAqiTSng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JFJwC33DnUftZCD5uYkhHWvxday9kwH0VrJR9/khEM8=;
	b=Dt8G+qrgUDmxK4FKd8tg6ZVnPWKXUjkJAq4wJs9Pcredls9Vu7px15jJdXVDJ8x1j4Av
	 lHcJraGz0Z0ATNK0utv82E+3UgRYvV15UqTT34UkZeRzEnAUa3+2JPnMk7eEezMFIoBN/
	 z2Pq9xDKkn77pGUCECBKRGDIjDaYBTbNnRRr6hAW9vu4/FVe1M7UXFmngDzVokzaQucQF
	 3d/VSTyCMNELtNgiTzPlZZ8IvU2oY7T8nzCz1QIWM6AlHSoEZgDcdXa/fNRwlhLHLwv1S
	 rnSzRYwI4XHyz7PaKtiBifZPqQ0X5LfLbWq4pcYer3hdrR61I9sTem/OgxFBnYomfsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zOszOoJF;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3D26606A325
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 07:27:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3D26606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zOszOoJF
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-8479f46ecd8so5108374a34.0
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 23:27:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796196439; x=1796801239; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JFJwC33DnUftZCD5uYkhHWvxday9kwH0VrJR9/khEM8=;
        b=zOszOoJFamRfuIPabDN1snkyeuP5TlgrRKbNyJ9BUfVJ3yfCeDynnRbC1kLiuVD/No
         p8GXNh322KKSt9+fAL9Ie4LVQzYZpliZMAMcMj8w9qY8qvQLj8RELszEOPEAVMx7jeaY
         K28NWL7Pl1vki9FRiB72Kt6gUBhmySP8M4cTULfw905Qjtbcni134B5UymfstQrTXe5k
         Wrg+kLkLkMOxxvj4TZEFmtd8A5Ls/RHZUYkTJWftSyJ2+pFmBQ0fZ+p+HhpHcQ3VDF9S
         tpcA46Scs0h8oBFL2NUZzt9xWd3ieXfI26rgiBs4zgjPNRytLGthWguA0rVZy3G0shVM
         zKkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196439; x=1796801239;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JFJwC33DnUftZCD5uYkhHWvxday9kwH0VrJR9/khEM8=;
        b=HdC51+ZOSwhJkXxDRdZkCifDwHAZyojoyQIHEpwHlNkdX74CrEM8eFRXq+g9zDXOUl
         JgGtg7+vlMoQEyzspYCmRWgsx2rV9+G3OGTdoA9XOwt/IFniuMVT4elGEvp//x9ZDvqG
         BL1YANpU68lHvSgynWXmqiq6u/F2925ayohfTouz4xDu/wrE6J/akUXYuVYTCOu+9TBD
         AiQsXgRC9uzE4iFT6bV6QW4KUvvB7LMU5sc5HBJ8Vs4r0AL+bz7Sc+a1fl/lVSE4hFDz
         VHCH0iIUYUqYVJPdaPqkTZ9IXOQgSagjfcylFg/4wz5i4fXJfD7JZKjWUtIQArzdb+7o
         p5eg==
X-Forwarded-Encrypted: i=1; AL+hErGXI8FZFhWfvCXzDAWBBr09J9N07QN+LTl8v795OK5s/pKtZkFeMSIVHmidbH9P9Zm0M9PYns4Yop+mda+gXCU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+zRaK+cMsMYJtshcDbhT2K8po5YfZltg+XgMWvKp0o8eolEe/s
	PT+vqNO/5Wl2Z3Du317fAfP8mad0bDO7BbKCWxsQQYFDSR5qxcg51BmU
X-Gm-Gg: AZFdTZd+n0sv4SQ8hLWRUX1dsH7QTQSsFWaqal0VcyxyR7fhhUPSvQV+glwEDdCBFdy
	6UsBzYN70b8+6V9G6p76UwJhCuPpkwZezd+hQcV0LkqZs2I9APuRIE6FtGbAxPLQEJraljqXIqf
	3P2sFESzGyAjZMAGKh0KcOCMcxUHMOcH8iad1sXozrCAIH7AU/rQecp5K6Wx93KrQS0eor6qxi2
	xndmjYj8Mhv0Tflh6v83jwuObY4Tg2R5acvwUh5zh2mbgkFwPNbcdPzfinQFHI//GCe/K3za961
	7qO4jLj5ECNqbDuzLprxkgYyON+iI4zHB4zgyeFV0AMferfSWqwv2effI0v93+GE+OGEhxiZSvw
	nSC/9zciomDeBPYqXicI9RCoJ+iDas5M0lLdZrTR35RzGgprFuoDOCoMmxIkh758PqJgLFGtlSV
	xEkGINZsXon3O+n29EM1tHlA1hUlbb/F1q+EvLSurwjeo5wnWXkbuaVipriZ2HGRFq4dzPEb/B/
	OtULUfbS3JvK8KgO79EWFVUK1kUMSmjvcknuALtaZ/lvcA/9Epn4dlOlxY4YCeyCpkXEirH3jw3
	Emd+RHa/EgFo5wVMP08wXGfI8UGGKxOuq/o9jhChEuK0nQftkeBCeDQv2517ZgYvGL8TAAJ/Exu
	oZbOCq7BxQ/aWE/rizBfiTtkbDWCzKysGFZyz4aXi+bCsHtWoll4igvjVDQ==
X-Received: by 2002:a05:6830:25d1:b0:829:8a9b:de79 with SMTP id 46e09a7af769-863151bb287mr39819556a34.4.1796196439508;
        Tue, 01 Dec 2026 23:27:19 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168bdaf7sm29355597a34.5.2026.12.01.23.27.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:27:19 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Ming Lei <tom.leiming@gmail.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	stable@vger.kernel.org,
	Utkarsh Singh <utsingh@redhat.com>
Subject: [PATCH v3 2/5] ublk: fail READ/WRITE if the result from the server is invalid
Date: Wed,  2 Dec 2026 01:27:00 -0600
Message-ID: <20261202072705.1288588-3-tom.leiming@gmail.com>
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
Tested-by: Utkarsh Singh <utsingh@redhat.com>
---
 drivers/block/ublk_drv.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 0699f22714fd..1a0cbaf5690a 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -1577,8 +1577,16 @@ static inline void __ublk_complete_rq(struct request *req, struct ublk_io *io,
 	blk_status_t res = BLK_STS_OK;
 	bool requeue;
 
-	/* failed read IO if nothing is read */
-	if (!io->res && req_op(req) == REQ_OP_READ)
+	/*
+	 * The result of READ and WRITE is the number of bytes done. A short
+	 * one has to be whole logical blocks, so that a requeued rest starts
+	 * at the right sector. Fail anything else: more than the request, not
+	 * aligned, or nothing done.
+	 */
+	if (unlikely(io->res != blk_rq_bytes(req)) && io->res >= 0 &&
+	    (req_op(req) == REQ_OP_READ || req_op(req) == REQ_OP_WRITE) &&
+	    (!io->res || (unsigned int)io->res > blk_rq_bytes(req) ||
+	     !IS_ALIGNED(io->res, queue_logical_block_size(req->q))))
 		io->res = -EIO;
 
 	if (io->res < 0) {
@@ -1600,7 +1608,9 @@ static inline void __ublk_complete_rq(struct request *req, struct ublk_io *io,
 	 * Re-read simply for this unlikely case.
 	 */
 	if (unlikely(unmapped_bytes < io->res)) {
-		if (unlikely(!unmapped_bytes)) {
+		if (unlikely(!unmapped_bytes ||
+			     !IS_ALIGNED(unmapped_bytes,
+					 queue_logical_block_size(req->q)))) {
 			res = BLK_STS_IOERR;
 			goto exit;
 		}
-- 
2.56.1

