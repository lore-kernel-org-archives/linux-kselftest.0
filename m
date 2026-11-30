Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796006400;
	b=eveo1qNt3MIGmbx3x5b1IqDxOaQnSoqjjEeCZBRTsITr9Z8l2TlupklFZoyOANGpqezR
	 XsMcD5/taUycMP7evviJUlZmnlyPnciLjbkr3MOJkVE1WfQpSuADSdA/d5Sa9JktYYQZM
	 WH3tJ7LVhHUTHYHQU6lBdOaHfMg1Tcyj+PM/dXEbWIxhBPt/8SucofUFENQnGviUQbybw
	 vkRz7+VB38jC2UH4ldgOvoAEyoz8FXIhGwdGak/TJsUpAaPylquuZMubzqltbflIyF5X8
	 h+BVVCQYrVc5h1YDzfZSSgHM98OjchnhM3YAbTPX6EvRO7DaV8XkMTzGZ2DKy2XpEOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796006400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jAFYQc8pRp2sxyuO59HLb7ve2aR9KNXmkPqInV1zdXk=;
	b=EmDp5risfTttieS/QkczFkMzAXeyqCFp2SYwONS2/QIHZy1TVFtw8Yn/v0eO4UZSuhu5
	 B3OAHFitWJf/Yn5BbgdKEPC/ncShvclthcmKVnOuQ+loHwSrXQtMQxEgHp1WvOayNMGKB
	 UujfdAUs5I9BSY8u2PfFh0fI3232zClpDjWkE1va46QYV76UU+wVRxbNh5iicOatDHsqA
	 veID94OFK6YFBllXmzFa4HqolY+fJpf2ULdkaoYweFUf+1WB2K/ZsBz/gudNlColEniOp
	 IkoHCY50kAJ2NN3/D+p26HGGXWwABRIIiPzhyEDTMLaTTQEDHdMp3pAsZwpdujwf7IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TRE951S6;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 169EA606A31D
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 02:39:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 169EA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TRE951S6
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-86288992de5so7240689a34.1
        for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 18:39:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796006398; x=1796611198; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jAFYQc8pRp2sxyuO59HLb7ve2aR9KNXmkPqInV1zdXk=;
        b=TRE951S6fR2WrU3+OIzxGNN8gGoeSRhcpTf0SArJMBcchlFCGFWiiuV63GFp/dojIj
         QjPtUHY19qVA83EWDc6Tj1JRTqsDQrtv2+IawL5QWm52Z/ODnobUJm9XVE1OV0g4PbW/
         lIGxD3tRlIvj2K4By7SuQNrbyuAgXXnxxkN6a2/4l3zRLfJyaXsyVKI/YFHV4k5wxGiG
         dyqDSXv1mkKChrbwcgAkXdSyv0DweEcym6R+FT6CaCE/0mbXS2XO20pJdldTW3Ulv0cO
         mtZv6XENRSSzjVH9LPLQprFmzR2zqrKC2X7Io93/EL7Ny5LUP1WLLcBEDUeM0grKXUm2
         S8Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796006398; x=1796611198;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jAFYQc8pRp2sxyuO59HLb7ve2aR9KNXmkPqInV1zdXk=;
        b=wCrh3r7kFTkHfGN9FoPNIGrWoAZPSYoudFaH49sZhhdWJgD3neSJlNuN/EKLGowkxW
         tlkXMpnilhzB74okx9RMwoFyVPoBQAG52+eo71yDiq4vEfMcNFjwlb6P4ilr+DBu6Np5
         uDsEoj68VQZoHnvmujHRPjJJOX8WhkIoIsgV5tKOO8mkeEGkAjl1NJlxdc9xOH5DPDhm
         HS69vTJwuG9y+OanQDb0AR/jJY/ybViO90IPNpeE2onylEKWYzG1wmnDvHW76Wy+WjD+
         tLLaUBFw1sHMa8msCKCGMCmS4P5X1NN0kLEjxH44/ey8e6XRsaVi7SD6C0BuoBfrlod3
         g+Vw==
X-Forwarded-Encrypted: i=1; AL+hErEtiWH55G5aJzDpvxpFhcJeCyRcgTgm/OZbIS/9QsWPgcmBT+tnQRrqKmYXixMhjdzaMut9jP/rS+we+auaKag=@vger.kernel.org
X-Gm-Message-State: APuU4Z9XVwe/9vkn58XdxM70xeFPAlMRc8ijdH8/N9A34N9AmlVjdeMv
	zIvhKl3w5Fm5sLgU74zD6ZLRQlczWp/JiSk5+XRu9cY/RKVhvMwHOyYt
