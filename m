Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796689615;
	b=Fpbp4OXbYLmY33LIWtkDdLbtt5FM4j9kboLneNgs0ZRqa2KTxgb5XCKRzOmEVGJJkvpB
	 PVpMgf3yN+4z7r2JLOa8Rs7pO3M25+rTk9YHyHAXWEJlfpDDRRd9MAPd6TKIocI9PoJu5
	 4iUo0t3j5dCH1Dojm/ZIl9BmCyi3OJ8STsyrIOoKoAhBCbvuMefizHxGAnXk8jKebxOCt
	 Rt4gCKN2ersoFdg3mlbWr3x3j8tp+qrP6+WQw/HLGurB6o2zu8QGuex1k8AL3OWRFWr4z
	 aQfaSx74N7PAsKbVFcF+g8Ft9rT3CMrMZZ0tR0d91P4OILmxVKDwerPWXLfKWIdMPHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689615;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EAo9U6pJszY9JPfQLhLPdFcI9CVcfKtZuyrYKXMdQOA=;
	b=NyfhA9WusdmpVC1m2uIpS7YB6sgXTOMCVscDHrPTht+w8fwxt2wJ/DvHPqBWkApcxZzJ
	 lEOusuN6l9fr3kIrdoX1wFwdc5lwWSKDxQfq4ae7lBKz/HeDgYRRunXs40LaGXSsKK25o
	 Rq+ZMQbtGcbhtv1uFhgvWejcHisqvHs0B5DUbo+lq1E/Ih4xnSKRVlvCgPsfib9Xn7okr
	 qxwitkzx7nbsnz6XwMwrDmbOFyPULcPO+c6MCw3XJ72psz1wHTxI7xq0hAZhcUo2wKGP7
	 ZgL7kSA6e4lPMB6SEdJ5ygL6YFIFa7IYn67guWiue/phsVW4mcbWfD8jscpidzozotQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hTJ6kNZK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E671606A335;
	Tue,  8 Dec 2026 00:26:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hTJ6kNZK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796689615;
	b=DqjtBz/BPfJzAC3yTo/0YWqUCW2/rh9ckrjkT8jHbjdc5BEAkY5ekPLHT5fRxRUpf5NC
	 Ly2/ImDwNvmt3VMWQBOZipN/9qZLKY2w9bkV1CZS7hOjTdHilrHl4vSnIPPV+oaSXR/2o
	 Oku4UCBf6Y7sMPwU2SCkoUrPKZdZWz3Tz0tGhkeRZc17aBjjxNLP5d+nxmmxI45Noq/g+
	 7Kk3ZP0foJOfIxNS5nvy/r7oZdmEB+26xrNGapJ1JOE0OFiZT/PIxwSu42qt7kBEI53VL
	 CizbwYbJVx63lb3Jtiq4CZSrTqcMTixCOWXDHksQDnakikT3UL70ZR55JwCTnq37LGA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796689615;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EAo9U6pJszY9JPfQLhLPdFcI9CVcfKtZuyrYKXMdQOA=;
	b=wYwXQDqWLkcKIkMxL/jDtoJeXgpV+KUvl5MTa9bHydNKiw37BSV8hGgQy1vaegY4IDXr
	 WmMgN1vzJDQbE5iFGXR97ZkPWXh3tk7l5x60sjCMHQbfjM1zHGE89N2Nj+nmMK/NfDQtV
	 dYOtDABSloL+GwDPuhzh4qHojcoxp1DtYMq1EimTPLBVtu5co1L7WBCb0zCpYe+qG5Fus
	 XSJVLzZ/RFdkWWujSQzHI/W6ehLORNybosF/QzatoOWxGx+1MANh4vMWVq1RoGZvAJhxm
	 ZhFA04k7C21X2PlQudQBZg2F5aVW3+kpcAYjXNIBt1fncBE+EJe2MDwz3gHEaDzYZug==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7D7671F00A14;
	Tue,  8 Dec 2026 00:26:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796689615;
	bh=EAo9U6pJszY9JPfQLhLPdFcI9CVcfKtZuyrYKXMdQOA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hTJ6kNZKi9xBq+k+jv8wxhdb7gGXXM2o3P8HcDxROT5edsjtaYeR3zOnnDprOyYb6
	 lQlwAP1CSSysTrtGE6Wtv0FlS/g+3oBBzxaPQ16s8yqfZjzlwoNBpz9zwAqtE90JLx
	 IuOIZ23RqhZ4P/jCoNgEBhPQ75KJ0XVfaecv/COMa2fZ2f3DebIhQb7fx62639SkQD
	 JuR2d8JrtsTSBM1lJtA5UUCK8ijzuc3OFiugl7HYsTrMWV2D5QjWidUiZxzmNWfNkv
	 lCaLz/aYW0/tV8umg3c/QG7ExwIZVfAz6gczcGqcnucjIf7nfRlm61ZukOxjqFICvT
	 5dgqkOamombxw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0A6A950FF1;
	Tue,  8 Dec 2026 00:26:53 +0000 (UTC)
