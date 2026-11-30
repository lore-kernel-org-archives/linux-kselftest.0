Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796006392;
	b=RwjUPT/kaaMBeB6VIgGxFMYUyYy7lcXuahKbU1lzsGduJ4JMM1t7ne1e409zUvPbWOXr
	 ynjLou+vPPlpI5FyczQaCk9vUGrcp0T3okc+2Rgtf5uFnmaIJ5yQt/yMvtZpkNILSujGU
	 RzZ9lfZrI889df4pDjDWmSVoFoItoWp/niTOMUfcPR0hvJQrCx7cNflvJYrz2KDx3SWHg
	 vbTBPThqoeQc+5hfhmkomWWsyRXsSK9tABY5bEtENi9uHbCW6KDuoo+s5swWum+fXPI5f
	 L5BbR5iifWKuV/z6bul5G8WRSVfIYrfknh7+MokuhOMPUEJ10u7Ij1Xasi39WgB/xNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796006392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FNPcls7hx3APRre2iO7yGHX5VKNaVG/i/796bnfhJYU=;
	b=shCUrKBPuSuTVaktH2cpFLF6EY1ZNgl3jofutM/lJnD4kHwSQLi1lXuar63PLOAHHBYS
	 WBO2ZpAA6bC2aa4E5L4VwVz9g97EvuPJMZUVrJoxqJFwpJ6d3QdN8GNs7BwF7DvNku1Wf
	 EUa4m+rLpL4AJ8jdOIafXt2y3jIEbpeUyAcBLUvKsNnYnKNVAbbL4VCfwlN05pV09rhmJ
	 R4NXaNcMFKk9AQtYFs/dLNuwaYn0xECGXmKuuOu2Q6d499GJAfHloiEHjmxHXqv+CpKby
	 i0C7/c7SmiymqlBp3e8bu2RC+e4WJ25AaAS2vHFYX8gayJd9bwnV+RQzGww8PKtvY+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KCMY6YVH;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56F8E606A31C
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 02:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56F8E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KCMY6YVH
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-71b7b706946so2069538eaf.3
        for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 18:39:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796006391; x=1796611191; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FNPcls7hx3APRre2iO7yGHX5VKNaVG/i/796bnfhJYU=;
        b=KCMY6YVHhPhsy1WmWKIjummERpmp7/cDAajLLZ/btQXCPgO7XC1m5a+VD0eF5QGB91
         cF07EL36fyC3b2h31BjwHYuDJyc/FxY+ynumSYOHU1n27UCrCEbfC/mCM6Z2QfG/eUZW
         mcgOyNoEB+qBh9hst+PpvAw9ajAsZzpRNbZSgqgHlQguomK0vz5F/A1OAVro09Ipi1i3
         Yj9vdLb29GphX9a7pU/EcQ52C3ZRYVT5aBEyxSsW4MXiQ+uReP9ZLQlkjd1KU/oopc7h
         Tcsfk00cXgZu6Rh5kMXW+NYSd26avSrvAAPpAR9WlrO+7kn+IWUJhe40Bn+lXRmFt6xg
         sJGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796006391; x=1796611191;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FNPcls7hx3APRre2iO7yGHX5VKNaVG/i/796bnfhJYU=;
        b=lmLuWLfwMyprIDqasljShDaVhgsHdSapxa47SLLNCRmChcLoJCDGHgJHPXNcFU+Mqq
         teEKrQ+s1gJJCXQglJUznKURa9d3VJ+5OokiQ2LDElR6DtS7IYmJ6ltnUghrelaKU/cm
         bFSkNac/ACl6efgXI++eyyjwGdc96N3powtiyji2GZHGdktbyTg5W4hVZ9ZJSLATFLDs
         hz9KnSBbT/IVTXtpMbzAtTJr3IFkE51/LpMxzGRDwonbJXriqg/v0kVQoXc7DmY2J+mF
         fuXe8oRv/tUDXiCJrDj7jBaDL5UFJmtOaavb2fuktJzOVH4pa36s0gzyUEfw1FB/1wiN
         fyag==
X-Forwarded-Encrypted: i=1; AL+hErHiKJ901WI/del2aNv3YWGG21N+ED69/7W3qeqIEFPCyPVhzTgfpcPws6qaHUBUEsz2fCS6KsUoSVhN1VlI/lA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+QBaNxwBimu2GbbFlcTnsMrBzpmmFcflmxn5WP7VSre2ZFkC44
	JcXDEuM8kFmQXOUYYVwcAmY1HfKniNXxiU3YkoY+N7zDph7q1JfXqxLd
X-Gm-Gg: AZFdTZc0ARfY4Hua+evsPpTlsMuBikPx8f9TXRwDI0LQP+HZat131Ri59UcdJuBqQle
	irWGP86WjuE15JKLaJIs90K9o470/12O/HKyG6V5i/NNyrGt11u0ckzTAI8IhT4o4ICHKTE7NYL
	7yIBGHYh8gf1MV0ooCzSdkdwZ59LVN9DzNjogf8kkMCt+cGOYJdGFmyy0pMiOOC5aL5cUET9LFM
	kfOALwao4NqfYFdKkPCjUro8OSN+XlhkBvjA7G1YKO6B0Gzx7MuIQNO3opgNrh8THKdNEOJh8pM
	P4N5gCaee8E7tY08sWJO25oT4QUA2px8gkEH8i7TwGN5SZIRc18ze8oZc/xDWaBhNyWI8XSyPA9
	CQqSt1kql7QYjYF3LpX4HVh4ToyQz3ZjQTrJD89iOgxn3Gomy3Na+ibkGjXT6EhLmgaGbKSIs1p
	6oh+/tfskBEY06Gd+bqbDpIcrhkNTOIIL3dRKcuyPiVT6hMexxPujKUP8Ifx0gm1IxS1IirvXMH
	hViPvxgvs9XyBirbaagn3saeHt2vkienVmMaWZYVsuNDmoAMaFA/awAupgL0Bu/qQGYHPY6yTHj
	VxgIRWDPoBNZxzYaxd6GnPhz6ZGLquFO3eNTY++BWGWncusCVKhEmjOdS/0TrsaaQCYX/tiOpQk
	FlhgzyR9Pp2st37FUJPxBX7SKA+MO3uL76FdNdGLX4+e0BAbhHjCgGGHjOA==
X-Received: by 2002:a05:6820:c5cb:20b0:716:d3ac:695b with SMTP id 006d021491bc7-71b3920f5a6mr17738739eaf.13.1796006391046;
        Sun, 29 Nov 2026 18:39:51 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86322db2d1asm21254554a34.4.2026.11.29.18.39.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 18:39:50 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Ming Lei <tom.leiming@gmail.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/5] ublk: fail READ/WRITE if the result from the server is invalid
Date: Sun, 29 Nov 2026 20:39:26 -0600
Message-ID: <20261130023937.606428-2-tom.leiming@gmail.com>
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
---
 drivers/block/ublk_drv.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 0699f22714fd..db1b049b7ac0 100644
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
+	if ((req_op(req) == REQ_OP_READ || req_op(req) == REQ_OP_WRITE) &&
+	    io->res >= 0 && unlikely(io->res != blk_rq_bytes(req)) &&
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