X-Gm-Gg: AZFdTZcUBG3roc/Q1/ZekR8+YKGkIPYBcAHa0PXF0WiApISPrENlEupf2A2vsTk/1MW
	F5OIiZKgoZyw4ESqWM8+sQxSjK1JusiuQAXYN1nvR0yqnlGKS2ARKIPG4MtWYRi91xe+O2oJoqf
	BZL5VCRPgo+VvQBGLxqB5bATqo0MHoeKl54P50KiPGy4C/QvucDbOBq2E4P2HnW3cbcj5gZRpHo
	vrdzKOlj3b+XqjPX5c1fBvuOCVKh8hzGVDHdtaebuVHE2lWl9bmWVKBbSKFJSX7OYaF7VShFY97
	P9CgKDZqLOMn8t18WeKF/bXIZjGPDQp/yprFzgp714RBhsmNO+BHydQ3O1K+1OKzHsRnXYmhE5U
	JUDl37rYOiA/9g7cFiZJfzLJlx+0GR5p1vZ9CTbhuM/ibkX0WXIGEWgz7yUmEFveEy+wt32F8VC
	iElsSWsZ0r3EumRCNbgyA/1cOLfa91+1g4caWhA/uwAXgP1floUzk+/Gm3qkgmYuq9cc9Om7iwd
	9yF2oWgUu8r12aPzjJ72cf/eQsS+wOai4HTmAzjP7n4oecHw1pHEkcxg2/3oeDUIWQ9sv2ll1ca
	EasF2bwwaTPMgxOH+k5PG/TGTjH3iRAVFYxcOQWZF3nRVvcIUEfm+nRCpTdA4yqBsjHAVWLHJu0
	V1Eadv39iJ8Saqvd7L2/NcVtb7VFDeqKIAU9hybabafCT/XBkr6P/s+7wPQ==
X-Received: by 2002:a05:6830:2e01:b0:862:ca3f:37f8 with SMTP id 46e09a7af769-8630927fc7emr25421640a34.26.1796006398051;
        Sun, 29 Nov 2026 18:39:58 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86322db2d1asm21254554a34.4.2026.11.29.18.39.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 18:39:57 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Ming Lei <tom.leiming@gmail.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 3/5] ublk: don't complete a short request in full
Date: Sun, 29 Nov 2026 20:39:28 -0600
Message-ID: <20261130023937.606428-4-tom.leiming@gmail.com>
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
---
 drivers/block/ublk_drv.c | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index db1b049b7ac0..69778b34ffd0 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -1569,7 +1569,6 @@ static void ublk_end_request(struct request *req, blk_status_t error)
 	local_bh_enable();
 }
 
-/* todo: handle partial completion */
 static inline void __ublk_complete_rq(struct request *req, struct ublk_io *io,
 				      bool need_map, struct io_comp_batch *iob)
 {
@@ -1594,10 +1593,24 @@ static inline void __ublk_complete_rq(struct request *req, struct ublk_io *io,
 		goto exit;
 	}
 
-	/* shmem zero copy: no data to unmap, pages already shared */
+	/*
+	 * FLUSH, DISCARD, WRITE_ZEROES and zone management requests usually
+	 * don't return a byte count, so end them directly. So is report zones
+	 * (DRV_IN): its reply can be shorter than the buffer, and a requeued
+	 * rest would rerun the report. So is zone append: a requeued rest would
+	 * be appended again at a moved write pointer.
+	 */
+	if (req_op(req) != REQ_OP_READ && req_op(req) != REQ_OP_WRITE)
+		goto exit;
+
+	/*
+	 * Nothing to copy for WRITE, user copy, zero copy, auto buffer
+	 * registration or shmem zero copy, but io->res still tells how many
+	 * bytes are done.
+	 */
 	if (!need_map || !ublk_need_unmap_req(req) ||
 	    ublk_iod_is_shmem_zc(req->mq_hctx->driver_data, req->tag))
-		goto exit;
+		goto update;
 
 	/* for READ request, writing data in iod->addr to rq buffers */
 	unmapped_bytes = ublk_unmap_io(req, io);
@@ -1618,6 +1631,7 @@ static inline void __ublk_complete_rq(struct request *req, struct ublk_io *io,
 		io->res = unmapped_bytes;
 	}
 
+update:
 	/*
 	 * Run bio->bi_end_io() with softirqs disabled. If the final fput
 	 * happens off this path, then that will prevent ublk's blkdev_release()
-- 
2.56.1