From: Bernd Schubert via B4 Relay <devnull+bernd.bsbernd.com@kernel.org>
Date: Tue, 08 Dec 2026 01:26:39 +0100
Subject: [PATCH 8/9] fuse: {io-uring} End zero-copy requests on buffer
 release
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
Message-Id: <20261208-fuse-fixes-for-7-5-v1-8-eb4f38af7c76@bsbernd.com>
References: <20261208-fuse-fixes-for-7-5-v1-0-eb4f38af7c76@bsbernd.com>
In-Reply-To: <20261208-fuse-fixes-for-7-5-v1-0-eb4f38af7c76@bsbernd.com>
To: fuse-devel@lists.linux.dev, Miklos Szeredi <miklos@szeredi.hu>, 
 Bernd Schubert <bschubert@ddn.com>, Luis Henriques <luis@igalia.com>, 
 Shuah Khan <shuah@kernel.org>, Christian Brauner <brauner@kernel.org>
Cc: Miklos Szeredi <mszeredi@redhat.com>, 
 Joanne Koong <joannelkoong@gmail.com>, 
 Pavel Begunkov <asml.silence@gmail.com>, linux-kselftest@vger.kernel.org, 
 Bernd Schubert <bernd@bsbernd.com>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=6235; i=bernd@bsbernd.com;
 h=from:subject:message-id;
 bh=xLhJh4D7SV1AxtpD22AJUcMXHZK0uExvh1Z3ca79kCo=;
 b=owGbwMvMwCFm9Dnz3fRepz+Mp9WSGLLF/U4uf617YVI014NZjMH/Dey+/JObu1CY5ebWwi4mn
 +yfvya5dpSyMIhxMMiKKbJ0SeyxnfKPT1bt6/rrMHNYmUCGMHBxCsBERIwZ/ld9Oyqvvp4v+V2V
 X9iKy4vO/ZxWt31TUkupz+n8bzs3vWhm+MO3bXatZLdrjTTn26+vgnlDn+62O7fcnNfmwqKlyvc
 4DzABAA==
X-Developer-Key: i=bernd@bsbernd.com; a=openpgp;
 fpr=8A18BC3D94FE0E1D26F5AFD732F369EE978D42FC
X-Endpoint-Received: by B4 Relay for bernd@bsbernd.com/default with
 auth_id=772
X-Original-From: Bernd Schubert <bernd@bsbernd.com>
Reply-To: bernd@bsbernd.com
Content-Transfer-Encoding: 7bit

From: Bernd Schubert <bernd@bsbernd.com>

Prevent a silent data corruption when the fuse server accesses a
zero-copy buffer after the application's read()/write() call has
returned to the application.

