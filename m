Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796689614;
	b=YsL3gGA4TwjHVibFfpZHbl1xGkjwkeHucuLhv6axGkoNFPhtDMMojEE9EyHOok1N5RmZ
	 9k1U/aykF3HccNWtxZrL+e/VuT4uz5QjJTxNDD/xoPIuBx/cQhXnXdJqCuYMQNjTBLTPa
	 IEWqccE++vrdWQwQ2N4ZeNNQm8JWm3bxSLwyUMhlBW7GDiFQ6ToNVb1pNVmDnE3mHSi/J
	 nDvLojEj5H+qwCY/JFT5h/gRuU1nN3fuKE5z6XGRqoWw2sNiQbikne8QXuZmoq2ZgNwY2
	 djUiUQ3xfV3hnyHsemasxxVkJ5DkJt9p1lr43kvkJFP858LLSHPz1wC4Lkj4HoZjH+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689614;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=QcldOFWkSYjrKtGFN7c8dXqFcFV6drMjj/Kr4Hop1rQ=;
	b=2RTvFiEmYQMVcwOCoNzTynZRaeroPQx6Ekfh19Vxr+oBBt7yrqil5fCBusucC8/pcgfM
	 qucNzoYdieSHavW9bcKbupa3CKrIhcpADgOEa7CbPPv5lQU+hm0E8rQ42n5uuexEeZAWQ
	 XepButandZtMoAEnvkF7vlPQ2SWcIdDuy74PI0tstHrsqh+zcAS1sorid/z61DvL/q7Rr
	 sbIaX4iwvwaUekKIv0Skm02+iMJAZrCTFxht27vj4tcsnDk+RXcOzjtxpSiydvVe1XgeJ
	 bAK1Gq8K7DNmXa/aRhApNRjmIWdRgnHHKktE+qi7kwyB7wcOmSe4zffLVCREYc8mpbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O9h3i1A4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78D2C606A33F;
	Tue,  8 Dec 2026 00:26:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O9h3i1A4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796689614;
	b=MsoYPnJ3p7qwhSlHjS4WnyPHAEPY4l/Ar4b1sTi1Lk0mlRRRx+kNIyofw9V0FtHB2Ek/
	 ArAYw6VhgPrnP5Hd0K9BcPZvOYhGO2rnpGJWE0IvvhIL3+MjmOxnCHGQIvuVvSeF0L9sm
	 NyV9Bnh0Pq/cqkGc2Wol0hXyVNiq6cnhumwrmHs22vSI2TpzPGn8RxObIqAkRGSPKf0Ln
	 vSWHeAuW0IgzTCwxQqMIXC0NeoB2S13zdR8src4VbrN8qXAqTBLJ5ILjgyA9Wg6gCYmBg
	 5Ig5ZhMBbYZZINvpg1fiFOFuHvpJ09VBQHS4zXPHtGq4yLicCZgZeF0Ky+PcotJAo+w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796689614;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=QcldOFWkSYjrKtGFN7c8dXqFcFV6drMjj/Kr4Hop1rQ=;
	b=QDYjfSi45hP88vPyYPSJRTxeAnUOgs/QIPx7BHHw0f46AB2HqC+G4BWwXddAFELehmQq
	 58gAM0iXBNgWXh8jn+y426igiGYFlRSIfsl3H607A80Y2Eh8hy/erqZCxuvMWWolagV2t
	 Qs6pKxVLUI0zLQmYfGZBUYlQ84CeG/IeZ2iH8o4DvB1ctH69WQV/3ax9iwt7mNsUwrfhT
	 81JInLk4zutBOHKkQG7C86MniNKH1jG+Em7TR+3rDi2ElEVB3/lOUdMWGQz1ar3+GniyP
	 OCrOMIJLAKCGokKaE+Wv9z54C9FhTUaRjofW0cocz0aKGWmPwYVDvaEpofG1yvilwew==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 457391F00A10;
	Tue,  8 Dec 2026 00:26:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796689614;
	bh=QcldOFWkSYjrKtGFN7c8dXqFcFV6drMjj/Kr4Hop1rQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=O9h3i1A4HpaTRQC0qcsjQFYjkv/9TpgZEV8pJGHu+UGbtM1J+oEx0Vx0o6aP7Hthp
	 /B5VrHvab1Clzzl82D9Y30DgIGhLL8fmD9AUMLEmPEbDB6zMXDUDESIo21+MRBPbSZ
	 VE1wrhWeGoZCf3u4420sn5LnkD6M/TXEulvBDKdbYV9D0M523s9UL8IY4qchgz8efn
	 70V8AmUoYTBpWg+e6zvWrEuXYDHIrTYVLRtyi96JBh3Up6yMGrA3FKQMo38AsHUmKM
	 DIIkahaafV3I1SzJz86KlmRReGFirGUwYSxVJ1sJDRvPdZ/gMd6QY5fJ7TcqAbsyoX
	 f255giB38mA5g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AB6FF50FEA;
	Tue,  8 Dec 2026 00:26:52 +0000 (UTC)