A zero-copy FUSE_READ or FUSE_WRITE registers the application's pages
as a fixed buffer in the fuse server's io_uring. The fuse server fills
them with READ_FIXED from its backing store, or stores them with
WRITE_FIXED. With direct IO the pages are the application's buffer,
else page cache pages.

- connection abort while reads/writes are in flight
- read() returns -ECONNABORTED to the application. The application
  handles the error, but does not abort and puts other data into
  these buffers.
- Fuse abort does not stop the fuse server or its io_uring immediately.
  {READ,WRITE}_FIXED still accesses the registered buffer, either
  overwriting the new data or storing it in the backing store. No
  error is reported.

Solution is to add an io-uring ref counter into struct fuse_req, that
has a reference for the ring-entry and the io-uring buffer.

The selftest zero_copy_release checks that read() does not return
while the fuse server still holds the registered pages.

Signed-off-by: Bernd Schubert <bernd@bsbernd.com>
---
 fs/fuse/dev_uring.c                                | 25 ++++++++++++++--
 fs/fuse/fuse_dev_i.h                               |  6 ++++
 .../selftests/filesystems/fuse/fuse_uring_test.c   | 34 ++++++++++++++++++++++
 3 files changed, 63 insertions(+), 2 deletions(-)

diff --git a/fs/fuse/dev_uring.c b/fs/fuse/dev_uring.c
index 54f9fc92306d..d6d99f9ba303 100644
--- a/fs/fuse/dev_uring.c
+++ b/fs/fuse/dev_uring.c
@@ -36,6 +36,7 @@ struct fuse_uring_pdu {
 };
 
 struct fuse_zero_copy_bvs {
+	struct fuse_req *req;
 	unsigned int nr_bvs;
 	struct bio_vec bvs[];
 };
@@ -166,6 +167,18 @@ static void zero_copy_unregister(struct io_uring_cmd *cmd,
 	}
 }
 
+/*
+ * Drop one hold on the end of the request, the last one ends it.
+ * The server can still reach the request pages through a zero-copy buffer
+ * until io_uring releases it, so the client must not get the request back
+ * before.
+ */
+static void fuse_uring_req_put_end(struct fuse_req *req)
+{
+	if (refcount_dec_and_test(&req->uring_end_cnt))
+		fuse_request_end(req);
+}
+
 static void fuse_uring_req_end(struct fuse_ring_ent *ent, struct fuse_req *req,
 			       int error, unsigned int issue_flags)
 {
@@ -193,7 +206,7 @@ static void fuse_uring_req_end(struct fuse_ring_ent *ent, struct fuse_req *req,
 		req->out.h.error = error;
 
 	clear_bit(FR_SENT, &req->flags);
-	fuse_request_end(req);
+	fuse_uring_req_put_end(req);
 }
 
 /* Abort all list queued request on the given ring queue */
@@ -440,7 +453,7 @@ static void fuse_uring_stop_fuse_req_end(struct fuse_req *req)
 {
 	clear_bit(FR_SENT, &req->flags);
 	req->out.h.error = -ECONNABORTED;
-	fuse_request_end(req);
+	fuse_uring_req_put_end(req);
 }
 
 /*
@@ -840,6 +853,7 @@ static void fuse_zero_copy_release(void *priv)
 	for (i = 0; i < zc_bvs->nr_bvs; i++)
 		folio_put(page_folio(zc_bvs->bvs[i].bv_page));
 
+	fuse_uring_req_put_end(zc_bvs->req);
 	kvfree(zc_bvs);
 }
 
@@ -865,6 +879,7 @@ static int fuse_uring_set_up_zero_copy(struct fuse_ring_ent *ent,
 	if (!zc_bvs)
 		return -ENOMEM;
 
+	zc_bvs->req = req;
 	zc_bvs->nr_bvs = ap->num_folios;
 	bvs = zc_bvs->bvs;
 	for (i = 0; i < ap->num_folios; i++) {
@@ -874,6 +889,11 @@ static int fuse_uring_set_up_zero_copy(struct fuse_ring_ent *ent,
 		folio_get(ap->folios[i]);
 	}
 
+	/*
+	 * Without this ref count the application might re-use the buffer
+	 * while fuse-server/io-uring still access it
+	 */
+	refcount_inc(&req->uring_end_cnt);
 	err = io_buffer_register_bvec(ent->cmd, bvs, ap->num_folios,
 				      fuse_zero_copy_release, zc_bvs,
 				      ddir, ent->zero_copy_index,
@@ -1173,6 +1193,7 @@ static void fuse_uring_add_req_to_ring_ent(struct fuse_ring_ent *ent,
 	list_del_init(&req->list);
 
 	ent->fuse_req = req;
+	refcount_set(&req->uring_end_cnt, 1);
 	ent->state = FRRS_FUSE_REQ;
 	list_move_tail(&ent->list, &queue->ent_w_req_queue);
 }
diff --git a/fs/fuse/fuse_dev_i.h b/fs/fuse/fuse_dev_i.h
index a8eba46a3e51..256e9ea50d90 100644
--- a/fs/fuse/fuse_dev_i.h
+++ b/fs/fuse/fuse_dev_i.h
@@ -81,6 +81,12 @@ struct fuse_req {
 	/** @count: refcount */
 	refcount_t count;
 
+	/**
+	 * @uring_end_cnt: fuse-io-uring holders that must drop it before the
+	 * request ends
+	 */
+	refcount_t uring_end_cnt;
+
 	/** @flags: Request flags, updated with test/set/clear_bit() */
 	unsigned long flags;
 
diff --git a/tools/testing/selftests/filesystems/fuse/fuse_uring_test.c b/tools/testing/selftests/filesystems/fuse/fuse_uring_test.c
index b25ef6b5f19f..2008ec5d5834 100644
--- a/tools/testing/selftests/filesystems/fuse/fuse_uring_test.c
+++ b/tools/testing/selftests/filesystems/fuse/fuse_uring_test.c
@@ -8,6 +8,7 @@
 #include <stdio.h>
 #include <string.h>
 #include <sys/mount.h>
+#include <sys/pidfd.h>
 #include <unistd.h>
 
 #include "kselftest_harness.h"
@@ -105,4 +106,37 @@ TEST_F(fuse_uring, zero_copy_cross_ring)
 	fuse_uring_join_reader(app);
 }
 
+/* The server can write the pages of a zero-copy READ until it releases them */
+TEST_F(fuse_uring, zero_copy_release)
+{
+	struct fuse_uring_server srv;
+	struct fuse_uring_ent *ent;
+	struct pollfd pfd;
+	pid_t app;
+
+	ASSERT_EQ(0, fuse_uring_server_start(&srv, true));
+	app = fuse_uring_start_reader(srv.mnt);
+	ASSERT_LT(0, app);
+
+	ent = fuse_uring_serve_until(&srv, FUSE_READ);
+	ASSERT_NE(NULL, ent);
+	ASSERT_TRUE(ent->header.ring_ent_in_out.flags & FUSE_URING_ENT_ZERO_COPY);
+
+	ASSERT_EQ(0, fuse_uring_abort(&srv));
+
+	/* the pidfd polls readable once the app exits after its read() */
+	pfd.fd = pidfd_open(app, 0);
+	pfd.events = POLLIN;
+	ASSERT_LE(0, pfd.fd);
+	EXPECT_EQ(0, poll(&pfd, 1, 1000)) {
+		TH_LOG("read() returned while the server still had its pages");
+	}
+	close(pfd.fd);
+
+	ASSERT_EQ(0, io_uring_unregister_buffers(&srv.ring));
+	EXPECT_EQ(ECONNABORTED, fuse_uring_join_reader(app));
+
+	fuse_uring_server_stop(&srv);
+}
+
 TEST_HARNESS_MAIN

-- 
2.55.0