From: Bernd Schubert via B4 Relay <devnull+bernd.bsbernd.com@kernel.org>
Date: Tue, 08 Dec 2026 01:26:37 +0100
Subject: [PATCH 6/9] fuse: reject cross-ring commits for zero-copy queues
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-fuse-fixes-for-7-5-v1-6-eb4f38af7c76@bsbernd.com>
References: <20261208-fuse-fixes-for-7-5-v1-0-eb4f38af7c76@bsbernd.com>
In-Reply-To: <20261208-fuse-fixes-for-7-5-v1-0-eb4f38af7c76@bsbernd.com>
To: fuse-devel@lists.linux.dev, Miklos Szeredi <miklos@szeredi.hu>, 
 Bernd Schubert <bschubert@ddn.com>, Luis Henriques <luis@igalia.com>, 
 Shuah Khan <shuah@kernel.org>, Christian Brauner <brauner@kernel.org>
Cc: Miklos Szeredi <mszeredi@redhat.com>, 
 Joanne Koong <joannelkoong@gmail.com>, 
 Pavel Begunkov <asml.silence@gmail.com>, linux-kselftest@vger.kernel.org, 
 Bernd Schubert <bernd@bsbernd.com>, minki Jung <minki@luxferre.cc>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=3791; i=bernd@bsbernd.com;
 h=from:subject:message-id;
 bh=ZIxBUsLi9841uiQOugvUOulL8EU6VgB8J5VdNIJKI50=;
 b=owGbwMvMwCFm9Dnz3fRepz+Mp9WSGLLF/U52NXg0tj3fVPHrx4fCdh73psnZn1cEf/65j/NMb
 uR+Bi67jlIWBjEOBlkxRZYuiT22U/7xyap9XX8dZg4rE8gQBi5OAZjIsRSG/4GvC9Y5Vj223bqs
 xryv+cDrU/LGyxecjRdbv0NVJjdseRLD/4J3p1s7F019E7Y4srds9nUHs5XzPhX+clOuOXvR48n
 uajYA
X-Developer-Key: i=bernd@bsbernd.com; a=openpgp;
 fpr=8A18BC3D94FE0E1D26F5AFD732F369EE978D42FC
X-Endpoint-Received: by B4 Relay for bernd@bsbernd.com/default with
 auth_id=772
X-Original-From: Bernd Schubert <bernd@bsbernd.com>
Reply-To: bernd@bsbernd.com

From: minki Jung <minki@luxferre.cc>

FUSE zero-copy request pages are registered as a fixed buffer in the
io_uring context that fetches the request. The fetch command completes
before userspace submits COMMIT_AND_FETCH, which sets ent->cmd to the
new command. A commit from another context then unregisters the wrong
buffer table, leaving the original registration accessible after the
client request completes.

Bind a zero-copy queue to the io_uring context that adds it. Reject
REGISTER and COMMIT_AND_FETCH from another context with -EXDEV.

[Bernd:
 - check the io_uring context per queue, not per request, as suggested
   by Joanne Koong
 - compare io_uring_cmd_ctx_handle() and drop the new io_uring instance
   ID
 - also reject REGISTER from another context, as its entries could
   never commit
]

Fixes: 43f8343858eb ("fuse: add zero-copy over io-uring")
Signed-off-by: minki Jung <minki@luxferre.cc>
Signed-off-by: Bernd Schubert <bernd@bsbernd.com>
---
 fs/fuse/dev_uring.c   | 22 ++++++++++++++++++----
 fs/fuse/dev_uring_i.h |  3 +++
 2 files changed, 21 insertions(+), 4 deletions(-)

diff --git a/fs/fuse/dev_uring.c b/fs/fuse/dev_uring.c
index 70ba0096fd0a..54f9fc92306d 100644
--- a/fs/fuse/dev_uring.c
+++ b/fs/fuse/dev_uring.c
@@ -382,7 +382,7 @@ void fuse_uring_conn_init(struct fuse_chan *fch)
 }
 
 static struct fuse_ring_queue *fuse_uring_create_queue(struct fuse_ring *ring,
-						       int qid, bool zero_copy,
+						       int qid, void *zero_copy_ctx,
 						       bool fail_if_exists)
 {
 	struct fuse_chan *fch = ring->chan;
@@ -401,7 +401,8 @@ static struct fuse_ring_queue *fuse_uring_create_queue(struct fuse_ring *ring,
 	queue->qid = qid;
 	queue->ring = ring;
 	spin_lock_init(&queue->lock);
-	queue->zero_copy = zero_copy;
+	queue->zero_copy = zero_copy_ctx != NULL;
+	queue->zero_copy_ctx = zero_copy_ctx;
 
 	INIT_LIST_HEAD(&queue->ent_avail_queue);
 	INIT_LIST_HEAD(&queue->ent_commit_queue);
@@ -1308,6 +1309,12 @@ static int fuse_uring_commit_fetch(struct io_uring_cmd *cmd, int issue_flags,
 	queue = READ_ONCE(ring->queues[qid]);
 	if (!queue)
 		return err;
+
+	/* Another ring would unregister the wrong buffer table. */
+	if (queue->zero_copy &&
+	    queue->zero_copy_ctx != io_uring_cmd_ctx_handle(cmd))
+		return -EXDEV;
+
 	fpq = &queue->fpq;
 
 	if (!READ_ONCE(fch->connected))
@@ -1570,11 +1577,16 @@ static int fuse_uring_register(struct io_uring_cmd *cmd,
 
 	queue = READ_ONCE(ring->queues[qid]);
 	if (!queue) {
-		queue = fuse_uring_create_queue(ring, qid, false, false);
+		queue = fuse_uring_create_queue(ring, qid, NULL, false);
 		if (IS_ERR(queue))
 			return PTR_ERR(queue);
 	}
 
+	/* A commit from another ring would be rejected with -EXDEV. */
+	if (queue->zero_copy &&
+	    queue->zero_copy_ctx != io_uring_cmd_ctx_handle(cmd))
+		return -EXDEV;
+
 	/*
 	 * The created queue above does not need to be destructed in
 	 * case of entry errors below, will be done at ring destruction time.
@@ -1611,7 +1623,9 @@ static int fuse_uring_add_queue(struct io_uring_cmd *cmd, struct fuse_chan *fch)
 	if (zero_copy && !capable(CAP_SYS_ADMIN))
 		return -EPERM;
 
-	queue = fuse_uring_create_queue(ring, qid, zero_copy, true);
+	queue = fuse_uring_create_queue(ring, qid,
+					zero_copy ? io_uring_cmd_ctx_handle(cmd) : NULL,
+					true);
 	if (IS_ERR(queue))
 		return PTR_ERR(queue);
 
diff --git a/fs/fuse/dev_uring_i.h b/fs/fuse/dev_uring_i.h
index 8ea0cb7e30c5..ae42315639e3 100644
--- a/fs/fuse/dev_uring_i.h
+++ b/fs/fuse/dev_uring_i.h
@@ -157,6 +157,9 @@ struct fuse_ring_queue {
 	struct fuse_bufpool *bufpool;
 
 	bool zero_copy;
+
+	/* the io_uring context holding the zero-copy buffer tables */
+	void *zero_copy_ctx;
 };
 
 /*

-- 
2.55.0


